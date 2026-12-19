---
name: Open partitions under countable extent and countable dispersion
kind: general
concerns: {properties: [countable-extent, has-countable-dispersion-set, open-components, open-path-components]}
status: lean
lean: TopologyByExample.DispersionComponents.dispersion_partition
---
## Statement

Let $X$ have [countable extent](../properties/countable-extent.md) and
a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Every locally constant function on $X$ has countable range. Equivalently,
every partition of $X$ into nonempty open sets is countable. In particular,
this holds for the partition into [components](../properties/open-components.md)
or [path components](../properties/open-path-components.md) whenever
the corresponding parts are open.

## Proof

Consider a partition into nonempty open sets, such as the nonempty
fibres of a locally constant function. Only countably many parts meet
a given countable dispersion set $D$. Every point $x$ of any remaining
part is closed in $X$. Indeed, the part is closed since its complement
is a union of other parts. Thus $\overline{\{x\}}$ is a connected subset
of $X\setminus D$ and must equal $\{x\}$.

Choose one representative in each part missing $D$. As in the
[T₁ case](countable-extent-t1-open-partitions.md), these representatives
have no accumulation point. Each point has its part as a neighbourhood,
and one can remove the closed representative if present and different
from the point. Hence the representatives form a countable set. $\blacksquare$
