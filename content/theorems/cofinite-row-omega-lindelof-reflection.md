---
name: A cofinite row extension reflects $\omega$-Lindelöfness
kind: transfer
operator: cofinite-row
clauses:
  - [~result.omega-lindelof, arg1.omega-lindelof]
status: lean
lean: TopologyByExample.CofiniteRow.omegaLindelof
---
## Statement

If the [cofinite row extension](../operators/cofinite-row.md) of $X$
is [$\omega$-Lindelöf](../properties/omega-lindelof.md), so is $X$.

## Proof

Given an $\omega$-cover of $X$, adjoin the entire row to every member.
These enlarged sets are proper open subsets of the extension, and
every finite set lies in one of them since its trace on $X$ lies in an
original member. Take a countable $\omega$-subcover and restrict it
to $X$. $\blacksquare$
