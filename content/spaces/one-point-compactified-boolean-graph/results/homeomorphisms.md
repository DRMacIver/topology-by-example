---
name: Every homeomorphism fixes the point at infinity
order: 1
status: lean
lean: TopologyByExample.SharpGraphs.OnePointGraph.homeomorphisms
---
## Statement

The space $A$ is not locally compact. Every homeomorphism $f$ of $A^*$ satisfies $f(\infty)=\infty$ and restricts to a homeomorphism of $A$. Conversely, every homeomorphism $g$ of $A$ extends to a homeomorphism $g^*$ of $A^*$ with
$g^*(\infty)=\infty$.

## Proof

*The space $A$ is not locally compact.* Composition of homeomorphisms of a locally compact Hausdorff space is continuous in the compact-open topology, as shown in the
[proof](../../../theorems/compact-open-sets-not-shrunk.md) of a theorem on such spaces. But composition is
[not continuous](../../../families/quadratic-transversal-graphs/values/not-compact-open-homeo-group.md) on the homeomorphism group of $A$.

*Every homeomorphism fixes $\infty$.* Suppose that $f(\infty)=x\in A$. Then $f^{-1}(\infty)$ is a point $y\in A$. Choose a point $z\in A$ different from $y$. The point $w=f(z)$ belongs to $A$ and is different from $x$. Let $G$ and $H$ be
disjoint open subsets of $A$ with $w\in G$ and $x\in H$. The set $f^{-1}(H)$ is an open neighbourhood of $\infty$, so the set $C=A\setminus f^{-1}(H)$ is compact. It contains the set $A\cap f^{-1}(G)$, which is an open neighbourhood of $z$ in $A$. So $z$ has a
compact neighbourhood in $A$. Since $A$ is [homogeneous](../../../families/quadratic-transversal-graphs/values/uniquely-homogeneous.md), every point has one. This contradicts the first part.

*Restriction and extension.* Since $A$ is an open subspace, a homeomorphism that fixes $\infty$ restricts to a homeomorphism of $A$. A homeomorphism of $A$ maps closed compact sets to closed compact sets. So its extension that fixes
$\infty$ is a homeomorphism of $A^*$. $\blacksquare$
