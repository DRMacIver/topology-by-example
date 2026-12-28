---
value: true
status: lean
lean: TopologyByExample.OrdinalCorner.completelyBaire
---
Let $F$ be closed, $U$ a nonempty relatively open subset of $F$ and
$V_n$ dense open subsets of $F$. Each relatively open set is upper in
the coordinatewise order on $F$. If $F$ contains the corner, the corner
therefore lies in $U$ and every $V_n$.

Otherwise choose $x_n\in U\cap V_0\cap\cdots\cap V_n$.
Pass to a subsequence nondecreasing in both coordinates. Indeed, in
each coordinate in turn, one can repeatedly choose a least value
among the remaining terms and continue beyond its index.

The pair $x$ of coordinate suprema of this subsequence lies in the
rectangle, since both endpoints have uncountable cofinality. The
subsequence converges to $x$, since each strict final ray containing
a coordinate supremum eventually contains that coordinate. Thus $x\in F$.
By upperness $x$ lies in $U$ and all $V_n$. $\blacksquare$
