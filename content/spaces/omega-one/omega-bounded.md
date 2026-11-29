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
is compact. It is the intersection of $[0, \beta]$ with the closed ray
$\{s : s \ge \alpha\}$, whose complement $\{s : s < \alpha\}$ is open. So it is a
closed subset of the set $[0, \beta]$, which is
[compact](results/closed-initial-segments-compact.md), and hence is compact.
$\blacksquare$

Consequently the space is countably compact, since
[ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md).
