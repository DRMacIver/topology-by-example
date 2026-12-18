---
name: Segments with two Cantor coordinates
status: lean
lean: TopologyByExample.MengerCurve.line_mem
---
## Statement

Let $C$ be the middle-thirds [Cantor set](../../cantor-set/index.md).
Every point of $Q$ with at least two coordinates in $C$ belongs to $M$.

## Proof

Choose ternary expansions using only $0$ and $2$ for the two coordinates
in $C$, and any ternary expansion for the remaining coordinate. Here $1$
is represented by $0.222\ldots$ in base three. The three digits at each
position form a triple in $D$. Hence at every stage the expansions select
a retained cube containing the point. $\blacksquare$
