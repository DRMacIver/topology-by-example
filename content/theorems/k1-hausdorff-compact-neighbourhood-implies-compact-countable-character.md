---
name: 'Compact sets of countable character in $k_1$-Hausdorff spaces with a compact neighbourhood'
kind: implication
hypotheses: [k1-hausdorff, ~nowhere-locally-compact]
conclusion: has-compact-set-of-countable-character
status: lean
lean: TopologyByExample.CompactTests.KOneHausdorff.compactCountableCharacter
---
## Statement

Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md) space in which
[some point has a compact neighbourhood](../properties/nowhere-locally-compact.md)
has a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md).

## Proof

Take a compact set $K$ with nonempty interior. By the $k_1$-Hausdorff
condition $K$ is Hausdorff, hence [R₁](t2-implies-r1.md). The
[construction for R₁ spaces](r1-compact-neighbourhood-implies-compact-countable-character.md)
only uses R₁ on $K$ itself. Shrinking inside its interior gives a
nonempty compact intersection with a countable neighbourhood base
open in the ambient space. $\blacksquare$
