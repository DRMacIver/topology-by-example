---
name: Finite spaces have at most countably many continuous self-maps
kind: implication
hypotheses: [finite]
conclusion: countable-endomorphisms
status: lean
lean: TopologyByExample.countableEndomorphisms_of_finite
---
## Statement

A [finite](../properties/finite.md) space has at most
[countably many continuous self-maps](../properties/countable-endomorphisms.md).

## Proof

On a set of $n$ points there are only $n^n$ functions to itself, including
the unique empty function when $n=0$. $\blacksquare$
