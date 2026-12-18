---
name: Finite lower Vietoris hyperspaces preserve second countability
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.second-countable, result.second-countable]
status: lean
lean: TopologyByExample.FiniteLower.secondCountable
lean_proof: 'fun h ↦ @TopologyByExample.FiniteLower.secondCountable X _ h'
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
of a [second countable](../properties/second-countable.md) space is
second countable.

## Proof

Given a countable basis $\mathcal B$ of $X$, the sets $H(B)$ for
$B\in\mathcal B$ form a subbasis. Indeed, for each open $U$ we have
$$H(U)=\bigcup\{H(B):B\in\mathcal B,\ B\subseteq U\}.$$
Finite intersections of members of this countable subbasis give a
countable basis. $\blacksquare$
