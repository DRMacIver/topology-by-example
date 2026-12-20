---
value: true
status: lean
lean: instance
---
Let $C$ be a path component of an open set $U$. On each line
$L_i\cup\{o_{ij}\}$ the trace of $C$ is open, since it is a union
of path components of the open trace of $U$.

Suppose $p\in C$. The map from the ordinary real line to
$L_i\cup\{p\}$ sending zero to $p$ and keeping all other coordinates
is continuous. Indeed, each open neighbourhood of $p$ contains some
$o_{ij}$, hence also a punctured interval about zero in $L_i$.

For each $o_{ij}\in U$, take an interval about zero so small that
its images with zero sent to $p$ and to $o_{ij}$ both lie in $U$.
The images are path connected and meet at every nonzero coordinate
of the interval. Hence $o_{ij}\in C$. Thus $C$ contains all the origins
in $U$ and satisfies the same bound at $p$. So $C$ is open, proving
[local path connectedness](../../properties/locally-path-connected.md).
$\blacksquare$
