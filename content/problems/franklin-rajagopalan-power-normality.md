---
name: Is the countable power of the Franklin–Rajagopalan space normal?
origin: here
literature_search: "By a theorem of Zenor and Nagami the question is equivalent to the normality of every finite power of the Franklin–Rajagopalan space; we have not found the question for these finite powers in the literature."
status: solved-here
settled_by: The countable power of the Franklin–Rajagopalan space is normal in ZFC, since two disjoint closed subsets of it have disjoint closures in the countable power of its one-point compactification.
studies: [separation, connectedness-separation-covering, other-properties]
properties: [normal]
cells:
  - {space: franklin-rajagopalan-power, property: normal}
  - {space: franklin-rajagopalan-power-plus-compactification, property: normal}
notes: [notes/separation-study/parcels/franklin-rajagopalan.md]
lean:
  - declaration: TopologyByExample.FranklinRajagopalanPower.instNormalSpace
    statement: "The countable power of the Franklin–Rajagopalan space is normal."
  - declaration: TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint
    statement: "The disjoint sum of the countable power of the Franklin–Rajagopalan space with the one-point compactification of the rational sequence topology is normal."
  - declaration: TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
    statement: "The countable power of the Franklin–Rajagopalan space is not completely normal."
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 18 (Przymusiński), Theorem 6.1, p. 814", note: "Zenor and Nagami: a countable product of completely regular spaces all of whose finite subproducts are normal is normal if and only if it is countably paracompact"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, pp. 133–134", note: "the Franklin–Rajagopalan space, and its normality"}
---
## Statement

Is the [countable power](../spaces/franklin-rajagopalan-power/index.md) $X^{\mathbb{N}}$
of the [Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md) $X$
[normal](../properties/normal.md)?

## What is known

It is [normal](../spaces/franklin-rajagopalan-power/normal.md), with no hypothesis
beyond ZFC, although it is
[not completely normal](../spaces/franklin-rajagopalan-power/completely-normal.md).
Let $X^*$ be the one-point compactification of $X$, with new point $\infty$. Two
disjoint closed subsets $A$ and $B$ of $X^{\mathbb{N}}$ have disjoint closures in
the compact Hausdorff space $(X^*)^{\mathbb{N}}$, as follows. Take a point $p$ of
$(X^*)^{\mathbb{N}}$. For each index $\delta$, replacing every coordinate $\infty$
of $p$ by $\delta$ gives a point of $X^{\mathbb{N}}$ that misses $A$ or misses $B$.
So for one of the two sets, say $A$, this happens for a stationary set of indices
$\delta$. Fodor's pressing-down lemma and the result that
[coordinates outside a compact set lie in one basic set](../spaces/franklin-rajagopalan-space/results/coordinates-avoiding-compact-set.md)
then show that [$p$ is not in the closure of $A$](../spaces/franklin-rajagopalan-power/results/closures-in-compactification-power.md)
(stationary sets of indices are defined there).

In particular every finite power $X^n$, being homeomorphic to a closed subspace of
$X^{\mathbb{N}}$ (fix a point in the remaining coordinates; singletons in $X$ are closed,
since $X$ is [Hausdorff](../spaces/franklin-rajagopalan-space/t2.md)), is normal, since
[closed subspaces of normal spaces are normal](../theorems/closed-subspace-normal.md).

The
[disjoint sum of $X^{\mathbb{N}}$ and the one-point compactification of the rational sequence topology](../spaces/franklin-rajagopalan-power-plus-compactification/index.md)
is normal if and only if $X^{\mathbb{N}}$ is, since the
[one-point compactification of the rational sequence topology](../spaces/rational-sequence-compactification/index.md)
is compact and Hausdorff, hence [normal](../theorems/compact-t2-implies-normal.md),
and [a disjoint sum is normal if and only if both summands are](../theorems/sum-normal.md). This
settles [that space's normality](../spaces/franklin-rajagopalan-power-plus-compactification/index.md).

## Why it matters here

The answer decides no combination of separation properties in
[connectedness under separation and covering conditions](../slices/connectedness-separation-covering.md):
the countable power is
completely regular and not completely normal, and both combinations with normality
or its failure are already realised by other examples. It settles whether
[the countable power of the Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-power/index.md)
and its
[disjoint sum with the one-point compactification of the rational sequence topology](../spaces/franklin-rajagopalan-power-plus-compactification/index.md)
are normal.
