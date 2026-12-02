# G1 source correspondence: T21 and T22

All statements below have complete proofs. The twelve owned modules are
G1LocalCharacter, OrderRefinement, CoveringDegree, ClosureCardinality,
SuccessorStages, ClosingOff, LindelofCharacterBound, CompactCharacter,
PerfectCardinality, GdeltaSplitting, BinaryClosedTree and CechPospisil.
The G1 prefix applies to each module name.

## T21

Todorčević, *Partition Problems in Topology*, printed p. 3, Lemmas 0.0–0.1,
was inspected directly as an image. The relation is reflexive and transitive;
antisymmetry is not assumed. The construction generates a topology from the
old topology and all principal initial sets. Local character decreases because
the old local base at x is intersected with the initial set of x.

The closedness hypothesis concerns the graph in the old product topology.
Every initial set is then closed in the old topology and clopen in the new.
The regularity and zero-dimensionality endpoints have precisely these
hypotheses. The closure comparison uses the OLD closure of U on its right:
new-closure(U intersect I_x) is contained in old-closure(U) intersect I_x.
The PDF extraction drops a closure bar, so the displayed formula was checked
visually rather than copied from OCR. The source assumes Hausdorff spaces
globally; our local statements work with unbundled regularity and separate
Hausdorff preservation, proved by refinement without a closed-graph hypothesis.

## T22 conventions and upper bound

Juhász, *Cardinal Functions in Topology—Ten Years Later*, preliminaries p. 1,
Definitions 1.8 (p. 6) and 1.14 (p. 7), and the corollary after Theorem 2.27
(p. 31) were checked, including the displayed images. The Lindelöf degree
is at least aleph-zero. Local character is the raw minimum, and character
is the supremum of these raw minima. An isolated point has character one;
the empty space has character zero. The open-base and arbitrary-neighbourhood
base minima agree, with an actual minimum-attaining open family proved.

The endpoint is exactly |X| ≤ 2^(L(X) chi(X)) for Hausdorff X, including the
empty case. First-countable Lindelöf Hausdorff spaces have size at most
continuum. No regularity assumption is added. The proof variation is a direct
closing-off construction using local bases, rather than the stronger
pseudocharacter/tightness theorem 2.27. That stronger theorem is not claimed
as proved or needed to discharge this requested bound.

Closure points have actual convergent nets indexed by finite subsets of
kappa. This proves both the cardinal bound |closure S| ≤ |S|^kappa and the
small closure-witness lemma. The recursion runs through the initial ordinal
of kappa-plus, constructs each extension and proves the final union closed
and saturated for every relevant small prescribed neighbourhood family.
No small elementary submodel or desired closed witness is assumed. Small
families of stages are bounded by a direct cardinal union argument.

## T22 lower bound

Theorem 3.16, printed pp. 60–61, was checked visually. The completed endpoint
states: nonempty compact Hausdorff X, infinite kappa, and local character at
least kappa at every point imply |X| ≥ 2^kappa. Nonemptiness is explicit to
exclude the empty counterexample to a vacuous pointwise hypothesis. Kappa
need not be regular.

For the countable case an actual binary perfect-set tree is constructed,
using the existing perfect-set splitting and Cantor-scheme injection APIs.
Compactness proves every branch intersection nonempty; no metric assumption
or desired tree witness is supplied. The source's additional interval-image
conclusion in this case is not part of the requested cardinal theorem.

For uncountable kappa an actual well-founded recursion chooses all closed
G-delta cuts at every prefix. Its histories are validated by induction.
Finite collections of branch conditions have a largest index and meet by
the previously proved splitting condition, so compactness handles every
limit node and every full branch. At a proper level alpha a singleton would
be the intersection of at most max(aleph-zero, |alpha|) opens. Closed
neighbourhood shrinking and compactness turn that into a local-base bound,
contradicting the lower-character hypothesis. A continuous real separator
gives the two disjoint closed G-delta cuts. Distinct full branches are
separated by well-founded induction on their coordinates. This argument
uses the size of each proper initial segment, not cofinality of kappa.

## Publication and remaining programme

Nine theorem pages carry these results and their definitions; two checked
bibliography records are included. There are no new spaces, axioms, source
layer modifications or cardinal-property values. The seven upper/refinement
modules and five lower-bound modules have each passed focused lint. The
coordinator has independently read the first seven; the lower five and
reader pages are the remaining independent-review input.

This parcel supplies the complete T21 and T22 statements for the combined
canonical verification gate. The complete
T17–T20, T23, T24 and T26 obligations remain, including actual forcing and
cofinality-spectrum constructions and the external peculiar-cut existence
proof. C3 owns the standard Diamond and ladder interfaces. Root owns the
D1 maximal-almost-disjoint slicing construction. These are shared inputs
for later work and must not be duplicated.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
