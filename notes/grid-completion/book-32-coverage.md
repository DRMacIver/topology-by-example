# Example 32: exact coverage after the unified finite-book parcel

Audit date: 1 December 2026. Source: second edition, printed pp. 60–62,
including Figure 12. All ten items now have exact source accounts. The
identifications use actual subspace homeomorphisms; the ambient operations and
metric statements are proved separately from the spaces' property profiles.
The independent review and integration checks are recorded in the second
unified execution batch.

## Item 1

The positive reciprocal subspace is explicitly homeomorphic to discrete ℕ.
Its union with [2,3] is `reciprocal-sequence-and-interval`, identified with
ℕ ⊕ unitInterval and with all 57 main properties settled. Its continuum
cardinality also supplies the source's uncountability assertion.

`ClosureComplementSubsets.closure_reciprocalSet` gives the exact closure after
adding zero. `BookIllustrations.reciprocal_accumulation` proves accumulation
and infinitely many points in every neighbourhood of zero, together with a
neighbourhood whose intersection is countable, so zero is not a condensation
point. `BookIllustrations.reciprocal_sequence` proves that the enumeration is
Cauchy for the inherited metric and has no cluster point in that subspace.
These are published results on the union and discrete-natural pages.

## Item 2

The harmonic-set homeomorphism identifies the convergent sequence with the
existing countable Fort space and the [0,ω] ordinal witness. Its full property
profile already gives total separatedness and failure of local connectedness
and extremal disconnectedness. The local connectedness contrast follows from
discreteness of the domain and the theorem that locally connected totally
disconnected spaces are discrete, together with the ordinal family's proved
nondiscreteness.

`BookIllustrations.harmonic_bijection` supplies the displayed enumeration.
`BookConvergentSequence.bijection_from_discrete` treats every bijection from
an infinite discrete domain, so coverage is not restricted to the chosen
natural-number enumeration. `irrational_cut_clopen` proves the exact cut
separations. `BookIllustrations.even_reciprocals` gives openness of the even
reciprocals, their exact closure after adding zero, and failure of that closure
to be open. The result pages refer to the concrete [0,ω] witness, not every
member of the countable ordinal family.

## Item 3

The exact alternating range is homeomorphic to [0,ω·2), through
ℕ ⊕ OnePoint ℕ. The shared point one is correctly nonisolated.
`BookIllustrations.alternating_sequence` identifies the enumeration's range,
proves accumulation and infinite neighbourhood intersections at zero for the
range, and proves that zero is a cluster point but not a limit of the sequence.
No additional space row is needed.

## Item 4

`BookIllustrations.shrinking_intervals` gives the explicit homeomorphism of
each displayed open interval with the real line, the intersection {1}, its
empty interior, and the nonempty intersection of the individual interiors.
The result appears on the real-line page; the singleton uses the existing
one-point type.

## Item 5

`PuncturedInterval` identifies (0,½)∪(½,1) with ℝ⊕ℝ. `BookIntervals` gives
homeomorphisms of both component intervals with ℝ, all six displayed
closure/interior equalities, and the double-exterior equality. It also proves
that the components are regular open while their union is not, and compares
the empty closure of their intersection with the singleton intersection of
their closures. Four result pages publish these ambient calculations.

## Item 6

`BookIntervals.leftClosedHomeomorph` and `rightClosedHomeomorph` identify both
closed halves with the unit interval. Their union is the unit interval and
their intersection is the existing singleton type. The published
`BookIllustrations.adjoining_closed_intervals` proves their regular closedness,
the singleton's failure of regular closedness, and the two different interiors
obtained by taking the union before or after interior.

## Item 7

`BookIllustrations.mutual_interval_embeddings` proves the inclusion and affine
embedding, the latter's exact image [¼,¾], and nonhomeomorphism of the two
intervals. This is a result on the unit-interval page, not another row for
an already represented real-line type.

## Item 8

`IntervalTwoPoints` identifies both {0}∪[1,2]∪{3} and [0,1]∪{2,3} with the
existing `closed-interval-two-points` space. `BookEmbeddings.no_ambient_homeomorph`
proves that no homeomorphism of the whole real line takes the first subset to
the second. Thus no homeomorphism between these subspaces can extend to an
ambient homeomorphism. The obstruction covers both possible monotonicities.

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

`BookIllustrations.reciprocal_metric` constructs the precise reciprocal-distance
metric on ℕ, indexed by positive integers n+1, proves its topology is discrete,
and proves it incomplete while the ordinary metric is complete. Reciprocation
is an isometry and the increasing enumeration is Cauchy for the new metric.
The ordinary Cauchy sequences are eventually constant, as proved separately
in `BookReciprocals.ordinary_cauchy_eventually_constant`. These are statements
about specified metrics, not the chart's complete-metrizability property.
The printed locator for this item is p. 61.

No new space rows were needed for the remaining ambient and metric illustrations.
The exact source spaces, every additional numbered illustration, and the
fourteen-set collection are now covered by the canonical library and pages.

This note was written by Codex (OpenAI's AI model), working under the direction
of David R. MacIver, who reviews it and is responsible for it.
