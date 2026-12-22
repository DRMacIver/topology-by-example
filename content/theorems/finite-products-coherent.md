---
name: Every product of finite spaces is coherent
kind: general
status: lean
lean: TopologyByExample.coherentSpace_pi_of_finite
concerns:
  properties: [coherent]
  operators: [product, countable-power]
---
## Statement

Let $(Z_i)_{i \in I}$ be a family of finite spaces, indexed by any set $I$. Then the product
$\prod_{i \in I} Z_i$ is [coherent](../properties/coherent.md).

## Proof

Let $K_1$ and $K_2$ be compact saturated sets, and let $\mathcal{U}$ be an ultrafilter containing
$K_1 \cap K_2$. Its image under each projection is an ultrafilter on the finite set $Z_i$, so it is
the principal ultrafilter at some point $z_i$; let $z = (z_i)_i$.

*$\mathcal{U}$ converges to $z$.* A basic neighbourhood of $z$ is
$\{y : y_i \in W_i \text{ for } i \in E\}$ with $E$ finite and each $W_i$ an open set containing
$z_i$. Each set $\{y : y_i \in W_i\}$ belongs to $\mathcal{U}$, since $W_i$ belongs to the image
ultrafilter, and so does their finite intersection.

*$z$ lies in every compact saturated set $K \in \mathcal{U}$.* Since $K$ is saturated, it is enough
to show that $z$ lies in every open set $U \supseteq K$. By compactness, $K$ is covered by finitely
many basic open sets contained in $U$. Their union belongs to $\mathcal{U}$, so one of them does,
say $W = \{y : y_i \in W_i \text{ for } i \in E\}$. Then each $W_i$ belongs to the image of
$\mathcal{U}$ under the $i$th projection, which is principal at $z_i$, so $z_i \in W_i$. Hence
$z \in W \subseteq U$.

So $z \in K_1 \cap K_2$ and $\mathcal{U}$ converges to $z$. Every ultrafilter on $K_1 \cap K_2$
therefore converges to a point of $K_1 \cap K_2$, which is thus compact. $\blacksquare$
