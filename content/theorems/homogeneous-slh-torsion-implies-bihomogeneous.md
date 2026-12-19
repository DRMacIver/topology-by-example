---
name: Periodic orbits and swaps in strongly locally homogeneous spaces
kind: implication
hypotheses: [t1, strongly-locally-homogeneous, homogeneous, torsion-homeomorphism-group]
conclusion: bihomogeneous
status: lean
lean: TopologyByExample.HomeoGroups.bihomogeneous_of_homogeneous_slh_torsion
---
## Statement

A [homogeneous](../properties/homogeneous.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$T_1$](../properties/t1.md) space whose
[homeomorphism group is torsion](../properties/torsion-homeomorphism-group.md)
is [bihomogeneous](../properties/bihomogeneous.md).

## Proof

Take distinct points $p,q$ and choose a homeomorphism $f$ carrying $p$
to $q$. Some positive iterate of $f$ takes $p$ back to itself.

*If a clopen set $U$ contains $p$ and misses $q$.* Put
$V=U\cap f^{-1}(X\setminus U)$. The disjoint clopen sets $V,f[V]$
contain $p,q$ respectively. Use $f$ on $V$, its inverse on $f[V]$
and the identity elsewhere to interchange the points.

*If no such clopen set exists.* Every clopen set containing $p$ contains all
$f^n(p)$ for $n\ge 0$, by applying the hypothesis to successive inverse
images. Write $A$ for the orbit of $q$ under the homeomorphisms fixing $p$
and $B=X\setminus(A\cup\{p\})$. Both are open. Indeed, every point of the
open puncture $X\setminus\{p\}$ has a basic neighbourhood inside it on
which the homeomorphisms fixing the exterior act transitively, and they
all fix $p$.

Suppose $f^{-1}(p)\in B$. Then $D=A\cap f^{-1}(B)$ is clopen, since
its complement is $B\cup f^{-1}(A)$. This equality also holds at $p$
and $f^{-1}(p)$ because $f(p)\in A$ and $f^{-1}(p)\in B$. Since
$p\notin D$, the entire forward orbit avoids $D$. Once in $A$ it
can therefore never enter $B$, nor can it return to $p$ since the
predecessor of $p$ lies in $B$. This contradicts periodicity.

Thus $f^{-1}(p)\in A$. Choose a homeomorphism $g$ fixing $p$ and
taking $q$ to $f^{-1}(p)$. Then $f\circ g$ interchanges $p,q$.
$\blacksquare$
