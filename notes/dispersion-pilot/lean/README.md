# Formal constructions for the dispersion pilot

Lean proves that **34,959 distinct assignments of the sixteen properties have
witnesses**. Of these, 4,239 have countable dispersion sets and 30,720 do
not. Each witness is a topological space in the smallest universe. None of
these existence proofs needs extra set-theoretic hypotheses.

The [comparison](../README.md) covers the entire original experiment.
The [proof of the bound](../../../content/theorems/dispersion-profile-bound.md)
explains the constructions. In particular, the combination of local arc
connectedness, semilocal contractibility and fixed points without global
arc connectedness is outside the family without countable dispersion.
Whether the missing assignments are possible is a separate question.

## Using the result

Import `TopologyByExample.Slices.Dispersion` and open `TopologyByExample.Pilot`.
The coordinates of `Signs` are `a b z p g D l m s c t h w A F C`, starting with
the low bit of the pilot row number. See [the property identifiers](properties.json).
In particular `l` means local arc connectedness, `m` semilocal contractibility,
`A` arc connectedness, `F` the fixed-point property and `C` existence of a cut point.
Properties outside these sixteen are unrestricted.

* [`Signs.Matches`](../../../lean/TopologyByExample/Slices/Dispersion/Indices.lean) uses
  the library predicates with a biconditional for **each** sign.
* [`matches_iff`](../../../lean/TopologyByExample/Slices/Dispersion/Slice.lean) connects
  the named bits to `Slices.Realises` using the repository's slice framework.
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
  Expanded.realize_of_accepts (by simp [Expanded.accepts, permits])
~~~

## Catalogue queries

The [library endpoint](../../../lean/TopologyByExample/Slices/Dispersion.lean)
provides nine `UnionProfileFamily` proofs for the catalogue.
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

## Counting distinct assignments

| Catalogue family | Rows | Construction |
|---|---:|---|
| [Undispersed](../../../content/profile-families/dispersion-undispersed.md) | 30,720 | Pointed wedges and replacements |
| [Bridges](../../../content/profile-families/dispersion-bridges.md) | 3,968 | Interval joins with a Sierpiński end and optional discrete summands |
| [Local](../../../content/profile-families/dispersion-local.md) | 84 | Joins with local arcs |
| [Global](../../../content/profile-families/dispersion-global.md) | 40 | Joins with global arcs alone |
| [Sums](../../../content/profile-families/dispersion-sums.md) | 108 | Locally arc connected disjoint sums |
| [Open](../../../content/profile-families/dispersion-open.md) | 32 | Open extensions |
| [Closed](../../../content/profile-families/dispersion-closed.md) | 2 | Closed extensions |
| [Countable](../../../content/profile-families/dispersion-countable.md) | 2 | The free ultrafilter topology and the square of the one-point compactification of the rationals |
| [Tiny](../../../content/profile-families/dispersion-tiny.md) | 3 | The circle and the two subsingletons |

[Expanded](../../../lean/TopologyByExample/Slices/Dispersion/Expanded.lean)
provides a membership test for the first two families, a proof that it
selects exactly the image of the construction indices, and proofs that
the indices map injectively to signs and each has a witness. Use
`Expanded.realize_row` with a `Slices.Row 16`. The negative dispersion
family has eleven free signs and fifteen choices of the remaining four.
In the positive family with both arc signs false, six signs are free
and there are 62 admissible choices of the remaining seven.

[Supplement](../../../lean/TopologyByExample/Slices/Dispersion/Supplement.lean)
counts the 271 additional profiles and proves disjointness. The witnesses
and the final bound `Supplement.slice_card` are in
[Complete](../../../lean/TopologyByExample/Slices/Dispersion/Complete.lean).
The older `Pilot.slice_card` covers a subset using simpler constructions.

## Changes from the original recipes

The informal [prism](prism.md), [dispersion](dispersion.md) and
[bridge](bridges.md) notes and the [original briefs](parcels/) describe
the experiment. Use the checked index for the final recipes.
It omits some neutral one-point pieces, and gives the factors of
iterated joins in a convenient order. A join takes an interval between
closed points of two pieces. Its midpoint can be used for the next join.

* [Without dispersion](../../../lean/TopologyByExample/Slices/Dispersion/Without.lean)
  we first identify marked points, then replace the common point with
  a contractible fibre. This removes the only possible cut. The
  [fixed-point proof](../../../lean/TopologyByExample/Slices/Dispersion/ReplaceHomotopy.lean)
  uses the fact that every section is continuous. This allows repeated
  insertions even when the preceding space is non-Hausdorff.
  The [finite-support space](../../../lean/TopologyByExample/Slices/Dispersion/ReadyPieces.lean)
  replaces ordered spokes, whose
  [shift](../../../lean/TopologyByExample/Slices/Dispersion/Spokes.lean)
  is continuous and has no fixed point.
* [With dispersion](../../../lean/TopologyByExample/Slices/Dispersion/With.lean)
  the [inserted metric star](../../../lean/TopologyByExample/Slices/Dispersion/StarInsert.lean)
  separates strong paracompactness from subparacompactness. This supplies
  576 further rows relative to the informal family of 3,392. Of these,
  224 had other recipes in the earlier search. The finite torsion example
  uses a 77-point order. The independent torsion example without dispersion
  still uses the five-sheet presentation complex.
* [Arc choices](../../../lean/TopologyByExample/Slices/Dispersion/DisjointChoices.lean)
  include a meagre metric tree, the uniform cone over the rationals,
  the Hawaiian earring and an interval with more than continuum many
  origins. These recover all the remaining earlier sum and bridge
  assignments without CH and give 106 new ones.
  [Direct examples](../../../lean/TopologyByExample/Slices/Dispersion/PriorDirect.lean)
  recover the fourteen direct rows and give 25 more.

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
from the original property records. It also names 83 compiled declarations, their
expected kinds and defining modules for an axiom audit. The allowed axioms are
`propext`, `Classical.choice` and `Quot.sound`. The theorem statements themselves are in the linked
source files. The audit does not formalize any assertion in the informal notes.

This exploratory note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
