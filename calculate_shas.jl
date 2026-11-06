#!/usr/bin/julia
using Tar, Inflate, SHA
filename = ARGS[1]
println("sha256 ($filename): ", bytes2hex(open(sha256, filename)))
println("git-tree-sha1 ($filename): ", Tar.tree_hash(IOBuffer(inflate_gzip(filename))))
