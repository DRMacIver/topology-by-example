---
name: 'Size tests on the discrete complement'
order: 13
when: [carrier]
status: lean
lean: TopologyByExample.OrdinalPatches.System.Carrier.large_tests
---
## Statement

For a closed carrier $A$, every uncountable subset meets some
patch infinitely often if and only if $\Omega\setminus A$ is
countable. The topology on $X(K)$ is ordinary if and only if
$\Omega\setminus A$ is finite.

## Proof

*From a countable complement.* Every uncountable set has
infinite intersection with $A$, so has an accumulation point
in this [countably compact summand](carrier.md).
Apply the [accumulation test](accumulation.md).

*To a countable complement.* The complement meets each patch
in at most one point and so cannot be uncountable.

*From a finite complement.* The complement is ordinarily
open and finite in a Hausdorff space, so its points are
isolated in the ordinary topology. Also $A$ is ordinarily
open. Each patch is now an ordinary neighbourhood at its
endpoint, giving [agreement of topologies](ordinary.md).

*To a finite complement.* In the ordinary topology the
[closed discrete complement](carrier.md) is countably compact
as a closed subset of $\Omega$. A countably compact discrete
space is finite. $\blacksquare$
