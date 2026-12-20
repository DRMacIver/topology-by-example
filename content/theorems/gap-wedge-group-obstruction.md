---
name: A gap obstructs embeddings in countably tight groups
kind: general
concerns:
  properties: [countable-tightness, admits-topological-group-structure]
status: lean
lean: TopologyByExample.FrechetGap.IsGap.no_embedding
---
## Statement

The [wedge defined by the three gap conditions](gap-wedge-paired-test.md)
embeds in no [topological group](../properties/admits-topological-group-structure.md)
of [countable tightness](../properties/countable-tightness.md).

## Proof

For an embedding $e:X\to G$ take $F(x,y)=e(x)^{-1}e(y)$.
The paired test applies with $g(v,w)=vw^{-1}$ and $k(u,w)=uw$.
Indeed $F(p,p)=1$, and if $1$ belonged to the closure of
$\{e(x_d)^{-1}e(y_d)\}$, left translation would put $e(x_d)$
in the closure of $\{e(y_d)\}$. This contradicts the embedding
since singletons in $X$ are closed. No separation axiom on $G$
is needed. $\blacksquare$
