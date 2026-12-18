---
value: true
status: lean
lean: TopologyByExample.StrongUltrafilter.gdeltaDiagonal
---
Write $X$ for the space and $D=\mathbb{N}$ for its isolated points.
The open set
$$
W=\bigcup_{x\in X}(D\cup\{x\})^2
$$
contains the diagonal and excludes every pair of distinct free
ultrafilters. For each $n\in D$ the singleton $\{n\}$ is clopen, so
$$
V_n=\{n\}^2\cup (X\setminus\{n\})^2
$$
is open and excludes pairs having exactly one coordinate equal to $n$.
Hence the diagonal is $W\cap\bigcap_{n\in D} V_n$. $\blacksquare$
