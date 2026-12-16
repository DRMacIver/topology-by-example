---
name: A space with countably many continuous self-maps is pseudocompact
kind: implication
hypotheses: [countable-endomorphisms]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.CountableEndomorphisms.pseudocompact
---
## Statement

Every space with [countably many continuous self-maps](../properties/countable-endomorphisms.md)
is [pseudocompact](../properties/pseudocompact.md).

## Proof

Let $f:X\to\mathbb R$ be continuous. Since $X$ is
[countable](countable-endomorphisms-implies-countable.md), choose $c\in\mathbb R$
outside the countable set $\{f(x)-n:x\in X,\ n\in\mathbb Z\}$. Then $f-c$
avoids all integers, so $g=\lfloor f-c\rfloor$ is locally constant.

If $g$ had infinite range we could compose it with arbitrary functions
from that range to two distinct points of $X$. This would give
uncountably many distinct continuous self-maps. Hence $g$ has finite
range, and $g+c\leq f<g+c+1$ gives the required bounds. $\blacksquare$
