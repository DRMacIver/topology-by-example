---
name: Fixed cut points in nowhere locally compact collectionwise Hausdorff spaces with finitely many orbits
kind: implication
hypotheses: [locally-connected, path-connected, t0, collectionwise-hausdorff, finitely-many-orbits, abelian-homeomorphism-group, has-cut-point, nowhere-locally-compact]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.OrbitIntervals.fixedPoint_of_collectionwiseHausdorff
---
## Statement

Suppose $X$ is [T₀](../properties/t0.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[locally connected](../properties/locally-connected.md),
[path connected](../properties/path-connected.md) and
[nowhere locally compact](../properties/nowhere-locally-compact.md).
If $X$ has [a cut point](../properties/has-cut-point.md) and its
[homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
with [finitely many orbits](../properties/finitely-many-orbits.md), then
$X$ has the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

To separate a closed point from a closed discrete set missing it,
adjoin the point to the set. The enlarged set is still closed discrete.
Expand it by pairwise disjoint open sets and take the union of those
belonging to the original set.

Suppose some homeomorphism moves a cut point $p$. Take $b,D$ from the
[interval lemma](dense-translates-of-a-moving-cut-point.md) and a path
from $p$ to $b$. Restrict the path to the preimage of $\overline D$.
This closed subspace of the unit interval is compact and sequential.
The restricted image is dense in $D$ in the sense that its closure
contains $D$, since the original path passes through the dense set
of translates in the lemma.

Every point in that closure lies in $\overline D$, so has finite
closure. A minimal nonempty closed subset of a finite point closure
is a singleton by T₀. The
[compact closure theorem](compact-closures-of-sequential-images.md)
therefore makes the closure of the restricted image compact. It
contains the nonempty open set $D$, a contradiction. $\blacksquare$
