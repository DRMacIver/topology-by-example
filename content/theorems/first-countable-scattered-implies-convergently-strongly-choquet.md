---
name: Every first countable scattered space is convergently strongly Choquet
kind: implication
hypotheses: [first-countable, scattered]
conclusion: convergently-strongly-choquet
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.of_scattered
---
## Statement

Every [first countable](../properties/first-countable.md)
[scattered](../properties/scattered.md) space is
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

Use the [rank strategy for scattered spaces](scattered-implies-strongly-choquet.md).
Give each point $x$ its rank $r(x)$ in the successive removal of isolated
points. Choose an open neighbourhood $W_x$ in which every point other
than $x$ has smaller rank. Also choose a decreasing open neighbourhood
base $(B_n(x))_{n\in\mathbb N}$ at each $x$.

At inning $n$ reply to $x_n\in U_n$ with
$$V_n=U_n\cap W_{x_n}\cap B_n(x_n).$$
Choose $k$ for which $r(x_k)$ is least among the ranks of all the marks.
Every subsequent mark belongs to $W_{x_k}$, so it must equal $x_k$.
By nesting, $x_k$ belongs to every $U_n$. For every $n\ge k$ we have
$U_{n+1}\subseteq B_n(x_k)$, so each neighbourhood of $x_k$ contains
some $U_m$. $\blacksquare$

## Notes

In particular every second countable scattered space is quasi-Polish.
It is [first countable](second-countable-implies-first-countable.md)
and [T₀](scattered-implies-t0.md), so the
[game characterisation](second-countable-t0-convergently-strongly-choquet-implies-quasi-polish.md)
applies. Examples include the
[irregular lattice](../spaces/irregular-lattice/index.md), a Hausdorff
space that fails regularity, and the [two-limit row fan](../spaces/multi-fan/index.md),
a compact T₁ space that fails local compactness.
