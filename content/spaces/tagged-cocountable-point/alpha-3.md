---
value: true
status: lean
lean: TopologyByExample.TaggedCocountable.alpha
---
First $L$ has $\alpha_1$. A countably infinite set converging in $L$
cannot converge to an isolated right tag. By the
[neighbourhood description](countable-tightness.md), it has only
finitely many points outside $K$ and its trace on $K$ converges
to the corresponding $x$. For countably many such sets with a common
limit, apply [$\alpha_1$ in $K$](../reals-cocountable-point/alpha-1.md) to their
traces. The resulting set converges to the given point in $L$ and
contains all but finitely many points of each original set.

Now apply the [argument for the upper Scott chain](../negative-split-chain/alpha-3.md).
At points of $T$ use a decreasing countable neighbourhood base.
At points of $L$, infinitely many infinite traces on $T$ suffice
by taking their union. Otherwise apply $\alpha_1$ to a tail of
infinite traces on $L$. $\blacksquare$
