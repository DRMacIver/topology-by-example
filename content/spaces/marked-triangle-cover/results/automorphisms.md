---
name: Normalising the action on the two label kernels
order: 6
status: lean
lean: TopologyByExample.TriangleGroups.Marked.normalize
---
## Statement

Put $K=\ker(\lambda|_H)$ and $J=\ker\lambda'$.
For any automorphism $\varphi$ of $\Pi$ there exist $z\in\Pi$
and an automorphism $\alpha$ of $H$ with $\lambda\alpha=\lambda$
on $H$ such that
$$
z\varphi(k,j)z^{-1}=(\alpha(k),j)\qquad (k\in K,\ j\in J).
$$

## Proof

The projections onto $H$ and $D'$ are
[surjective](labels.md). The two kernels commute and are normal.
Their images under each component of $\varphi$ are therefore
commuting normal subgroups of the corresponding factor.

In $D'$ one image must be trivial by the
[commuting subgroup theorem](../../../theorems/triangle-group-commuting.md).
For $H$ use the same argument up to the invariant line. If both
images were nontrivial, $H$ would preserve a line in the real
three-dimensional representation. Its commutator subgroup would
fix the line pointwise, so would be abelian by the pointwise
stabiliser argument there. Yet $[H,H]$ maps onto the perfect
nonabelian group $A_{17}$, a contradiction.

Thus each component factors through one of the projections.
The first cannot factor through $D'$ since it maps onto $H$,
which [admits a nonzero abelian character](first-homology.md),
while $D'$ is perfect. Both components cannot factor through $H$,
since then $\varphi$ would kill $\{1\}\times J$. Here $J$ is
nontrivial since $D'$ is infinite and $G$ is finite.
Consequently $\varphi(x,y)=(p(x),q(y))$, and applying the
same argument to the inverse gives automorphisms $p,q$.

Now $q$ preserves $J$, by considering pairs $(1,j)$.
The [alignment and permutation tests for the second group](../../../theorems/triangle-fibre-product-endomorphisms.md)
make $q$ inner. Choose $z\in\Pi$ with second coordinate the
inverse of its conjugator. Conjugating the output by $z$ leaves
the second coordinate unchanged from the input. The resulting
first automorphism $\alpha$ must preserve $\lambda$, since the
two labels agree and the first projection is onto. $\blacksquare$
