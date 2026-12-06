/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch14
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen glossary, Chapter 16: Proving Unprovability

This file gives the glossary of Chapter 16. It covers the two definitions of the chapter's basic
model-theoretic facts: isomorphism of structures in a first-order language, and extensionality of
a set model. It also names the two concrete objects the chapter's examples use: the set model
`{∅, {{∅}}}` that is not extensional, and the groups of the dihedral example, which need a language
of groups (Mathlib has none at the pinned version, so one is defined here).

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. Ordinals and sets are those of Chapter 3. The ground model `V` of ZFC, the finite
  fragments `ZFC*` and the forcing constructions of the chapter are not formalised here (the book
  classes them as meta-theoretic).
* A first-order language `L` is a Mathlib `FirstOrder.Language`. An `L`-structure on a type `M` is a
  `L.Structure M` instance. Constant symbols are the elements of `L.Constants`, so the constant
  clause of the book is part of the bijection's properties.
* Isomorphism is Mathlib's `M ≃[L] N` (an equivalence of `L`-structures) and "isomorphic" means that
  such an equivalence exists. The characterisation in the book's own three clauses is proved next to
  it.
* A set model `(M, ∈)` is a set `M` of the set level, with the membership relation of Chapter 3 (the
  Lean type `ZFSet`) restricted to `M`. The model is identified with `M`. The equality of the model
  is genuine equality of sets, and the quantifiers of the model range over the members of `M`.
* Extensionality of a set model is `Halbeisen.IsExtensionalSetModel`.
* Sets of the set level use Mathlib's `ZFSet.{u}` with its membership relation `∈`.
* Universes: the set-level notions are in `ZFSet.{u}` for arbitrary `u`, and the notions for
  arbitrary languages are universe-polymorphic in the universes of the structures.
* Isomorphism of set models `(M, ∈)` and `(N, ∈)` is `Halbeisen.IsomorphicSetModels M N`: a bijection
  between the member types that preserves and reflects membership; it agrees with Mathlib's relation
  isomorphisms (`isomorphicSetModels_iff_nonempty_relIso`).
* A set `M` of the set level is countable when `M.card ≤ ℵ₀` (`card_le_aleph0_iff_countable`).
* The Related Results use Chapter 3's `transitiveClosure` for `TC`, the class
  `Halbeisen.hereditarilyLT κ` for `H_κ`, Basic's `IsRegularCardinal` and `IsLimitCardinal`, and
  Mathlib's `Cardinal.IsInaccessible` (bridge `isInaccessible_iff`).
* Group isomorphisms in the dihedral example may be Mathlib's `≃*`: for groups they exist exactly when
  isomorphisms of structures in the language of groups do (`nonempty_groupLanguage_equiv_iff`).
* Dropped conditions: `hereditarilyLT κ` is defined for every cardinal `κ`, whereas the book takes `κ`
  infinite and regular; statements about a general `κ` add that hypothesis. The other notions state
  the book's conditions in full.

Named objects: the set model of the non-extensional example is `Halbeisen.nonextensionalExample`.
The groups of the dihedral example are `DihedralGroup 3` (the dihedral group of order six),
`Equiv.Perm (Fin 3)` (the symmetric group `S₃`) and `Multiplicative (ZMod 6)` (the cyclic group
`C₆`), all Mathlib's; the language of groups is `Halbeisen.groupLanguage`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

open FirstOrder FirstOrder.Language.Structure

universe u v w w'

