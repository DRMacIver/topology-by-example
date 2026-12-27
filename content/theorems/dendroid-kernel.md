---
name: A pairwise criterion for the kernel of steadiness
kind: general
concerns:
  properties: [arc-connected, compact, connected]
status: lean
lean: TopologyByExample.Dendroids.kernel_nonempty
---
## Statement

For a space $X$ write $M$ for the continuous maps $X\to X$
homotopic to the identity. The **kernel of steadiness** is
$K(X)=\bigcap_{f\in M} f(X)$. For a [dendroid](dendroid-endpoints-exist.md)
$X$, the kernel is nonempty if and only if $f(X)\cap g(X)$ is
nonempty for every $f,g\in M$.

## Proof

Apply the [common image criterion](dendroid-common-images.md)
to the family $M$. $\blacksquare$
