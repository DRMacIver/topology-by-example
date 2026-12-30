---
name: 'An uncountable intersection of coordinate closures in a Polish space gives at least $\mathfrak c$ common closure points under the common closure condition'
kind: general
concerns:
  properties: [polish, cardinality-c]
status: lean
lean: TopologyByExample.BoundaryGerms.Coordinates.large
---
## Statement

Let $e:X\to Y$ be a continuous injection into a
[Polish](../properties/polish.md) space. Suppose $e$ satisfies the
[common closure condition](common-closure-countable-intersections.md).
For every sequence of subsets $A_n\subseteq X$,
$$
\bigcap_n\overline{e[A_n]}\text{ uncountable}
\quad\Longrightarrow\quad
\left|\bigcap_n\overline{A_n}\right|\ge\mathfrak c.
$$

## Proof

The uncountable closed set on the left contains a copy of
Cantor space $C$ by the perfect set theorem. Interlacing
digits identifies $C$ with $C\times C$. For each $t\in C$
apply [localisation](common-closure-localisation.md) to the
compact uncountable slice $\{t\}\times C$ in this copy.
The slices are disjoint, so we obtain $\mathfrak c$ distinct
common closure points. $\blacksquare$
