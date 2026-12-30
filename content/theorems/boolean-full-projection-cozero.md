---
name: Cozero complementation descends along full projections
kind: general
concerns: {properties: [cozero-complemented, compact, t2]}
status: lean
lean: TopologyByExample.StarUltrafilters.Full.complemented
---
## Statement

Suppose $e:X\to K\times 2^J$ induces the topology of $X$, where
$K$ is compact Hausdorff, and $\lambda\ge |K|$ is infinite. If
$e$ realizes all prescriptions on $K$ and at most $\lambda$ bits
and $X$ is cozero complemented, then $K$ is cozero complemented.

## Proof

Write $q=\pi_1 e$. Every cozero set $V$ in $X$ has a defining
function which [extends to the product](boolean-full-projection-extension.md).
The cozero set of the extension projects exactly onto $q(V)$.
Indeed, any nonempty open section of the extension’s cozero set
contains a finite cylinder, and the section of $e(X)$ is dense.
Thus $q(V)$ is [cozero](projection-cozero-compact-factor.md).

Given a cozero set $U$ of $K$, choose a disjoint cozero complement
$V$ for $q^{-1}(U)$. The set $q(V)$ is disjoint from $U$ and
$U\cup q(V)$ is dense by continuity and surjectivity of $q$. $\blacksquare$
