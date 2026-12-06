---
value: true
status: lean
lean: instance
---
The marked set in $Z$ is countable, closed, and discrete. Assign distinct
integer values to its points and extend this function continuously to
$h:Z\to\mathbb R$. If $d_0$ is a compatible complete metric on $Z$, then
$$d(x,y)=\min\{1,\max\{d_0(x,y),|h(x)-h(y)|\}\}$$
is complete, has the original topology, and separates distinct marked
points by distance one.

The gluing points of $T$ form a closed set with mutual distances one.
A Cauchy sequence whose distances to this set tend to zero converges to
one gluing point. Otherwise its tail remains in one complete copy:
passing to another copy costs at least the distance to the gluing set.
Thus $T$ is complete. Each copy is closed, and a small neighbourhood
meets only one copy away from the gluing points and at most two copies
at a gluing point. This locally finite cover makes $S_T$ closed.

For the final metric identification, a Cauchy sequence whose distances
to $a$ tend to zero converges to $a$. Otherwise these distances are
bounded below on a tail. For sufficiently close pairs in that tail,
the shortcut through $S_T$ cannot realise their distance. Their
representatives are then Cauchy in $T$ and converge there. Their images
converge in $X$. Hence the displayed metric on $X$ is complete.
$\blacksquare$
