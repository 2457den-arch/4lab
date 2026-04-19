program DequeDemo;

uses crt;

type
    PNode = ^TNode;
    TNode = record
        data: integer;
        next, prev: PNode;
    end;

const
    vybor: array[1..8] of string = (
        '1-Добавить в начало', '2-Добавить в конец',
        '3-Удалить из начала', '4-Удалить из конца',
        '5-Показать крайние', '6-Вывести дек',
        '7-Очистить дек', '8-Выход');

var
    head, tail: PNode;
    k, count: byte;
    value: integer;

function IsEmpty(): boolean;
begin
    IsEmpty := (head = nil);
end;

procedure PushFront(value: integer);
var
    newNode: PNode;
begin
    New(newNode);
    newNode^.data := value;
    newNode^.prev := nil;
    newNode^.next := head;
    if IsEmpty() then tail := newNode
    else head^.prev := newNode;
    head := newNode;
    inc(count);
    writeln(' [+] Элемент ', value, ' добавлен в начало (O(1))');
end;

procedure PushBack(value: integer);
var
    newNode: PNode;
begin
    New(newNode);
    newNode^.data := value;
    newNode^.next := nil;
    newNode^.prev := tail;
    if IsEmpty() then head := newNode
    else tail^.next := newNode;
    tail := newNode;
    inc(count);
    writeln(' [+] Элемент ', value, ' добавлен в конец (O(1))');
end;

function PopFront(var value: integer): boolean;
var
    temp: PNode;
begin
    if IsEmpty() then begin PopFront := false; exit; end;
    temp := head;
    value := head^.data;
    head := head^.next;
    if head = nil then tail := nil else head^.prev := nil;
    Dispose(temp);
    dec(count);
    PopFront := true;
    writeln(' [Удаление из начала O(1)]');
end;

function PopBack(var value: integer): boolean;
var
    temp: PNode;
begin
    if IsEmpty() then begin PopBack := false; exit; end;
    temp := tail;
    value := tail^.data;
    tail := tail^.prev;
    if tail = nil then head := nil else tail^.next := nil;
    Dispose(temp);
    dec(count);
    PopBack := true;
    writeln(' [Удаление из конца O(1)]');
end;

procedure DisplayDeque();
var
    current: PNode;
begin
    clrscr;
    if IsEmpty() then begin
        writeln(' Дек пуст.'); exit;
    end;
    writeln(' ====== ДЕК (', count, ' элементов) ======');
    write(' HEAD <-> ');
    current := head;
    while current <> nil do begin
        write('[', current^.data, ']');
        if current^.next <> nil then write(' <-> ');
        current := current^.next;
    end;
    writeln(' <-> TAIL');
    writeln(' ==============================');
    writeln(' Особенности: доступ с двух сторон, все операции O(1)');
end;

procedure ClearDeque();
var
    current, temp: PNode;
    cnt: byte;
begin
    current := head;
    cnt := 0;
    while current <> nil do begin
        temp := current;
        current := current^.next;
        Dispose(temp);
        inc(cnt);
    end;
    head := nil; tail := nil; count := 0;
    writeln(' [+] Очищено ', cnt, ' элементов');
end;

procedure ShowInfo();
begin
    clrscr;
    writeln(' ====== ИНФОРМАЦИЯ О ДЕКЕ ======');
    if IsEmpty() then writeln(' Дек пуст')
    else begin
        writeln(' Элементов: ', count);
        writeln(' Первый (head): ', head^.data);
        writeln(' Последний (tail): ', tail^.data);
    end;
    writeln;
    writeln(' Дек - двусторонняя очередь');
    writeln(' Все операции с концами: O(1)');
    writeln(' Поиск и доступ к середине: O(n)');
end;

procedure Menyu(var k: byte; kol: byte);
var
    kod: char;
    i: byte;
begin
    clrscr;
    k := 1;
    gotoxy(1, 1);
    repeat
        for i := 1 to kol do begin
            if i = k then begin
                textbackground(2); textcolor(1);
            end else begin
                textbackground(7); textcolor(0);
            end;
            gotoxy(1, i);
            write(vybor[i]);
        end;
        textbackground(15); textcolor(0);
        gotoxy(1, kol + 1);
        write('Space - выбор, Esc - выход в меню');
        repeat
            kod := readkey;
        until kod in [#32, #27, #38, #40];
        case kod of
            #38: begin k := k - 1; if k = 0 then k := kol; end;
            #40: begin k := k + 1; if k > kol then k := 1; end;
            #27: kod := #32;
        end;
    until kod = #32;
end;

procedure InputValue(var val: integer);
begin
    write(' Введите число: ');
    readln(val);
end;

begin
    head := nil; tail := nil; count := 0;
    repeat
        Menyu(k, 8);
        clrscr;
        case k of
            1: begin InputValue(value); PushFront(value); end;
            2: begin InputValue(value); PushBack(value); end;
            3: if PopFront(value) then writeln(' Удалён: ', value)
               else writeln(' Дек пуст!');
            4: if PopBack(value) then writeln(' Удалён: ', value)
               else writeln(' Дек пуст!');
            5: ShowInfo();
            6: DisplayDeque();
            7: ClearDeque();
            8: begin
                   ClearDeque();
                   writeln(' До свидания!');
               end;
        end;
        if k <> 8 then begin
            writeln;
            writeln(' Нажмите Enter...');
            readln;
        end;
    until k = 8;
end.