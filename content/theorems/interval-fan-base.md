---
name: The base of an interval fan is closed
kind: general
concerns:
  operators: [interval-fan]
status: lean
lean: TopologyByExample.IntervalFan.closedEmbedding
---
## Statement

The map $x\mapsto(x,0)$ is a closed embedding of $X$ into its
[interval fan](../operators/interval-fan.md) $F(X)$.

## Proof

The map is continuous and injective by construction. For $C$ closed in
$X$, the image of $C$ has closed trace $C$ on the base. Its trace on
each interval is either empty or $\{0\}$, hence closed. These tests
show the image is closed in $F(X)$. $\blacksquare$
