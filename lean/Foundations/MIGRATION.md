# Moving one topology argument into a model

The reason to move a proof is usually a quantifier. An external sequence of
open covers of a space in a model need not be a sequence in the model. The
same issue arises for finite selections, functions, neighbourhood bases and
subsequences. Decide which quantifiers should range over the model before
translating any proof.

## Choose an entry point

Keep ordinary ambient results in TBE when they already use the intended notion.
A new import of Mathlib goes through the vendor guide in `lean/vendor/README.md`
in the TBE checkout. To reason about arbitrary models or a forcing extension,
start in the standalone package. The single broad import is
`import TopologyByExample.Foundations`. For quicker iteration choose a module
under that prefix.

| Import suffix | Use it for |
| --- | --- |
| `Logic`, `SetTheory` | Formulas, soundness, completeness, models, axiom profiles and replay |
| `Sets`, `Functions` | Elements, bounded comprehension and internal maps |
| `Families`, `Sequences` | Indexed subsets, finite selections, cofinal indices and diagonalisation |
| `Topology` | Spaces, opens, continuous maps, subspaces and products |
| `Menger`, `Productivity` | The model proof, forcing laws and counterexamples below |
| `Forcing` | Local reasoning with names, regularity and the forcing theorem |
| `Requirements`, `Automation` | The query commands alone, or the commands with a starting proof index |

In a TBE checkout the source directory is `lean/TopologyByExample`. In an
unpacked export it is `TopologyByExample`. Under that directory, the typed
interface is in `Foundations/`. The first-order implementation remains in
`Forcing/Logic/`. Client files in `Foundations/Examples/` and
`Foundations/Tests/` are built separately. Importing the public library
does not import these clients.

## Read a graph like a function

The following example is also checked in `Foundations/Tests/Maps.lean`.

```lean
import TopologyByExample.Foundations.Functions

open TopologyByExample.Forcing
open TopologyByExample.Foundations

example {M : MembershipModel} {A B : M.Domain}
    [M.Has .extensionality] [M.Has .pairing] [M.Has .separation]
    (f : Map A B) (U V : Part B) (h : U ⊆ V) :
    f.preimage U ⊆ f.preimage V := by
  intro x hx
  exact (f.mem_preimage V x).mpr (h _ ((f.mem_preimage U x).mp hx))
```

A point `x : Elem A` carries a membership proof. A subset `U : Part A` carries
a set of the model and evidence of inclusion. `Map A B` carries a graph and
the proof that it represents a total function. Evaluating `f x` uses no
set-existence hypothesis. Constructing the inverse image uses Separation.
The evaluation rule in this example also uses Extensionality and Pairing to
reason about ordered pairs. Supplying the two inverse images as inputs makes
it possible to prove inclusion without any named axiom. Compare
`preimage_inclusion` in `Foundations/Pullback.lean`.

To construct an internal map, use `Map.ofRelation` with bounded existence,
uniqueness and definability. A Lean function between points by itself supplies
no graph. Similarly, `Part.collect` accepts a predicate with a definition in
the model language. `set_definable` handles formulas with internal parameters
and uses local `ClassDef` or `RelDef` evidence. If the predicate mentions
an arbitrary Lean function of a bound variable, give a graph relation for it
first. An expression independent of that variable can often be passed as a
parameter. Under binders use `M.Edge f.graph x y` to name a value when needed.
There are examples of both accepted and rejected terms in the map tests.

## Worked migration of Menger productivity

### 1. Pin down the assertion

Read `Forcing/Logic/Menger.lean` first. Mp asks whether the product of two
Menger subspaces of Cantor space is Menger. In `MengerOpen M w X τ`, the
indices, carrier, open sets, covers and finite selections all live in the
same model. The finite sets use its own natural numbers w. For a proof
about one particular w, take `hw : M.Naturals w` as an input. For a theorem
that constructs w, budget for its existence.

The original transitive statement in TBE is `Internal.Mp`. The theorem
`Internal.Mp.language` in `Forcing/Internal/Reals/Mp.lean` compares it with
the membership assertion. The comparison to the cylinder test,
`Mp.iff_cylinders_of_choice`, assumes countable choice for sets of reals.
Retain that assumption on the comparison. The proof below uses literal
open covers and has no such requirement.

### 2. Keep choices internal

Start in `Foundations/Menger.lean`. The equivalence `menger_iff` lets you
work with `a : Parts w τ`. One graph represents every member of the
sequence. The expression `a i` is an internal subset of the opens.
`Parts.collect` constructs all the fibres at once by Separation inside a
bounded product. No Replacement is needed for that construction.

Read `menger_transfer` for the main argument. Given a continuous surjection
f, the inverse image map g between open sets is injective. Apply the Menger
property of the source to the sequence `a.image g`. With c the resulting
finite selections, use `a.select g c`. This keeps every original open whose
inverse image was selected. Injectivity makes each resulting set finite.
A preimage of a single point suffices to prove coverage. There is no simultaneous
choice of representatives.

