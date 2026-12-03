---
name: Countable open neighbourhoods
status: lean
lean: TopologyByExample.TodorcevicStrongSSpace.exists_countable_open_nhds
order: 4
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

Every point of Todorčević's strong S-space $X$ has a countable open neighbourhood.

## Proof

For each $\beta < \omega_1$, the basic set $B(\beta, 0) = C_\beta$ is an [open neighbourhood of $\beta$](compact-clopen-basis.md) contained in the countable ordinal interval $[0, \beta]$, so it is countable. $\blacksquare$
