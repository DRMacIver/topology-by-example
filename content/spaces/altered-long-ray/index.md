---
name: Altered long ray
aliases: [altered long line]
cross_ids:
  steen-seebach: [47]
  pi-base: S000040
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.AlteredLongRay
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
forms:
  subject: the altered long ray
---
## Definition

Let $L = \omega_1 \times [0, 1)$ be the [long ray](../long-ray/index.md), with the lexicographic order
$(\alpha, s) < (\beta, t)$ iff $\alpha < \beta$, or $\alpha = \beta$ and $s < t$, and its order
topology. The **altered long ray** is the set $X = L \cup \{\infty\}$ for a new point $\infty$. For
$\alpha < \omega_1$ let
$$U_\alpha = \{\infty\} \cup \{(\beta, t) \in L : \beta \ge \alpha,\ t > 0\}.$$
A set $W \subseteq X$ is open if $W \cap L$ is open in $L$ and, in case $\infty \in W$, $W$ contains
some $U_\alpha$.

These sets form a topology: the conditions pass to unions, and to finite intersections since
$U_\alpha \cap U_\beta = U_{\max(\alpha, \beta)}$. Each $U_\alpha$ is open: a point $(\beta, t)$ with
$\beta \ge \alpha$ and $t > 0$ lies in the open interval from $(\beta, 0)$ to $(\beta + 1, 0)$, all of
whose points have first coordinate $\beta$ and positive second coordinate. So the $U_\alpha$ form a
neighbourhood base at $\infty$, and $L$ is an open subspace of $X$ with its own topology. The point
$\infty$ is approached along the long end of $L$, but only through the open intervals
$\{\beta\} \times (0, 1)$, never through the points $(\beta, 0)$.

## Description

The altered long ray is [functionally Hausdorff](functionally-hausdorff.md),
[sequentially compact](sequentially-compact.md), [connected](connected.md) and a
[Baire space](baire.md), but it is [not semiregular](semiregular.md), and so, since
[regular spaces are semiregular](../../theorems/regular-implies-semiregular.md), not regular.
Indeed, [the point $\infty$ and the closed set of the points $(\beta, 0)$ have no
disjoint neighbourhoods](results/not-regular-at-infinity.md). It is
[not path connected](path-connected.md), [not locally connected](locally-connected.md) and
[does not satisfy the countable chain condition](countable-chain-condition.md).
