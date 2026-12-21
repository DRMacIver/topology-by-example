---
name: Local relative compactness in pseudonormal weakly locally compact spaces with the fixed-point property
kind: implication
hypotheses: [pseudonormal, fixed-point-property, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalSeparationFixed.locallyRelativelyCompact
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md),
[weakly locally compact](../properties/weakly-locally-compact.md) space with
the [fixed-point property](../properties/fixed-point-property.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Fix $x \in X$. By the fixed-point property, $x$ specialises to a closed point
$y \in \overline{\{x\}}$. Choose a compact neighbourhood $K$ of $y$. Then
$\{y\}$ and $X \setminus \operatorname{int}(K)$ are disjoint closed sets with
$\{y\}$ countable. By pseudonormality there exist disjoint open sets $U$ and
$V$ containing $\{y\}$ and $X \setminus \operatorname{int}(K)$ respectively.

Since $x$ specialises to $y \in U$, we have $x \in U$. Moreover,
$\overline{U} \subseteq X \setminus V \subseteq \operatorname{int}(K) \subseteq K$,
so $\overline{U}$ is a closed subset of the compact set $K$ and is therefore
compact. $\blacksquare$
