---
value: false
status: lean
lean: TopologyByExample.SorgenfreyLine.not_countableExtent_prod
---
## Proof

Let $L = \{(x, -x) : x \in \mathbb{R}\}$ be the antidiagonal through the origin.
It is [closed](results/antidiagonals-closed.md) and
[discrete](results/antidiagonals-discrete.md), and it is uncountable, since it
[has cardinality $\mathfrak{c}$](results/antidiagonals-cardinality.md). A closed
discrete set has no accumulation point (see the definition of
[countable extent](../../properties/countable-extent.md)), so the plane does not
have countable extent. $\blacksquare$

Since
[Lindelöf spaces have countable extent](../../theorems/lindelof-implies-countable-extent.md),
the plane is not Lindelöf.
