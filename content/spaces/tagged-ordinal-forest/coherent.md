---
value: true
status: lean
lean: TopologyByExample.TaggedForest.coherent
---
## Proof

Each point of $L$ has an open neighbourhood containing at most three
points outside $K$. For a comparison point $c_{xy}$ take
$K\cup\{a_x,b_y,c_{xy}\}$, for a tag adjoin just that tag to $K$,
and for an original point take $K$. A compact set therefore meets
$L\setminus K$ in a finite set.

For a compact saturated set $A$ in $L$ the trace $A\cap K$ is saturated
in $K$. It is also compact. Suppose it is nonempty and take an open
cover of it in $K$. Enlarge each member $U$ by all right tags $b_y$,
all $a_x$ with $x\in U$ and all $c_{xy}$ with $x\in U$. These sets
are open in $L$ and cover $A$, since if $a_x$ or $c_{xy}$ belongs to
$A$, then saturation puts $x$ in $A$. A finite subcover now restricts
to the desired finite subcover of the trace.

Thus the intersection of two compact saturated sets in $L$ consists
of a compact part in $K$, by [coherence of the forest extension](../ordinal-forest-chain/coherent.md),
and finitely many additional points. In $X$, a compact saturated set
has compact saturated trace on the closed subspace $L$. The remaining
part of any intersection is compact because $T$ is [Noetherian](../nat-top-scott/noetherian.md).
$\blacksquare$
