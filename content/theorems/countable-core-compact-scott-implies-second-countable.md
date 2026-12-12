---
name: Countable core-compact Scott spaces are second countable
kind: implication
hypotheses: [countable, core-compact, scott]
conclusion: second-countable
status: lean
lean: TopologyByExample.CountableScott.secondCountableTopology
---
## Statement

Every [countable](../properties/countable.md)
[core-compact](../properties/core-compact.md) space with the
[Scott topology](../properties/scott.md) is
[second countable](../properties/second-countable.md).

## Proof

For each finite subset $F$ take the interior of its upward closure
$\uparrow F$ in the specialisation preorder. These open sets form a
countable family since the space has only countably many finite subsets.
If $x\in U$ with $U$ open, choose an open set $V$ containing $x$ with
$V\ll U$. By [finite approximation](countable-scott-finite-approximation.md)
there is a finite $F\subseteq U$ with $V\subseteq\uparrow F$. Then
$x\in\operatorname{int}(\uparrow F)\subseteq U$, since $U$ is upward
closed. Thus the family is a base. $\blacksquare$
