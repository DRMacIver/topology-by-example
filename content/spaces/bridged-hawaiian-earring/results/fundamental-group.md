---
name: A free factor of countably infinite rank
status: lean
lean: TopologyByExample.LineBridges.BridgedEarring.calculation
---
## Statement

Let $E$ denote the original earring and $X$ the bridged earring.
At any basepoint the fundamental group of $X$ is
$$
\pi_1(X)\cong\pi_1(E)*F(\mathbb N).
$$
In degree one,
$$
H_1(X;\mathbb Z)\cong H_1(E;\mathbb Z)\oplus
\bigoplus_{\mathbb N}\mathbb Z.
$$

Both groups are uncountable already on the original factors. See the
[fundamental group](../../hawaiian-earring/results/fundamental-group.md)
and [first homology](../../hawaiian-earring/results/integral-homology.md)
of the earring.

## Proof

The original [earring is path connected](../../hawaiian-earring/path-connected.md).
Each of the countably many bridges adds one free generator
by the [fundamental group splitting](../../../theorems/line-bridges-free-product.md)
and one infinite cyclic summand by the
[homology splitting](../../../theorems/line-bridges-split-homology.md).
$\blacksquare$
