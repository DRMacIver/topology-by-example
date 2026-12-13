---
name: A closed extension reflects countable tightness
kind: transfer
operator: closed-extension
clauses:
  - [~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.ClosedExtension.countablyTightSpace_of_closedExtension
lean_proof: "fun _ ↦ TopologyByExample.ClosedExtension.countablyTightSpace_of_closedExtension (X := X)"
---
## Statement

If $X^+$ has [countable tightness](../properties/countable-tightness.md), then so does $X$.

## Proof

Let $A \subseteq X$ and $x \in \overline{A}$ in $X$. Because the inclusion $X \hookrightarrow X^+$ is continuous, $x \in \overline{A}$ in $X^+$. By countable tightness of $X^+$, there is a countable subset $C \subseteq A$ with $x \in \overline{C}$ in $X^+$. Since $X \hookrightarrow X^+$ is an embedding, $x \in \overline{C}$ in $X$. $\blacksquare$
