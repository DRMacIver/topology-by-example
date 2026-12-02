# Solomon primary-source audit — 2 December 2026

## Checked source and outcome

R. C. Solomon, *A Scattered Space that is not Zero-Dimensional*, Bulletin of the
London Mathematical Society 8 (1976), 239–240, DOI 10.1112/blms/8.3.239. Both
pages of the owner's newly supplied primary copy were rendered and inspected.
No internet search was needed. The previous acquisition blocker is resolved.

This is a research candidate, not a formal result. The source properties are
recorded as claims in `staging/spaces/solomon-scattered/`; the additional
endpoint deductions below remain proof obligations.

The paper proves in ZFC, using Zorn's lemma, a completely regular scattered
space without a clopen basis (Claims 1–3). Its mention of CH concerns
Rajagopalan's other construction, not Solomon's construction. The definitions
match the project: scattered means every nonempty subset has an isolated point;
zero-dimensional means a clopen basis. T1/Hausdorff follows directly from the
construction, and is not an assumption imported from terminology alone.

Additional pencil proofs below show total separation, nonnormality and failure
of countable metacompactness. These last three claims are our deductions from
the construction, not claims attributed to the paper. They need independent
review and Lean proof. Together the expected exact 28-property profile is

    connectedness-separation-covering:1111111000000000000111010000

This is one unresolved target among the seven totally-separated targets and
14 completely-regular/scattered/non-zero-dimensional targets of the earlier
audit. It is outside both the current 436-row baseline and the 15 prospective
conditional patterns. No new row is yet proved.

## Construction and the checked paper proof

Use I=(0,1) itself as the isolated carrier S, avoiding the paper's auxiliary
bijection from an equinumerous set. For r in I, let i_r=min(r,1-r). Let G_r be
the strictly increasing sequences in (r-i_r,r) converging to r, regarded by
their ranges. Choose a maximal pairwise-almost-disjoint subfamily F_r. Every
member of G_r has infinite intersection with a member of F_r. Reflect each
s in F_r by x -> 2r-x; write its reflected range as s*. Introduce a middle
point p_(r,s), with neighbourhoods {p_(r,s)} plus a cofinite subset of s union s*.
Finally add an apex o with neighbourhoods

    {o} union f^{-1}((t,1)),  0<t<1,

where f is the identity on S and f(p_(r,s))=r; set f(o)=1. Here the inverse
image is taken on the entire pre-apex space, not just the isolated carrier.
That distinction is essential to the topology and the paper's proof.

All supports s union s* are pairwise almost disjoint. For equal r this is the
chosen almost-disjointness and reflection; for different r it follows because
the two sequences have different unique real limits. Each support is infinite,
countable, and bounded above strictly below 1.

The three strata S, middle points, apex give scatteredness. Distinct middle
points separate using almost-disjointness, isolated points can be removed
from supports, and the real-valued f separates the apex from every other
point. Thus the space is Hausdorff. The singleton neighbourhoods on S and the
cofinite-support middle neighbourhoods are clopen (indeed compact). At the
apex a suitable continuous truncation of f separates it from any closed set
avoiding it. This supplies complete regularity, as in Claim 2.

Claim 3 assumes a clopen O containing o and contained in f^{-1}((1/2,1]). Let
A=O intersect S. The infimum t of the levels above which A is real-dense lies
in [1/2,1). Below t there are gaps in A approaching t. Reflect a disjoint
increasing sequence of these gaps across t; choose A-points from the reflected
gaps, using density above t. Their reflected sequence is in G_t, so some
s in F_t meets it infinitely. Closedness of O forces p_(t,s) into O, and
openness then forces cofinitely much of s into O, contradicting the original
gaps. A formal version needs the gap-selection and reflection arguments;
these should not be replaced by the false implication from scatteredness to
zero-dimensionality.

The displayed formula for the reflected interval on printed p.240 appears to
have a typographical error: reflection of (a,b) across t is (2t-b,2t-a).
The proof's surrounding definitions and use of s* determine this formula.
Use the actual reflection map, not the erroneous printed endpoints. This is a
source-reading note; no imported source record was changed.

## Additional endpoint proofs to review

### Total separation

Every point other than o has a clopen neighbourhood basis. Given distinct
points, choose a non-apex one and a neighbourhood omitting the other (T1),
then a clopen basic neighbourhood inside it. This is exactly a clopen
separator. Failure of zero-dimensionality is localized at o and does not
prevent total separation.

### The common maximality lemma

For an open U and r in I, suppose U contains every p_(r,s), s in F_r. Then
there is a deleted ordinary neighbourhood of r contained in U intersect S:

    exists epsilon>0, {x in I : 0<|x-r|<epsilon} subset U intersect S.

