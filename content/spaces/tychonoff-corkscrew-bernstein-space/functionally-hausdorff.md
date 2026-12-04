---
value: false
status: lean
lean: TopologyByExample.TychonoffCorkscrewBernsteinSpace.not_functionallyHausdorffSpace
---
## Proof

Any continuous function $f : B(X) \to [0, 1]$ restricts along the continuous injection
$v : X \to B(X)$ to a continuous function $f \circ v : X \to [0, 1]$. Because the
[Tychonoff corkscrew is not functionally Hausdorff](../tychonoff-corkscrew/functionally-hausdorff.md),
there exist distinct points $x, y \in X$ with $(f \circ v)(x) = (f \circ v)(y)$ for every such $f$,
so $v(x)$ and $v(y)$ cannot be separated by a continuous map $B(X) \to [0, 1]$. Thus $B(X)$ is not
functionally Hausdorff. $\blacksquare$
