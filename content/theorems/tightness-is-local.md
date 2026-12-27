---
name: "Tightness is local"
kind: general
concerns: {properties: [countable-tightness, locally-countable-network]}
status: lean
lean: TopologyByExample.Cardinals.tightness_le_iff_local
---
## Statement

For any infinite cardinal $\kappa$, a space $X$ has tightness at
most $\kappa$ if and only if each point has a neighbourhood of tightness
at most $\kappa$.

## Proof

One may take the entire space as a neighbourhood in the forward
direction. Conversely, suppose $x\in\overline A$ and let $S$ be such a
neighbourhood of $x$. Every neighbourhood of $x$ in $S$ is a
neighbourhood in $X$, so $x$ lies in the closure of $A\cap S$ in $S$.
Choose $B\subseteq A\cap S$ of cardinality at most $\kappa$ with $x$
in its closure in $S$. Then $x$ is also in its closure in $X$. $\blacksquare$
