INCLUDE Irvine32.inc

.data
MAX_EMPLOYEES = 100
NAME_SIZE = 30
DEPT_SIZE = 20

employeeNames BYTE MAX_EMPLOYEES * NAME_SIZE DUP(0)
employeeAges DWORD MAX_EMPLOYEES DUP(0)
employeeDepts BYTE MAX_EMPLOYEES * DEPT_SIZE DUP(0)
employeeIds DWORD MAX_EMPLOYEES DUP(0)   ; To store unique employee IDs
employeeCount DWORD 0

passwordMsg BYTE "Enter password: ", 0
wrongPassMsg BYTE "Incorrect password. Exiting.", 0
correctPassword BYTE "abc", 0
menuTitle BYTE "Employee Management System", 0
menuOptions BYTE "1. Add Employee", 0Ah,
             "2. View All Employees", 0Ah,
             "3. Delete Employee", 0Ah,
             "4. Search by ID", 0Ah,
             "5. Exit", 0

lblName BYTE "Name: ", 0
lblAge  BYTE "Age: ", 0
lblDept BYTE "Department: ", 0
lblID   BYTE "ID: ", 0
prompt BYTE "Enter your choice: ", 0
namePrompt BYTE "Enter employee name: ", 0
agePrompt BYTE "Enter employee age: ", 0
deptPrompt BYTE "Enter employee department: ", 0
searchPrompt BYTE "Enter department to search: ", 0
deletePrompt BYTE "Enter employee id to delete: ", 0
idPrompt BYTE "Enter employee ID (unique): ", 0
searchIdPrompt BYTE "Enter employee ID to search: ", 0
searchNamePrompt BYTE "Enter employee name to search: ", 0
notFoundMsg BYTE "Employee not found.", 0
deletedMsg BYTE "Employee deleted successfully.", 0
lineBreak BYTE 0Ah, 0
idExistsMsg BYTE "ID already exists!", 0

inputBuffer BYTE 30 DUP(?)
passwordBuffer BYTE 30 DUP(?)

.code
main PROC
    call Clrscr

    ; === Password Check ===
    mov edx, OFFSET passwordMsg
    call WriteString

    mov ecx, 3
    mov edi, OFFSET passwordBuffer
readPassLoop:
    call ReadChar
    cmp al, 13
    je doneReadingPass
    mov [edi], al
    inc edi
    mov dl, '*'
    call WriteChar
    loop readPassLoop
doneReadingPass:
    mov byte ptr [edi], 0

    mov esi, OFFSET passwordBuffer
    mov edi, OFFSET correctPassword
    call StringCompare
    cmp eax, 0
    jne wrongPassword

mainLoop:
    call Crlf
    mov edx, OFFSET menuTitle
    call WriteString
    call Crlf
    mov edx, OFFSET menuOptions
    call WriteString
    call Crlf
    mov edx, OFFSET prompt
    call WriteString
    call ReadInt

    cmp eax, 1
    je do_add
    cmp eax, 2
    je do_view
    cmp eax, 3
    je do_delete
    cmp eax, 4
    je do_search_id
    cmp eax, 5
    je do_exit
    jmp mainLoop

do_add:
    call add_employee
    jmp mainLoop
do_view:
    call view_employees
    jmp mainLoop
do_delete:
    call delete_employee
    jmp mainLoop
do_search_id:
    call search_by_id
    jmp mainLoop
do_exit:
    call ExitProcess

wrongPassword:
    call Crlf
    mov edx, OFFSET wrongPassMsg
    call WriteString
    call Crlf
    call ExitProcess
main ENDP

; ----------------------------------------------------------
add_employee PROC
    mov eax, employeeCount
    cmp eax, MAX_EMPLOYEES
    jae exitAdd

    mov ecx, employeeCount

    mov edx, OFFSET idPrompt
    call WriteString
    call ReadInt
    mov esi, eax

    push esi
    call idExists
    pop esi
    cmp eax, 1
    je idAlreadyExists

    mov ecx, employeeCount
    mov employeeIds[ecx*4], esi

    mov edx, OFFSET namePrompt
    call WriteString
    mov edx, OFFSET inputBuffer
    mov ecx, NAME_SIZE
    call ReadString
    mov eax, employeeCount
    mov edi, OFFSET employeeNames
    mov ebx, NAME_SIZE
    mul ebx
    add edi, eax
    mov esi, OFFSET inputBuffer
    call StringCopy

    mov edx, OFFSET agePrompt
    call WriteString
    call ReadInt
    mov ecx, employeeCount
    mov employeeAges[ecx*4], eax

    mov edx, OFFSET deptPrompt
    call WriteString
    mov edx, OFFSET inputBuffer
    mov ecx, DEPT_SIZE
    call ReadString
    mov eax, employeeCount
    mov edi, OFFSET employeeDepts
    mov ebx, DEPT_SIZE
    mul ebx
    add edi, eax
    mov esi, OFFSET inputBuffer
    call StringCopy

    inc employeeCount

exitAdd:
    ret
idAlreadyExists:
    mov edx, OFFSET idExistsMsg
    call WriteString
    call Crlf
    ret
add_employee ENDP

; ----------------------------------------------------------
view_employees PROC
    mov ecx, employeeCount
    cmp ecx, 0
    je viewDone

    xor ebx, ebx
