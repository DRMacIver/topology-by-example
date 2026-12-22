---
value: true
status: lean
lean: TopologyByExample.ParallelSquares.compactOpen
lean_proof: >-
  TopologyByExample.ParallelSquares.compactOpen
    TopologyByExample.ParallelSquares.twoWay 3 false
---
Permute the copies in the same way at every label and direction.
Also allow a simultaneous interchange of the two directions and vertices.
This finite family of [homeomorphisms](finite-homeomorphism-group.md)
enumerates the entire orbit of each point. Thus the union $L$ of all
images of a compact set $A$ is itself compact.

*Composition.* Suppose $g(f(A))\subseteq U$ with $U$ open. Choose
disjoint open neighbourhoods $V,W$ of the disjoint compact sets
$f(A)$ and $L\setminus g^{-1}(U)$, respectively. The conditions
$f'(A)\subseteq V$ and $g'(L\setminus W)\subseteq U$ define
compact-open neighbourhoods of $f,g$ and ensure $g'(f'(A))\subseteq U$.

*Inversion.* The condition $f^{-1}(A)\subseteq U$ is equivalent to
$f(L\setminus U)\subseteq X\setminus A$, where $X$ is the whole network,
since $L$ contains every possible preimage of $A$. The latter condition
is open in the compact-open topology. $\blacksquare$
