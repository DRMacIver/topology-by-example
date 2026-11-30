---
value: true
status: lean
lean: TopologyByExample.AlexandroffPlank.functionallyHausdorffSpace
---
The product $P$ is compact, as a product of the
[compact](../omega-one-plus-one/compact.md) space $[0, \omega_1]$ and the compact interval $J$,
and Hausdorff, as both factors are. So it is normal, since
[compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md), and by
Urysohn's lemma any two distinct points $u, v$ of $P$ are separated by a continuous function
$f : P \to [0, 1]$ with $f(u) = 0$ and $f(v) = 1$, the points being closed.

Every open set of $P$ is open in $X$, so the identity map from $X$ to $P$ is continuous, and
$f$ is continuous on $X$ as well. So the continuous functions on $X$ separate its points.
$\blacksquare$
