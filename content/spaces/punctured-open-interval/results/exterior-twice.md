---
name: Applying exterior twice
status: lean
lean: TopologyByExample.BookIntervals.exterior_exterior_punctured
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 5, p. 61'}
---
## Statement

The *exterior* of a subset of $\mathbb{R}$ is the interior of its complement.
For $A = (0, 1/2) \cup (1/2, 1)$, applying the exterior operation twice gives
$(0, 1)$.

## Proof

For any subset $S \subseteq \mathbb{R}$, the exterior of $S$ is
$\operatorname{int}(\mathbb{R} \setminus S) = \mathbb{R} \setminus \overline{S}$.
Applying the exterior operation a second time therefore yields
$\operatorname{int}(\mathbb{R} \setminus (\mathbb{R} \setminus \overline{S})) = \operatorname{int}(\overline{S})$.
For $A = (0, 1/2) \cup (1/2, 1)$, we have $\overline{A} = [0, 1]$, whose
interior in $\mathbb{R}$ is $(0, 1)$. $\blacksquare$
