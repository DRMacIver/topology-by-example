---
value: true
status: lean
lean: TopologyByExample.ForestChain.pseudoradial
---
## Proof

Suppose $C$ contains every limit of every well-ordered net of its points.
This property passes to inverse images under continuous maps. On any
ordinal interval it implies closedness, since at a missing closure point
the points of the set below it are cofinal and converge to it in their
inherited order.

Apply this to the [interval maps](index.md) and to the sequences of roots
with their limits, viewed as maps from $[0,\omega]$. Thus the complement
of $C$ satisfies the first two openness conditions in $K$. It satisfies
the third as well, since the constant sequence at each point of a finite
intersection converges to the vertex requiring that intersection.

The trace of $C$ on $T$ is closed since ordinary sequences suffice at
each point of this first-countable subspace. If $C$ meets $T$, a constant
sequence there converges to every point of $K$, giving $K\subseteq C$.
Thus $C$ is closed in $X$. $\blacksquare$
