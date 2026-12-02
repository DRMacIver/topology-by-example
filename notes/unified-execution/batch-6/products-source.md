# Stone products and Heath–Michael perfectness

A. H. Stone, “Paracompactness and product spaces”, Bulletin of the American
Mathematical Society 54 (1948), 977–982, has been read in full, with all six
pages inspected visually. Theorem 3, pp. 980–981, concerns every uncountable
index set, not only continuum-sized powers. Its closed sets permit repeated
values only at one distinguished natural number. A recursive finite-coordinate
argument prevents separating two such sets. The corollary on p. 981 assumes
nonempty T1 factors and says that a normal product has only countably many
factors which are not countably compact. Theorem 4, pp. 981–982, assumes
nonempty metrizable factors and equates normality, paracompactness/full
normality, and countability of the set of noncompact factors. Stone includes
Hausdorffness in paracompactness and uses full normality for point-star
refinements; these correspond to the established conventions with the stated
separation assumptions.

The arbitrary-index cylinder theory and concrete larger powers are already
canonical. The new proof reuses that cylinder API and carries the finite
injection construction over an arbitrary index type. Products of closed copies
of the discrete naturals give the factor corollary. Splitting compact and
noncompact factors gives the metric criterion; no compactness claim is inferred
from countable compactness outside the metric case.

R. W. Heath and E. A. Michael, “A property of the Sorgenfrey line”, Compositio
Mathematica 23 (1971), 185–188, has been read in full, with all four mathematical
pages inspected visually. Proposition 2.1 (pp. 185–186) assumes perfectness of every finite
initial product of a sequence of spaces, and proves perfectness of the whole
countable product. Theorem 1.1 applies this to the Sorgenfrey line. Perfectness
means every open set is F-sigma, equivalently every closed set is G-delta; it
includes no normality assertion. The square is nonnormal.

The finite-power proof (Lemma 2.3, pp. 186–187) inducts on dimension. Replacing
one coordinate by its usual real topology gives a perfect coarser product.
Remove the interiors of the chosen open set in these coarser topologies. The
remaining points whose equal-radius lower-limit boxes stay inside the open set
form closed sets. Closedness is proved by the finite partition recording the
coordinates equal to the point under consideration. The existing canonical
perfect-times-second-countable-factor theorem supplies the mixed-coordinate
step; no general metric-factor theorem is needed for this application.

These are the complete remaining T07 and T12 obligations. Neither a
continuum-only Stone statement nor the assertion that Sorgenfrey powers are
perfectly normal would discharge them.


## Integration

The plane-specific Heath–Michael proof is superseded by the arbitrary finite-power
proof. C2SorgenfreyPlaneSpecialization is a compiled replacement for the canonical
SorgenfreyPerfectPlane module, retaining isGδ_of_isClosed_prod and
countablyMetacompactSpace_prod unchanged. Its former square/core/layer helpers
have no external references and can be removed. The staged plane result changes
only its proof body, linking the general finite-power theorem.

C2NaturalsContinuumSpecialization is an otherwise unchanged copy of
NaturalsContinuumPower. It adds the arbitrary-index Stone import and replaces
only not_normalSpace with the uncountability consequence. The reciprocal-distance
closed discrete subset remains because it proves a separately published result.
The generic Stone dependency chain does not import NaturalsContinuumPower.


## Verification and scope

The six Stone modules prove the exact source obligations; the five perfect-product
modules prove the generic finite-initial criterion and every finite and countable
Sorgenfrey power. The two replacement modules preserve existing used endpoints
without changing any space or main-property value. The nine new theorem records
and one proof-body replacement have passed separate mathematical and source review.
Merged content validation, full prose/consistency lint and all ten reader-page
links pass. The real focused content generator emits a compiled declaration/standard-
axiom check for every new theorem. Final input fingerprints and check logs are
kept in the ignored parcel notebook.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
