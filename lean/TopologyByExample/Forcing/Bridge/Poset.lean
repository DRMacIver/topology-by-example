/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Universe
public import TopologyByExample.Forcing.Preservation

/-!
# Forcing posets in the universe and Lean preorders

The forcing library's posets are `ForcingPoset M`: a `ZFSet` of conditions with a `ZFSet`
relation, a greatest (weakest) condition, and the convention that `p ≤ q` means `p` is stronger.
Lean preorders used elsewhere (`TopologyByExample.SetTheory.MartinsAxiomKappa`) follow the
opposite convention, larger is stronger, and are types rather than sets. This file translates
between the two in the universe `Set.univ : Set ZFSet.{u}`.

* From a Lean preorder `P : Type u` with a least element, `univPosetOfPreorder P` is the forcing
  poset whose conditions are injective codes `preorderCode a` of the elements of `P`, with
  `preorderCode a` stronger than `preorderCode b` iff `b ≤ a`, and whose weakest condition is
  the code of `⊥`. It has the cardinality of `P`, is ccc in the universe when `P` has only
  countable antichains, and sends cofinal sets to dense sets (`codeSet`).
* From a forcing poset `poset`, `poset.Conditions` is the type of its conditions with the
  reversed relation, a Lean preorder in which larger is stronger. Antichains of `poset` that are
  countable in the universe give countable antichains of `poset.Conditions`.

## Main definitions

* `preorderCode`, `univPosetOfPreorder`, `codeSet`, `codeFamily`.
* `ForcingPoset.Conditions` with its `Preorder` and `Small` instances.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal

namespace TopologyByExample.Forcing

/-! ### Cardinality of a `ZFSet` given as an injective image -/

/-- A `ZFSet` whose elements are the injective images of the elements of `S` has cardinality
`#S`. -/
theorem card_eq_of_mem_iff_image {α : Type u} {f : α → ZFSet.{u}} (hf : Function.Injective f)
    {S : Set α} {A : ZFSet.{u}} (h : ∀ x, x ∈ A ↔ ∃ a ∈ S, f a = x) : ZFSet.card A = #S := by
  have hA : ((A : Set ZFSet.{u})) = f '' S := Set.ext fun x => (h x).trans Iff.rfl
  have h1 := Cardinal.mk_image_eq_lift f S hf
  rw [← hA] at h1
  have h2 : #((A : Set ZFSet.{u})) = Cardinal.lift.{u + 1, u} (ZFSet.card A) :=
    ZFSet.cardinalMk_coe_sort
  rw [h2, Cardinal.lift_lift] at h1
  exact Cardinal.lift_inj.mp h1

/-! ### Lean preorders as forcing posets -/

section OfPreorder

variable {P : Type u}

/-- An injective code of the elements of a type as `ZFSet`s: the von Neumann ordinal of the
position of the element in a fixed well-ordering. -/
def preorderCode (a : P) : ZFSet.{u} :=
  (Ordinal.typein (WellOrderingRel : P → P → Prop) a).toZFSet

/-- `preorderCode` is injective. -/
theorem preorderCode_injective : Function.Injective (preorderCode (P := P)) :=
  Ordinal.toZFSet_injective.comp (Ordinal.typein_injective _)

/-- Two codes agree iff the coded elements do. -/
theorem preorderCode_inj {a b : P} : preorderCode a = preorderCode b ↔ a = b :=
  preorderCode_injective.eq_iff

variable (P) in
/-- The conditions of `univPosetOfPreorder P`: the codes of the elements of `P`. -/
def preorderConditions : ZFSet.{u} :=
  ZFSet.range (preorderCode (P := P))

/-- The conditions are exactly the codes. -/
theorem mem_preorderConditions {x : ZFSet.{u}} :
    x ∈ preorderConditions P ↔ ∃ a : P, preorderCode a = x :=
  ZFSet.mem_range

/-- Every code is a condition. -/
theorem preorderCode_mem_preorderConditions (a : P) : preorderCode a ∈ preorderConditions P :=
  ZFSet.mem_range_self a

/-- The set of codes has the cardinality of `P`. -/
theorem card_preorderConditions : ZFSet.card (preorderConditions P) = #P := by
  rw [← Cardinal.mk_univ]
  exact card_eq_of_mem_iff_image preorderCode_injective fun x => by
    rw [mem_preorderConditions]
    simp

/-- The `ZFSet` of codes of the elements of a subset of `P`. -/
def codeSet (d : Set P) : ZFSet.{u} :=
  ZFSet.range fun x : d => preorderCode x.val

