---
name: Closed points in countably metacompact T₀ spaces without converging injections
kind: implication
hypotheses: [t0, countably-metacompact, ~has-nontrivial-convergent-sequence, ~empty-space-property]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.hasClosedPoint_of_countablyMetacompact_noSequence
---
## Statement

Every nonempty [$T_0$](../properties/t0.md)
[countably metacompact](../properties/countably-metacompact.md) space
with no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has a [closed point](../properties/has-closed-point.md). In fact each
point specialises to a closed point.

## Proof

In a countably metacompact space each singleton closure is countably
compact. Indeed, extend a countable open cover of $\overline{\{x\}}$
by its open complement, using ambient open sets. Take a point-finite
open refinement. Every member meeting $\overline{\{x\}}$ contains $x$,
so finitely many original sets suffice.

If $\overline{\{x\}}$ contains no closed point, start at $x$ and
repeatedly choose a different point in the closure of the preceding
singleton. By $T_0$ the singleton closures decrease strictly. Countable
compactness gives a point in their intersection. Every neighbourhood
of this point contains every term of the sequence, contradicting the
absence of injective convergent sequences. $\blacksquare$
