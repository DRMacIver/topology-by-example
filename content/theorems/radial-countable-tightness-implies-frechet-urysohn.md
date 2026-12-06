---
name: Countably tight radial spaces are Fréchet–Urysohn
kind: implication
hypotheses:
- radial
- countable-tightness
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn
---
## Statement

Every [radial](../properties/radial.md) space with [countable tightness](../properties/countable-tightness.md) is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

If $x \in \overline{A}$, countable tightness gives a countable $C \subseteq A$ with $x \in \overline{C}$, and radiality gives a well-ordered subset $S \subseteq C$ converging to $x$. Since $S$ is countable and linearly ordered, it admits a monotone cofinal sequence $\mathbb{N} \to S$, which converges to $x$. $\blacksquare$
