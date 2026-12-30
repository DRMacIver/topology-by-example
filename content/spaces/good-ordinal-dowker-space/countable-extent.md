---
value: true
status: lean
lean: TopologyByExample.ChartShrinking.ordinal_extent
lean_proof: by exact TopologyByExample.ChartShrinking.ordinal_extent required_pos_club_2d_guessing_2d_star
references:
- {source: good-1996-dowker-manifolds, locator: "Example 2.1 and Fact 2.2, pp. 3–4"}
---
## Proof

Consider the sets $B_n=\bigcup_{k<n}L_k$ of points in the first $n$
[levels](index.md). Every uncountable closed set meets arbitrarily high
levels, by the [club-guessing argument for normality](normal.md). Thus
every subset of $B_n$ which is closed in the whole space is countable.
The [countable cover criterion](../../theorems/countable-extent-from-closed-subsets-of-levels.md)
applies. $\blacksquare$
