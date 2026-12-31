---
name: A Čech-complete space is nonscattered exactly when a compact subset of countable outer character maps onto the Hilbert cube
kind: general
concerns: {properties: [cech-complete, scattered, countable-type]}
status: lean
lean: TopologyByExample.Independence.not_scattered_iff_compact_cube
---
## Statement

A [Čech-complete](../properties/cech-complete.md) space $X$ is not
[scattered](../properties/scattered.md) if and only if there exist a continuous map
$f:X\to [0,1]^{\mathbb N}$ and a compact subset $K$ of
countable outer character such that $f(K)=[0,1]^{\mathbb N}$. Here
*countable outer character* means that some countable family of open sets containing
$K$ has a member inside every open set containing $K$.

## Proof

If $X$ is not scattered, take a compact subset $L$ that
[maps onto Cantor space](cech-complete-compact-cantor-surjection.md).
Partition its output bits into countably many infinite lists.
Reading each list as binary digits after the binary point gives a
continuous surjection of Cantor space onto the Hilbert cube. Compose
and [extend from $L$ to $X$](tietze-extension-compact-subspaces.md).
Čech completeness gives [countable type](cech-complete-implies-countable-type.md),
so $L$ lies in a compact set $K$ of countable outer character.

Conversely, if $X$ were scattered, so
would be $K$ and hence [its Hausdorff image](compact-scattered-hausdorff-image.md).
The cube has no isolated points, so it is not scattered. $\blacksquare$

It is not enough that $f$ maps $X$ onto the cube. A discrete space of
cardinality continuum is Čech complete and scattered, and it maps onto
the cube. For compact Hausdorff $X$ the forward direction is the
[surjection of a nonscattered compactum onto the cube](nonscattered-compactum-hilbert-cube-image.md).
