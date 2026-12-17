
FC = gfortran
FFLAGS = -fimplicit-none -g -fbounds-check

all_objs = types.o records.o mathfun.o tools.o

all: demo

demo: $(all_objs) main.o
	$(FC) $(FFLAGS) -o demo $(all_objs) main.o

types.o: types.f90
	$(FC) $(FFLAGS) -c types.f90

records.o: types.o records.f90
	$(FC) $(FFLAGS) -c records.f90

mathfun.o: types.o mathfun.f90
	$(FC) $(FFLAGS) -c mathfun.f90

tools.o: types.o records.o tools.f90
	$(FC) $(FFLAGS) -c tools.f90

main.o: $(all_objs) main.f90
	$(FC) $(FFLAGS) -c main.f90

.PHONY: all clean

clean:
	rm -f *.o *.mod demo
