---
name: A continuous injection for a Ψ-space of branches
kind: general
concerns: {properties: [submetrizable]}
status: lean
lean: TopologyByExample.PsiPartitions.branches.continuous_injection
---
## Statement

Let $T\subseteq 2^{\mathbb N}$. The [Ψ-space](../families/psi-spaces/index.md)
of the branches in $T$ admits a continuous injection into the square of
[Cantor space](../spaces/cantor-set/index.md).

## Proof

For the first coordinate send the tip of a branch to that branch.
Send each finite string to an infinite extension of the string,
giving unused natural numbers arbitrary labels. Along the successive
prefixes of a branch the labels converge to that branch, so this
coordinate is continuous.

For the second coordinate send each natural number $n$ to the
characteristic function of $\{n\}$ and every tip to the constant
zero function. Each bit tests membership in a clopen singleton, so
this coordinate too is continuous. It distinguishes each natural
number from every other point, and the first coordinate distinguishes
the tips from each other. $\blacksquare$
