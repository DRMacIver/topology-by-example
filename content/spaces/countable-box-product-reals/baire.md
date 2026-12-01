---
value: true
status: lean
lean: TopologyByExample.BoxRealPower.baire
---
## Proof

Let $(G_n)$ be dense open sets and let $W$ be a nonempty open set. Every nonempty open set contains a product of nondegenerate bounded closed intervals whose product of interiors is nonempty. Choose such a closed box $C_0$ inside $W$. Inductively choose a closed box $C_{n+1}$ inside $G_n$ and the open box obtained from the interiors of the coordinate intervals of $C_n$. This is possible because $G_n$ is dense.

Viewed in the ordinary product topology, the $C_n$ are nonempty nested compact closed sets. Their intersection therefore contains a point. That point belongs to $W$ and every $G_n$, proving that $\bigcap_n G_n$ is dense in the box topology.
