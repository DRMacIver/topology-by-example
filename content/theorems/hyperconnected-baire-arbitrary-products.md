---
name: Arbitrary products of hyperconnected Baire spaces are Baire
kind: general
concerns: {properties: [hyperconnected, baire]}
status: lean
lean: TopologyByExample.HyperconnectedBaire.pi
---
## Statement

A product of any family of [hyperconnected](../properties/hyperconnected.md) [Baire spaces](../properties/baire.md) is Baire.

## Proof

Let $D_n$ be dense open subsets of the product, and let $W$ be nonempty and open. For each $n$ choose a nonempty basic open box $\prod_i U_{i,n}$ contained in $W\cap D_n$, taking $U_{i,n}=X_i$ at all unrestricted coordinates.

Each $U_{i,n}$ is dense in $X_i$ by hyperconnectedness. For each $i$ the Baire property gives a point $x_i$ in every $U_{i,n}$. The resulting point belongs to $W$ and every $D_n$. $\blacksquare$
