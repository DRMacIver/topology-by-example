---
name: 'Convergent subsequences in every infinite set of integers'
order: 37
status: lean
lean: TopologyByExample.EscapingTraces.Data.integer_sequences
---
## Statement

Every infinite subset of the integers contains a sequence of
distinct points converging in $Y$.

## Proof

Given an infinite set $S$, choose $i$ with $F_i\cap S$ infinite.
The increasing enumeration of this intersection is a subsequence
of the [convergent enumeration](convergence.md) of $F_i$. $\blacksquare$
