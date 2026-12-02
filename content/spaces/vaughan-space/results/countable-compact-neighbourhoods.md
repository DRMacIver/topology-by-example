---
name: Countable compact open neighbourhoods
status: lean
lean: TopologyByExample.VaughanSpace.exists_countable_compact_open_nhds
references:
  - {source: vaughan-1979, locator: 'p. 341, verification of the local properties'}
---
## Statement

Every point has a countable compact open neighbourhood.

## Proof

Let $x$ have rank $\alpha$. The set $P_\alpha$ of points of rank at most
$\alpha$ contains $x$ and is [compact and open](initial-parts-compact.md).
There are only countably many ordinals at most $\alpha$. At each such
ordinal the column has countably many points, and there are at most two
additional points. Thus $P_\alpha$ is countable. $\blacksquare$
