---
name: Tails in open sets
status: lean
lean: TopologyByExample.CofiniteRightRayOmegaOnePlusOne.contains_tail
order: 1
---
## Statement

For every nonempty open set $U \subseteq X$, there is a countable ordinal $\beta < \omega_1$ such that $[\beta, \omega_1) \subseteq U$.

## Proof

Since $U$ is nonempty and open, it contains a basic open set $[\alpha, \omega_1] \setminus F$ with $\alpha < \omega_1$ and $F \subseteq X$ finite. Choose a countable ordinal $\beta \ge \alpha$ strictly larger than every countable ordinal in the finite set $F$. Then $[\beta, \omega_1) \subseteq [\alpha, \omega_1] \setminus F \subseteq U$. $\blacksquare$