/-- The elements of `codeSet d` are the codes of the elements of `d`. -/
theorem mem_codeSet {d : Set P} {x : ZFSet.{u}} :
    x ∈ codeSet d ↔ ∃ a ∈ d, preorderCode a = x := by
  rw [codeSet, ZFSet.mem_range]
  exact ⟨fun ⟨a, h⟩ => ⟨a.val, a.property, h⟩, fun ⟨a, ha, h⟩ => ⟨⟨a, ha⟩, h⟩⟩

/-- The code of `a` lies in `codeSet d` iff `a ∈ d`. -/
theorem preorderCode_mem_codeSet_iff {d : Set P} {a : P} : preorderCode a ∈ codeSet d ↔ a ∈ d :=
  mem_codeSet.trans ⟨fun ⟨_, hb, he⟩ => preorderCode_injective he ▸ hb, fun h => ⟨a, h, rfl⟩⟩

/-- The `ZFSet` of the code sets of the members of a family of subsets of `P`. -/
def codeFamily (D : Set (Set P)) : ZFSet.{u} :=
  ZFSet.range fun d : D => codeSet d.val

/-- The elements of `codeFamily D` are the code sets of the members of `D`. -/
theorem mem_codeFamily {D : Set (Set P)} {x : ZFSet.{u}} :
    x ∈ codeFamily D ↔ ∃ d ∈ D, codeSet d = x := by
  rw [codeFamily, ZFSet.mem_range]
  exact ⟨fun ⟨d, h⟩ => ⟨d.val, d.property, h⟩, fun ⟨d, hd, h⟩ => ⟨⟨d, hd⟩, h⟩⟩

/-- `codeFamily D` has cardinality at most `#D`. -/
theorem card_codeFamily_le (D : Set (Set P)) : ZFSet.card (codeFamily D) ≤ #D := by
  have := ZFSet.lift_card_range_le.{u, u} (f := fun d : D => codeSet d.val)
  rwa [Cardinal.lift_id, Cardinal.lift_id] at this

variable [Preorder P]

