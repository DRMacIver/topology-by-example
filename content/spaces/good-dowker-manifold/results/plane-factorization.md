---
name: Maps to spaces with a Gδ diagonal factor through a plane
status: lean
lean: TopologyByExample.ChartGood.plane_factorization
order: 30
---
## Statement

Let $X$ be [Good’s Dowker manifold](../index.md). Every continuous
map $f:X\to Y$ to a [Hausdorff](../../../properties/t2.md) space
with a [$G_\delta$ diagonal](../../../properties/gdelta-diagonal.md)
factors as $f=(f|_U)\circ r$ for some open subspace $U$ of $X$
homeomorphic to $\mathbb R^2$ and some continuous map $r:X\to U$.
In particular $f(X)$ is [σ-compact](../../../properties/sigma-compact.md).

## Proof

Use the notation of the [construction](../index.md). On the dense
strip, [uniform stabilization](../../../theorems/long-order-uniform-stabilization.md)
gives $s\in L$ such that $f(x,t)$ is independent of $x\ge s$, for
every $0<t<1$.

Choose a closed interval $[u,v]$ with $s<u<v$ lying strictly between
two consecutive ordinal cuts $c_\alpha,c_{\alpha+1}$. Choose an
increasing homeomorphism
$\varphi:[u,v]\to[u,c_{\alpha+1}]$. Define $r:X\to X$ by the
following rules.

- On $\{\pi_1\le u\}$ use the identity.
- On $\{u\le\pi_1\le v\}$ send $(x,t)$ to $(\varphi(x),t)$.
  This whole region lies in the strip.
- On $\{\pi_1\ge v\}$ send $p$ to $(c_{\alpha+1},\pi_2(p))$
  when $\pi_2(p)<1$, and to $o_{\alpha+1}$ when $\pi_2(p)=1$.

The last rule is continuous because the vertical at $c_{\alpha+1}$
converges to $o_{\alpha+1}$ at its upper end. All three rules are
continuous and agree on the overlaps of these closed regions. The
resulting map takes values in $X_{\alpha+1}$ and preserves the union
of the attached intervals.

On the strip $f\circ r=f$ by the choice of $s$. Density and the
Hausdorff property give equality everywhere. Thus
$f(X)=f(X_{\alpha+1})$, a continuous image of the σ-compact plane. $\blacksquare$
