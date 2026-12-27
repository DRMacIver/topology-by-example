---
name: 'Two fixed points force the identity'
order: 30
when: [higher, splits]
status: lean
lean: TopologyByExample.BernsteinGroup.fixed_pair
---
## Statement

Suppose $\dim_{\mathbb R}V>1$ and $X$ splits every eligible closed
relation. A self-homeomorphism of $X$ fixing two distinct points
is the identity.

## Proof

By the [affine formula](affine.md), if $h$ fixes $a,b$ then
$a-b=h(a)-h(b)=q(a-b)$. Since $a-b\ne0$, the slope is $1$.
Then $h(a)=a$ forces the intercept to vanish. $\blacksquare$
