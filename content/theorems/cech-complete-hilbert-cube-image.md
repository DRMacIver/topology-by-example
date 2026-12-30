---
name: A compact test for Hilbert cube images of Čech-complete spaces
kind: general
concerns: {properties: [cech-complete, scattered, countable-type]}
status: lean
lean: TopologyByExample.Independence.not_scattered_iff_compact_cube
---
## Statement

A [Čech-complete](../properties/cech-complete.md) space $X$ is
nonscattered if and only if there exist a continuous map
$f:X\to [0,1]^{\mathbb N}$ and a compact subset $K$ of
[countable outer character](../properties/countable-type.md)
such that $f(K)=[0,1]^{\mathbb N}$.

Surjectivity on $X$ alone would not suffice. For example, a discrete
space of size continuum maps onto the cube.

## Proof

If $X$ is nonscattered, take a compact subset $L$ that
[maps onto Cantor space](cech-complete-compact-cantor-surjection.md).
Partition its output bits into countably many infinite lists.
Reading each list as binary digits after the binary point gives a
continuous surjection of Cantor space onto the Hilbert cube. Compose
and [extend from $L$ to $X$](tietze-extension-compact-subspaces.md).
Čech completeness gives [countable type](cech-complete-implies-countable-type.md),
so $L$ lies in a compact set $K$ of countable outer character.

Conversely, if $X$ were [scattered](../properties/scattered.md), so
would be $K$ and hence [its Hausdorff image](compact-scattered-hausdorff-image.md).
The cube has no isolated points. $\blacksquare$
