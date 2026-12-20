# Formal constructions for the dispersion pilot

Lean proves that **3,093 distinct assignments of the sixteen properties have witnesses**.
Every witness is an ordinary topological space in the smallest universe.
The proof uses no extra set-theoretic hypotheses.
Of the 65,536 assignments in the pilot at [PR #1359](https://github.com/DRMacIver/topology-by-example/tree/a179c3cefc23640f03abccffb0443e9448580255),
the proof covers 1,152 with a countable dispersion set and 1,941 without one.

The informal experiment proposed 34,476 assignments. The gap is 31,383 assignments,
including 364 from the earlier search. A gap in this formalization is no evidence
against the existence of a witness. The 50% target is still open in Lean.

## Using the result

Import `TopologyByExample.Slices.Dispersion` and open `TopologyByExample.Pilot`.
The coordinates of `Signs` are `a b z p g D l m s c t h w A F C`, starting with
the low bit of the pilot row number. See [the property identifiers](properties.json).
In particular `l` means local arc connectedness, `m` semilocal contractibility,
`A` arc connectedness, `F` the fixed-point property and `C` existence of a cut point.
Properties outside these sixteen are unrestricted.

* [`Signs.Matches`](../../../lean/TopologyByExample/Slices/Dispersion/Indices.lean) uses
  the library predicates with a biconditional for **each** sign.
* [`realize_of_accepts`](../../../lean/TopologyByExample/Slices/Dispersion/Recognize.lean)
  gives a space for a specific row satisfying `accepts`.
  The theorem `accepts_iff` identifies this condition with the image of the indices.
* [`coverage`](../../../lean/TopologyByExample/Slices/Dispersion/Coverage.lean) constructs a
  finite set of 3,093 distinct rows and proves that every member has a witness.
  Its ingredients are `full_card`, `fullSigns_injective` and `fullWitness`.
* [`matches_iff`](../../../lean/TopologyByExample/Slices/Dispersion/Slice.lean) connects
  the named bits to `Slices.Realises` using the repository's slice framework.
  In that notation `slice_card` bounds the number of realizable rows from below
  by 3,093 and `realize_row` gives the witness for an accepted `Slices.Row 16`.
* [`checked_rows.py`](checked_rows.py) exports the row numbers, positive and negative
  signs, theorem names and recipes. It compares its enumeration with a second
  implementation of the membership condition for all 65,536 inputs. This is
  an external reading aid. Lean does its own count without importing the CSV.

For example, row 57,151 has only `l,m,A` false. In a module importing the endpoint,
one can apply the recognition theorem directly.

~~~lean
open TopologyByExample.Pilot

example : ∃ (X : Type) (_ : TopologicalSpace X),
    Signs.Matches ⟨true, true, true, true, true, true, false, false,
      true, true, true, true, true, false, true, true⟩ X :=
  realize_of_accepts (by decide)
~~~

## Catalogue queries

The [library endpoint](../../../lean/TopologyByExample/Slices/Dispersion.lean)
provides three `UnionProfileFamily` proofs for the catalogue. The
[bridges and sums](../../../content/profile-families/dispersion-bridges.md)
account for 3,072 profiles. The remaining profiles split into
[15 corner cases](../../../content/profile-families/dispersion-corners.md) and
[6 square cases](../../../content/profile-families/dispersion-squares.md).
Each profile is the initial assignment with a union of generator sets reversed.
The empty union is valid. Each generator is checked against its own family rule.

For a partial or complete request, pass a dictionary from property identifiers to
Booleans to `family_witness`. It returns a tuple of proof names, possibly empty,
or `None` when that family does not cover the request. For example, from the
repository root in the project environment, the following finds an example
with a countable dispersion set and the fixed-point property that fails to be
semilocally contractible.

~~~python
from topology_by_example.content import load_content
from topology_by_example.profile_dag import family_witness

family = load_content(study_manifests=False).profile_families["dispersion-bridges"]
request = {"has-countable-dispersion-set": True, "fixed-point-property": True,
           "semilocally-contractible": False}
assert family_witness(family, request) is not None
~~~

## Disjoint contributions

| Theorem in `TopologyByExample.Pilot` | D true | D false | Total |
|---|---:|---:|---:|
| `bridgeWitness` | 576 | 576 | 1,152 |
| `freeWitness` | 576 | 576 | 1,152 |
| `projectiveWitness` | 0 | 384 | 384 |
| `projectiveBridgeWitness` | 0 | 384 | 384 |
| `extraWitness` | 0 | 21 | 21 |
| **Total** | **1,152** | **1,941** | **3,093** |

The bridge family allows arbitrary `a,b,z,p,w,D,m` and three possibilities for
each of the pairs `(c,s)` and `(F,C)`, with the first sign implying the second.
Both arc signs are false. Finite generation of total homology, triviality of first
homology and torsion-freeness of the fundamental groups all hold.
This gives $2^7 \cdot 3^2=1152$.

The torsion-free disjoint sums keep seven free bits and the three choices for
`(c,s)`. The last pair of choices now records finite generation and **nontrivial**
first homology. A circle changes first homology, discrete naturals change finite
generation through degree zero, and using both changes both signs. The sum is
disconnected, forcing `F` and `C` false.

The real projective plane introduces torsion and nontrivial first homology and
precludes a countable dispersion set. As a disjoint summand it allows either
finite generation sign by optionally adding discrete naturals. As the end of
a bridge it preserves finite generation and permits either fixed-point sign.
The cut-point sign separates the two constructions.

The remaining 21 rows come from [the six varying signs](../../../lean/TopologyByExample/Slices/Dispersion/Assembly.lean).
Their full family contains 27 rows, of which six already occur among the bridges.
The index retains just those with local arc connectedness or without a cut point.

## Mathematical details

**A correction to the experiment.** The ordered spokes admit the continuous map
sending the vertex to the tip of arm zero and sending $(n,t)$ to $(n+1,t)$.
It has no fixed point. [The counterexample](../../../lean/TopologyByExample/Slices/Dispersion/Spokes.lean)
also rules out the claimed fixed-point property after the proposed gluing.
This invalidated the original argument for 7,168 recipes requesting both
failure of Baireness and the fixed-point property.

The [replacement](../../../lean/TopologyByExample/Slices/Dispersion/TailFacts.lean) starts
from the finite-support points of a countable cube and adds a vertex. A self-map
moving the vertex must be constant. The space is meagre and locally arc connected.
[`squarePrismRows`](../../../lean/TopologyByExample/Slices/Dispersion/Prism.lean) verifies
the effect of attaching its product with an interval along a side of the square.
The count of 7,168 affected recipes concerns the informal family. The square
case alone does not verify all these recipes.

**Three corner cubes.** The plain, restricted and double versions all have checked
profiles. To rule out semilocal contractibility, [a transverse Brouwer argument](../../../lean/TopologyByExample/Slices/Dispersion/CornerLink.lean)
uses a continuously varying time on a small ball. It forces a map to hit a
specified axis. [Rigidity](../../../lean/TopologyByExample/Slices/Dispersion/CornerRigid.lean)
in two transverse directions makes a high box remain fixed, and hence the exceptional
corner remains fixed. The restricted rule obstructs a global embedded arc.
The double rule obstructs subparacompactness.

**Bridges.** The operation `join(X,Y)` in the CSV attaches an interval at closed
points of its factors. One may take the midpoint as the next closed point.
The proofs include [the refinement laws](../../../lean/TopologyByExample/Slices/Dispersion/BridgeCover.lean),
[the fixed-point law](../../../lean/TopologyByExample/Slices/Dispersion/BridgeFixed.lean)
and [the homology laws](../../../lean/TopologyByExample/Slices/Dispersion/BridgeHomology.lean).
Mayer–Vietoris for two open collars gives surjectivity in all degrees and an
isomorphism in positive degrees. The verified combinations use simply connected
factors, a retract carrying torsion, or the component argument below.

**Dispersion and semilocal contractibility.** To separate these signs use a square
or a plain corner cube when dispersion fails. When dispersion holds, the
[closed sine curve](../../../lean/TopologyByExample/Slices/Dispersion/Sine.lean) at the
end of a bridge forces the negative semilocal sign. Its limit segment is a retract.
Every loop in the component meeting the bridge factors through a bridge ending
in that segment. The [other loops](../../../lean/TopologyByExample/Slices/Dispersion/SineLoops.lean)
lift to the half-open interval parametrizing the graph. Thus no torsion appears.

**Other choices.** [The individual factors](../../../lean/TopologyByExample/Slices/Dispersion/Choices.lean)
include the weak star, two closed extensions, and open extensions of the rationals,
discrete reals and the Rubin–Schori–Walsh space. For the weight coordinate the
[formal construction](../../../lean/TopologyByExample/Slices/Dispersion/Weight.lean) uses
an open extension of a sequence with a different limit point for each subset
of the reals. These limit points form a discrete subspace of cardinality larger
than the continuum. This avoids a cardinal calculation about ultrafilters.
The real line supplies failure of the fixed-point property by translation.

## Scope and remaining work

The revised [prism](prism.md), [dispersion](dispersion.md) and [bridge](bridges.md)
notes preserve the broader informal proposals. Several of the formal witnesses
use a different recipe for the same row. In particular, the 1,941 rows with
negative dispersion need no theorem about simultaneously carrying out all
the modifications of an arbitrary prism.

The largest outstanding step is this simultaneous construction, including
fixed points on the ordinary prism, the independent homology choices and
the interactions of the corner and star modifications. General replacement
and attachment lemmas are in the `Replacement*` and `Attach*` modules.
Other gaps include the face poset of the five-sheet complex, the shrinking
bouquets, the infinite graph and the general torsion-free implication for
bridges of two arbitrary factors. The earlier conditional recipes have not been
audited here. The existence proofs leave the global upper bound unchanged.

The [original work briefs](parcels/) record hypotheses to investigate and include
the false expectation about ordered spokes. Use the checked statements for results.

## Reproduce

Run from `lean/` in the checkout with the pinned toolchain and dependencies.
The following commands check just the dispersion construction.

~~~sh
lake build --wfail TopologyByExample.Slices.Dispersion
printf '%s\n' TopologyByExample/Slices/Dispersion.lean TopologyByExample/Slices/Dispersion/*.lean | sed 's/\.lean$//;s#/#.#g' > /tmp/pilot-modules.txt
lake lint -- --no-build --only-modules=/tmp/pilot-modules.txt TopologyByExample.Slices.Dispersion
notes=../notes/dispersion-pilot/lean
lake env lean --run ../tools/check_catalogue.lean "$notes/claims.json" "$notes/imports.json"
python3 "$notes/checked_rows.py" > /tmp/checked.csv
~~~

The checker compares the sixteen coordinate predicates with expressions taken
from the original property records. It also names 63 compiled declarations, their
expected kinds and defining modules for an axiom audit. The allowed axioms are
`propext`, `Classical.choice` and `Quot.sound`. The theorem statements themselves are in the linked
source files. The audit does not formalize any assertion in the informal notes.

This exploratory note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
