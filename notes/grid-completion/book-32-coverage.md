# Example 32: exact coverage after integration of the first sum parcel

Audit date: 1 December 2026. Source: second edition, printed pp.60–62,
including Figure 12. This separates identification of spaces and their chart
properties from additional claims about their embeddings or chosen metrics.
A shared book cross-ID does not discharge the whole collection.

## Item 1

**Spaces covered:** the positive reciprocal set is explicitly homeomorphic to
existing discrete ℕ. Its union with [2,3] has the new row
`reciprocal-sequence-and-interval`, identified with ℕ ⊕ unitInterval; all57
main properties resolve. The closure H∪{0} is the already identified countable
Fort/convergent-sequence space.

**Additional illustration status:** closure H=H∪{0} has now been proved in the
integrated item9 module `ClosureComplementSubsets.closure_reciprocalSet`.
The assertions distinguishing limit point, omega-accumulation point, and
condensation point at0 for H∪[2,3] have not been separately formalized. Nor has
the particular reciprocal sequence's Cauchy/nonconvergence statement yet been
recorded (its carrier topology is discrete, not evidence that this metric is
complete).

## Item 2

**Space covered:** existing Fort harmonic-set homeomorphism, hence existing
countable-successor-ordinal witness [0,ω]. Its full main-property row covers
failure of local connectedness, total separatedness, and failure of extremal
disconnectedness.

**Additional illustrations:** the arbitrary continuous bijection from a
countable discrete space, the displayed irrational-cut separations, and the
specific even-reciprocal closure witness have not been packaged as exact
source statements. They are not additional source-space rows.

## Item 3

**Space covered:** exact alternating range is explicitly homeomorphic to the
existing countable-limit-ordinal witness [0,ω·2), through
ℕ ⊕ OnePoint ℕ. The shared point1 is correctly nonisolated. No new row.

**Additional illustration:** the difference between accumulation of the
sequence's range at0 and convergence/limit-point behaviour of the particular
alternating enumeration has not been separately formalized.

## Item 4

**Space types known, source account unfinished:** every displayed open interval
(1−1/n,1+1/n), n≥1, is a real-line space. The new generic helper `intervalReal`
proves the required interval homeomorphisms, but there is not yet an exact
source-facing result instantiating the family. Their intersection is {1}, an
existing one-point type; the exact infinite intersection and its interior
comparison have not yet been formalized. No new row appears necessary.

## Item 5

**Space covered:** `punctured-open-interval`, with exact identification
(0,½)∪(½,1) ≃ ℝ⊕ℝ and all57 main properties. Its individual intervals are
real-line types and [0,1] is the existing closed-interval type.

**Additional illustrations:** the exact interior/closure/exterior operations,
regular openness of the two pieces but not their union, and the comparison
between closure of an intersection and intersection of closures have not yet
been separately recorded. No such ambient claims appear in the new prose.

## Item 6

**Source account unfinished:** [0,½], [½,1], and their union [0,1] all have the
existing closed-interval type; their intersection {½} has the existing
one-point type. `iccHomeoI` supplies the general affine identification, but
source-specific identifications and the exact set equalities still need
explicit records. The regular-closed and interior-of-union illustrations are
not yet proved as source statements. No new row appears necessary.

## Item 7

**Source account unfinished:** (0,1) and [0,1] have existing real-line and
closed-interval representatives. The open interval homeomorphism is available
in the new helper, but the displayed embeddings into one another (identity
and affine map into [¼,¾]) have not yet been recorded. Their nonhomeomorphism
follows from differing compactness, but there is no dedicated exact source
statement yet. No new row appears necessary.

## Item 8

**Both spaces covered:** `closed-interval-two-points`, with explicit
homeomorphisms from unitInterval⊕Bool to BOTH {0}∪[1,2]∪{3} and
[0,1]∪{2,3}; all57 main properties. Their composite homeomorphism is proved.

**Additional illustration:** failure to extend a homeomorphism between these
subsets to a homeomorphism of ℝ has not been proved. It is not claimed in prose.

## Item 9

**All fourteen subsets accounted for:** exact original A uses Q∩[7,8), including7, and isolated
point4½. The page image and Figure 12 were checked directly; the rational endpoint is included.

The fourteen-set theorem is integrated locally. `ClosureComplementSubsets`
proves the six closure/interior formulas, `ClosureComplementWords` proves that
seven positive words and their complements exhaust all iterations, and
`FourteenRealSubsets` proves all fourteen distinct and the exact cardinality.
The independent review checked every formula, the five-point membership table,
and the negative point distinguishing positive words from complements.

Seven exact identifications are integrated locally: the interior and the interior
of the closure, and the complement of the closed interior, are three real lines;
the closed interior is two closed intervals; the closed interior of the closure
is three closed intervals; its complement is four real lines; and the interior
of the closed interior is the existing two-real-line space. The four new rows
have all 57 properties covered by the sum transfer theorems. Their prose and
homeomorphisms were checked separately, including the omitted endpoint between
the first two intervals in the original interior.

Three further subsets are now integrated locally with all 57 properties: the
complement of the interior of the closed interior (two closed rays and one
closed interval), the complement of the interior of the closure (two closed
rays and two closed intervals), and the complement of the original interior
(two closed rays, one closed interval and an isolated point). Their exact
homeomorphisms and new property proofs passed independent review and a compiled
scratch generated check.

The closure of the original set is integrated locally as
`closure-fourteen-set-example`, with a complete chart row and its exact real
subspace type. The complement of the closure is identified by an explicit
homeomorphism with the existing countable sum of real lines, using the reciprocal
gaps and six other open intervals or rays. These two accounts passed independent
mathematical review, a clean build, lint, full Python tests, generator checks
and the strict site build.

The original set and its complement are now integrated locally, each with all 57
properties. Independent review checked their exact carriers, the open rational
subspace obstruction in A, and the complementary reciprocal-gap sequence at zero.
The scratch generated content check compiled with warnings treated as errors.

Writing c for closure and i for interior, with words applied from right to left,
the complete account is:

| Subset | Canonical space or identifying result |
| --- | --- |
| A | fourteen-set-original |
| cA | closure-fourteen-set-example |
| iA | three-real-lines / interior |
| ciA | two-closed-intervals / closure-interior |
| icA | three-real-lines / interior-closure |
| cicA | three-closed-intervals / closure-interior-closure |
| iciA | punctured-open-interval / interior-closed-interior |
| complement of A | fourteen-set-complement |
| complement of cA | real-line-times-naturals / complement-fourteen-set-closure |
| complement of iA | two-closed-rays-interval-and-point / real-subset |
| complement of ciA | three-real-lines / complement-closed-interior |
| complement of icA | two-closed-rays-and-two-intervals / real-subset |
| complement of cicA | four-real-lines / complement-closed-interior-closure |
| complement of iciA | two-closed-rays-and-interval / real-subset |

These identifications use explicit homeomorphisms, not matching property profiles.

## Item 10

**Source account unfinished:** positive integers with either the ordinary or
reciprocal-distance metric have the existing discrete-natural type. The exact
isometry n↦1/n to the positive reciprocal set and topology identity need an
explicit record; the required reciprocal-set homeomorphism is now available.
The two metric-completeness claims concern those metrics, not the chart's
complete-metrizability property. They have not yet been separately formalized.

No assertion of complete coverage of Example32 is justified at this checkpoint.

This note was written by Codex (OpenAI's AI model), working under the direction
of David R. MacIver, who reviews it and is responsible for it.
