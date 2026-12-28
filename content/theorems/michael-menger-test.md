---
name: 'A single Michael product tests the Menger property'
kind: general
status: lean
lean: TopologyByExample.MichaelScale.menger_of_product
concerns:
  properties: [menger, lindelof]
references:
  - source: szewczak-tsaban-2017-general-menger
    locator: 'Proposition 3.12 and Theorem 3.13'
    note: 'Related product tests under $\mathfrak d=\aleph_1$. The single-partner implication here holds in ZFC.'
---
## Statement

Let $X$ be Lindelöf and let $A$ be an uncountable family of
infinite subsets of $\mathbb N$. If the product of $X$ with the
[Michael modification $M(A)$](../families/michael-scale-powers/results/bounds.md)
is Lindelöf, then $X$ is Menger.

## Proof

If a sequence of open covers defeats every finite selection,
reduce each cover to a countable one and write $f(x)(n)$ for
the first index covering $x$ in cover $n$. These functions have
open sublevel sets. For every $g$ some $x$ avoids all initial
segments ending at $g(n)$, so $f(x)(n)>g(n)$ for every $n$.
Putting each enumeration from $A$ in place of $g$ contradicts the
[closed relation test](../families/michael-scale-powers/results/obstruction.md). $\blacksquare$
