---
name: 'Taking the limit of analytic adjustments'
order: 34
status: lean
lean: TopologyByExample.BernsteinGroup.limit
---
## Statement

Let $h_0,h_1,\ldots$ be homeomorphisms of $\mathbb R$, with
$h_0$ the identity and $h_{n+1}-h_n$ of [bound](interpolation.md)
$2^{-n-2}$. There is a homeomorphism $h$ of $\mathbb R$, real analytic
with real analytic inverse, satisfying $h(x)=y$ whenever $h_n(x)=y$
for all sufficiently large $n$.

## Proof

The holomorphic extensions of the increments have a uniformly
convergent sum on the strip, since $\sum_{n\ge0}2^{-n-2}=1/2$.
The sum is holomorphic there and restricts on $\mathbb R$ to a real
analytic function $p$ of Lipschitz constant at most $1/2$.
Telescoping gives $h_n(x)\to h(x)=x+p(x)$, so all eventual matches hold.

For each $y$ the map $x\mapsto y-p(x)$ is a contraction of the
complete real line. Its unique fixed point solves $h(x)=y$.
The derivative of $h$ is at least $1/2$, so the real analytic
inverse function theorem supplies a real analytic inverse near
every $y$. These inverses agree by uniqueness. $\blacksquare$
