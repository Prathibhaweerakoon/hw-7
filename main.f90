
program main
    use types, only: ikind, rkind
    use records, only: somestr
    use tools, only: carea, sarea, printrecords, totalval, maxid
    use mathfun, only: add, swap
    implicit none

    integer(kind=ikind) :: x, y
    integer(kind=ikind) :: total
    integer(kind=ikind) :: i
    real(kind=rkind) :: circle, square

    type(somestr), dimension(:), allocatable :: items

 
    x = 3
    y = 4

    total = add(x,y)
    print *, "Addition:", total

    call swap(x,y)
    print *, "After swapping:", x, y

    circle = carea(3.0_rkind)
    print *, "Circle area:", circle

    square = sarea(4.0_rkind)
    print *, "Square area:", square

    ! Lecture 7: derived-type records
    allocate(items(3))

    items(1) = somestr(id=10_ikind, value=4.0_rkind)
    items(2) = somestr(id=20_ikind, value=9.0_rkind)
    items(3) = somestr(id=30_ikind, value=9.0_rkind)

    print *, " "
    print *, "Records:"
    call printrecords(items)

    print *, "Total:", totalval(items)
    print *, "ID with largest value:", maxid(items)

    deallocate(items)

end program main
