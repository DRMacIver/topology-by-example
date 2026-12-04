---
value: true
status: lean
lean: TopologyByExample.KnasterDeletedCorkscrewBouquet.functionallyHausdorffSpace
---
## Proof

Let $u$ and $v$ be distinct points of $B(D)$. We construct a continuous function $g : B(D) \to \mathbb{R}$ with $g(u) \ne g(v)$, up to exchanging the roles of $u$ and $v$.

*Case 1: $u = a$.* If $v = \beta(x)$, set $r = d_0 / 2$; if $v = \pi(x, z)$, set $r = \min(d_0, d(z, p)) / 2$. Define $g(a) = 0$, $g(\beta(y)) = 1$, and $g(\pi(y, w)) = \min(1, d(w, p) / r)$. Then $g$ is continuous (it is constant equal to $1$ on $N(D, d_0 - r)$), with $g(a) = 0$ and $g(v) = 1$.

*Case 2: $u = \beta(x_1)$ and $v = \beta(x_2)$ with $x_1 \ne x_2$.* Because the [deleted Tychonoff corkscrew](../deleted-tychonoff-corkscrew/index.md) is [totally separated](../deleted-tychonoff-corkscrew/totally-separated.md) and [totally separated spaces are functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md), there is a continuous function $f : D \to [0, 1]$ with $f(x_1) = 0$ and $f(x_2) = 1$. Define $g(a) = 1$, $g(\beta(y)) = f(y)$, and $g(\pi(y, w)) = \max(f(y), \min(1, 2 d(w, b_0) / d_0))$. Then $g$ is continuous (it is constant equal to $1$ on $A(d_0 / 2)$, and at $\beta(y)$ small perturbations in $f$ and $d(w, b_0)$ keep $g$ close to $f(y)$ since $f(y) \ge 0$), with $g(u) = 0$ and $g(v) = 1$.

*Case 3: $u = \beta(x_1)$ and $v = \pi(x_2, z)$.* Set $\varepsilon = \min(d_0, d(z, b_0)) / 2$, and define $g(a) = 1$, $g(\beta(y)) = 0$, and $g(\pi(y, w)) = \min(1, d(w, b_0) / \varepsilon)$. Then $g$ is continuous with $g(u) = 0$ and $g(v) = 1$.

*Case 4: $u = \pi(x_1, z_1)$ and $v = \pi(x_2, z_2)$.* Set $\delta = \min(d(z_1, p), d(z_1, b_0)) / 2$ if $x_1 \ne x_2$, or $\delta = \min(d(z_1, z_2), d(z_1, p), d(z_1, b_0)) / 2$ if $x_1 = x_2$. Define $g(\pi(x_1, w)) = \min(1, d(w, z_1) / \delta)$ and $g = 1$ everywhere else. Then $g$ is continuous (constant equal to $1$ on $A(d(z_1, p) - \delta)$ and $N(D, d(z_1, b_0) - \delta)$), with $g(u) = 0$ and $g(v) = 1$. $\blacksquare$
