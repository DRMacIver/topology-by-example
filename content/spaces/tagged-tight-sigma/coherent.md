---
value: true
status: lean
lean: TopologyByExample.TaggedTightSigma.coherent
---
## Proof

Every point has an open neighbourhood meeting $X\setminus K$
in a finite set. Take $K$ together with the point and the tags
forced by it. Thus every compact set contains only finitely many
points outside $K$.

Let $A$ be compact and saturated. Take an open cover of $A\cap K$
in $K$ and close it under finite unions. Enlarge each member $U$
by all $a_x,b_x$ with $x\in U$ and all $c_{xy}$ with $x,y\in U$.
The enlarged sets are open. If $c_{xy}\in A$, then $x,y\in A$ by
saturation, so a union of two cover members contains both. Likewise,
$a_x\in A$ or $b_x\in A$ implies $x\in A$. Hence the enlarged sets
cover $A$. A finite subcover restricts to a finite cover of $A\cap K$
by finite unions of the original sets. Thus $A\cap K$ is compact.

The intersection of two compact saturated sets has compact trace on
the Hausdorff space $K$ and only finitely many other points. It is
therefore compact. $\blacksquare$
