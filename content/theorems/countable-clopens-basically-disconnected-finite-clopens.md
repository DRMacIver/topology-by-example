---
name: A countable clopen algebra on a basically disconnected space is finite
kind: general
concerns: {properties: [countably-many-clopen-sets, basically-disconnected]}
status: lean
lean: TopologyByExample.CountablyManyClopenSets.finite_clopens
---
## Statement

If a [basically disconnected](../properties/basically-disconnected.md)
space $X$ has [countably many clopen sets](../properties/countably-many-clopen-sets.md),
then it has only finitely many.

## Proof

Suppose the family $\mathcal C$ of clopen sets of $X$ is countably
infinite. Give $\{0,1\}$
the discrete topology and send $x$ to the point of $\{0,1\}^{\mathcal C}$
whose coordinate at $C$ is $1$ precisely when $x\in C$. Each coordinate
is continuous because $C$ is clopen. The cube is
[metrizable](countable-power-metrizable.md) since $\mathcal C$ is countable,
hence [perfectly normal](metrizable-implies-perfectly-normal.md) and Hausdorff.

Basic disconnectedness gives
[strong zero-dimensionality](basically-disconnected-implies-strongly-zero-dimensional.md)
and the [F-space property in the zero-set sense](basically-disconnected-implies-zero-set-f-space.md).
The map therefore has [finite image](countable-clopens-zero-set-f-space-finite-images.md).
Every $C\in\mathcal C$ is the inverse image of a subset of that finite
image, contradicting the infinitude of $\mathcal C$. $\blacksquare$
