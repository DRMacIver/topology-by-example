---
name: 'Connected open balls'
order: 13
when: [higher]
status: lean
lean: TopologyByExample.CDHBernstein.Bernstein.ball_connected
---
## Statement

If $\dim_{\mathbb R}V>1$, each open ball of positive radius
centred at a point of $X$ is nonempty and connected in $X$.

## Proof

For $x\in X$ and $r>0$, the map
$e(v)=x+rv/(1+\|v\|)$ is a homeomorphism from $V$ onto $B_V(x,r)$,
with inverse $w\mapsto(w-x)/(r-\|w-x\|)$.
Its [preimage of $X$](preimage.md) is Bernstein and hence
[connected](../values/connected.md). The image of this preimage
is $B_X(x,r)$, which contains $x$. $\blacksquare$
