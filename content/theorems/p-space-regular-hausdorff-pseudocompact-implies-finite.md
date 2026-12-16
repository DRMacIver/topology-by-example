---
name: 'Pseudocompact regular Hausdorff P-spaces are finite'
kind: implication
hypotheses: [p-space, regular-hausdorff, pseudocompact]
conclusion: finite
status: lean
lean: TopologyByExample.finite_of_pseudo_p
cross_ids:
  pi-base: [T000398]
---
## Statement

Every pseudocompact regular Hausdorff $P$-space is finite.

## Proof

Suppose there are distinct points $x_n$ indexed by the natural numbers.
Every countable set is closed, and clopen sets form a base by regularity
and the $P$-space property. Thus for each $n$ there is a clopen set $V_n$
containing $x_n$ but no other point of the sequence.

Assign to each point the least $n$ with the point in $V_n$, or zero if
there is none. The assignment is locally constant, since fixing membership
in all the $V_n$ imposes only countably many open conditions.
This gives a continuous real function taking every natural number as
a value, contradicting pseudocompactness.
$\blacksquare$
