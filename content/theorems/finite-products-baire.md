---
name: Every product of finite spaces is a Baire space
kind: general
status: lean
lean: TopologyByExample.baireSpace_pi_of_finite
concerns:
  properties: [baire]
  operators: [product, countable-power]
---
## Statement

Let $(Z_i)_{i \in I}$ be a family of finite spaces, indexed by any set $I$. Then the product
$\prod_{i \in I} Z_i$ is a [Baire space](../properties/baire.md).

## Proof

Call a set a *box* if it has the form $\prod_i W_i$ with each $W_i$ open in $Z_i$ and all but
finitely many equal to $Z_i$. Boxes are open, and every nonempty open set contains a nonempty box.

Let $D_0, D_1, \dots$ be dense open sets and let $O$ be a nonempty open set; we show that $O$ meets
$\bigcap_n D_n$. (A finite family may be listed with repetitions.) Choose a nonempty box
$W^0 \subseteq O$ and then nonempty boxes $W^{n+1} \subseteq W^n \cap D_n$; this is possible because
$W^n \cap D_n$ is a nonempty open set, as $D_n$ is dense. Since the boxes are nonempty and
decrease, for each $i$ the sets $W^0_i \supseteq W^1_i \supseteq \cdots$ are nonempty subsets of the
finite set $Z_i$, so they are eventually constant and have a common point $z_i$. The point
$z = (z_i)_i$ lies in every $W^n$, hence in $O$ and in every $D_n$. $\blacksquare$
