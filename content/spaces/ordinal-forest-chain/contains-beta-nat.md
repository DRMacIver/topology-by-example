---
value: true
status: lean
lean: TopologyByExample.ForestChain.contains
---
## Proof

For each clopen $W$ of $Y$, adjoin to $W$ the vertices in all copies
whose labels contain $W$. This gives an open set of $K$. Its inverse
image on each [interval](index.md) is empty or the open final segment
strictly after the index of $W$. The other two openness conditions
follow from the labels of the roots and the finite intersections.
Since $Y$ has a clopen base, every open set in $Y$ thus occurs as a trace.

Conversely, let $U$ be open in $K$. If $v_i\in U$, then some finite
subfamily of $F(v)$ has intersection contained in $U$. Indeed, argue
by induction on the cardinality of $F(v)$. For a finite label use
the third condition. For an infinite label the endpoint of the interval
is a limit ordinal, so $U$ contains a child from the interval. Its
label is a strict initial segment of smaller cardinality and the
induction hypothesis applies.

For each $y\in U\cap Y$ some $(r_y)_i$ lies in $U$. The finite
intersection just found at this root is a clopen neighbourhood of
$y$ inside $U\cap Y$. This proves that the topology on $Y$ is unchanged.
The subspace $K$ retains its topology in $X$ by construction. $\blacksquare$
