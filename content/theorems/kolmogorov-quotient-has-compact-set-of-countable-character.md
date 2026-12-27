---
name: Nonempty compact sets of countable character and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: has-compact-set-of-countable-character
status: lean
lean: TopologyByExample.KolmogorovQuotient.compactCountableCharacter_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
has [a nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md) if and only if $X$ does.

## Proof

Every open set is a union of classes of topologically indistinguishable
points, so it is the preimage of an open set in the quotient. The quotient
map is continuous and onto. Apply the
[theorem on inducing surjections](has-compact-set-of-countable-character-inducing-surjections.md). $\blacksquare$
