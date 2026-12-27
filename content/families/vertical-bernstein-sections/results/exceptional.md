---
name: 'Exceptional fibres of a motion'
order: 14
status: lean
lean: TopologyByExample.VerticalBernstein.Motion.countable_constant_fibres
---
## Statement

If $z\circ g$ varies on $B$, it varies on all but countably many
fibres $z^{-1}(a)$. A nonidentity motion acts as the identity
pointwise on at most countably many fibres.

## Proof

In the first case take $v,w\in\mathbb C^2$ with
$z(g(0,v))\ne z(g(0,w))$. The two holomorphic functions
$a\mapsto z(g(a,v))$ and $a\mapsto z(g(a,w))$ agree only at a
discrete, hence countable, set of parameters. In the second case take
a point $(b,v)$ moved by the motion and compare $g(a,v)$ with $(a,v)$.

The same argument on a complex line shows that a nontrivial equality
of holomorphic maps on any one fibre or on $V$ holds on a closed set
with empty interior. Join a point where equality fails to an arbitrary
other point. Along the line the coincidences are isolated. $\blacksquare$
