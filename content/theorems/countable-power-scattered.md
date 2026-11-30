---
name: A countable power is scattered iff the space has at most one point
kind: transfer
operator: countable-power
clauses:
  - [~result.scattered, arg1.subsingleton]
  - [result.scattered, ~arg1.subsingleton]
status: lean
lean: TopologyByExample.scatteredSpace_pi_nat_iff
lean_proof: '⟨TopologyByExample.scatteredSpace_pi_nat_iff.1, TopologyByExample.scatteredSpace_pi_nat_iff.2⟩'
---
## Statement

$X^{\mathbb{N}}$ is [scattered](../properties/scattered.md) if and only if $X$ [has at most one point](../properties/subsingleton.md).

## Proof

*If $X$ has at most one point.* Then $X^{\mathbb{N}}$ has at most one point: it is empty if $X$ is, and otherwise it consists of the one constant sequence. In a space with at most one point, every nonempty subset is a single point, which is isolated in it.

*If $X^{\mathbb{N}}$ is scattered.* Suppose that $X$ has two distinct points $a$ and $b$, and let $S$ be the set of sequences all of whose terms are $a$ or $b$. It is nonempty. No point of $S$ is isolated in $S$. Let $x \in S$ and let $W$ be an open set containing $x$. It contains a basic open set $\prod_n U_n$ containing $x$, with each $U_n$ open in $X$ and $U_n = X$ for all $n$ from some $m$ on. Let $y$ agree with $x$ except in the coordinate $m$, where $y_m$ is the one of $a$ and $b$ different from $x_m$. Then $y \in S$, $y \in \prod_n U_n \subseteq W$ and $y \ne x$. So $S$ is a nonempty subset of $X^{\mathbb{N}}$ with no isolated point, a contradiction. $\blacksquare$
