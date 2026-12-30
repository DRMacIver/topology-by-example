---
name: 'Hausdorff-valued maps on sets with dense hyperconnected vertical sections factor through the projection'
kind: general
concerns:
  properties: [hyperconnected, t2]
  operators: [product]
status: lean
lean: TopologyByExample.CofiniteTorus.vertical_sections

---
## Statement

Let $Z$ be nonempty and
[hyperconnected](../properties/hyperconnected.md). Let
$S\subseteq X\times Z$ have dense vertical sections, meaning that
$\{t:(x,t)\in S\}$ is dense in $Z$ for every $x\in X$. Then $S$
is dense in the [product](../operators/product.md), and the
projection $S\to X$ is an open surjection. Every continuous map
from $S$ to a [Hausdorff](../properties/t2.md) space factors
uniquely through this projection by a continuous map.

## Proof

Intersecting any open rectangle with $S$ preserves its projection
onto $X$. Thus $S$ is dense and the restricted projection is open.
Each vertical section of $S$ is hyperconnected by density, so
every continuous Hausdorff-valued map is constant there. It
therefore factors uniquely through the projection. The factor
is continuous because the projection is open and surjective. $\blacksquare$
