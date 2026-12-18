---
value: true
status: lean
lean: instance
---
Given an open neighbourhood of $p$, retain $B_i$ in every copy in
which it is contained. In the finitely many other copies choose a
regular open neighbourhood of $p$ inside the given trace, by
[semiregularity of the tree](../../families/dyadic-trees/values/semiregular.md).
The union is open. Off $p$ it agrees with the interior of its closure
because punctured copies are open, and it already contains $p$.

At any other point choose a regular open neighbourhood in its copy
missing $p$ and contained in the given neighbourhood. Again the only
possible extra point in the interior of its closure is $p$. But that
closure misses every other punctured copy, and every neighbourhood
of $p$ meets each such copy by connectedness of the tree. Thus these
neighbourhoods are regular open in the bouquet. $\blacksquare$
