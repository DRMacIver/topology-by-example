---
name: Sequential spaces have countable tightness
kind: implication
hypotheses:
- sequential
conclusion: countable-tightness
status: lean
lean: TopologyByExample.CompactHausdorff.sequential_countablyTight
---
## Statement

Every [sequential](../properties/sequential.md) space has [countable tightness](../properties/countable-tightness.md).

## Proof

Given $A \subseteq X$, let $B = \bigcup \{\overline{C} : C \subseteq A \text{ countable}\}$. Clearly $A \subseteq B$. If a sequence $(x_n)$ in $B$ converges to $x$, choosing countable $C_n \subseteq A$ with $x_n \in \overline{C_n}$ gives $x \in \overline{\bigcup_n C_n} \subseteq B$. Thus $B$ is sequentially closed, hence closed, so $\overline{A} \subseteq B$. $\blacksquare$
