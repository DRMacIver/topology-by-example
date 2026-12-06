---
name: Separable linearly orderable spaces are hereditarily separable
kind: implication
hypotheses:
- linearly-orderable
- separable
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.CompactHausdorff.linearlyOrderable_separable_hereditarilySeparable
---
## Statement

Every [separable](../properties/separable.md) [linearly orderable](../properties/linearly-orderable.md) space is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Fix a countable dense set $D \subseteq X$ and any subspace $S \subseteq X$. Form the countable set $E \subseteq S$ consisting of $S \cap D$, one chosen point from each nonempty $S \cap (d_1, d_2)$ for $d_1, d_2 \in D$, the greatest element of $S \cap (-\infty, d)$ and least element of $S \cap (d, \infty)$ whenever they exist for $d \in D$, and the global endpoints of $S$ if they exist. In any basic open interval $I$ around $s \in S$, if $S \cap I$ is infinite then five ordered points of $S \cap I$ produce points $d_1, d_2 \in D$ bracketing the middle point inside $I$, hitting $E$; if $S \cap I$ is finite then an endpoint of $S \cap I$ either lies in $D$ or appears among the selected one-sided extrema in $E$. Thus $E$ is countable and dense in $S$. $\blacksquare$