variable (P) in
/-- The relation of `univPosetOfPreorder P`: `preorderCode a` lies below (is stronger than)
`preorderCode b` iff `b ≤ a` in `P`. -/
def preorderRel : ZFSet.{u} :=
  ZFSet.range fun ab : {ab : P × P // ab.2 ≤ ab.1} =>
    ZFSet.pair (preorderCode ab.val.1) (preorderCode ab.val.2)

/-- The elements of `preorderRel P` are the pairs of codes `(a, b)` with `b ≤ a`. -/
theorem mem_preorderRel {z : ZFSet.{u}} :
    z ∈ preorderRel P ↔ ∃ a b : P, b ≤ a ∧ ZFSet.pair (preorderCode a) (preorderCode b) = z := by
  rw [preorderRel, ZFSet.mem_range]
  exact ⟨fun ⟨ab, h⟩ => ⟨ab.val.1, ab.val.2, ab.property, h⟩,
    fun ⟨a, b, hba, h⟩ => ⟨⟨(a, b), hba⟩, h⟩⟩

/-- The pair of codes of `a` and `b` lies in `preorderRel P` iff `b ≤ a`. -/
theorem pair_mem_preorderRel_iff {a b : P} :
    ZFSet.pair (preorderCode a) (preorderCode b) ∈ preorderRel P ↔ b ≤ a := by
  rw [mem_preorderRel]
  refine ⟨fun ⟨a', b', hba, h⟩ => ?_, fun h => ⟨a, b, h, rfl⟩⟩
  obtain ⟨ha, hb⟩ := ZFSet.pair_inj.mp h
  rw [preorderCode_inj] at ha hb
  exact ha ▸ hb ▸ hba

/-- A pair in `preorderRel P` is a pair of codes `(a, b)` with `b ≤ a`. -/
theorem exists_of_pair_mem_preorderRel {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ preorderRel P) :
    ∃ a b : P, b ≤ a ∧ preorderCode a = x ∧ preorderCode b = y := by
  obtain ⟨a, b, hba, he⟩ := mem_preorderRel.mp h
  obtain ⟨ha, hb⟩ := ZFSet.pair_inj.mp he
  exact ⟨a, b, hba, ha, hb⟩

variable [OrderBot P]

variable (P) in
/-- The forcing poset in the universe given by a Lean preorder `P` with a least element: the
conditions are the codes of the elements of `P`, `preorderCode a` is stronger than
`preorderCode b` iff `b ≤ a`, and the weakest condition is the code of `⊥`. -/
def univPosetOfPreorder : ForcingPoset (Set.univ : Set ZFSet.{u}) where
  P := preorderConditions P
  le := preorderRel P
  one := preorderCode (⊥ : P)
  P_mem := Set.mem_univ _
  le_mem := Set.mem_univ _
  one_mem := Set.mem_univ _
  one_mem_P := preorderCode_mem_preorderConditions _
  le_subset z hz := by
    obtain ⟨a, b, -, rfl⟩ := mem_preorderRel.mp hz
    exact ZFSet.pair_mem_prod.mpr
      ⟨preorderCode_mem_preorderConditions a, preorderCode_mem_preorderConditions b⟩
  le_refl p hp := by
    obtain ⟨a, rfl⟩ := mem_preorderConditions.mp hp
    exact pair_mem_preorderRel_iff.mpr le_rfl
  le_trans p q r h₁ h₂ := by
    obtain ⟨a, b, hba, rfl, rfl⟩ := exists_of_pair_mem_preorderRel h₁
    obtain ⟨b', c, hcb, hb, rfl⟩ := exists_of_pair_mem_preorderRel h₂
    rw [preorderCode_inj] at hb
    subst hb
    exact pair_mem_preorderRel_iff.mpr (hcb.trans hba)
  le_one p hp := by
    obtain ⟨a, rfl⟩ := mem_preorderConditions.mp hp
    exact pair_mem_preorderRel_iff.mpr bot_le

/-- The conditions of `univPosetOfPreorder P` are the codes. -/
@[simp]
theorem univPosetOfPreorder_P : (univPosetOfPreorder P).P = preorderConditions P :=
  rfl

/-- The weakest condition of `univPosetOfPreorder P` is the code of `⊥`. -/
@[simp]
theorem univPosetOfPreorder_one : (univPosetOfPreorder P).one = preorderCode (⊥ : P) :=
  rfl

/-- The code of `a` is stronger than the code of `b` iff `b ≤ a`. -/
theorem univPosetOfPreorder_le_iff {a b : P} :
    (univPosetOfPreorder P).Le (preorderCode a) (preorderCode b) ↔ b ≤ a :=
  pair_mem_preorderRel_iff

/-- A condition below the code of an element is itself a code. -/
theorem exists_of_univPosetOfPreorder_le {x y : ZFSet.{u}} (h : (univPosetOfPreorder P).Le x y) :
    ∃ a b : P, b ≤ a ∧ preorderCode a = x ∧ preorderCode b = y :=
  exists_of_pair_mem_preorderRel h

/-- The codes of `a` and `b` are compatible iff `a` and `b` have a common upper bound. -/
theorem univPosetOfPreorder_compat_iff {a b : P} :
    (univPosetOfPreorder P).Compat (preorderCode a) (preorderCode b) ↔
      ∃ r : P, a ≤ r ∧ b ≤ r := by
  constructor
  · rintro ⟨x, hx, h₁, h₂⟩
    obtain ⟨r, rfl⟩ := mem_preorderConditions.mp hx
    exact ⟨r, univPosetOfPreorder_le_iff.mp h₁, univPosetOfPreorder_le_iff.mp h₂⟩
  · rintro ⟨r, h₁, h₂⟩
    exact ⟨preorderCode r, preorderCode_mem_preorderConditions r,
      univPosetOfPreorder_le_iff.mpr h₁, univPosetOfPreorder_le_iff.mpr h₂⟩

/-- If every set of pairwise incompatible elements of `P` is countable, then
`univPosetOfPreorder P` is ccc in the universe. -/
theorem hasCCC_univPosetOfPreorder
    (h : ∀ A : Set P, (∀ a ∈ A, ∀ b ∈ A, a ≠ b → ¬ ∃ r : P, a ≤ r ∧ b ≤ r) → A.Countable) :
    HasCCC (Set.univ : Set ZFSet.{u}) (univPosetOfPreorder P) := by
  intro A _ hA
  let A' : Set P := {a | preorderCode a ∈ A}
  have hA' : A'.Countable := by
    refine h A' fun a ha b hb hne hc => ?_
    exact hA.2 _ ha _ hb (fun he => hne (preorderCode_injective he))
      (univPosetOfPreorder_compat_iff.mpr hc)
  rw [isCountableIn_univ_iff, card_eq_of_mem_iff_image preorderCode_injective (S := A')]
  · exact Cardinal.le_aleph0_iff_set_countable.mpr hA'
  · intro x
    refine ⟨fun hx => ?_, fun ⟨a, ha, he⟩ => he ▸ ha⟩
    obtain ⟨a, rfl⟩ := mem_preorderConditions.mp (hA.1 hx)
    exact ⟨a, hx, rfl⟩

/-- The codes of a cofinal set form a dense set of `univPosetOfPreorder P`. -/
theorem isDense_codeSet {d : Set P} (hd : IsCofinal d) :
    (univPosetOfPreorder P).IsDense (codeSet d) := by
  intro x hx
  obtain ⟨a, rfl⟩ := mem_preorderConditions.mp hx
  obtain ⟨b, hb, hab⟩ := hd a
  exact ⟨preorderCode b, preorderCode_mem_codeSet_iff.mpr hb, univPosetOfPreorder_le_iff.mpr hab⟩

end OfPreorder

/-! ### Forcing posets as Lean preorders -/

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The conditions of a forcing poset, as a type. Its `Preorder` instance reverses the forcing
order, so that larger is stronger: `a ≤ b` iff `poset.Le b a`. -/
def Conditions (poset : ForcingPoset M) : Type (u + 1) :=
  {x : ZFSet.{u} // x ∈ poset.P}

variable (poset : ForcingPoset M)

/-- The reversed forcing order: `a ≤ b` iff `b` is stronger than `a`. -/
instance : Preorder poset.Conditions where
  le a b := poset.Le b.val a.val
  le_refl a := poset.le_refl a.val a.property
  le_trans _ _ _ h₁ h₂ := poset.le_trans h₂ h₁

/-- The conditions of a forcing poset form a small type. -/
instance : Small.{u} poset.Conditions :=
  ZFSet.small_coe poset.P

/-- `a ≤ b` in `poset.Conditions` iff `b` is stronger than `a` in `poset`. -/
theorem conditions_le_iff {a b : poset.Conditions} : a ≤ b ↔ poset.Le b.val a.val :=
  Iff.rfl

/-- Compatibility in `poset.Conditions` is compatibility in `poset`. -/
theorem conditions_compat_iff {a b : poset.Conditions} :
    (∃ r : poset.Conditions, a ≤ r ∧ b ≤ r) ↔ poset.Compat a.val b.val := by
  constructor
  · rintro ⟨r, h₁, h₂⟩
    exact ⟨r.val, r.property, h₁, h₂⟩
  · rintro ⟨r, hr, h₁, h₂⟩
    exact ⟨⟨r, hr⟩, h₁, h₂⟩

/-- In a forcing poset that is ccc in the universe, every set of pairwise incompatible elements
of `poset.Conditions` is countable. -/
theorem countable_of_hasCCC_univ {poset : ForcingPoset (Set.univ : Set ZFSet.{u})}
    (h : HasCCC (Set.univ : Set ZFSet.{u}) poset) (A : Set poset.Conditions)
    (hA : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → ¬ ∃ r : poset.Conditions, a ≤ r ∧ b ≤ r) :
    A.Countable := by
  let B : ZFSet.{u} :=
    ZFSet.sep (fun x => ∃ hx : x ∈ poset.P, (⟨x, hx⟩ : poset.Conditions) ∈ A) poset.P
  have hmem : ∀ x, x ∈ B ↔ ∃ a ∈ A, Subtype.val a = x := by
    intro x
    rw [ZFSet.mem_sep]
    exact ⟨fun ⟨_, hx, h⟩ => ⟨⟨x, hx⟩, h, rfl⟩,
      fun ⟨a, ha, he⟩ => he ▸ ⟨a.property, a.property, ha⟩⟩
  have hB : poset.IsAntichain B := by
    refine ⟨fun x hx => ?_, fun x hx y hy hne hc => ?_⟩
    · obtain ⟨a, -, rfl⟩ := (hmem x).mp hx
      exact a.property
    · obtain ⟨a, ha, rfl⟩ := (hmem x).mp hx
      obtain ⟨b, hb, rfl⟩ := (hmem y).mp hy
      exact hA a ha b hb (fun he => hne (he ▸ rfl)) ((conditions_compat_iff poset).mpr hc)
  have hc := isCountableIn_univ_iff.mp (h B (Set.mem_univ B) hB)
  have hB' : (B : Set ZFSet.{u}) = Subtype.val '' A := Set.ext fun x => (hmem x).trans Iff.rfl
  have h1 : #(Subtype.val '' A) = #A :=
    Cardinal.mk_image_eq (Subtype.val_injective (p := (· ∈ poset.P)))
  have h2 : #((B : Set ZFSet.{u})) = Cardinal.lift.{u + 1, u} (ZFSet.card B) :=
    ZFSet.cardinalMk_coe_sort
  rw [← Cardinal.le_aleph0_iff_set_countable, ← h1, ← hB', h2]
  simpa using Cardinal.lift_le.{u + 1}.mpr hc

end ForcingPoset

end TopologyByExample.Forcing
