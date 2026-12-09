---
name: One-point compactification reflects containing a copy of beta N
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.contains-beta-nat, arg1.contains-beta-nat]
status: lean
lean: TopologyByExample.onePoint_containsBetaNat_reflects
---
## Statement

If the one-point compactification $X^+$ [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md), then so does $X$.

## Proof

The space $\beta\mathbb{N}$ contains two disjoint copies of itself, the closures of the even and odd natural numbers. Any embedding $\beta\mathbb{N} \hookrightarrow X^+$ must map at least one of these two copies into $X^+ \setminus \{\infty\} = X$, giving an embedding $\beta\mathbb{N} \hookrightarrow X$. $\blacksquare$
