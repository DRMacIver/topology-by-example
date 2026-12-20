---
name: Testing implications between the $\alpha$-properties on countable spaces
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, countable, t2, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.frechet_test_iff
---
## Statement

For any two of the properties [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md), [$\alpha_3$](../properties/alpha-3.md)
and [$\alpha_4$](../properties/alpha-4.md), the implication from the
first to the second holds in all spaces if it holds in all
[countable](../properties/countable.md) [Hausdorff](../properties/t2.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) spaces.

## Proof

Suppose the implication fails. A point $x$ and countably many sets
converging to $x$ witness the failure of the conclusion. Restrict to
their union together with $x$. Each of the five properties passes to
subspaces, since an amalgamating set lies in the union of the given
sets and convergence to a point of the subspace is unchanged. Thus
the resulting countable space still witnesses the failure.

On this countable set isolate all points other than $x$. Declare a
set containing $x$ open if it contains all but finitely many points
of each set originally converging to $x$. This defines a topology,
since two finite sets have finite union and the condition is preserved
by enlarging the set. Every original neighbourhood of $x$ is now open.
Hence the convergent sets at $x$ are exactly the same in both topologies.

Every isolated singleton is clopen, so the space is Hausdorff.
If $x$ belongs to the closure of a set $S$ missing $x$, its complement
is not open. Thus some set converging to $x$ meets $S$ in infinitely
many points. Enumerating these points without repetition gives a
sequence from $S$ converging to $x$. This proves the Fréchet–Urysohn
property, since at all other points the assertion is immediate.

No infinite set converges to an isolated point. The hypothesis
therefore still holds everywhere, while the same family at $x$
still violates the conclusion. $\blacksquare$
