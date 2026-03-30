# D4M: Dynamic Distributed Dimensional Data Model
# Architect: Dr. Jeremy Kepner (kepner@ll.mit.edu)
# Software Engineer: Alexander Chen (alexc89@mit.edu)

module D4M
    using LinearAlgebra, SparseArrays, DelimitedFiles, Logging

    import SparseArrays: nnz, diag
    import Base: &, ==, >, <, -, *, +, /
    import Base: isless, getindex, isempty, print, size, sum, transpose,
            Array, Matrix, adjoint, broadcast

    import JLD2: writeas, readas

    # Core Assoc exports (pure Julia — unchanged)
    export  Assoc,
            StartsWith,
            CatKeyMul, CatValMul,
            CatStr, SplitStr, NumStr,
            col2type, val2col,
            ReadCSV, WriteCSV,
            print, printFull, printTriple,
            norow, nocol,
            logical, str2num, convertvals,
            sqIn, sqOut,
            putAdj, putRow, putCol, putVal,
            getadj, getrow, getcol, getval, find,
            OutDegree, InDegree, diag,
            bounded, strictbounded, adjbfs

    include("Assoc.jl")
    include("parsinghelpers.jl")
    include("stringarrayhelpers.jl")


end
