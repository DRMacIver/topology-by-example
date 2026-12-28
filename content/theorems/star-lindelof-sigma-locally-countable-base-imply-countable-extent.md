---
name: Star-Lindelöf spaces with a σ-locally countable base have countable extent
kind: implication
hypotheses: [star-lindelof, sigma-locally-countable-base]
conclusion: countable-extent
status: lean
lean: TopologyByExample.StarCover.StarLindelof.countableExtent
---
## Statement

Every [star-Lindelöf](../properties/star-lindelof.md) space with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
has [countable extent](../properties/countable-extent.md).

## Proof

Let $D$ be closed and discrete. Write the base as a countable union of
locally countable families and discard every basic open set meeting $D$
in uncountably many points. The remaining sets still cover $D$ since
each point of $D$ has a basic neighbourhood isolating it in $D$.

The part of $D$ covered by any one remaining family is closed in the
space, as is every subset of $D$. It therefore has a
[countable subcover](star-lindelof-locally-countable-cover.md) from that
family. Each member covers only countably many points of $D$, so this
part is countable. Taking the union over the families gives countability
of $D$. $\blacksquare$
