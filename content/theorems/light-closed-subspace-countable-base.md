---
name: 'A light map on a closed subset gives it a countable base'
kind: general
status: lean
references:
  - source: banakh-et-al-suslinian-number
    locator: Theorem 1
    note: A related weight bound for light maps in terms of the Suslinian number
lean: TopologyByExample.Crossing.secondCountable_of_light
concerns:
  properties: [compact, locally-connected, perfectly-normal, t2, second-countable, totally-disconnected]
---
## Statement

Suppose $X$ is [compact](../properties/compact.md),
[locally connected](../properties/locally-connected.md) and
[perfectly normal](../properties/perfectly-normal.md).
If a closed $F\subseteq X$ admits a continuous map $g$ to a
[second countable](../properties/second-countable.md) [Hausdorff](../properties/t2.md)
space with all fibres [totally disconnected](../properties/totally-disconnected.md),
then $F$ is second countable.

## Proof

Take $X\setminus F$ and open sets of $X$ inducing the inverse
images of a countable base under $g$. Use the
[monotone projection](perfect-compact-monotone-projection.md)
saturating all of them. A projection fibre meeting $F$ lies in $F$.
The values of $g$ on it agree because they belong to exactly the same
basic sets. This fibre is connected, hence a singleton by total
disconnectedness. The projection embeds $F$ by compactness, so $F$
inherits a countable base. $\blacksquare$
