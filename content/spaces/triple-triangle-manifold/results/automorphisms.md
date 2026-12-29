---
name: Inner automorphisms of the fundamental group
order: 8
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.automorphism_inner
---
## Statement

Every automorphism of $T$ is inner.

## Proof

Use the [coordinate description](components.md). Each component
map is onto since both the original automorphism and each
coordinate projection are onto. Testing
$(a,1,1)$ shows that $p$ preserves $\ker\lambda$. Testing
$(1,1,c)$ shows that $r$ preserves $\ker\mu$. For any $b\in\ker\mu$
choose $a$ with $\lambda(a)=\sigma(b)$. Testing $(a,b,1)$ then
shows that $q$ also preserves $\ker\mu$.

By [alignment](../../../theorems/triangle-group-alignment.md)
we can conjugate each of the three outputs separately to reduce to
independent choices of inversion on the first two rotations. The
kernel conditions persist under these conjugations. The
[first label test](../../../theorems/triangle-fibre-product-endomorphisms.md)
excludes any change in the first factor. For $q$ and $r$,
a single inversion would change $(AC)^{13}=1$ to a permutation
moving $0$. Inverting both would change
$(A^{-1}C^{-2}AC)^{10}=1$ to a permutation moving $3$.
These calculations use the [permutations defining $\mu$](../index.md).
Thus all three component maps are inner.

Write $u,v,w$ for their conjugating elements. The two equalities
of labels in $T$ force conjugation by $\lambda(u)$ and by
$\sigma(v)$ to agree on all of $A_{17}$, and likewise for
$\mu(v)$ and $\mu(w)$. Since $A_{17}$ is centreless, both pairs
are equal. Thus $(u,v,w)$ itself belongs to $T$. $\blacksquare$
