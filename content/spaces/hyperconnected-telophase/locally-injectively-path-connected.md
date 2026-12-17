---
value: true
status: lean
lean: TopologyByExample.HyperconnectedTelophase.locallyInjectivelyPathConnectedSpace
---
Given an open neighbourhood $U$ of $z$, shrink its trace on $T$ to
an open arc connected neighbourhood of $x$ if $z=x\in T$ or $z=b(x,j)$.
This is possible by [local injective path connectedness of the telophase space](../telophase/locally-injectively-path-connected.md).
If $z\in H_j$, take the new trace to be empty. Discard the bridges over
the removed points and retain all points of $U$ in the $H_j$. This
still gives an open neighbourhood $V$ of $z$.

Two distinct added points of $V$ can be joined by an injective path
whose interior lies in a single $H_k$. Choose $k$ strictly containing
both indices and send $t\in(0,1)$ to its copy in $H_k$. Every open
neighbourhood of either endpoint contains $H_k$, so the path is continuous.

Two points of $V\cap T$ can be joined in that trace. To join a point
$x$ of the trace to an added point $w$, choose a different point $y$
of the trace, possible since $T$ has no isolated points. Follow an
injective path from $x$ to $y$ in the trace, replacing its last value
by a bridge $b(y,j)\in V$ distinct from $w$. This preserves continuity
because every neighbourhood of the bridge contains $y$. Continue from
the bridge to $w$ by the preceding construction. The two parts meet
only at the bridge. $\blacksquare$
