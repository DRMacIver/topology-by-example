---
value: true
status: lean
lean: TopologyByExample.StepTip.aspherical
---
No sequence in $X$ converges to $p$. Such a sequence could have no
subsequence converging in $X$, since the subsequence together with
its limit would be a countable compact set, closed by
[metrizability](../step-induced-labels/metrizable.md). But then the
whole range is closed in $X$, since a point outside the range in its
closure would be a subsequential limit. The complement of the range
is a neighbourhood of $p$, a contradiction.

Thus the preimage of $X$ along a path is closed as well as open.
The [path connected](../step-induced-labels/path-connected.md)
subspace $X$ and the singleton $\{p\}$ are the two path components.
Based cubes and homotopies stay in the component of their basepoint,
so the claim follows from [asphericity of $X$](../step-induced-labels/aspherical.md). $\blacksquare$
