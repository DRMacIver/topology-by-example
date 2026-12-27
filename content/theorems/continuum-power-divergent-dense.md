---
name: 'A dense set with no injective sequence converging in the ambient power'
kind: general
concerns: {properties: [separable, t1, sequentially-compact]}
status: lean
lean: TopologyByExample.SplitPower.divergent_dense
---
## Statement

Let $X$ be a [separable](../properties/separable.md)
[$T_1$](../properties/t1.md) space with at least two points and
$|I|=\mathfrak c$. Then $X^I$ has a countable dense subset
$D$ such that no injective sequence in $D$ converges anywhere in
$X^I$.

## Proof

Use the [construction with marked slots](continuum-power-marked-rows.md)
for distinct $a,b\in X$. For any injective sequence in $D$,
take the indicated subsequence and prescribe $a$ on its even
terms and $b$ on its odd terms. The resulting coordinate cannot
converge. Any proposed limit has a neighbourhood missing at least
one of $a,b$ since $X$ is $T_1$. Thus even the original sequence
cannot converge. $\blacksquare$
