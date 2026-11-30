---
name: Is the countable power of the Franklin–Rajagopalan space normal?
origin: here
literature_search: "By a theorem of Zenor and Nagami the question is equivalent to the normality of every finite power of the Franklin–Rajagopalan space; we have not found the question for these finite powers in the literature."
status: open
studies: [separation]
properties: [normal]
cells:
  - {space: franklin-rajagopalan-power, property: normal}
  - {space: franklin-rajagopalan-power-plus-compactification, property: normal}
notes: [notes/separation-study/parcels/franklin-rajagopalan.md]
lean:
  - declaration: TopologyByExample.FranklinRajagopalan.instNormalSpace
    statement: "The Franklin–Rajagopalan space is normal."
  - declaration: TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
    statement: "The countable power of the Franklin–Rajagopalan space is not completely normal."
  - declaration: TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint_iff
    statement: "The disjoint sum of the countable power of the Franklin–Rajagopalan space with the one-point compactification of the rational sequence topology is normal if and only if the countable power is normal."
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 18 (Przymusiński), Theorem 6.1, p. 814", note: "Zenor and Nagami: a countable product of completely regular spaces all of whose finite subproducts are normal is normal if and only if it is countably paracompact"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, pp. 133–134", note: "the Franklin–Rajagopalan space, and its normality"}
---
## Statement

Is the [countable power](../spaces/franklin-rajagopalan-power/index.md) $X^{\mathbb{N}}$
of the [Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md) $X$
[normal](../properties/normal.md)?

## What is known

The space $X$ is [normal](../spaces/franklin-rajagopalan-space/normal.md). The power
$X^{\mathbb{N}}$ is completely regular and countably compact, but it is
[not completely normal](../spaces/franklin-rajagopalan-power/completely-normal.md),
and so not perfectly normal.

A space is *countably paracompact* if for every decreasing sequence
$F_0 \supseteq F_1 \supseteq \cdots$ of closed sets with empty intersection there
are open sets $U_n \supseteq F_n$ whose closures have empty intersection. A
countably compact space is countably paracompact: such a sequence has some
$F_m = \emptyset$, so $U_n = X$ for $n < m$ and $U_n = \emptyset$ for $n \ge m$ will
do. By a theorem of Zenor and Nagami, a countable product of completely regular
spaces all of whose finite subproducts are normal
is normal if and only if it is countably paracompact. Each finite power $X^n$ is
homeomorphic to a closed subspace of $X^{\mathbb{N}}$ (fix a point in the other
coordinates), and [closed subspaces of normal spaces are normal](../theorems/closed-subspace-normal.md).
So $X^{\mathbb{N}}$ is normal if and only if every finite power $X^n$ is normal,
and the first open case is the square $X \times X$.

The disjoint sum of $X^{\mathbb{N}}$ with the
[one-point compactification of the rational sequence topology](../spaces/rational-sequence-compactification/index.md)
is normal exactly when $X^{\mathbb{N}}$ is, since the compactification is compact
and Hausdorff, so [normal](../theorems/compact-t2-implies-normal.md), and
[a disjoint sum is normal iff both summands are](../theorems/sum-normal.md). So the
same question decides
[that space's normality](../spaces/franklin-rajagopalan-power-plus-compactification/index.md).

## What we tried

The following is our own working, checked by hand but not formally verified.

The countable power $\omega_1^{\mathbb{N}}$ of the first uncountable ordinal is
[normal](../spaces/omega-one-power/normal.md). The proof embeds it in a compact
space of sequences, and shows that two closed sets whose closures there meet must
themselves meet. For this it chooses points alternately from the two sets so that
they converge to a common point. The coordinates that approach the added top point
are kept between consecutive terms of an increasing sequence of ordinals.

In $X^{\mathbb{N}}$, in the notation of the
[Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md), the
same construction controls the coordinates that are indices, but not those that are
natural numbers. The natural-number coordinates can be made to leave every set
$D_\alpha$ and to be distinct, so that every limit of them is an index at least the
supremum $\sigma$ of the bounds. But nothing forces them into $C_\sigma$: each
$C_\delta$ is only almost contained in $C_\sigma$, with exceptions that depend on
$\sigma$, and $\sigma$ is not known when the points are chosen. So the points taken
from the two sets may converge to different indices. We found neither a proof that
the power is normal nor a counterexample.

## Why it matters here

The answer decides no combination of the separation axioms: the countable power
is completely regular and not completely normal, and both combinations of this
with normality or its failure are realised by other examples. It settles whether
the power, and its sum with the one-point compactification, are normal.
