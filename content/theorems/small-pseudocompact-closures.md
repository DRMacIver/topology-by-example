---
name: 'Finite closures from a cover of size below $\mathfrak p$'
kind: general
concerns:
  properties: [pseudocompact, completely-regular, countable-pi-weight]
status: lean
lean: TopologyByExample.SmallPseudocompact.finite_closures
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md)
and [pseudocompact](../properties/pseudocompact.md)
with [countable $\pi$-weight](../properties/countable-pi-weight.md).
Suppose $|I|<\mathfrak p$, the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md).
If the interiors of $(V_i)_{i\in I}$ cover $X$, finitely many of
the closures $\overline{V_i}$ cover $X$.

## Proof

Assume the conclusion fails.
Then $X$ is nonempty. List a countable $\pi$-base as $(U_n)$,
repeating each member infinitely often.
Put $A_i=\{n:U_n\cap V_i=\varnothing\}$.
Every finite intersection of the $A_i$ is infinite, since the
corresponding finitely many closures miss a nonempty open set
and hence a member of the $\pi$-base.
There is an infinite $T\subseteq\mathbb N$ almost contained
in every $A_i$ by the definition of $\mathfrak p$.
Now $(U_n)_{n\in T}$ is locally finite, since each point has
some $V_i$ as a neighbourhood and $T\setminus A_i$ is finite.
This contradicts [pseudocompactness](pseudocompact-locally-finite-open.md). $\blacksquare$
