---
name: Closed initial segments are compact
status: lean
lean: TopologyByExample.OmegaOne.isCompact_Iic
order: 5
---
## Statement

For every $\alpha \in \omega_1$, the set $[0, \alpha] = \{s : s \le \alpha\}$ is
compact.

## Proof

The order of $\omega_1$ is a well order, so every nonempty subset $A$ has a least
element, which is its greatest lower bound. If $A$ has an upper bound, the set of
its upper bounds is nonempty, and its least element is the least upper bound of
$A$. So $[0, \alpha]$, the closed interval from the least element $0$ to
$\alpha$, is compact, by the theorem that
[closed intervals of a conditionally complete linear order are compact](../../../theorems/conditionally-complete-order-compact-intervals.md).
$\blacksquare$
