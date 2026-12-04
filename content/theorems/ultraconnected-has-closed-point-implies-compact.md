---
name: Ultraconnected spaces with a closed point are compact
kind: implication
hypotheses: [ultraconnected, has-closed-point]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasClosedPoint
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space that
[has a closed point](../properties/has-closed-point.md) is
[compact](../properties/compact.md).

## Proof

Let $p \in X$ be a closed point of an ultraconnected space $X$, and let
$\{U_i\}_{i \in I}$ be an open cover of $X$. Choose $i_0 \in I$ with $p \in U_{i_0}$.
We claim that $U_{i_0} = X$. Indeed, if $x \in X \setminus U_{i_0}$, then
$\overline{\{x\}} \subseteq X \setminus U_{i_0}$ because $X \setminus U_{i_0}$ is
closed, while $\overline{\{p\}} = \{p\}$ because $\{p\}$ is closed. Since $X$ is
ultraconnected, $\overline{\{p\}} \cap \overline{\{x\}}$ is nonempty, forcing
$p \in \overline{\{x\}} \subseteq X \setminus U_{i_0}$, a contradiction. Thus
$\{U_{i_0}\}$ is already a finite subcover of $X$. $\blacksquare$
