---
value: false
status: lean
lean: TopologyByExample.CompactTests.box_not_sequential
---
Identify sequences which agree from some index onwards, and let $q$
be the quotient map. Each class is closed. At a sequence differing
infinitely often from its representative, a box excluding the
representative's value at every differing coordinate misses the class.

Countable intersections of open sets in the quotient are open. Indeed,
let $x$ belong to the preimages $U_n$ of such sets, and choose a box
$\prod_i V_{ni}$ about $x$ inside $U_n$. The box
$\prod_i\bigcap_{n\le i} V_{ni}$ lies in every $U_n$, since a point
in it can be moved into the $n$th box by changing just its first $n$
coordinates. Thus countable subsets of the quotient are closed.

The complement of the class of zero is sequentially closed, since the
image of a sequence in it is a countable closed set missing $q(0)$.
It is not closed, since every box about zero contains a sequence with
all coordinates nonzero. $\blacksquare$
