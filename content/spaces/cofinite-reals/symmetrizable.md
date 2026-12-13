---
value: true
status: lean
lean: TopologyByExample.Develop.cofiniteReal
---
Identify the underlying set of the real line with
$\mathbb N\times[0,1]$. At level $n$, put $y$ in $B_n(x)$ if $y=x$,
if either first coordinate is at least $n$, or if the second coordinates
differ by a positive amount less than $1/(n+1)$. These decreasing
symmetric sets intersect in $\{x\}$, so every cofinite set passes
the ball test.

Conversely, suppose $U$ passes the test and contains some $B_n(x)$.
It contains all points at heights at least $n$. For every
$t\in[0,1]$, a ball about $(n,t)$ is contained in $U$. Thus some
punctured interval about $t$ misses the projection of the complement
onto $[0,1]$. By compactness that projection is finite. Only finitely
many heights occur in the complement, so the complement is finite. $\blacksquare$
