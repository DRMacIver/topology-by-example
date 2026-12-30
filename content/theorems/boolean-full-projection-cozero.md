---
name: Cozero complementation descends along full projections
kind: general
concerns: {properties: [cozero-complemented, compact, t2]}
status: lean
lean: TopologyByExample.StarUltrafilters.Full.complemented
---
## Statement

Let $K$ be a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space, $J$ a set, $2=\{0,1\}$ the
discrete space and $\lambda$ an infinite cardinal with $|K|\le\lambda$.
Let $e:X\to K\times 2^J$ induce the topology of $X$ and have
[full projections up to $\lambda$](boolean-full-projection-extension.md),
that is, $e(X)$ projects onto $K\times 2^F$ whenever $|F|\le\lambda$.
If $X$ is [cozero complemented](../properties/cozero-complemented.md),
then so is $K$.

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
