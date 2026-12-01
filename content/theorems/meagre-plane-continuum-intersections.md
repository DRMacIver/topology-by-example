---
name: A meagre plane set meeting every continuum
kind: general
status: lean
lean: TopologyByExample.BernsteinMeagreReservoir.reservoir_properties
---
## Statement

Let $C\subseteq[0,1]$ be the middle-thirds Cantor set. Define
$$
M=\bigcup_{p,q\in\mathbb Q,\ p<q}\bigl(p+(q-p)C\bigr),
\qquad D=(M\times\mathbb R)\cup(\mathbb R\times M).
$$
Then $D$ is meagre in the plane, and $|K\cap D|=\mathfrak c$ for every
nondegenerate closed connected subset $K$ of the plane.

## Proof

Each affine copy of $C$ is compact and totally disconnected, so it has empty
interior in the real line. There are countably many such copies; hence $M$
is meagre. The inverse image of a closed nowhere dense real set under either
coordinate projection is closed and nowhere dense in the plane. Therefore
both $M\times\mathbb R$ and $\mathbb R\times M$ are meagre, as is their union.

Every nonempty open real interval contains a closed interval $[p,q]$ with
rational endpoints $p<q$. The corresponding copy $p+(q-p)C$ lies in that
interval and has cardinality $\mathfrak c$. Thus every nonempty open interval
contains continuum many points of $M$.

Two distinct points of $K$ differ in at least one coordinate. The image of
$K$ under that coordinate projection is connected and contains a nonempty
open interval. Each of its continuum many points in $M$ has a preimage in
$K\cap D$. Consequently $|K\cap D|\ge\mathfrak c$. The reverse inequality
holds because the plane has cardinality $\mathfrak c$. $\blacksquare$
