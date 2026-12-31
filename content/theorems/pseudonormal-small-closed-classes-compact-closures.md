---
name: 'Compact closures from pseudonormality and countable closed classes'
kind: general
concerns:
  properties: [pseudonormal, compact]
status: lean
lean: TopologyByExample.MinimalCompact.closure_compact
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md). Suppose every
singleton closure contains a nonempty countable closed set of
topologically indistinguishable points. Then every
[compact](../properties/compact.md) subset of $X$ has compact closure.

## Proof

Take an open cover of $\overline K$ with $K$ compact, using ambient
open sets. For $x\in K$ take such a closed set $C\subseteq\overline{\{x\}}$.
Some member $U$ of the cover contains $C$ since a member meeting $C$
contains all of it. Separate $C$ from $X\setminus U$ by disjoint
open neighbourhoods. The one at $C$ contains $x$ and has closure
contained in $U$.

Finitely many of these smaller neighbourhoods cover $K$. Their closures
cover $\overline K$, so the corresponding original members suffice. $\blacksquare$
