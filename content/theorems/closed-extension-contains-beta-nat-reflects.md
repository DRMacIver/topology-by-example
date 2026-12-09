---
name: A closed extension reflects containing a copy of beta N
kind: transfer
operator: closed-extension
clauses:
  - [~result.contains-beta-nat, arg1.contains-beta-nat]
status: lean
lean: TopologyByExample.closedExtension_containsBetaNat_reflects
---
## Statement

If the closed extension $X^*$ [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md), then so does $X$.

## Proof

The Stone–Čech compactification $\beta\mathbb{N}$ contains two disjoint copies of itself (the closures of the even and odd integers). Under any embedding $\beta\mathbb{N} \hookrightarrow X^*$, at least one of these two copies avoids the added point and therefore embeds into $X$. $\blacksquare$
