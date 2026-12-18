---
name: Nonempty discrete spaces are not locally half-line
kind: implication
hypotheses: [discrete, ~empty-space-property]
conclusion: ~locally-half-line
status: lean
lean: TopologyByExample.LocalModels.not_charts_ici_of_discrete_nonempty
---
## Statement

No nonempty [discrete](../properties/discrete.md) space is [locally homeomorphic to $[0, \infty)$](../properties/locally-half-line.md).

## Proof

If $x$ is a point of a discrete space $X$ with a chart $e$ into $[0, \infty)$, then $\{x\}$ is open in $X$, so $\{e(x)\}$ must be open in $[0, \infty)$. However, every open neighbourhood of $e(x)$ in $[0, \infty)$ contains points strictly larger than $e(x)$, a contradiction. $\blacksquare$
