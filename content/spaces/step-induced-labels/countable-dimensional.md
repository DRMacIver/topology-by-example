---
value: true
status: lean
lean: TopologyByExample.StepInduced.countableDimensional
---
Refine the [compact cover](sigma-compact.md) of $E$ as follows.
Start with the singleton consisting of the identity. For a compact
countable-dimensional piece $K$, a rational $r\in[0,1]$ and $a\ne1$,
restrict $K$ to the functions equal to one on $[r,1)$. This is a
closed condition, being the fixed point condition for the
[continuous cutoff](aspherical.md) at $r$. Multiply each remaining
function on the right by $P(a,t)$ with $r\le t\le1$.

On $[r,1)$ the result determines $t$, and cancellation then recovers
the original function. This continuous injection from a compact product
is an embedding. Its image is countable-dimensional, since the interval
is a union of its zero-dimensional rational and irrational subspaces,
and products and subspaces of zero-dimensional spaces are
zero-dimensional. Iterating gives countably many pieces. They cover
$E$ since at each elimination of a last cut one can choose a rational
separator between it and the preceding cut, or zero if there is no
preceding cut.

Finally take a countable subcover of $X$ by
[evenly covered neighbourhoods](aspherical.md), using
[second countability](second-countable.md). Each embeds in $E$
and thus has countable dimension. $\blacksquare$
