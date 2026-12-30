---
name: Topologies prescribed by ultrafilters with countable members are locally countable
kind: general
concerns: {properties: [locally-countable]}
status: lean
lean: TopologyByExample.SpreadClosure.Ultra.locallyCountable
---
## Statement

Assign an [ultrafilter](../glossary/filter-and-ultrafilter.md)
$\mathcal U_x$ on $X$ to each point $x$ of $X$, declaring
$V$ open if $V\in\mathcal U_x$ for every $x\in V$. If every
$\mathcal U_x$ has a countable member, the resulting space is
[locally countable](../properties/locally-countable.md).

## Proof

Choose a countable $S_x\in\mathcal U_x$ for each $x$. Starting with
$\{x\}$, at each step adjoin $S_y$ for all points $y$ chosen so
far. The union after countably many steps is countable and open by
the defining rule. $\blacksquare$
