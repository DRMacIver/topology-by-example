# A set of 35 properties containing a copy of βℕ

**Of the sets of 35 we found, this is the closest to being a full cube. It lacks two spaces.** Neither is known to exist in ZFC,
and neither has been ruled out. The results below give necessary conditions on any solution.

Take the [34-cube with countable tightness](../tight-h34.json), drop
[countable tightness](../../../content/properties/countable-tightness.md) and add
[pseudoradial](../../../content/properties/pseudoradial.md) and
[containing a copy of βℕ](../../../content/properties/contains-beta-nat.md). Replacing quasi-sober by well-filtered, or
countable extent by limit point compactness or a closed discrete subset of size continuum, gives the six versions
under `contains-beta-nat` in [swaps35.json](../swaps35.json). The claims below are for the version with quasi-sober and
countable extent.

## A common face of sixty candidate cubes

We can also start from any of the [sixty orbit cubes](../torsion.md#sixty-projections-of-one-family).
Drop radiality and add the same two properties. Keep pseudoradiality true and
the presence of a copy of βℕ false. Every assignment to the other 33 properties
is then realised. In the [orbit construction](../orbit-h34.json), omit the summand
for radiality. The remaining summands, the marker and the Euler corrections all
have the two required values. Both values are preserved under finite disjoint sums.

The [replay](../../../tests/test_torsion_faces.py) checks these 60 faces, one for
each choice of the diagonal, sobriety, extent and density or weight coordinates.
It gives no conclusion for the other three choices of the two fixed signs.
The six original sets of 35 above occur among these sixty.

## The two missing spaces

The *neutral* value of a property is true, except for the H-space property, having an isolated point and
containing a copy of βℕ, where it is false. Two of the 35 properties, the homeomorphism fixed point property and
vanishing Euler characteristic, are treated separately, which leaves 33. If ZFC proves that both spaces below exist, the
35 properties form a full cube. This is a paper claim, checked separately. Each space must be
connected and have the neutral value at each of the 33 properties except the one named.

| Space | Exception | It must in particular have |
|---|---|---|
| (a) | not pseudoradial | no copy of βℕ, k₂, α₄, coherent, semiregular, density at most 𝔠, countable π-character, finitely many orbits |
| (b) | contains a copy of βℕ | pseudoradial, k₂, α₄, coherent, semiregular, density at most 𝔠, countable π-character, finitely many orbits |

## Restrictions on (b)

A [count of regular open sets inside each orbit](dense-beta.md) shows that
every copy of βℕ must be non-dense. Semiregularity and the finite orbit
condition also force uncountable π-weight, hence nonseparability given the
countable π-character. In addition, the
[Kolmogorov quotient bound](../../../content/theorems/kolmogorov-quotient-orbit-bound.md)
rules out $R_0$ since finite dimension is required. Indeed, an embedded
copy of βℕ would yield $2^{\mathfrak c}$ distinguishable points.

These restrictions and the analysis of the chain space were added by
Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.

## What is known

| Space | Assumption | Result | Status |
|---|---|---|---|
| (a) | 𝔰 < 𝔟 | [it exists](not-pseudoradial.md) | Lean |
| (a) | CH | [a criterion, and a partial exclusion](not-pseudoradial-ch.md) for spaces built by it; undecided | Lean |
| (b) | none | the [chain space](chain-properties.md) contains βℕ and is pseudoradial, α₁, Baire and pseudocompact with countable π-weight. It fails semiregularity and has infinitely many orbits | Lean |
| (b) | CH | [a space with five orbits](five-orbits-ch.md) that is not coherent | Lean |
| (b) | CH | [a coherent space](coherent-ch.md) with infinitely many orbits when built from βℕ | Lean |

The [Lean results](../../deferred-proofs/beta-cubes.md) include the two constructions for (b) under CH and their
marked products. Each product has one known obstruction, coherence or the
finite orbit condition respectively. The compact-open group condition is
undetermined. Every other required sign is verified. For (a) the case
𝔟 ≤ 𝔰 is open, including CH.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
The common-face calculation was added by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
The formalisation update was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
