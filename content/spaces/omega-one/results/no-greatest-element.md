---
name: There is no greatest element
status: lean
lean: TopologyByExample.OmegaOne.instNoMaxOrder
order: 4
---
## Statement

For every $\alpha \in \omega_1$ there is $\beta \in \omega_1$ with
$\alpha < \beta$.

## Proof

Otherwise $\omega_1 = [0, \alpha]$ for some $\alpha$, and this set is
[countable](initial-segments-countable.md), while $\omega_1$ is
[uncountable](uncountable.md). $\blacksquare$

Explicitly, $\beta = \alpha + 1$ will do: it is countable, being
$\alpha \cup \{\alpha\}$.
