---
name: 'Star-Lindelöfness of private extensions'
kind: transfer
operator: private-extension
rule: iff-all
property: star-lindelof
status: lean
lean: TopologyByExample.StarCover.FamilyStar.private_iff
---
## Statement

The [private extension](../operators/private-extension.md) $P(X)$ of $X$
is [star-Lindelöf](../properties/star-lindelof.md) if and only if $X$ is.

## Proof

*From $X$ to $P(X)$.* Restrict an open cover to the original copy of
$X$ and choose a countable family of traces whose union has full star in
the restricted cover. For each chosen trace select a cover member
inducing that trace.
Each original point $x$ lies in a cover member meeting the union of the selected members.
This member also contains both leaves of $x$.

*From $P(X)$ to $X$.* The projection sending each leaf to its owner is a
[continuous surjection](family-star-continuous-images.md). $\blacksquare$
