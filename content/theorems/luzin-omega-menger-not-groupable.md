---
name: Luzin sets of reals and groupable ω-subcovers
kind: general
concerns:
  properties: [omega-choose-groupable, omega-menger]
status: lean
lean: TopologyByExample.SelectionPrinciples.not_omegaChooseGroupable_of_isLuzinSet
---
## Statement

Let $L\subseteq\mathbb R$ be an uncountable set meeting every meagre subset of $\mathbb R$ in a countable set. If $L$ is
[ω-Menger](../properties/omega-menger.md), then it does not have the
[groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

Suppose that it does. Then $L$ has [bounded selections](omega-menger-groupable-bounded-covers.md) from every sequence of
countable open covers.

The complement of $L$ is dense. Otherwise $L$ contains a nondegenerate closed interval, hence an uncountable closed
nowhere dense set, contrary to the hypothesis on $L$. So $L$ is [meagre](bounded-covers-meagre.md) in $\mathbb R$. Then
$L=L\cap L$ is countable, a contradiction. $\blacksquare$
