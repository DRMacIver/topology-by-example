---
name: Hurewicz finite powers of ultraconnected spaces
kind: implication
hypotheses: [ultraconnected, hurewicz]
conclusion: omega-hurewicz
status: lean
lean: TopologyByExample.SelectionPrinciples.omegaHurewicz_of_ultraconnected
lean_proof: TopologyByExample.SelectionPrinciples.omegaHurewicz_of_ultraconnected h1 h2
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md)
[Hurewicz](../properties/hurewicz.md) space is
[Hurewicz in all finite powers](../properties/omega-hurewicz.md).

## Proof

For $X$ empty all its finite powers are finite. Otherwise, pull a sequence of
open covers of $X^k$ back to $X$ along the diagonal map, retaining the
original labels. Use [indexed Hurewicz selection](hurewicz-indexed-selections.md)
to choose finitely many labels at each step so that every constant tuple
is covered in every sufficiently late round.

For a tuple $t$, let $z$ be a
[common specialization](ultraconnected-lindelof-implies-omega-lindelof.md)
of its coordinates. Every open neighbourhood of the constant tuple at $z$
contains $t$, as one sees first for basic open boxes. The same choices
therefore cover $t$ in every sufficiently late round. $\blacksquare$
