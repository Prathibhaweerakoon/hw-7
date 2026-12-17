module records
    use types, only: ikind, rkind
    implicit none
    private
    public :: somestr

    type :: somestr
        integer(kind=ikind) :: id = 0_ikind
        real(kind=rkind) :: value = 0.0_rkind
    end type somestr

end module records