/-- Halbeisen 16.D.isomorphic. mathlib: two `L`-structures `M` and `N` are isomorphic when there is an
equivalence of `L`-structures between them, which is Mathlib's `M ≃[L] N`. This lemma spells out the
book's three clauses (constant symbols, relation symbols, function symbols) for a bijection `f`, and
proves that such an `f` exists if and only if the structures are isomorphic. -/
theorem isomorphic_iff_exists_bijection (L : FirstOrder.Language.{u, v}) (M : Type w) (N : Type w')
    [L.Structure M] [L.Structure N] :
    Nonempty (M ≃[L] N) ↔
      ∃ f : M ≃ N,
        (∀ c : L.Constants, f c = (c : N)) ∧
        (∀ {n : ℕ} (R : L.Relations n) (a : Fin n → M), RelMap R (f ∘ a) ↔ RelMap R a) ∧
        (∀ {n : ℕ} (F : L.Functions n) (a : Fin n → M), f (funMap F a) = funMap F (f ∘ a)) := by
  constructor
  · rintro ⟨e⟩
    exact ⟨e.toEquiv, fun c => e.map_constants c, fun R a => e.map_rel R a,
      fun F a => e.map_fun F a⟩
  · rintro ⟨f, -, hR, hF⟩
    exact ⟨{ toEquiv := f, map_fun' := hF, map_rel' := hR }⟩

/-- Halbeisen 16.D.extensional. new (set level): a set model `(M, ∈)`, that is a set `M` with its
membership relation restricted to `M`, is extensional when for all `x, y ∈ M` the sets `x` and `y`
are equal exactly when every `z ∈ M` belongs to `x` if and only if it belongs to `y`. The book's
formula clauses are read as the set-level condition: equality in the model is equality of sets, and
the quantifier over `z` ranges over `M`. Mathlib has no notion of a set model, so this is new. -/
def IsExtensionalSetModel (M : ZFSet.{u}) : Prop :=
  ∀ x ∈ M, ∀ y ∈ M, (x = y ↔ ∀ z ∈ M, (z ∈ x ↔ z ∈ y))

/-- Halbeisen 16.D.extensional. new: the bridge to the usual form of extensionality. A set model is
extensional exactly when two of its members with the same members in `M` are equal. The direction
from the definition to this form uses only the implication the definition states; the converse holds
because equal sets have the same members. -/
theorem isExtensionalSetModel_iff_eq_of_mem_iff (M : ZFSet.{u}) :
    IsExtensionalSetModel M ↔
      ∀ x ∈ M, ∀ y ∈ M, (∀ z ∈ M, (z ∈ x ↔ z ∈ y)) → x = y := by
  constructor
  · intro h x hx y hy hz
    exact (h x hx y hy).2 hz
  · intro h x hx y hy
    exact ⟨fun hxy z _ => by subst hxy; exact Iff.rfl, h x hx y hy⟩

/-- The constructors of the language of groups: the binary operation `·` (the book's `∘`), the
unary inverse, and the identity constant. -/
inductive GroupLanguageFunc : ℕ → Type
  | mul : GroupLanguageFunc 2
  | inv : GroupLanguageFunc 1
  | one : GroupLanguageFunc 0

/-- Halbeisen 16.S.dihedral_s3_example. new: the first-order language of groups, with a binary
function symbol, a unary function symbol and a constant, and no relation symbols. Mathlib has the
language of rings but no language of groups at the pinned version. The book does not fix the
language of groups in this example; this is the standard choice and is recorded here as a judgement
call. -/
def groupLanguage : FirstOrder.Language.{0, 0} :=
  { Functions := GroupLanguageFunc
    Relations := fun _ => Empty }

/-- Halbeisen 16.S.dihedral_s3_example. new: the interpretation of the language of groups in a group
`G`: the function symbols are multiplication, inversion and the identity element. -/
def groupFunMap {G : Type u} [Group G] : {n : ℕ} → GroupLanguageFunc n → (Fin n → G) → G
  | 2, .mul, x => x 0 * x 1
  | 1, .inv, x => (x 0)⁻¹
  | 0, .one, _ => 1

/-- Halbeisen 16.S.dihedral_s3_example. new: every group is a structure of the language of groups
through `groupFunMap`. -/
instance groupStructure (G : Type u) [Group G] : groupLanguage.Structure G where
  funMap := fun {n} f x => groupFunMap (n := n) f x
  RelMap := fun {_} r _ => Empty.elim (r : Empty)

/-- Halbeisen 16.D.extensional. new: a sanity check of the hypothesis. Every transitive set is an
extensional set model, so the hypothesis of the collapsing theorem is met by many sets (for example
every set-level ordinal), and not only by the empty set. -/
theorem isExtensionalSetModel_of_isTransitive {M : ZFSet.{u}} (hM : M.IsTransitive) :
    IsExtensionalSetModel M := by
  rw [isExtensionalSetModel_iff_eq_of_mem_iff]
  intro x hx y hy h
  ext z
  exact ⟨fun hz => (h z (hM.mem_trans hz hx)).1 hz, fun hz => (h z (hM.mem_trans hz hy)).2 hz⟩

/-- Halbeisen 16.D.isomorphic, for set models. new: the membership structures on two sets `M` and `N`
are isomorphic when some bijection `π` between their members preserves and reflects membership:
a member `y` of `M` lies in a member `x` of `M` just when `π y` lies in `π x`. This is the book's notion of isomorphism for the
language whose only symbol is the binary relation `∈`; the bridge
`isomorphicSetModels_iff_nonempty_relIso` identifies it with Mathlib's relation isomorphisms. -/
def IsomorphicSetModels (M N : ZFSet.{u}) : Prop :=
  ∃ π : M ≃ N, ∀ x y : M, (y : ZFSet.{u}) ∈ (x : ZFSet.{u}) ↔ (π y : ZFSet.{u}) ∈ (π x : ZFSet.{u})

/-- Halbeisen 16.D.isomorphic, for set models (bridge to Mathlib). Two set models are isomorphic exactly
when the membership relations on their members are isomorphic as relations (Mathlib's `≃r`). -/
theorem isomorphicSetModels_iff_nonempty_relIso (M N : ZFSet.{u}) :
    IsomorphicSetModels M N ↔
      Nonempty ((fun a b : M => (a : ZFSet.{u}) ∈ (b : ZFSet.{u})) ≃r
        (fun a b : N => (a : ZFSet.{u}) ∈ (b : ZFSet.{u}))) := by
  constructor
  · rintro ⟨π, hπ⟩
    exact ⟨⟨π, fun {a b} => (hπ b a).symm⟩⟩
  · rintro ⟨e⟩
    exact ⟨e.toEquiv, fun x y => (e.map_rel_iff' (a := y) (b := x)).symm⟩

/-- Halbeisen 16.4 (vocabulary). new: a set `M` of the set level is countable (finite or countably
infinite) when its cardinality `ZFSet.card M` is at most `ℵ₀`; this is the same as the countability of
the collection of its members (`Set.Countable`). -/
theorem card_le_aleph0_iff_countable (M : ZFSet.{u}) :
    M.card ≤ Cardinal.aleph0 ↔ (M : Set ZFSet.{u}).Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable]
  change _ ↔ Cardinal.mk M ≤ _
  rw [ZFSet.cardinalMk_coe_sort, Cardinal.lift_le_aleph0]

/-- Halbeisen, Related Result 120. new: the class `H_κ` of the sets that are hereditarily of
cardinality less than `κ`, that is, the sets whose transitive closure `TC(x)` (Chapter 3's
`transitiveClosure`) has cardinality less than `κ`. The book introduces it only for infinite regular
cardinals `κ`; the Lean definition makes sense for every `κ`, and statements that rely on `κ` being
infinite and regular say so (see the dropped-conditions file). -/
def hereditarilyLT (κ : Cardinal.{u}) : ZFClass.{u} :=
  {x | (transitiveClosure x).card < κ}

/-- Halbeisen, Related Result 120. new: membership in `H_κ` unfolded. -/
theorem mem_hereditarilyLT {κ : Cardinal.{u}} {x : ZFSet.{u}} :
    x ∈ hereditarilyLT κ ↔ (transitiveClosure x).card < κ :=
  Iff.rfl

/-- Halbeisen, Related Result 122. mathlib: an inaccessible cardinal is an uncountable regular cardinal
`κ` such that `2^λ < κ` for every cardinal `λ < κ`; this is Mathlib's `Cardinal.IsInaccessible`. The
bridge states the book's clauses, with regularity in the sense of Chapter 3
(`IsRegularCardinal`). -/
theorem isInaccessible_iff (κ : Cardinal.{u}) :
    κ.IsInaccessible ↔
      Cardinal.aleph0 < κ ∧ IsRegularCardinal κ ∧ ∀ μ < κ, (2 : Cardinal.{u}) ^ μ < κ := by
  constructor
  · intro h
    exact ⟨h.aleph0_lt, (isRegularCardinal_iff κ).2 h.isRegular, fun μ hμ => h.isStrongPrelimit hμ⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨h1, ((isRegularCardinal_iff κ).1 h2).le_cof_ord, fun μ hμ => h3 μ hμ⟩

/-- Halbeisen 16.S.dihedral_s3_example (bridge to Mathlib). new: for groups, an isomorphism of
structures in the language of groups is the same as a group isomorphism (Mathlib's `≃*`). So the
claims of the dihedral example may be stated and proved with `MulEquiv`. -/
theorem nonempty_groupLanguage_equiv_iff (G : Type u) (H : Type v) [Group G] [Group H] :
    Nonempty (G ≃[groupLanguage] H) ↔ Nonempty (G ≃* H) := by
  constructor
  · rintro ⟨e⟩
    refine ⟨{ toEquiv := e.toEquiv, map_mul' := fun a b => ?_ }⟩
    change e (a * b) = e a * e b
    have := e.map_fun (L := groupLanguage) (n := 2) GroupLanguageFunc.mul ![a, b]
    simpa [groupFunMap, funMap] using this
  · rintro ⟨f⟩
    refine ⟨{ toEquiv := f.toEquiv, map_fun' := ?_, map_rel' := ?_ }⟩
    · intro n F x
      cases F with
      | mul => simp [funMap, groupFunMap]
      | inv => simp [funMap, groupFunMap]
      | one => simp [funMap, groupFunMap]
    · intro n r
      exact (r : Empty).elim

/-- Halbeisen 16.S.nonextensional_example. new: the set model `M = {∅, {{∅}}}` of the example, a set
of the set level. It is not extensional: no member of `M` belongs to `{{∅}}`, yet `∅ ≠ {{∅}}`. -/
def nonextensionalExample : ZFSet.{u} :=
  ({∅, {{∅}}} : ZFSet.{u})

end Halbeisen
