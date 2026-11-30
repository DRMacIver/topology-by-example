---
name: A countable power is discrete iff the space has at most one point
kind: transfer
operator: countable-power
clauses:
  - [~result.discrete, arg1.subsingleton]
  - [result.discrete, ~arg1.subsingleton]
status: lean
lean: TopologyByExample.discreteTopology_pi_nat_iff
lean_proof: '⟨TopologyByExample.discreteTopology_pi_nat_iff.1, TopologyByExample.discreteTopology_pi_nat_iff.2⟩'
---
## Statement

$X^{\mathbb{N}}$ is [discrete](../properties/discrete.md) if and only if $X$ [has at most one point](../properties/subsingleton.md).

## Proof

*If $X$ has at most one point.* Then $X^{\mathbb{N}}$ has at most one point: it is empty if $X$ is, and otherwise it consists of the one constant sequence. A space with at most one point is discrete.

*If $X^{\mathbb{N}}$ is discrete.* Suppose that $X$ has two distinct points $a$ and $b$. Let $\bar{a}$ be the constant sequence with value $a$. Every open set $W$ containing $\bar{a}$ contains a basic open set $\prod_n U_n$ containing $\bar{a}$, with each $U_n$ open in $X$ and $U_n = X$ for all $n$ from some $m$ on. The sequence that is $a$ in the coordinates $n < m$ and $b$ in the others lies in $\prod_n U_n$, so in $W$, and differs from $\bar{a}$. So $\{\bar{a}\}$ is not open, a contradiction. $\blacksquare$
