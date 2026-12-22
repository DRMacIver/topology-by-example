---
name: A generic point and failure of pseudonormality in dimension one
kind: implication
hypotheses: [artinian, has-generic-point, dim-at-most-one,
  countably-compact, coherent, countable-homeomorphism-group, ~compact, ~pseudonormal]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ArtinianSpace.fixed_of_generic_nonpseudo
---
## Statement

Let $X$ be a noncompact [Artinian](../properties/artinian.md) space
with a [generic point](../properties/has-generic-point.md) and
[dimension at most one](../properties/dim-at-most-one.md).
Suppose $X$ is countably compact and coherent, has countable
homeomorphism group and fails
[pseudonormality](../properties/pseudonormal.md).
Then every homeomorphism of $X$ has a fixed point.

## Proof

Assume $f$ is fixed-point-free. Take a finite cover by pairwise
incomparable, nonempty ultraconnected open sets
[with no triple intersection](artinian-dimension-one-ultraconnected-cover.md).
The generic point belongs to every member, so there are at most two.
Some member $U$ is noncompact.

The first part of the [exchanged pair argument](artinian-exchanged-pair.md)
applies here. It uses countability of the group, coherence and
countable compactness to show that $f$ sends $U$ to a different
cover member, and that noncompact members miss every compact
closed set. In particular $U$ and $f(U)$ are the whole cover.
Each countable closed set is countably compact and Lindelöf,
hence compact. It misses both cover members, so is empty.
This implies pseudonormality, a contradiction. $\blacksquare$
