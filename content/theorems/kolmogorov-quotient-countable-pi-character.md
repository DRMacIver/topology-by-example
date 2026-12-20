---
name: Countable π-character and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countable-pi-character
status: lean
lean: TopologyByExample.KolmogorovQuotient.countablePiCharacter_iff
---
## Statement

A space has [countable π-character](../properties/countable-pi-character.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
does.

## Proof

The projection is open and surjective, and every open set is a
union of fibres. Thus taking images sets up an inclusion-preserving
bijection on open sets, with inverse given by taking preimages.
It matches the open neighbourhoods of $x$ with those of its
image and preserves nonemptiness. Under this correspondence a
countable local π-base on either side gives one on the other. $\blacksquare$
