---
value: true
status: lean
lean: TopologyByExample.OpenLongRayUpper.homogeneous
---
Given $x,y\in M$, the [homogeneity of the ordinary open long ray](../open-long-ray/homogeneous.md)
gives a homeomorphism $h$ for the order topology carrying $x$ to $y$.
In the order topology every [closed interval of positive length](../long-ray/results/closed-intervals-arcs.md)
is an arc, so $h$ preserves betweenness. Indeed, if $a<b<c$ and $h(b)$
lies strictly above both $h(a)$ and $h(c)$, an intermediate value between
the larger of those two and $h(b)$ is attained in both $(a,b)$ and $(b,c)$,
contradicting injectivity. The case of a strict minimum is similar.
Thus $h$ is either strictly increasing or strictly decreasing.

The decreasing case is impossible. The sequence
$(0,1/(n+2))$, $n\in\mathbb N$, lies eventually below any given point,
and its image would then be cofinal in $M$. Every countable set is
bounded above, since the supremum of its ordinal coordinates is countable
and we can take a point at the next ordinal.

Thus $h$ is an order automorphism. Both $h$ and its inverse take upper
sets to upper sets, so $h$ is also a homeomorphism in the closed-ray
topology. $\blacksquare$
