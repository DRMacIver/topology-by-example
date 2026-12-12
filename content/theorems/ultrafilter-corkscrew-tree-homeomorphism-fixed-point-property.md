---
name: Fixed points of homeomorphisms of ultrafilter corkscrew trees
kind: general
status: lean
lean: TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
concerns:
  properties: [totally-disconnected, homeomorphism-fixed-point-property]
---
## Statement

For any [totally disconnected](../properties/totally-disconnected.md) space $S$,
the [ultrafilter corkscrew tree](../spaces/ultrafilter-corkscrew-tree-unit/index.md)
over $S$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Suppose $f$ is a fixed-point-free homeomorphism. As in the
[bridge tree proof](bridge-tree-homeomorphism-fixed-point-property.md),
label each apex $a_n$ by $n$, each point of $S$ by $0$, and each child by
its parent's label. Write $r(x)$ for the label of $x$. The colouring
argument there gives $D\in\mathcal U$ such that for $n\in D$,
$r(f(a_n))\in D$ implies $r(f(a_n))=n$. Thus
$$
C=\{x:r(x)\in D,\ x\ne f(a_{r(x)})\}
$$
contains all $a_n$ for $n\in D$ and none of their images under $f$.

For each $w\in C$, restrict its half-corkscrew map to the complement
of the boundary points $r_n$ with $n\notin D$. At most one ordinary
point maps outside $C$, since the children of $w$ all have label $r(w)$.
If there is such a point, choose a
[clopen neighbourhood avoiding the lower end and the entire upper boundary](../spaces/ultrafilter-corkscrew-tree-unit/biconnected.md).
Replace the map on that neighbourhood by the constant $w$. This gives a
continuous map into $C$ still sending the lower end to $w$ and each
retained $r_n$ to $a_n$.

For any continuous $h:C\to\mathbb R$, compose $h$ with this map.
The [limit argument on the plank levels](../spaces/ultrafilter-corkscrew-tree-unit/strongly-connected.md)
gives $h(w)=\lim_{n\to\mathcal U}h(a_n)$ with $n$ restricted to $D$.
Indeed the values on the retained boundary still determine the same
ultrafilter limit as the eventual value on the opposite edge of level
zero, since $D\in\mathcal U$. All higher levels are present.
Thus $h$ is constant, so $C$ is connected.

Since $D$ is infinite, $f^{-1}(C)$ is a nondegenerate connected set.
It avoids every $a_n$ with $n\in D$, contradicting
[total disconnectedness after deleting these apexes](../spaces/ultrafilter-corkscrew-tree-unit/biconnected.md).
$\blacksquare$
