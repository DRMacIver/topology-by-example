---
name: Generating γ-spaces by continuous binary operations
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_operations
---
## Statement

Suppose every open [$\omega$-cover](gamma-and-omega-covers.md) of $X$ contains
a $\gamma$-cover. Let $f\colon X\to Y$ and $b_i\colon Y\times Y\to Y$
for $i\in\mathbb N$ be continuous. If the only subset containing $f[X]$
and closed under every $b_i$ is $Y$, then $Y$ has the same covering
property.

## Proof

Start at $A_0=f[X]$ and put $A_{n+1}=A_n\cup\bigcup_i b_i[A_n\times A_n]$.
The property holds at the start by [preservation under continuous
images](gerlits-nagy-continuous-image.md). Each step takes [countably
many images of one domain](gamma-common-images.md), the [square](gamma-finite-powers.md)
of the previous stage. Projection supplies the old points. Thus the
property persists. Two points of the union occur together at some stage,
so their image under any operation occurs at the next. The union is
therefore all of $Y$. Apply the [increasing union theorem](gamma-increasing-unions.md). $\blacksquare$
