---
name: Regular spaces with a $\sigma$-locally finite network are $G_\delta$ spaces
kind: implication
hypotheses:
- regular
- sigma-locally-finite-network
conclusion: gdelta-space
status: lean
lean: TopologyByExample.GDeltaSpace.of_network
cross_ids:
  pi-base:
  - T000496
---
## Statement

Regular spaces with a $\sigma$-locally finite network are $G_\delta$ spaces.

## Proof

Let $U$ be open. Each $x\in U$ has a closed neighbourhood inside $U$, so some network element containing $x$ has closure inside $U$. In each locally finite family of the network take the union of the closures lying inside $U$. This union is closed by local finiteness. The resulting countably many closed sets cover $U$ and lie inside it. $\blacksquare$
