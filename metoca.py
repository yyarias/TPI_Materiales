import numpy as np
from mpi4py import MPI
import gmsh
import ufl
import basix.ufl
from dolfinx import fem, mesh as dmesh
from dolfinx.io import XDMFFile
from dolfinx.fem.petsc import assemble_matrix, assemble_vector
from petsc4py import PETSc
import csv
import sys
