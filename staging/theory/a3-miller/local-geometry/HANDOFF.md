# Miller local geometry and stage extension

This parcel proves the actual countable-history geometric extension on
`MillerPlane.carrier`. It constructs the point and the curve. It does not
construct the final selected space, prove its connectedness, or change any
study count. The intended later CH client remains
`1111111111100000100100000101`.

## Exact checked endpoints

Import `TopologyByExample.Wip.A3MillerStageCurves`.

- `MillerPlane.exists_localCurve` takes a countable subset of the literal
  carrier whose closure contains the specified strip rectangle, and a
  countable disjoint forbidden plane set. It constructs a `LocalCurve` in
  that rectangle avoiding the forbidden set. No global density hypothesis
  is imposed: the local density is exactly what the subsets of the fixed
  countable trace set can supply.
- `MillerPlane.exists_fresh_point_of_localCurves` takes a closed connected
  plane set B whose trace separates the actual carrier, disjoint from the
  fixed trace set Δ; a family of actual `LocalCurve Δ` indexed by any
  countable type; and a countable set D of occupied composant representatives.
  It constructs p in B∩K outside every previous curve and composant of D.
- `MillerPlane.exists_stage_extension` first constructs that fresh point,
  then constructs a new curve avoiding it and the countable forbidden set.
  The new curve retains dense traces in the specified local target subset δ.
  `LocalCurve.mono` promotes its trace set from δ to the fixed Δ without
  changing the literal curve, for use in later histories.

The index type can be empty. The stage theorem needs no CH: CH is needed
later to make every proper transfinite history countable. The hypotheses
of these stage theorems contain no asserted existence of a final topology,
no assumption that the selected set is connected, and no plane-separation
characterization hidden inside supplied data.

## New proof modules

1. `A3MillerLocalCurves` proves that the existing constructed graph curves
   separate the actual carrier. It explicitly exhibits points of K inside
   and outside the curve on one retained vertical fibre.
2. `A3MillerLocalSubcontinua` generalizes boundary bumping to require only
   compactness of the complementary part. In a proper metric space, a closed
   connected nondegenerate set has a compact nondegenerate connected piece
   through any chosen point inside any neighborhood. The plane set need not
   be bounded or compact.
3. `A3MillerCantorWindows` constructs interval windows with endpoints outside
   both the Cantor set and a prescribed countable set. It proves continuum
   cardinality by an explicit injection into a finite-coordinate binary
   cylinder. It transfers the exact dense-trace obstruction from one window
   to a nowhere-dense projection in the whole Cantor set.
4. `A3MillerFreshPoints` proves the fresh-point argument. The one-sided
   isolated Cantor coordinates form a countable set; discard their composants
   along with the occupied ones. A remaining dense connected composant meets
   B. Outside the open strip the point already avoids the curves. Inside,
   boundary bumping gives a local nondegenerate continuum. A vertical piece
   has uncountably many heights; a cross-fibre piece projects onto an interval
   with a nonempty open Cantor window. Countably many nowhere-dense curve
   projections and meagre composant projections leave a suitable fibre.
5. `A3MillerStageCurves` transfers literal local density through the existing
   open strip embedding and combines the actual curve construction with the
   fresh-point theorem. Each constructed curve is compact, separates K,
   meets continuum many retained fibres, and meets each in at most two points.

All earlier Miller modules and the sibling's non-completeness modules are
reused unchanged. The general boundary-bumping proof is adapted from the
canonical Sierpiński module; the file records both systems' authorship.

## Checked source relation

The checked primary source is E. W. Miller, *Concerning biconnected sets*,
Fundamenta Mathematicae 29 (1937), pp. 123–133, DOI
10.4064/fm-29-1-123-135. The local graph construction is on pp. 127–128 and
the stage argument on pp. 130–133. The source's old use of “connected”
excludes singletons. Our local-continuum theorem states nondegeneracy
explicitly; a separator of K is proved nondegenerate because it meets every
dense composant. The finite/countable stage proof removes the source's
cardinality case split by excluding all exceptional endpoint composants
at the beginning. It proves the needed conclusion directly on the existing
polygonal-arch carrier.

The four theorem records in this directory are staged, not published. Before
promotion, register the checked Miller reference and link the named planar
carrier to its actual definition and bucket-handle homeomorphism, and link
the local-curve proof to the earlier uniform graph-construction theorem. The source
relation is not a claim that our polygonal parametrization reproduces the
paper's drawing verbatim.

## Precise surviving obligation

The global connected-separator criterion is still unproved. A useful exact
form is: if S is dense in K and meets every closed connected plane set whose
trace separates K, then S is preconnected. In contrapositive form, a
separation of a dense S⊆K must yield a closed connected plane set disjoint
from S whose trace separates K.

The existing closed-separator construction yields a closed plane separator.
The existing rectangle-crossing lemma finds a nondegenerate connected subset
of a closed separator. Neither theorem states that the connected subset
it finds still separates K. No such strengthening has been silently used.
This criterion, and the requirement enumeration/transfinite recursion and
property-B verification, remain before a Miller witness or the target study
row can be claimed. The sibling's separate complete-metrizability obstruction
is ready once the final selected subset is known to be dense and to meet each
composant countably.

## Validation

The warm endpoint build passed without warnings. Targeted environment lint
passed for all five new modules. A standalone exact client checked the stage
interface with an arbitrary-universe countable history, the empty-history
case, the generic local-subcontinuum theorem at arbitrary universe, and
standard axioms for twelve substantive declarations. No full build, global
lint, Python tests, cache deletion, canonical edit or git operation was run.

Hashes and command/result evidence are recorded in
`work/unified-execution/a3-miller/metric-parcel/validation.json`. The working
notebook and exact client are in that same scratch directory. Generator and
publication checks for the four staged theorem records remain for integration.

This handoff was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