`Space.Continuous.menger` is the typed theorem. The adapter `continuous_image`
keeps the weaker fact that the target opens are subsets of the carrier, and
passes a graph and its properties explicitly. This shape works with
`derive_law`. A binder over `Space M` or `Map A B` needs such an adapter.
Keep graph manipulation here so it need not occur in every client.

### 3. Check the assumptions

```lean
import TopologyByExample.Foundations

open TopologyByExample.Forcing
open TopologyByExample.Foundations
open MembershipModel.Topology

#requirements continuousImage.formula
#requirements CantorSequential.formula
#requirements Productivity.obstruction.formula

example : Provable AxiomSystem.zf.theory continuousImage.formula :=
  AxiomSystem.zf_implies_zermelo.replay (continuousImage.proof.over _)
```

`#requirements` looks up a named formula in the imported index. For a
generated law this is the universal closure. Inspect the source theorem
for quantified inputs such as the supplied ω. The command displays
registered declaration names and types, expanding the list for named
fragments. A general theory may also include extra sentences. Keep its
full type when interpreting a report. A missing entry gives “unknown”.

Register proofs under a common key with
`register_requirements MySentence.formula from [first.proof, second.proof]`.
The command checks the conclusions by definitional equality. For logically
equivalent formulations, first transport the proof along a proved comparison
under the appropriate hypotheses. Use `register_replay MySentence.formula via bridge`
for a theory implication supplying the background of a registered derivation.
See `Foundations/Tests/Requirements.lean` for two different proofs of one
sentence and rejection of a mismatched conclusion.

The list for the image theorem contains Extensionality, Pairing, Union,
Power Set and Separation. This gives sufficient assumptions for its proof.
`Needs` certifies a deletion result within a particular presentation.
`Independent` records non-derivability of both signs. Removing a requirement
leaves its truth open, and extra sentences might imply it again. See
[the tutorial](README.md#what-the-model-satisfies) for why even the formulation
of Choice matters when Foundation is removed. Lean's own `#print axioms`
reports the metatheory of the proof separately.

### 4. Work at a condition

Use `derive_membership` and `derive_forcing` on new first-order predicates.
Use `derive_law` and `derive_forcing_law` on theorems. The model proof does
most of the work. The theorem `Productivity.counterexample` groups ten
witnesses including the two spaces, their product and a cover sequence
defeating every internal finite selection. First it constructs the product
and determines its topology. This matters because failure of an existential
description of a product could otherwise mean the product itself is missing.

Compare `direct` and `staged` in `Foundations/Examples/Productivity.lean`.
The direct proof applies one derived law. If a forcing argument needs to
intervene, use the following steps.

1. Write `dense_bind h with q hq ⟨x, hx⟩` to continue a dense proof after
   acquiring witnesses at q. The order proof hq says q strengthens p.
2. Use `carry_forcing hq with [hw, h] as [hwq, hqTheory]` to retain both
   versions. Omit the `as` list to use the old names for the strengthened
   facts. Each hypothesis must support `.mono`. For forced equality use
   the predicate's `.subst` rule or the membership rules `.left` and `.right`.
3. Write `dense_map k with r hr result` to finish pointwise. Returning to
   a statement at the original condition requires regularity and density.
   A single successful branch is insufficient.

`Foundations/Tests/Steps.lean` gives a three-condition counterexample to
extracting a witness at the root. In `Foundations/Examples/Cohen.lean` the
name domain is restricted. Every column has a name, but the external
enumeration cannot supply an internal injection. The simultaneous result
keeps the same ω across the J and Hp witnesses.

### 5. Connect one existing caller

In the full TBE checkout, see `Forcing/Internal/Reals/Productivity.lean`.
`Internal.CollapseProductivity.row` starts with a countable transitive ZFC
ground and the existing collapse theorem. `dense_cover` converts the negative
Mp entry to the standalone semantics once and applies the derived rule.
The ground-model hypothesis belongs to this construction. It is absent
from the general model and forcing laws.

For another property, retain its catalogue declaration and compare each
formulation before changing a caller. Test both signs of the property.
Run the targeted catalogue checks in the main package. Keep any uses of
transitivity or agreement with external naturals in that comparison.

## Add a property without extending the catalogue

Read `Foundations/Examples/OpenIntersections.lean`. It imports the public
library and proves that closure under internal ω-indexed intersections
passes to open subspaces. The same sequence works in the ambient space,
so selecting ambient representatives would be unnecessary. The argument
even works for a supplied arbitrary index set.

Add a new module under `TopologyByExample/Foundations` and import it from
a public entry point. Give examples or tests their own entry in the
standalone lakefile's `globs` list. Keep dependencies from the main TBE
package in separate bridge modules. From the TBE root check the boundary
with `python3 tools/lean_foundations.py`. In the package directory check
both the proofs and the examples with `lake build --wfail`.