viewLoop:
    call Crlf

    mov edx, OFFSET lblName
    call WriteString
    mov eax, ebx
    mov ecx, NAME_SIZE
    mul ecx
    mov edx, OFFSET employeeNames
    add edx, eax
    call WriteString
    call Crlf

    mov edx, OFFSET lblAge
    call WriteString
    mov eax, employeeAges[ebx*4]
    call WriteInt
    call Crlf

    mov edx, OFFSET lblDept
    call WriteString
    mov eax, ebx
    mov ecx, DEPT_SIZE
    mul ecx
    mov edx, OFFSET employeeDepts
    add edx, eax
    call WriteString
    call Crlf

    mov edx, OFFSET lblID
    call WriteString
    mov eax, employeeIds[ebx*4]
    call WriteInt
    call Crlf

    inc ebx
    cmp ebx, employeeCount
    jl viewLoop

viewDone:
    ret
view_employees ENDP

; ----------------------------------------------------------
search_by_id PROC
    mov edx, OFFSET searchIdPrompt
    call WriteString
    call ReadInt
    mov esi, eax

    xor ebx, ebx
searchIdLoop:
    cmp ebx, employeeCount
    jge notFoundId

    mov eax, employeeIds[ebx*4]
    cmp eax, esi
    je showEmployee
    inc ebx
    jmp searchIdLoop

notFoundId:
    mov edx, OFFSET notFoundMsg
    call WriteString
    call Crlf
    ret
search_by_id ENDP

; ----------------------------------------------------------

showEmployee PROC
    call Crlf
    mov edx, OFFSET lblName
    call WriteString
    mov eax, ebx
    mov ecx, NAME_SIZE
    mul ecx
    mov edx, OFFSET employeeNames
    add edx, eax
    call WriteString
    call Crlf

    mov edx, OFFSET lblAge
    call WriteString
    mov eax, employeeAges[ebx*4]
    call WriteInt
    call Crlf

    mov edx, OFFSET lblDept
    call WriteString
    mov eax, ebx
    mov ecx, DEPT_SIZE
    mul ecx
    mov edx, OFFSET employeeDepts
    add edx, eax
    call WriteString
    call Crlf

    mov edx, OFFSET lblID
    call WriteString
    mov eax, employeeIds[ebx*4]
    call WriteInt
    call Crlf
    ret
showEmployee ENDP

; ----------------------------------------------------------
delete_employee PROC
    mov edx, OFFSET deletePrompt
    call WriteString
    call ReadInt
    mov esi, eax   ; esi = ID to delete

    xor ebx, ebx
findIdLoop:
    cmp ebx, employeeCount
    jge notFoundIdDel

    mov eax, employeeIds[ebx*4]
    cmp eax, esi
    je foundIdToDelete

    inc ebx
    jmp findIdLoop
notFoundIdDel:
    mov edx, OFFSET notFoundMsg
    call WriteString
    call Crlf
    ret

foundIdToDelete:
shiftLoopID:
    mov ecx, employeeCount
    dec ecx
    cmp ebx, ecx
    jge doneShiftID

    ; Shift names
    mov eax, ebx
    mov esi, OFFSET employeeNames
    mov edi, OFFSET employeeNames
    mov ecx, NAME_SIZE
    mul ecx
    add esi, eax
    add edi, eax
    add esi, ecx
    call StringCopy

    ; Shift ages
    mov eax, employeeAges[ebx*4 + 4]
    mov employeeAges[ebx*4], eax

    ; Shift departments
    mov eax, ebx
    mov esi, OFFSET employeeDepts
    mov edi, OFFSET employeeDepts
    mov ecx, DEPT_SIZE
    mul ecx
    add esi, eax
    add edi, eax
    add esi, ecx
    call StringCopy

    ; Shift IDs
    mov eax, employeeIds[ebx*4 + 4]
    mov employeeIds[ebx*4], eax

    inc ebx
    jmp shiftLoopID

doneShiftID:
    dec employeeCount
    mov edx, OFFSET deletedMsg
    call WriteString
    call Crlf
    ret
delete_employee ENDP

; ----------------------------------------------------------
idExists PROC
    xor ebx, ebx
checkLoop:
    cmp ebx, employeeCount
    jge idNotFound
    mov eax, employeeIds[ebx*4]
    cmp eax, esi
    je idFound
    inc ebx
    jmp checkLoop
idNotFound:
    mov eax, 0
    ret
idFound:
    mov eax, 1
    ret
idExists ENDP

; ----------------------------------------------------------
StringCompare PROC
    xor eax, eax
compareLoop:
    mov al, byte ptr [esi]
    mov bl, byte ptr [edi]
    cmp al, bl
    jne stringsNotEqual
    test al, al
    jz stringsEqual
    inc esi
    inc edi
    jmp compareLoop
stringsNotEqual:
    mov eax, 1
    ret
stringsEqual:
    xor eax, eax
    ret
StringCompare ENDP

; ----------------------------------------------------------
StringCopy PROC
copyLoop:
    mov al, byte ptr [esi]
    mov byte ptr [edi], al
    test al, al
    jz copyDone
    inc esi
    inc edi
    jmp copyLoop
copyDone:
    ret
StringCopy ENDP

END main
