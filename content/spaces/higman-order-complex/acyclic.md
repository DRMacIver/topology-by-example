---
value: true
status: lean
lean: TopologyByExample.HigmanRealization.acyclic
---
Use the simplicial chain complex over $\mathbb Z$, with each chain oriented by its
increasing enumeration. There are 84, 515, 781, 437 and 88 simplices in successive dimensions starting at zero.
The matrix in degree $n$ has a column for each chain of length $n+1$, with
coefficient $(-1)^i$ on the face omitting its entry in position $i$, numbered
from zero. Integer elimination gives ranks 83, 432, 349 and 88
in successive positive degrees, with every nonzero Smith entry equal to one.
Thus each image is saturated and its rank equals the rank of the kernel
in the preceding positive degree. The complex is [path connected](path-connected.md). $\blacksquare$
