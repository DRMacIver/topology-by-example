---
name: Closed initial segments are open
status: lean
lean: TopologyByExample.OmegaOne.isOpen_Iic
order: 6
---
## Statement

For every $\alpha \in \omega_1$, the set $[0, \alpha] = \{s : s \le \alpha\}$ is
open.

## Proof

The ordinal $\alpha + 1$ is countable, so it lies in $\omega_1$, and it is the
least ordinal greater than $\alpha$. So $[0, \alpha]$ is the open ray
$\{s : s < \alpha + 1\}$. $\blacksquare$
