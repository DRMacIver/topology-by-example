---
value: true
status: lean
lean: TopologyByExample.AlexandroffPlank.countableExtent
---
The bottom edge $B = [0, \omega_1) \times \{0\}$ avoids the corner $c = (\omega_1, 0)$, so it inherits its subspace topology from the product $P = [0, \omega_1] \times J$ and is homeomorphic to the [first uncountable ordinal](../omega-one/index.md) $[0, \omega_1)$. Since $[0, \omega_1)$ is [ω-bounded](../omega-one/omega-bounded.md) and [ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md), the subspace $B$ is countably compact.

Its complement $X \setminus B$ is the union of the singleton $\{c\}$ and the horizontal strips
$$K_n = [0, \omega_1] \times \{y \in J : |y| \ge 1/(n + 1)\} \qquad (n \in \mathbb{N}).$$
Each strip $K_n$ avoids $c$, so it retains the subspace topology from the product $P$, in which it is compact as a product of two compact spaces. Thus $X \setminus B$ is a countable union of compact sets, hence σ-compact and therefore Lindelöf since [σ-compact spaces are Lindelöf](../../theorems/sigma-compact-implies-lindelof.md). By the [countably compact part criterion](../../theorems/countably-compact-part-lindelof-remainder-implies-countable-extent.md), the space $X$ has countable extent. $\blacksquare$
