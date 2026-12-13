---
name: If a one-point compactification is semiregular, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.semiregular, arg1.semiregular]
status: lean
lean: TopologyByExample.CoreOnePointTransfers.semiregularSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.CoreOnePointTransfers.semiregularSpace_of_onePoint"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $X^*$ is
[semiregular](../properties/semiregular.md), then so is $X$.

## Proof

Let $x \in X$ and let $U$ be an open neighbourhood of $x$ in $X$. Since $X$ is open in $X^*$, the
set $U$ is open in $X^*$, so by semiregularity of $X^*$ there is a regular open set $V$ of $X^*$
with $x \in V \subseteq U$. Then $V$ is open in $X$, so $V \subseteq \operatorname{int}_X(\overline{V}^X)$.
Conversely, $\operatorname{int}_X(\overline{V}^X)$ is open in $X^*$ (as $X$ is open in $X^*$) and
contained in $\overline{V}^X \subseteq \overline{V}^{X^*}$, so
$\operatorname{int}_X(\overline{V}^X) \subseteq \operatorname{int}_{X^*}(\overline{V}^{X^*}) = V$.
Hence $V$ is regular open in $X$, and the regular open sets of $X$ form a base. $\blacksquare$
