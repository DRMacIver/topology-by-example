---
value: true
status: lean
lean: TopologyByExample.DoubleStar.contractible
---
First send each terminal to its leaf, keeping the other positions
fixed. Next send every position on an arm to its edge, keeping the
centre fixed. Call these maps $f$ and $g$, choosing the first copy of
each image position. Both are continuous since they preserve the
relations defining the open sets.

Every neighbourhood of $f(x)$ contains both $x$ and $g(x)$.
Every neighbourhood of the first central point contains $g(x)$.
Thus the identity, $f$, $g$ and the constant central map are
successively homotopic. Indeed, if every neighbourhood of $a(x)$
contains $b(x)$ for two continuous maps, the homotopy equal to $a$
at time zero and $b$ at every positive time is continuous. $\blacksquare$
