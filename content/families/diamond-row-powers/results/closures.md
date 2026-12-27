---
name: 'Closures of countable sets in finite powers'
order: 7
status: lean
lean: TopologyByExample.DiamondRows.Construction.finite_closure
when: [finite]
---
## Statement

The closure of every countable set in a finite power of $X_C$ is
countable.

## Proof

A countable set of rows is supported on countably many columns, since
the support of each row is bounded in $\omega_1$. Its closure still
vanishes outside these columns, by continuity of evaluation. An
uncountable closure would contradict the
[splitting property](columns.md).

In a finite power take the countable closure of each projection of the
given set. The product of these closures is closed, contains the set
and is countable. $\blacksquare$