Otherwise the complement of U intersect S has a strictly monotone sequence
converging to r from one side. On the left, maximality gives infinitely many
points in some s in F_r, contrary to the cofinite-support neighbourhood forced
by p_(r,s) in U. On the right reflect the sequence and use s*. The fixed
interval (r-i_r,r) causes no difficulty after deleting finitely many terms.

This is the shared small endpoint obligation for the following two negative
properties. It uses the full fibre at r, not a single middle point.

### Nonnormality

Work within J=(1/4,1/2). Let A contain all middle fibres at rational r in J,
and B all middle fibres at irrational r in J. They are disjoint closed sets:
any subset of the middle layer whose coordinates are bounded above below 1
is closed. If disjoint open sets contained A and B, the common maximality
lemma would make the ordinary interiors of their isolated traces dense in J.
Those interiors cannot be disjoint. Thus the space is not normal.

### Not countably metacompact

Choose an injective dense sequence r_k of rationals in J. Let C_n contain all
middle fibres at coordinates r_k for k>=n. These sets are closed, decrease,
and have empty intersection. If the space were countably metacompact, the
existing theorem `exists_open_supersets_of_countablyMetacompactSpace` would
give open G_n containing C_n with empty intersection. By the common lemma,
interior_J({x in J : isolated(x) in G_n}) is dense open in J: its closure
contains the dense rational tail. The interval J is Baire, so these interiors
have nonempty intersection. The corresponding isolated point lies in every
G_n, contradiction.

Important interface issue: inclusion of J into the isolated layer is NOT
continuous. Therefore the existing theorem
`not_countablyMetacompactSpace_of_dense_traces` cannot be applied as stated.
A small legitimate generalization drops continuity and assumes directly that
the interiors of all relevant preimages are dense. It follows by the same
open-superset theorem and `dense_iInter_of_isOpen` applied to those interiors.
This generic lemma also suits the earlier real two-layer example.

## Lean leverage and bounded implementation package

Existing `Spaces/PsiSpace.lean` provides the topology and most local proofs,
but its carrier is hardcoded to naturals. Generalize or make a separate
arbitrary-carrier version of the same cofinite-support topology; do not silently
reuse its `countablyMetacompactSpace` instance. That instance crucially uses a
countable complement of a closed discrete subspace, false here. Likewise
`Theorems/AlmostDisjointFamily.lean` uses subsets of naturals: its Zorn argument
is a useful pattern for a maximal subfamily of the permitted sequence ranges,
not an immediately applicable theorem about G_r.

The concrete package is:

1. Restricted maximal almost-disjoint families of increasing sequence ranges
   approaching r, with the infinite-intersection property and reflected-support
   pairwise almost-disjointness.
2. The actual three-layer Solomon topology, Hausdorffness, the continuous f,
   scatteredness and clopen bases off the apex; then complete regularity and
   total separation.
3. Claim 3's real gap-selection proof of not-zero-dimensionality.
4. The full-fibre deleted-neighbourhood lemma, nonnormality, and the dense-interior
   Baire obstruction for countable metacompactness.

The seven endpoint facts T2, completely regular, scattered, totally separated,
not zero-dimensional, not normal and not countably metacompact derive every
study coordinate through the current canonical implications; hypothetical
closure finds no contradiction and exactly the target above. This is a
substantial construction parcel, not a missing registration or one-lemma
proof. A first bounded implementation milestone should establish the actual
maximal-family interface, topology and the full-fibre lemma; stop for an exact
blocker report if the real sequence extraction foundation grows. No forcing,
compactification theory, new axioms or 57-property profile is required.

## Propagation estimate, and its limits

`estimate.py` and `estimate.json` perform a read-only in-memory experiment,
marking all seven hypothetical endpoint facts as *claimed*, never Lean-backed.
They try the available unary operators and each sum/product with a named
space in ZFC and under diamond. The current registered rules yield exactly
one distinct unresolved pattern: the endpoint above. Many recipes realize
the same hypothetical pattern. No executable witness was generated.

In particular, sums with Thomas's plank or Nyikos's diamond Dowker space add
no target: Solomon already has their needed negative normality/covering
coordinates. Such sums cannot repair nonnormality or countable
metacompactness to obtain the other six totally-separated targets. Existing
named partners also did not produce the seven total-separation-false patterns.
These are limits of this precise bounded route, not impossibility or open
problem claims for those remaining targets. The prospective gain is one
currently unresolved ZFC row; no gain is booked before formal proof.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
