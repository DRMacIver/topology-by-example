---
value: true
status: lean
lean: TopologyByExample.OmegaOne.omegaBounded
---
## Proof

We apply the theorem that
[a linear order whose countable sets are bounded above is ω-bounded if its closed intervals are compact](../../theorems/bounded-countable-sets-omega-bounded.md).
Its hypotheses hold for $\omega_1$ as follows. The order has the least element
$0$, and [every countable subset of $\omega_1$ is bounded above](results/countable-sets-bounded.md). Each ray
$\{s : s \le \beta\}$ is closed, its complement being the open ray
$\{s : s > \beta\}$. It remains to show that each closed interval $[\alpha, \beta]$
is compact.

The order of $\omega_1$ is a well order, so every nonempty subset $A$ has a least
element, which is its greatest lower bound. If $A$ has an upper bound, the set of
its upper bounds is nonempty and its least element is the least upper bound of
$A$. So every closed interval $[\alpha, \beta]$ is compact, by the theorem that
[closed intervals of a conditionally complete linear order are compact](../../theorems/conditionally-complete-order-compact-intervals.md).
$\blacksquare$

Consequently the space is countably compact, since
[ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md).
