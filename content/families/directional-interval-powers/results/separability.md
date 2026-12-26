---
name: 'The separability criterion'
status: lean
lean: TopologyByExample.DirectionalInterval.separable_iff
order: 19
---
## Statement

The power $D^I$ is separable if and only if $|I|\le\mathfrak c$.

## Proof

*If $|I|\le\mathfrak c$.* Assign distinct binary sequences to
the indices. The rationals in the [ordinary interval](central-cube.md)
give a countable dense set $E$ in $D$. For each natural number $n$
and each function $\{0,1\}^n\to E$, form the point of $D^I$ whose
value at each index is determined by the function on the first
$n$ bits of its sequence. These countably many points meet every
nonempty basic open set, since sufficiently long prefixes distinguish
its finitely many restricted indices.

*If $D^I$ is separable.* For each index record the sequence of levels
in that coordinate on a fixed dense sequence in $D^I$. Distinct
indices have distinct records. Otherwise their continuous level
functions would agree on a dense set and hence everywhere, though
they can take different endpoint values. There are only
$\mathfrak c$ sequences of real numbers. $\blacksquare$
