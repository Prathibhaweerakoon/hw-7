
module tools
    use types, only: ikind, rkind
    use records, only: somestr
    implicit none
    private
    public :: carea, sarea, printrecords, totalval, maxid

contains

    function carea(r) result(area)
        real(kind=rkind), intent(in) :: r
        real(kind=rkind) :: area

        area = 3.141592653589793_rkind * r * r
    end function carea

    function sarea(a) result(area)
        real(kind=rkind), intent(in) :: a
        real(kind=rkind) :: area

        area = a * a
    end function sarea

    subroutine printrecords(items)
        type(somestr), dimension(:), intent(in) :: items
        integer(kind=ikind) :: i

        do i = 1, ubound(items, 1)
            print *, items(i)%id, items(i)%value
        end do
    end subroutine printrecords

    function totalval(items) result(total)
        type(somestr), dimension(:), intent(in) :: items
        real(kind=rkind) :: total
        integer(kind=ikind) :: i

        total = 0.0_rkind

        do i = 1, ubound(items, 1)
            total = total + items(i)%value
        end do
    end function totalval

    function maxid(items) result(best_id)
        type(somestr), dimension(:), intent(in) :: items
        integer(kind=ikind) :: best_id
        real(kind=rkind) :: best_value
        integer(kind=ikind) :: i

        best_value = items(1)%value
        best_id = items(1)%id

        do i = 2, ubound(items, 1)
            if (items(i)%value > best_value) then
                best_value = items(i)%value
                best_id = items(i)%id
            end if
        end do
    end function maxid

end module tools
