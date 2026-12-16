/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer004
public import TopologyByExample.Forcing.Layer011
public import TopologyByExample.Forcing.Layer015

/-!
# `TopologyByExample.Forcing.Layer017`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Bridge.Poset
section _Consolidated_001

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
Lucas Wiman (lucaswiman).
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

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.Cohen
section _Consolidated_002

/-!
# Cohen Forcing and the Consistency of `¬ CH`

This file formalizes Cohen forcing `Add(ω, κ)` inside any transitive model `M` of ZFC as the
forcing poset of finite partial functions `κ × ω ⇀ 2` ordered by reverse inclusion
(`p ≤ q ↔ q ⊆ p`):

* `cohenPoset M κ hκM`: the Cohen forcing poset `Add(ω, κ)` in `M`.
* `cohenPoset_hasCCC`: `cohenPoset M κ hκM` has the countable chain condition in `M`, proved via
  the internal `Δ`-System Lemma (`delta_system_lemma`).
* `cohenPoset_not_CH`: for any countable transitive model `M` and `M`-generic filter `G` on
  `cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem`, `¬ CHIn (M.extend poset hG).carrier`.
* `exists_extension_not_CH`: every CTM has a generic extension satisfying `¬ CH`.
* `exists_ctm_not_CH`: there exists a countable transitive model of ZFC satisfying `¬ CH`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### The Cohen Forcing Poset -/

private theorem zfNat_two_mem : zfNat.{u} 2 ∈ M :=
  TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)

private theorem zfNat_zero_mem_two : zfNat.{u} 0 ∈ zfNat.{u} 2 :=
  zfNat_mem_iff.mpr (by omega)

private theorem zfNat_one_mem_two : zfNat.{u} 1 ∈ zfNat.{u} 2 :=
  zfNat_mem_iff.mpr (by omega)

private theorem zfNat_zero_ne_one : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by
  have := zfNat_injective h; omega

/-- The Cohen forcing poset `Add(ω, κ)` in `M`: finite partial functions `κ × ω ⇀ 2`, ordered
by reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def cohenPoset (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκM : κ ∈ M) :
    ForcingPoset M where
  P := finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2)
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2),
      ∃ q ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2),
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2))
      (finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2)))
  one := ∅
  P_mem := finPartialFunsIn_mem (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM : finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2) ∈ M :=
      finPartialFunsIn_mem (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem) zfNat_two_mem
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2),
        ∃ q ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2),
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM
        (Delta0Pred.bex_const hTrans hPM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_finPartialFunsIn (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem)
      zfNat_two_mem]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by
      ext z; simp [mem_dom]
    rw [hdom0]
    exact isFiniteIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, q'', _, r', hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈ finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2) := by
      rw [mem_finPartialFunsIn (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem)
        zfNat_two_mem]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
      rw [hdom0]; exact isFiniteIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_cohenPoset_P {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ (cohenPoset M κ hκM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat.{u} 2) ∧
        IsFunction p ∧ IsFiniteIn M (dom p) :=
  mem_finPartialFunsIn (TransitiveModel.prod_mem hκM TransitiveModel.omega_mem) zfNat_two_mem

theorem cohenPoset_le_iff {κ p q : ZFSet.{u}} (hκM : κ ∈ M) :
    (cohenPoset M κ hκM).Le p q ↔
      p ∈ (cohenPoset M κ hκM).P ∧ q ∈ (cohenPoset M κ hκM).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (cohenPoset M κ hκM).le ↔ _
  dsimp only [cohenPoset]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, p', _, q', _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩
    exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-! ### Total `2`-Valued Functions on a Finite Set are Countable -/

/-- The set of total functions `d → zfNat 2` in `M`. -/
private def twoFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] (d : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f => ZFSet.IsFunc d (zfNat.{u} 2) f)
    (TransitiveModel.powersetIn M (ZFSet.prod d (zfNat.{u} 2)))

private theorem mem_twoFunsIn {d f : ZFSet.{u}} (hd : d ∈ M) :
    f ∈ twoFunsIn M d ↔ f ∈ M ∧ ZFSet.IsFunc d (zfNat.{u} 2) f := by
  unfold twoFunsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hd zfNat_two_mem)]
  exact ⟨fun ⟨⟨hfM, _⟩, hfunc⟩ => ⟨hfM, hfunc⟩, fun ⟨hfM, hfunc⟩ => ⟨⟨hfM, hfunc.1⟩, hfunc⟩⟩

private theorem twoFunsIn_mem {d : ZFSet.{u}} (hd : d ∈ M) : twoFunsIn M d ∈ M := by
  unfold twoFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun f => ZFSet.IsFunc d (zfNat.{u} 2) f) :=
    (((Delta0Pred.isFunc hTrans hNe 1 0 2).spec zfNat_two_mem).spec hd).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hd zfNat_two_mem))

/-- Restriction to `d \ {x}` gives an injection from `{ f ∈ twoFunsIn M d | (x, b) ∈ f }`
into `twoFunsIn M (d \ {x})` in `M`. -/
private theorem isCountableIn_twoFunsIn_fiber {d x b : ZFSet.{u}}
    (hd : d ∈ M) (hxd : x ∈ d) (hb : b ∈ zfNat.{u} 2)
    (hcnt : IsCountableIn M (twoFunsIn M (d \ {x}))) :
    IsCountableIn M (ZFSet.sep (fun f => ZFSet.pair x b ∈ f) (twoFunsIn M d)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hxM : x ∈ M := hTrans hd hxd
  have hbM : b ∈ M := hTrans zfNat_two_mem hb
  have hd'M : d \ {x} ∈ M := TransitiveModel.sdiff_mem hd (TransitiveModel.singleton_mem hxM)
  have hpxbM : ZFSet.pair x b ∈ M := TransitiveModel.pair_mem hxM hbM
  let F := ZFSet.sep (fun f => ZFSet.pair x b ∈ f) (twoFunsIn M d)
  have hFM : F ∈ M := by
    have hP : Definable1 M (fun f => ZFSet.pair x b ∈ f) :=
      ((Delta0Pred.mem hNe 0 1).spec hpxbM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (twoFunsIn_mem hd)
  let Q : ZFSet.{u} → ZFSet.{u} → Prop := fun f g => g = f \ {ZFSet.pair x b}
  have hQDef : Definable2 M Q := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ z ≠ ZFSet.pair x b) ∧
        (∀ z ∈ ρ 0, z ≠ ZFSet.pair x b → z ∈ ρ 1)) :=
      ((Delta0Pred.ball hTrans 2
          ((Delta0Pred.mem hNe 0 2).and (Delta0Pred.eq hNe 0 1).not)).and
        (Delta0Pred.ball hTrans 1
          ((Delta0Pred.eq hNe 0 1).not.imp (Delta0Pred.mem hNe 0 3)))).spec hpxbM
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    simp only [Q]
    constructor
    · rintro ⟨hf, hb'⟩; ext z
      rw [ZFSet.mem_sdiff, ZFSet.mem_singleton]
      exact ⟨hf z, fun ⟨h1, h2⟩ => hb' z h1 h2⟩
    · intro heq; rw [heq]
      exact ⟨fun z hz => by simpa [ZFSet.mem_sdiff, ZFSet.mem_singleton] using hz,
        fun z h1 h2 => ZFSet.mem_sdiff.mpr ⟨h1, by simpa [ZFSet.mem_singleton] using h2⟩⟩
  have hQmem : ∀ f ∈ F, f \ {ZFSet.pair x b} ∈ M := fun f hf =>
    TransitiveModel.sdiff_mem (hTrans hFM hf) (TransitiveModel.singleton_mem hpxbM)
  obtain ⟨h, hhM, hhFn, hhdom, hhapp⟩ := mkFuncIn_mem hFM hQmem hQDef
  have hinj : HasInjectionIn M F (twoFunsIn M (d \ {x})) := by
    refine ⟨h, hhM, ⟨fun p hp => ?_, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
    · obtain ⟨f, g, rfl⟩ := hhFn.1 p hp
      have hfF : f ∈ F := hhdom ▸ mem_dom.mpr ⟨g, hp⟩
      have hg : g = f \ {ZFSet.pair x b} := (apply_eq_of_mem hhFn hp).symm.trans (hhapp f hfF)
      obtain ⟨hfT, hxb⟩ := ZFSet.mem_sep.mp hfF
      obtain ⟨hfM, hfFunc⟩ := (mem_twoFunsIn hd).mp hfT
      refine ZFSet.pair_mem_prod.mpr ⟨hfF, (mem_twoFunsIn hd'M).mpr ⟨hg ▸ hQmem f hfF, ?_, ?_⟩⟩
      · intro z hz
        rw [hg, ZFSet.mem_sdiff, ZFSet.mem_singleton] at hz
        obtain ⟨u, hud, v, hv2, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz.1)
        refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sdiff.mpr ⟨hud, fun hux => ?_⟩, hv2⟩
        rw [ZFSet.mem_singleton] at hux
        subst hux
        have hvb : v = b := (isFunction_of_isFunc hfFunc).2 u v b hz.1 hxb
        exact hz.2 (hvb ▸ rfl)
      · intro u hu
        obtain ⟨hud, hux⟩ := ZFSet.mem_sdiff.mp hu
        rw [ZFSet.mem_singleton] at hux
        obtain ⟨v, huv, huniq⟩ := hfFunc.2 u hud
        refine ⟨v, hg ▸ ZFSet.mem_sdiff.mpr ⟨huv, fun heq => ?_⟩, fun v' hv' => ?_⟩
        · rw [ZFSet.mem_singleton] at heq
          exact hux (ZFSet.pair_inj.mp heq).1
        · exact huniq v' (ZFSet.mem_sdiff.mp (hg ▸ hv')).1
    · obtain ⟨g, hg⟩ := mem_dom.mp (hhdom.symm ▸ hf)
      exact ⟨g, hg, fun g' hg' => hhFn.2 f g' g hg' hg⟩
    · have h1' : g = f₁ \ {ZFSet.pair x b} := (apply_eq_of_mem hhFn h1).symm.trans (hhapp f₁ hf₁)
      have h2' : g = f₂ \ {ZFSet.pair x b} := (apply_eq_of_mem hhFn h2).symm.trans (hhapp f₂ hf₂)
      have hxb₁ : ZFSet.pair x b ∈ f₁ := (ZFSet.mem_sep.mp hf₁).2
      have hxb₂ : ZFSet.pair x b ∈ f₂ := (ZFSet.mem_sep.mp hf₂).2
      ext z
      by_cases hz : z = ZFSet.pair x b
      · subst hz; exact ⟨fun _ => hxb₂, fun _ => hxb₁⟩
      · have hm₁ : z ∈ f₁ \ {ZFSet.pair x b} ↔ z ∈ f₁ := by
          simp [ZFSet.mem_sdiff, ZFSet.mem_singleton, hz]
        have hm₂ : z ∈ f₂ \ {ZFSet.pair x b} ↔ z ∈ f₂ := by
          simp [ZFSet.mem_sdiff, ZFSet.mem_singleton, hz]
        rw [← hm₁, ← hm₂, ← h1', ← h2']
  exact isCountableIn_of_hasInjectionIn hFM (twoFunsIn_mem hd'M) hinj hcnt

/-- For any finite set `d ∈ M`, the set `twoFunsIn M d` of total functions `d → 2` is countable
in `M`. -/
private theorem isCountableIn_twoFunsIn {d : ZFSet.{u}} (hd : d ∈ M) (hfin : IsFiniteIn M d) :
    IsCountableIn M (twoFunsIn M d) := by
  obtain ⟨k, hbij⟩ := hfin
  induction k generalizing d with
  | zero =>
    have hd0 : d = ∅ := by
      ext y; simp only [ZFSet.notMem_empty, iff_false]
      intro hy; obtain ⟨_, _, _, hfS⟩ := hbij
      obtain ⟨x, hx, _⟩ := hfS.2 y hy; exact ZFSet.notMem_empty _ hx
    have heq : twoFunsIn M d = {∅} := by
      ext f
      rw [mem_twoFunsIn hd, ZFSet.mem_singleton]
      constructor
      · rintro ⟨_, hfunc⟩
        ext z; simp only [ZFSet.notMem_empty, iff_false]
        intro hz
        obtain ⟨u, hu, _, _, _⟩ := ZFSet.mem_prod.mp (hfunc.1 hz)
        exact ZFSet.notMem_empty _ (hd0 ▸ hu)
      · rintro rfl
        exact ⟨TransitiveModel.empty_mem M,
          fun _ h => (ZFSet.notMem_empty _ h).elim,
          fun x hx => (ZFSet.notMem_empty _ (hd0 ▸ hx)).elim⟩
    rw [heq]
    exact isCountableIn_singleton (TransitiveModel.empty_mem M)
  | succ k ih =>
    obtain ⟨f, hfM, hfI, hfS⟩ := hbij
    obtain ⟨x, hkx, _⟩ := hfS.1.2 (zfNat.{u} k) (ZFSet.mem_insert _ _)
    have hxd : x ∈ d := (ZFSet.pair_mem_prod.mp (hfS.1.1 hkx)).2
    have hxM : x ∈ M := TransitiveModel.trans hd hxd
    have hd'M : d \ {x} ∈ M := TransitiveModel.sdiff_mem hd (TransitiveModel.singleton_mem hxM)
    have hcnt' := ih hd'M (hasBijectionIn_sdiff_singleton hd hxd ⟨f, hfM, hfI, hfS⟩)
    have hcnt0 := isCountableIn_twoFunsIn_fiber hd hxd zfNat_zero_mem_two hcnt'
    have hcnt1 := isCountableIn_twoFunsIn_fiber hd hxd zfNat_one_mem_two hcnt'
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hF0M : ZFSet.sep (fun f => ZFSet.pair x (zfNat.{u} 0) ∈ f) (twoFunsIn M d) ∈ M := by
      have hp0M := TransitiveModel.pair_mem hxM (hTrans zfNat_two_mem zfNat_zero_mem_two)
      have hP : Definable1 M (fun f => ZFSet.pair x (zfNat.{u} 0) ∈ f) :=
        ((Delta0Pred.mem hNe 0 1).spec hp0M).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP (twoFunsIn_mem hd)
    have hF1M : ZFSet.sep (fun f => ZFSet.pair x (zfNat.{u} 1) ∈ f) (twoFunsIn M d) ∈ M := by
      have hp1M := TransitiveModel.pair_mem hxM (hTrans zfNat_two_mem zfNat_one_mem_two)
      have hP : Definable1 M (fun f => ZFSet.pair x (zfNat.{u} 1) ∈ f) :=
        ((Delta0Pred.mem hNe 0 1).spec hp1M).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP (twoFunsIn_mem hd)
    have hunion : twoFunsIn M d =
        ZFSet.sep (fun f => ZFSet.pair x (zfNat.{u} 0) ∈ f) (twoFunsIn M d) ∪
        ZFSet.sep (fun f => ZFSet.pair x (zfNat.{u} 1) ∈ f) (twoFunsIn M d) := by
      ext g
      rw [ZFSet.mem_union, ZFSet.mem_sep, ZFSet.mem_sep]
      constructor
      · intro hg
        obtain ⟨_, hgFunc⟩ := (mem_twoFunsIn hd).mp hg
        obtain ⟨b, hxb, _⟩ := hgFunc.2 x hxd
        have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hgFunc.1 hxb)).2
        have hbw : b ∈ ZFSet.omega :=
          isOrdinal_omega.isTransitive.mem_trans hb2 (zfNat_mem_omega 2)
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hbw
        have hm2 : m < 2 := zfNat_mem_iff.mp hb2
        rcases (by omega : m = 0 ∨ m = 1) with rfl | rfl
        · exact Or.inl ⟨hg, hxb⟩
        · exact Or.inr ⟨hg, hxb⟩
      · rintro (⟨hg, _⟩ | ⟨hg, _⟩) <;> exact hg
    rw [hunion]
    exact isCountableIn_union hF0M hF1M hcnt0 hcnt1

/-! ### Cohen Forcing Has the Countable Chain Condition -/

/-- If `A ∈ M` is an uncountable subset of `(cohenPoset M κ hκM).P`, then the set
`D = { dom p | p ∈ A }` of domains of conditions in `A` belongs to `M` and is uncountable in `M`. -/
private theorem cohenPoset_doms_uncountable {κ A : ZFSet.{u}} (hκM : κ ∈ M)
    (hAM : A ∈ M) (hAsub : A ⊆ (cohenPoset M κ hκM).P) (hAUnc : ¬ IsCountableIn M A) :
    ∃ D ∈ M, (∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p) ∧ ¬ IsCountableIn M D := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hDomDef : Definable2 M (fun p d => d = dom p) :=
    (Delta0Pred.isDom hTrans hNe 0 1).toDefinable
  have hfun : ∀ p ∈ A, ∃! d, d ∈ M ∧ d = dom p := fun p hp =>
    ⟨dom p, ⟨dom_mem (hTrans hAM hp), rfl⟩, fun _ ⟨_, h⟩ => h⟩
  obtain ⟨D, hDM, hD⟩ := TransitiveModel.replacement_of_definable hDomDef hAM hfun
  have hD_iff : ∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p := fun d => by
    rw [hD]
    exact ⟨fun ⟨_, h⟩ => h, fun ⟨p, hp, heq⟩ => ⟨heq ▸ dom_mem (hTrans hAM hp), p, hp, heq⟩⟩
  refine ⟨D, hDM, hD_iff, fun hDcnt => hAUnc ?_⟩
  -- `A = ⋃_{d ∈ D} { p ∈ A | dom p = d }`, where each fiber embeds into `twoFunsIn M d`.
  have hFibMem : ∀ d ∈ D, ZFSet.sep (fun p => dom p = d) A ∈ M := by
    intro d hd
    have hdM := hTrans hDM hd
    have hP : Definable1 M (fun p => d = dom p) :=
      ((Delta0Pred.isDom hTrans hNe 1 0).spec hdM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun p => dom p = d) := hP.of_iff fun _ _ => eq_comm
    exact TransitiveModel.sep_mem_of_definable hP' hAM
  have hQDef : Definable2 M (fun d B => B = ZFSet.sep (fun p => dom p = d) A) := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ p ∈ ρ 1, p ∈ A ∧ ρ 0 = dom p) ∧ (∀ p ∈ A, ρ 0 = dom p → p ∈ ρ 1)) :=
      (Delta0Pred.ball hTrans 1
        ((Delta0Pred.mem_const hAM 0).and (Delta0Pred.isDom hTrans hNe 0 1))).and
      (Delta0Pred.ball_const hTrans hAM
        ((Delta0Pred.isDom hTrans hNe 0 1).imp (Delta0Pred.mem hNe 0 2)))
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext p; rw [ZFSet.mem_sep]
      exact ⟨fun hp => ⟨(hf p hp).1, (hf p hp).2.symm⟩, fun ⟨h1, h2⟩ => hb p h1 h2.symm⟩
    · intro heq; rw [heq]
      exact ⟨fun p hp => ⟨(ZFSet.mem_sep.mp hp).1, (ZFSet.mem_sep.mp hp).2.symm⟩,
        fun p h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2.symm⟩⟩
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hDM hFibMem hQDef
  have hAeq : A = ZFSet.sUnion (ran F) := by
    ext p
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hpA
      have hdD : dom p ∈ D := (hD_iff (dom p)).mpr ⟨p, hpA, rfl⟩
      refine ⟨apply F (dom p), mem_ran.mpr ⟨dom p, pair_apply_mem hFFn (hFdom ▸ hdD)⟩, ?_⟩
      rw [hFapp (dom p) hdD]
      exact ZFSet.mem_sep.mpr ⟨hpA, rfl⟩
    · rintro ⟨B, hBran, hpB⟩
      obtain ⟨d, hdB⟩ := mem_ran.mp hBran
      have hdD : d ∈ D := hFdom ▸ mem_dom.mpr ⟨B, hdB⟩
      have hBeq : B = ZFSet.sep (fun p => dom p = d) A :=
        (apply_eq_of_mem hFFn hdB).symm.trans (hFapp d hdD)
      exact (ZFSet.mem_sep.mp (hBeq ▸ hpB)).1
  have hFiberCnt : ∀ d ∈ D, IsCountableIn M (apply F d) := by
    intro d hdD
    rw [hFapp d hdD]
    have hdM := hTrans hDM hdD
    obtain ⟨p₀, hp₀A, rfl⟩ := (hD_iff d).mp hdD
    have hfin : IsFiniteIn M (dom p₀) := ((mem_cohenPoset_P hκM).mp (hAsub hp₀A)).2.2.2
    have hsub : ZFSet.sep (fun p => dom p = dom p₀) A ⊆ twoFunsIn M (dom p₀) := by
      intro p hp
      obtain ⟨hpA, hdp⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨hpM, hpsub, hpFn, _⟩ := (mem_cohenPoset_P hκM).mp (hAsub hpA)
      refine (mem_twoFunsIn hdM).mpr ⟨hpM, fun z hz => ?_, fun x hx => ?_⟩
      · obtain ⟨u, v, rfl⟩ := hpFn.1 z hz
        have huv := ZFSet.pair_mem_prod.mp (hpsub hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hdp ▸ mem_dom.mpr ⟨v, hz⟩, huv.2⟩
      · obtain ⟨v, hv⟩ := mem_dom.mp (hdp.symm ▸ hx)
        exact ⟨v, hv, fun v' hv' => hpFn.2 x v' v hv' hv⟩
    exact isCountableIn_of_hasInjectionIn (hFibMem (dom p₀) hdD) (twoFunsIn_mem hdM)
      (hasInjectionIn_of_subset (hFibMem (dom p₀) hdD) hsub) (isCountableIn_twoFunsIn hdM hfin)
  have hRanSurj : HasSurjectionIn M D (ran F) := by
    refine ⟨F, hFM, ⟨fun p hp => ?_, fun d hd => ?_⟩, fun B hB => ?_⟩
    · obtain ⟨d, B, rfl⟩ := hFFn.1 p hp
      exact ZFSet.pair_mem_prod.mpr ⟨hFdom ▸ mem_dom.mpr ⟨B, hp⟩, mem_ran.mpr ⟨d, hp⟩⟩
    · obtain ⟨B, hB⟩ := mem_dom.mp (hFdom.symm ▸ hd)
      exact ⟨B, hB, fun B' hB' => hFFn.2 d B' B hB' hB⟩
    · obtain ⟨d, hdB⟩ := mem_ran.mp hB
      exact ⟨d, hFdom ▸ mem_dom.mpr ⟨B, hdB⟩, hdB⟩
  have hRanCnt : IsCountableIn M (ran F) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hFM) hDM hRanSurj hDcnt
  rw [hAeq]
  exact isCountableIn_sUnion_of_isCountableIn (ran_mem hFM) hRanCnt
    fun B hB => by
      obtain ⟨d, hdB⟩ := mem_ran.mp hB
      have hdD : d ∈ D := hFdom ▸ mem_dom.mpr ⟨B, hdB⟩
      rw [← apply_eq_of_mem hFFn hdB]
      exact hFiberCnt d hdD

/-- For `e : γ ↠ A`, build the map `g : B → twoFunsIn M r` in `M` sending each `d ∈ B` to
`restrict (e ξ) r` for the least `ξ ∈ γ` with `dom (e ξ) = d`. -/
private theorem cohenPoset_restrict_map {κ A B r γ e : ZFSet.{u}} (hκM : κ ∈ M)
    (hAM : A ∈ M) (hAsub : A ⊆ (cohenPoset M κ hκM).P)
    (hBM : B ∈ M) (hrM : r ∈ M)
    (hrsub : ∀ d ∈ B, r ⊆ d)
    (hBdom : ∀ d ∈ B, ∃ p ∈ A, dom p = d)
    (hγM : γ ∈ M) (hγOrd : ZFSet.IsOrdinal γ)
    (heM : e ∈ M) (heSurj : IsSurjection γ A e) :
    ∃ g ∈ M, ZFSet.IsFunc B (twoFunsIn M r) g ∧
      ∀ d ∈ B, ∃ p ∈ A, dom p = d ∧
        apply g d = ZFSet.sep (fun z => ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) p := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have heFn := isFunction_of_isFunc heSurj.1
  have heDom := dom_eq_of_isFunc heSurj.1
  let restr : ZFSet.{u} → ZFSet.{u} := fun p =>
    ZFSet.sep (fun z => ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) p
  have hRestrMem : ∀ p ∈ M, restr p ∈ M := fun p hp => by
    have hP : Definable1 M (fun z => ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) :=
      (Delta0Pred.bex_const hTrans hrM
        (Delta0Pred.bex_const hTrans zfNat_two_mem
          (Delta0Pred.isPair hTrans hNe 1 0 2))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hp
  -- `Q d f ↔ ∃ ξ ∈ γ, ∃ p ∈ A, (ξ, p) ∈ e ∧ dom p = d ∧`
  -- `(∀ η ∈ ξ, ∀ q ∈ A, (η, q) ∈ e → dom q ≠ d) ∧ f = restr p`.
  let Q : ZFSet.{u} → ZFSet.{u} → Prop := fun d f =>
    ∃ ξ ∈ γ, ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ dom p = d ∧
      (∀ η ∈ ξ, ∀ q ∈ A, ZFSet.pair η q ∈ e → dom q ≠ d) ∧ f = restr p
  have hQDef : Definable2 M Q := by
    have hEqRestr : Delta0Pred M (fun ρ =>
        -- `0 = p, 1 = ξ, 2 = d, 3 = f`
        (∀ z ∈ ρ 3, z ∈ ρ 0 ∧ ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) ∧
        (∀ x ∈ r, ∀ y ∈ zfNat.{u} 2, ZFSet.pair x y ∈ ρ 0 → ZFSet.pair x y ∈ ρ 3)) :=
      (Delta0Pred.ball hTrans 3
        ((Delta0Pred.mem hNe 0 1).and
          (Delta0Pred.bex_const hTrans hrM
            (Delta0Pred.bex_const hTrans zfNat_two_mem
              (Delta0Pred.isPair hTrans hNe 1 0 2))))).and
      (Delta0Pred.ball_const hTrans hrM
        (Delta0Pred.ball_const hTrans zfNat_two_mem
          ((Delta0Pred.pair_mem hTrans hNe 1 0 2).imp
            (Delta0Pred.pair_mem hTrans hNe 1 0 5))))
    have hFull : Delta0Pred M (fun ρ =>
        ∃ ξ ∈ γ, ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ ρ 0 = dom p ∧
          (∀ η ∈ ξ, ∀ q ∈ A, ZFSet.pair η q ∈ e → ρ 0 ≠ dom q) ∧
          (∀ z ∈ ρ 1, z ∈ p ∧ ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) ∧
          (∀ x ∈ r, ∀ y ∈ zfNat.{u} 2, ZFSet.pair x y ∈ p → ZFSet.pair x y ∈ ρ 1)) :=
      Delta0Pred.bex_const hTrans hγM
        (Delta0Pred.bex_const hTrans hAM
          ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).and
            ((Delta0Pred.isDom hTrans hNe 0 2).and
              ((Delta0Pred.ball hTrans 1
                (Delta0Pred.ball_const hTrans hAM
                  ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
                    (Delta0Pred.isDom hTrans hNe 0 4).not))).and hEqRestr))))
    refine hFull.toDefinable.of_iff fun ρ _ => ?_
    refine exists_congr fun ξ => and_congr_right fun _ =>
      exists_congr fun p => and_congr_right fun _ => and_congr_right fun _ => ?_
    refine and_congr eq_comm (and_congr (forall_congr' fun η => imp_congr_right fun _ =>
      forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ => ne_comm) ?_)
    constructor
    · rintro ⟨hf, hb⟩; ext z; rw [ZFSet.mem_sep]
      exact ⟨hf z, fun ⟨hzp, x, hxr, y, hy2, hz⟩ => hz ▸ hb x hxr y hy2 (hz ▸ hzp)⟩
    · intro heq; rw [heq]
      exact ⟨fun z hz => ZFSet.mem_sep.mp hz,
        fun x hxr y hy2 hxy => ZFSet.mem_sep.mpr ⟨hxy, x, hxr, y, hy2, rfl⟩⟩
  have hExUniq : ∀ d ∈ B, ∃! f, f ∈ M ∧ Q d f := by
    intro d hdB
    obtain ⟨p₀, hp₀A, hp₀d⟩ := hBdom d hdB
    obtain ⟨ξ₀, hξ₀γ, hξ₀p⟩ := heSurj.2 p₀ hp₀A
    let S : Set Ordinal.{u} := { α | ∃ ξ ∈ γ, α = ξ.rank ∧ dom (apply e ξ) = d }
    have hSne : S.Nonempty :=
      ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, by rw [apply_eq_of_mem heFn hξ₀p, hp₀d]⟩
    obtain ⟨ξ, hξγ, hξr, hξd⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hpA : apply e ξ ∈ A := apply_mem_codomain heSurj.1 hξγ
    have hξpair : ZFSet.pair ξ (apply e ξ) ∈ e := pair_apply_mem heFn (heDom ▸ hξγ)
    have hmin : ∀ η ∈ ξ, ∀ q ∈ A, ZFSet.pair η q ∈ e → dom q ≠ d := by
      intro η hη q _ hηq hqd
      have hηγ : η ∈ γ := hγOrd.isTransitive.mem_trans hη hξγ
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hηγ, rfl, by rw [apply_eq_of_mem heFn hηq, hqd]⟩
        (hξr ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨restr (apply e ξ),
      ⟨hRestrMem _ (hTrans hAM hpA), ξ, hξγ, apply e ξ, hpA, hξpair, hξd, hmin, rfl⟩,
      fun f' ⟨_, ξ', hξ'γ, p', hp'A, hξ'p, hp'd, hmin', hf'⟩ => ?_⟩
    have hξeq : ξ' = ξ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with
        hlt | heq | hgt
      · exact (hmin ξ' hlt p' hp'A hξ'p hp'd).elim
      · exact heq
      · exact (hmin' ξ hgt (apply e ξ) hpA hξpair hξd).elim
    subst hξeq
    have hpeq : p' = apply e ξ' := (apply_eq_of_mem heFn hξ'p).symm
    rw [hf', hpeq]
  -- Build `g` via `mkFuncIn_mem`.
  let Fval : ZFSet.{u} → ZFSet.{u} := fun d =>
    open Classical in if h : d ∈ B then Classical.choose (hExUniq d h) else ∅
  have hQeq : Definable2 M (fun d f => f = Fval d) := by
    have hB2 : Definable2 M (fun d f => (d ∈ B ∧ Q d f) ∨ (d ∉ B ∧ f = ∅)) :=
      (((Delta0Pred.mem_const hBM 0).toDefinable.and hQDef).or
        (((Delta0Pred.mem_const hBM 0).not.and (Delta0Pred.isEmpty hTrans hNe 1)).toDefinable))
    refine hB2.of_iff fun ρ hρ => ?_
    dsimp only [Fval]
    split_ifs with hd
    · simp only [hd, true_and, not_true_eq_false, false_and, or_false]
      have hspec := Classical.choose_spec (hExUniq (ρ 0) hd)
      exact ⟨fun hQ => hspec.2 (ρ 1) ⟨hρ 1, hQ⟩, fun heq => heq ▸ hspec.1.2⟩
    · simp [hd]
  have hFvalMem : ∀ d ∈ B, Fval d ∈ M := fun d hd => by
    dsimp only [Fval]; split_ifs
    exact (Classical.choose_spec (hExUniq d hd)).1.1
  obtain ⟨g, hgM, hgFn, hgdom, hgapp⟩ := mkFuncIn_mem hBM hFvalMem hQeq
  have hgSpec : ∀ d ∈ B, Q d (apply g d) := fun d hd => by
    rw [hgapp d hd]; dsimp only [Fval]; split_ifs
    exact (Classical.choose_spec (hExUniq d hd)).1.2
  have hgFunc : ZFSet.IsFunc B (twoFunsIn M r) g := by
    refine ⟨fun z hz => ?_, fun d hd => ?_⟩
    · obtain ⟨d, f, rfl⟩ := hgFn.1 z hz
      have hdB : d ∈ B := hgdom ▸ mem_dom.mpr ⟨f, hz⟩
      have hfeq : f = apply g d := (apply_eq_of_mem hgFn hz).symm
      obtain ⟨_, _, p, hpA, _, hpd, _, hfr⟩ := hgSpec d hdB
      obtain ⟨hpM, hpsub, hpFn, _⟩ := (mem_cohenPoset_P hκM).mp (hAsub hpA)
      refine ZFSet.pair_mem_prod.mpr ⟨hdB, (mem_twoFunsIn hrM).mpr ⟨hfeq ▸ hfr ▸ hRestrMem p hpM,
        ?_, ?_⟩⟩
      · intro w hw
        rw [hfeq, hfr] at hw
        obtain ⟨_, x, hxr, y, hy2, rfl⟩ := ZFSet.mem_sep.mp hw
        exact ZFSet.pair_mem_prod.mpr ⟨hxr, hy2⟩
      · intro x hxr
        have hxd : x ∈ dom p := hpd.symm ▸ hrsub d hdB hxr
        obtain ⟨y, hxy⟩ := mem_dom.mp hxd
        have hy2 : y ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hpsub hxy)).2
        refine ⟨y, hfeq ▸ hfr ▸ ZFSet.mem_sep.mpr ⟨hxy, x, hxr, y, hy2, rfl⟩, fun y' hy' => ?_⟩
        rw [hfeq, hfr] at hy'
        exact hpFn.2 x y' y (ZFSet.mem_sep.mp hy').1 hxy
    · obtain ⟨f, hf⟩ := mem_dom.mp (hgdom.symm ▸ hd)
      exact ⟨f, hf, fun f' hf' => hgFn.2 d f' f hf' hf⟩
  refine ⟨g, hgM, hgFunc, fun d hd => ?_⟩
  obtain ⟨_, _, p, hpA, _, hpd, _, hfr⟩ := hgSpec d hd
  exact ⟨p, hpA, hpd, hfr⟩

/-- **Cohen forcing has the countable chain condition (ccc) inside `M`.** -/
theorem cohenPoset_hasCCC {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    HasCCC M (cohenPoset M κ hκM) := by
  intro A hAM hAnti
  by_contra hAUnc
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨D, hDM, hD_iff, hDUnc⟩ := cohenPoset_doms_uncountable hκM hAM hAnti.1 hAUnc
  have hDFin : ∀ d ∈ D, IsFiniteIn M d := by
    intro d hd
    obtain ⟨p, hpA, rfl⟩ := (hD_iff d).mp hd
    exact ((mem_cohenPoset_P hκM).mp (hAnti.1 hpA)).2.2.2
  obtain ⟨B, hBM, hBsub, hBUnc, r, hrM, hBroot⟩ := delta_system_lemma hDM hDUnc hDFin
  have hBtwo : ∀ d ∈ B, ∃ d' ∈ B, d' ≠ d := by
    intro d hd
    by_contra hno
    push Not at hno
    have hBeq : B = {d} := by
      ext x; rw [ZFSet.mem_singleton]
      exact ⟨fun hx => hno x hx, fun h => h ▸ hd⟩
    exact hBUnc (hBeq ▸ isCountableIn_singleton (hTrans hBM hd))
  have hrsub : ∀ d ∈ B, r ⊆ d := by
    intro d hd
    obtain ⟨d', hd', hne⟩ := hBtwo d hd
    rw [← hBroot d hd d' hd' hne.symm]
    exact fun x hx => (ZFSet.mem_inter.mp hx).1
  have hrFin : IsFiniteIn M r := by
    rcases ZFSet.eq_empty_or_nonempty B with rfl | ⟨d, hd⟩
    · exact (hBUnc isCountableIn_empty).elim
    · exact isFiniteIn_of_subset hrM (hTrans hBM hd) (hrsub d hd) (hDFin d (hBsub hd))
  obtain ⟨γ, hγM, hγOrd, e, heM, heSurj⟩ := TransitiveModel.choice hAM
  obtain ⟨g, hgM, hgFunc, hgSpec⟩ := cohenPoset_restrict_map hκM hAM hAnti.1 hBM hrM hrsub
    (fun d hd => let ⟨p, hp, hpd⟩ := (hD_iff d).mp (hBsub hd); ⟨p, hp, hpd.symm⟩)
    hγM hγOrd heM heSurj
  -- `g : B → twoFunsIn M r` cannot be injective since `B` is uncountable and `twoFunsIn M r` is
  -- countable.
  have hnotInj : ¬ IsInjection B (twoFunsIn M r) g := fun hInj =>
    hBUnc (isCountableIn_of_hasInjectionIn hBM (twoFunsIn_mem hrM) ⟨g, hgM, hInj⟩
      (isCountableIn_twoFunsIn hrM hrFin))
  have hcoll : ∃ d₁ ∈ B, ∃ d₂ ∈ B, d₁ ≠ d₂ ∧ apply g d₁ = apply g d₂ := by
    by_contra hno
    push Not at hno
    apply hnotInj
    refine ⟨hgFunc, fun d₁ hd₁ d₂ hd₂ y _ h1 h2 => ?_⟩
    by_contra hne
    exact hno d₁ hd₁ d₂ hd₂ hne
      ((apply_eq_of_mem (isFunction_of_isFunc hgFunc) h1).trans
        (apply_eq_of_mem (isFunction_of_isFunc hgFunc) h2).symm)
  obtain ⟨d₁, hd₁B, d₂, hd₂B, hdne, hgeq⟩ := hcoll
  obtain ⟨p₁, hp₁A, hp₁d, hgp₁⟩ := hgSpec d₁ hd₁B
  obtain ⟨p₂, hp₂A, hp₂d, hgp₂⟩ := hgSpec d₂ hd₂B
  have hrestrEq :
      ZFSet.sep (fun z => ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) p₁ =
      ZFSet.sep (fun z => ∃ x ∈ r, ∃ y ∈ zfNat.{u} 2, z = ZFSet.pair x y) p₂ := by
    rw [← hgp₁, ← hgp₂, hgeq]
  -- `p₁ ∪ p₂` is a common extension of `p₁` and `p₂` in `cohenPoset M κ hκM`!
  obtain ⟨hp₁M, hp₁sub, hp₁Fn, hp₁Fin⟩ := (mem_cohenPoset_P hκM).mp (hAnti.1 hp₁A)
  obtain ⟨hp₂M, hp₂sub, hp₂Fn, hp₂Fin⟩ := (mem_cohenPoset_P hκM).mp (hAnti.1 hp₂A)
  have hpne : p₁ ≠ p₂ := fun h => hdne (hp₁d.symm.trans ((h ▸ hp₂d)))
  have hqFn : IsFunction (p₁ ∪ p₂) := by
    refine ⟨fun z hz => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_union.mp hz with h | h
      · exact hp₁Fn.1 z h
      · exact hp₂Fn.1 z h
    · rcases ZFSet.mem_union.mp h1 with h1 | h1 <;>
        rcases ZFSet.mem_union.mp h2 with h2 | h2
      · exact hp₁Fn.2 x y₁ y₂ h1 h2
      · have hxr : x ∈ r := by
          rw [← hBroot d₁ hd₁B d₂ hd₂B hdne, ZFSet.mem_inter, ← hp₁d, ← hp₂d]
          exact ⟨mem_dom.mpr ⟨y₁, h1⟩, mem_dom.mpr ⟨y₂, h2⟩⟩
        have hy₁2 : y₁ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hp₁sub h1)).2
        have hm : ZFSet.pair x y₁ ∈
            ZFSet.sep (fun z => ∃ u ∈ r, ∃ v ∈ zfNat.{u} 2, z = ZFSet.pair u v) p₁ :=
          ZFSet.mem_sep.mpr ⟨h1, x, hxr, y₁, hy₁2, rfl⟩
        rw [hrestrEq, ZFSet.mem_sep] at hm
        exact hp₂Fn.2 x y₁ y₂ hm.1 h2
      · have hxr : x ∈ r := by
          rw [← hBroot d₁ hd₁B d₂ hd₂B hdne, ZFSet.mem_inter, ← hp₁d, ← hp₂d]
          exact ⟨mem_dom.mpr ⟨y₂, h2⟩, mem_dom.mpr ⟨y₁, h1⟩⟩
        have hy₁2 : y₁ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hp₂sub h1)).2
        have hm : ZFSet.pair x y₁ ∈
            ZFSet.sep (fun z => ∃ u ∈ r, ∃ v ∈ zfNat.{u} 2, z = ZFSet.pair u v) p₂ :=
          ZFSet.mem_sep.mpr ⟨h1, x, hxr, y₁, hy₁2, rfl⟩
        rw [← hrestrEq, ZFSet.mem_sep] at hm
        exact hp₁Fn.2 x y₁ y₂ hm.1 h2
      · exact hp₂Fn.2 x y₁ y₂ h1 h2
  have hdomU : dom (p₁ ∪ p₂) = dom p₁ ∪ dom p₂ := by
    ext x; simp only [mem_dom, ZFSet.mem_union]
    exact ⟨fun ⟨y, h⟩ => h.elim (fun h1 => Or.inl ⟨y, h1⟩) (fun h2 => Or.inr ⟨y, h2⟩),
      fun h => h.elim (fun ⟨y, h1⟩ => ⟨y, Or.inl h1⟩) (fun ⟨y, h2⟩ => ⟨y, Or.inr h2⟩)⟩
  have hqP : p₁ ∪ p₂ ∈ (cohenPoset M κ hκM).P := by
    rw [mem_cohenPoset_P hκM]
    exact ⟨TransitiveModel.union_mem hp₁M hp₂M,
      fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hp₁sub h) (fun h => hp₂sub h),
      hqFn, hdomU ▸ isFiniteIn_union (dom_mem hp₁M) (dom_mem hp₂M) hp₁Fin hp₂Fin⟩
  exact hAnti.2 p₁ hp₁A p₂ hp₂A hpne
    ⟨p₁ ∪ p₂, hqP,
      (cohenPoset_le_iff hκM).mpr ⟨hqP, hAnti.1 hp₁A, fun z hz => ZFSet.mem_union.mpr (Or.inl hz)⟩,
      (cohenPoset_le_iff hκM).mpr ⟨hqP, hAnti.1 hp₂A, fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩⟩

/-! ### Cohen Reals and Failure of CH -/

omit [TransitiveModel M] in
/-- Given a finite set `d` in `M` and two indices `α, β`, there exists `n : ℕ` such that neither
`(α, n)` nor `(β, n)` lies in `d`. -/
private theorem exists_nat_notMem_pair_dom {d : ZFSet.{u}} (hfin : IsFiniteIn M d)
    (α β : ZFSet.{u}) :
    ∃ n : ℕ, ZFSet.pair α (zfNat.{u} n) ∉ d ∧ ZFSet.pair β (zfNat.{u} n) ∉ d := by
  obtain ⟨k, f, _, hfI, hfS⟩ := hfin
  open Classical in
  let bound : Fin k → ℕ := fun i =>
    if h : ∃ n : ℕ, apply f (zfNat.{u} i.val) = ZFSet.pair α (zfNat.{u} n) ∨
        apply f (zfNat.{u} i.val) = ZFSet.pair β (zfNat.{u} n) then
      Classical.choose h
    else 0
  let N := (Finset.univ.sup bound) + 1
  have hle : ∀ i : Fin k, bound i < N := fun i =>
    Nat.lt_succ_of_le (Finset.le_sup (f := bound) (Finset.mem_univ i))
  refine ⟨N, fun hα => ?_, fun hβ => ?_⟩
  · obtain ⟨x, hxk, hxp⟩ := hfS.2 _ hα
    have hxw : x ∈ ZFSet.omega :=
      isOrdinal_omega.isTransitive.mem_trans hxk (zfNat_mem_omega k)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hxw
    have hik : i < k := zfNat_mem_iff.mp hxk
    have happ : apply f (zfNat.{u} i) = ZFSet.pair α (zfNat.{u} N) :=
      apply_eq_of_mem (isFunction_of_isFunc hfS.1) hxp
    have hex : ∃ n : ℕ, apply f (zfNat.{u} i) = ZFSet.pair α (zfNat.{u} n) ∨
        apply f (zfNat.{u} i) = ZFSet.pair β (zfNat.{u} n) := ⟨N, Or.inl happ⟩
    have hbd : bound ⟨i, hik⟩ = Classical.choose hex := by simp [bound, hex]
    rcases Classical.choose_spec hex with h1 | h2
    · have hN := zfNat_injective (ZFSet.pair_inj.mp (happ.symm.trans h1)).2
      have := hle ⟨i, hik⟩; omega
    · have hN := zfNat_injective (ZFSet.pair_inj.mp (happ.symm.trans h2)).2
      have := hle ⟨i, hik⟩; omega
  · obtain ⟨x, hxk, hxp⟩ := hfS.2 _ hβ
    have hxw : x ∈ ZFSet.omega :=
      isOrdinal_omega.isTransitive.mem_trans hxk (zfNat_mem_omega k)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hxw
    have hik : i < k := zfNat_mem_iff.mp hxk
    have happ : apply f (zfNat.{u} i) = ZFSet.pair β (zfNat.{u} N) :=
      apply_eq_of_mem (isFunction_of_isFunc hfS.1) hxp
    have hex : ∃ n : ℕ, apply f (zfNat.{u} i) = ZFSet.pair α (zfNat.{u} n) ∨
        apply f (zfNat.{u} i) = ZFSet.pair β (zfNat.{u} n) := ⟨N, Or.inr happ⟩
    have hbd : bound ⟨i, hik⟩ = Classical.choose hex := by simp [bound, hex]
    rcases Classical.choose_spec hex with h1 | h2
    · have hN := zfNat_injective (ZFSet.pair_inj.mp (happ.symm.trans h1)).2
      have := hle ⟨i, hik⟩; omega
    · have hN := zfNat_injective (ZFSet.pair_inj.mp (happ.symm.trans h2)).2
      have := hle ⟨i, hik⟩; omega

/-- For distinct `α ≠ β ∈ κ`, the set of Cohen conditions distinguishing the `α`-th and `β`-th
Cohen reals is in `M` and dense in `cohenPoset M κ hκM`. -/
theorem cohenPoset_dense_diff {κ α β : ZFSet.{u}} (hκM : κ ∈ M)
    (hα : α ∈ κ) (hβ : β ∈ κ) (hne : α ≠ β) :
    let D := ZFSet.sep (fun p => ∃ n ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ p ∧
      ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ p) (cohenPoset M κ hκM).P
    D ∈ M ∧ (cohenPoset M κ hκM).IsDense D := by
  intro D
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hαM : α ∈ M := hTrans hκM hα
  have hβM : β ∈ M := hTrans hκM hβ
  have h0M : zfNat.{u} 0 ∈ M := hTrans zfNat_two_mem zfNat_zero_mem_two
  have h1M : zfNat.{u} 1 ∈ M := hTrans zfNat_two_mem zfNat_one_mem_two
  have hDM : D ∈ M := by
    have hP : Definable1 M (fun p => ∃ n ∈ ZFSet.omega,
        (∃ u ∈ M, u = ZFSet.pair α n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ p) ∧
        (∃ v ∈ M, v = ZFSet.pair β n ∧ ZFSet.pair v (zfNat.{u} 0) ∈ p)) :=
      (DefinablePred.bex_const hTrans TransitiveModel.omega_mem
        ((DefinablePred.ex
          (((Delta0Pred.isPair hTrans hNe 0 2 1).spec hαM).toDefinable.and
            ((Delta0Pred.pair_mem hTrans hNe 1 0 3).spec h1M).toDefinable)).and
          (DefinablePred.ex
            (((Delta0Pred.isPair hTrans hNe 0 2 1).spec hβM).toDefinable.and
              ((Delta0Pred.pair_mem hTrans hNe 1 0 3).spec h0M).toDefinable)))).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun p => ∃ n ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ p ∧
        ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ p) := by
      refine hP.of_iff fun ρ _ => exists_congr fun n => and_congr_right fun hn => ?_
      have hnM := hTrans TransitiveModel.omega_mem hn
      exact and_congr
        ⟨fun ⟨u, _, hu, hmem⟩ => hu ▸ hmem,
          fun hmem => ⟨_, TransitiveModel.pair_mem hαM hnM, rfl, hmem⟩⟩
        ⟨fun ⟨v, _, hv, hmem⟩ => hv ▸ hmem,
          fun hmem => ⟨_, TransitiveModel.pair_mem hβM hnM, rfl, hmem⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' (cohenPoset M κ hκM).P_mem
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpsub, hpFn, hpFin⟩ := (mem_cohenPoset_P hκM).mp hpP
  obtain ⟨n, hαn, hβn⟩ := exists_nat_notMem_pair_dom hpFin α β
  have hnw : zfNat.{u} n ∈ ZFSet.omega := zfNat_mem_omega n
  have hnM : zfNat.{u} n ∈ M := hTrans TransitiveModel.omega_mem hnw
  let u := ZFSet.pair α (zfNat.{u} n)
  let v := ZFSet.pair β (zfNat.{u} n)
  have huv : u ≠ v := fun h => hne (ZFSet.pair_inj.mp h).1
  have huM : u ∈ M := TransitiveModel.pair_mem hαM hnM
  have hvM : v ∈ M := TransitiveModel.pair_mem hβM hnM
  let q := insert (ZFSet.pair u (zfNat.{u} 1)) (insert (ZFSet.pair v (zfNat.{u} 0)) p)
  have hqM : q ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem huM h1M)
    (TransitiveModel.insert_mem (TransitiveModel.pair_mem hvM h0M) hpM)
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
      · exact ⟨u, zfNat.{u} 1, rfl⟩
      · rcases ZFSet.mem_insert_iff.mp h' with rfl | h''
        · exact ⟨v, zfNat.{u} 0, rfl⟩
        · exact hpFn.1 z h''
    · rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
        · exact (ZFSet.pair_inj.mp h2).2.symm
        · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
          · exact (huv (ZFSet.pair_inj.mp h2).1).elim
          · exact (hαn (mem_dom.mpr ⟨b₂, h2⟩)).elim
      · rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
          rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
          · exact (huv (ZFSet.pair_inj.mp h2).1.symm).elim
          · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
            · exact (ZFSet.pair_inj.mp h2).2.symm
            · exact (hβn (mem_dom.mpr ⟨b₂, h2⟩)).elim
        · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
            exact (hαn (mem_dom.mpr ⟨b₁, h1⟩)).elim
          · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
              exact (hβn (mem_dom.mpr ⟨b₁, h1⟩)).elim
            · exact hpFn.2 a b₁ b₂ h1 h2
  have hdomq : dom q = insert u (insert v (dom p)) := by
    ext x; simp only [mem_dom, q, ZFSet.mem_insert_iff, ZFSet.pair_inj]
    constructor
    · rintro ⟨y, ⟨rfl, _⟩ | ⟨rfl, _⟩ | hp⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr ⟨y, hp⟩)
    · rintro (rfl | rfl | ⟨y, hp⟩)
      · exact ⟨zfNat.{u} 1, Or.inl ⟨rfl, rfl⟩⟩
      · exact ⟨zfNat.{u} 0, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩
      · exact ⟨y, Or.inr (Or.inr hp)⟩
  have hqP : q ∈ (cohenPoset M κ hκM).P := by
    rw [mem_cohenPoset_P hκM]
    refine ⟨hqM, fun z hz => ?_, hqFn, hdomq ▸ isFiniteIn_insert huM
      (TransitiveModel.insert_mem hvM (dom_mem hpM)) (isFiniteIn_insert hvM (dom_mem hpM) hpFin)⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hnw⟩, zfNat_one_mem_two⟩
    · rcases ZFSet.mem_insert_iff.mp h' with rfl | h''
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hnw⟩, zfNat_zero_mem_two⟩
      · exact hpsub h''
  have hqD : q ∈ D := ZFSet.mem_sep.mpr ⟨hqP, zfNat.{u} n, hnw, ZFSet.mem_insert _ _,
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩
  have hpq : p ⊆ q := fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)
  exact ⟨q, hqD, (cohenPoset_le_iff hκM).mpr ⟨hqP, hpP, hpq⟩⟩

/-- **Cohen's Theorem (`¬ CH` in a generic extension):** forcing with `Add(ω, ω₂^M)` over a
countable transitive model `M` produces a generic extension `M[G]` in which `CH` fails. -/
theorem cohenPoset_not_CH (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    ¬ CHIn (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let κ := aleph2In M.carrier
  let poset := cohenPoset M.carrier κ aleph2In_mem
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem aleph2In_mem
  have h1MG : zfNat.{u} 1 ∈ MG := hTransMG hWMG (zfNat_mem_omega 1)
  -- `F = ⋃₀ G ∈ MG` is a partial function `(κ × ω) ⇀ 2`.
  let F := ZFSet.sUnion (genericSet poset G)
  have hFMG : F ∈ MG :=
    TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      rw [mem_genericSet hG.subset] at hpG
      exact ((mem_cohenPoset_P aleph2In_mem).mp (hG.subset hpG)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2'⟩ := ZFSet.mem_sUnion.mp h2
      rw [mem_genericSet hG.subset] at hp₁G hp₂G
      obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hp₁G hp₂G
      have hrsub1 := ((cohenPoset_le_iff aleph2In_mem).mp hr1).2.2
      have hrsub2 := ((cohenPoset_le_iff aleph2In_mem).mp hr2).2.2
      have hrFn := ((mem_cohenPoset_P aleph2In_mem).mp (hG.subset hrG)).2.2.1
      exact hrFn.2 a b₁ b₂ (hrsub1 h1') (hrsub2 h2')
  -- Build the map `α ↦ { n ∈ ω | ((α, n), 1) ∈ F }` from `κ` into `powersetIn MG ω`.
  let realOf : ZFSet.{u} → ZFSet.{u} := fun α =>
    ZFSet.sep (fun n => ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F) ZFSet.omega
  have hRealMem : ∀ α ∈ κ, realOf α ∈ MG := by
    intro α hα
    have hαMG := hTransMG hκMG hα
    have hP : Definable1 MG (fun n => ∃ u ∈ MG, u = ZFSet.pair α n ∧
        ZFSet.pair u (zfNat.{u} 1) ∈ F) :=
      (DefinablePred.ex
        (((Delta0Pred.isPair hTransMG hNeMG 0 2 1).spec hαMG).toDefinable.and
          ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 MG (fun n => ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F) := by
      refine hP.of_iff fun ρ hρ => ?_
      exact ⟨fun ⟨u, _, hu, hm⟩ => by simpa [hu] using hm,
        fun hm => ⟨_, TransitiveModel.pair_mem hαMG (hρ 0), rfl, hm⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' hWMG
  have hRealDef : Definable2 MG (fun α a => a = realOf α) := by
    have h1 : DefinablePred MG (fun ρ =>
        (∀ n ∈ ρ 1, n ∈ ZFSet.omega ∧
          ∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) ∧
        (∀ n ∈ ZFSet.omega,
          (∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) → n ∈ ρ 1)) :=
      ((DefinablePred.ball hTransMG 1
        ((Delta0Pred.mem_const hWMG 0).toDefinable.and
          (DefinablePred.ex
            ((Delta0Pred.isPair hTransMG hNeMG 2 1 0).toDefinable.and
              ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)))).and
      (DefinablePred.ball_const hTransMG hWMG
        ((DefinablePred.ex
          ((Delta0Pred.isPair hTransMG hNeMG 2 1 0).toDefinable.and
            ((Delta0Pred.pair_mem_const hTransMG hNeMG hFMG 1 0).spec h1MG).toDefinable)).imp
          (Delta0Pred.mem hNeMG 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    refine h1.of_iff fun ρ hρ => ?_
    have hex_iff : ∀ n ∈ ZFSet.omega,
        (∃ u ∈ MG, u = ZFSet.pair (ρ 0) n ∧ ZFSet.pair u (zfNat.{u} 1) ∈ F) ↔
        ZFSet.pair (ZFSet.pair (ρ 0) n) (zfNat.{u} 1) ∈ F := fun n hn =>
      ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
        fun hm => ⟨_, TransitiveModel.pair_mem (hρ 0) (hTransMG hWMG hn), rfl, hm⟩⟩
    constructor
    · rintro ⟨hf, hb⟩; ext n; rw [ZFSet.mem_sep]
      exact ⟨fun hn => let ⟨hw, hu⟩ := hf n hn; ⟨hw, (hex_iff n hw).mp hu⟩,
        fun ⟨hw, hm⟩ => hb n hw ((hex_iff n hw).mpr hm)⟩
    · intro heq; rw [heq]
      exact ⟨fun n hn => let ⟨hw, hm⟩ := ZFSet.mem_sep.mp hn; ⟨hw, (hex_iff n hw).mpr hm⟩,
        fun n hw hu => ZFSet.mem_sep.mpr ⟨hw, (hex_iff n hw).mp hu⟩⟩
  obtain ⟨h, hhMG, hhFn, hhdom, hhapp⟩ := mkFuncIn_mem hκMG hRealMem hRealDef
  -- Show `h : κ ↪ powersetIn MG ω` is injective using `cohenPoset_dense_diff`.
  have hinj : HasInjectionIn MG κ (TransitiveModel.powersetIn MG ZFSet.omega) := by
    refine ⟨h, hhMG, ⟨fun z hz => ?_, fun α hα => ?_⟩, fun α hα β hβ a _ h1 h2 => ?_⟩
    · obtain ⟨α, a, rfl⟩ := hhFn.1 z hz
      have hακ : α ∈ κ := hhdom ▸ mem_dom.mpr ⟨a, hz⟩
      have ha : a = realOf α := (apply_eq_of_mem hhFn hz).symm.trans (hhapp α hακ)
      exact ZFSet.pair_mem_prod.mpr ⟨hακ,
        (TransitiveModel.mem_powersetIn hWMG).mpr ⟨ha ▸ hRealMem α hακ, ha ▸ ZFSet.sep_subset⟩⟩
    · obtain ⟨a, ha⟩ := mem_dom.mp (hhdom.symm ▸ hα)
      exact ⟨a, ha, fun a' ha' => hhFn.2 α a' a ha' ha⟩
    · by_contra hne
      have ha1 : a = realOf α := (apply_eq_of_mem hhFn h1).symm.trans (hhapp α hα)
      have ha2 : a = realOf β := (apply_eq_of_mem hhFn h2).symm.trans (hhapp β hβ)
      have hrealEq : realOf α = realOf β := ha1.symm.trans ha2
      obtain ⟨hDM, hDdense⟩ := cohenPoset_dense_diff (M := M.carrier) aleph2In_mem hα hβ hne
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDdense
      obtain ⟨_, n, hnw, h1p, h0p⟩ := ZFSet.mem_sep.mp hpD
      have h1F : ZFSet.pair (ZFSet.pair α n) (zfNat.{u} 1) ∈ F :=
        ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h1p⟩
      have h0F : ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 0) ∈ F :=
        ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, h0p⟩
      have hnα : n ∈ realOf α := ZFSet.mem_sep.mpr ⟨hnw, h1F⟩
      rw [hrealEq] at hnα
      have h1Fβ : ZFSet.pair (ZFSet.pair β n) (zfNat.{u} 1) ∈ F := (ZFSet.mem_sep.mp hnα).2
      exact zfNat_zero_ne_one (hFFn.2 (ZFSet.pair β n) (zfNat.{u} 0) (zfNat.{u} 1) h0F h1Fβ)
  -- CCC preserves `ω₁` and `ω₂`, so `CHIn MG` would give `ω₂^{M[G]} ↪ ω₁^{M[G]}`, contradiction!
  intro hCH
  have hccc := cohenPoset_hasCCC (M := M.carrier) (aleph2In_mem (M := M.carrier))
  have h1eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have h2eq : aleph2In MG = κ := ccc_aleph2In_eq M poset hccc hG
  have hinj2 : HasInjectionIn MG (aleph2In MG) (aleph1In MG) :=
    hasInjectionIn_trans (aleph2In_mem (M := MG))
      (TransitiveModel.powersetIn_mem hWMG) (aleph1In_mem (M := MG)) (h2eq ▸ hinj) hCH
  exact not_hasInjectionIn_aleph2In_aleph1In (M := MG) hinj2

/-- Every countable transitive model of ZFC has a generic extension in which `CH` fails. -/
theorem exists_extension_not_CH (M : CTM.{u}) :
    ∃ (poset : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric poset G),
      ¬ CHIn (M.extend poset hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, _⟩ := exists_generic M poset poset.one_mem_P
  exact ⟨poset, G, hG, cohenPoset_not_CH M hG⟩

/-- There exists a countable transitive model of ZFC in which the Continuum Hypothesis fails. -/
theorem exists_ctm_not_CH : ∃ M : CTM.{u}, ¬ CHIn M.carrier := by
  obtain ⟨M₀⟩ := exists_ctm.{u}
  obtain ⟨poset, G, hG, hnotCH⟩ := exists_extension_not_CH M₀
  exact ⟨M₀.extend poset hG, hnotCH⟩

end TopologyByExample.Forcing

end
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.Collapse
section _Consolidated_003

/-!
# Collapse Forcing and the Consistency of `CH`

This file formalizes the `σ`-closed forcing poset `Col(ω₁, P(ω))` inside any transitive model `M`
of ZFC as the forcing poset of countable partial functions `ω₁^M ⇀ P^M(ω)` ordered by reverse
inclusion (`p ≤ q ↔ q ⊆ p`):

* `collapsePoset M`: the collapse forcing poset in `M`.
* `collapsePoset_isSigmaClosed`: `collapsePoset M` is `σ`-closed in `M`.
* `collapsePoset_CH`: for any countable transitive model `M` and `M`-generic filter `G` on
  `collapsePoset M.carrier`, `CHIn (M.extend (collapsePoset M.carrier) hG).carrier`.
* `exists_extension_CH`: every CTM has a generic extension satisfying `CH`.
* `exists_ctm_CH`: there exists a countable transitive model of ZFC satisfying `CH`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### The Collapse Forcing Poset -/

/-- The `σ`-closed forcing poset of countable partial functions `ω₁^M ⇀ P^M(ω)`, ordered by
reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def collapsePoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega)
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
      ∃ q ∈ cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega))
      (cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega)))
  one := ∅
  P_mem := cntPartialFunsIn_mem aleph1In_mem
    (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM : cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) ∈ M :=
      cntPartialFunsIn_mem aleph1In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
        ∃ q ∈ cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM
        (Delta0Pred.bex_const hTrans hPM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_cntPartialFunsIn aleph1In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
    rw [hdom0]
    exact isCountableIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, q'', _, r', hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈
        cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) := by
      rw [mem_cntPartialFunsIn aleph1In_mem
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
      rw [hdom0]; exact isCountableIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_collapsePoset_P {p : ZFSet.{u}} :
    p ∈ (collapsePoset M).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) ∧
        IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn aleph1In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)

theorem collapsePoset_le_iff {p q : ZFSet.{u}} :
    (collapsePoset M).Le p q ↔
      p ∈ (collapsePoset M).P ∧ q ∈ (collapsePoset M).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (collapsePoset M).le ↔ _
  dsimp only [collapsePoset]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, p', _, q', _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩
    exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-! ### `collapsePoset M` is `σ`-Closed -/

/-- `collapsePoset M` is `σ`-closed in `M`: the union of any descending `ω`-sequence of countable
partial functions is a countable partial function extending all of them. -/
theorem collapsePoset_isSigmaClosed : IsSigmaClosed M (collapsePoset M) := by
  intro s hsM hsFunc hdesc
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hsFn := isFunction_of_isFunc hsFunc
  have hsDom := dom_eq_of_isFunc hsFunc
  have hmono : ∀ m n : ℕ, n ≤ m → apply s (zfNat.{u} n) ⊆ apply s (zfNat.{u} m) := by
    intro m
    induction m with
    | zero =>
      intro n hn
      have : n = 0 := by omega
      subst this; exact fun _ h => h
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact fun _ h => h
      · have hstep := (collapsePoset_le_iff.mp (hdesc m)).2.2
        exact fun x hx => hstep (ih n (Nat.lt_succ_iff.mp hlt) hx)
  let q := ZFSet.sUnion (ran s)
  have hqM : q ∈ M := TransitiveModel.sUnion_mem (ran_mem hsM)
  have hranP : ∀ p ∈ ran s, p ∈ (collapsePoset M).P := by
    intro p hp
    obtain ⟨w, hwp⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hsFunc.1 hwp)).2
  have hqsub : q ⊆ ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) := by
    intro z hz
    obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
    exact (mem_collapsePoset_P.mp (hranP p hp)).2.1 hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
      exact (mem_collapsePoset_P.mp (hranP p hp)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨w₁, hw₁⟩ := mem_ran.mp hp₁
      obtain ⟨w₂, hw₂⟩ := mem_ran.mp hp₂
      have hw₁w : w₁ ∈ ZFSet.omega := hsDom ▸ mem_dom.mpr ⟨p₁, hw₁⟩
      have hw₂w : w₂ ∈ ZFSet.omega := hsDom ▸ mem_dom.mpr ⟨p₂, hw₂⟩
      obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hw₁w
      obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hw₂w
      have hp₁eq : p₁ = apply s (zfNat.{u} n₁) := (apply_eq_of_mem hsFn hw₁).symm
      have hp₂eq : p₂ = apply s (zfNat.{u} n₂) := (apply_eq_of_mem hsFn hw₂).symm
      let m := max n₁ n₂
      have h1m : ZFSet.pair a b₁ ∈ apply s (zfNat.{u} m) :=
        hmono m n₁ (Nat.le_max_left n₁ n₂) (hp₁eq ▸ h1')
      have h2m : ZFSet.pair a b₂ ∈ apply s (zfNat.{u} m) :=
        hmono m n₂ (Nat.le_max_right n₁ n₂) (hp₂eq ▸ h2')
      have hmP : apply s (zfNat.{u} m) ∈ (collapsePoset M).P :=
        apply_mem_codomain hsFunc (zfNat_mem_omega m)
      exact (mem_collapsePoset_P.mp hmP).2.2.1.2 a b₁ b₂ h1m h2m
  -- `dom q = ⋃_{n ∈ ω} dom (s(n))` is a countable union of countable sets in `M`!
  have hDomStepDef : Definable2 M (fun n d =>
      ∃ p ∈ ran s, ZFSet.pair n p ∈ s ∧ d = dom p) :=
    (Delta0Pred.bex_const hTrans (ran_mem hsM)
      ((Delta0Pred.pair_mem_const hTrans hNe hsM 1 0).and
        (Delta0Pred.isDom hTrans hNe 0 2))).toDefinable
  have hDomFuncDef : Definable2 M (fun n d =>
      (n ∈ ZFSet.omega ∧ d = dom (apply s n)) ∨ (n ∉ ZFSet.omega ∧ d = ∅)) := by
    have hD : Definable2 M (fun n d =>
        (n ∈ ZFSet.omega ∧ ∃ p ∈ ran s, ZFSet.pair n p ∈ s ∧ d = dom p) ∨
        (n ∉ ZFSet.omega ∧ d = ∅)) :=
      ((Delta0Pred.mem_const hW 0).toDefinable.and hDomStepDef).or
        (((Delta0Pred.mem_const hW 0).not.and (Delta0Pred.isEmpty hTrans hNe 1)).toDefinable)
    refine hD.of_iff fun ρ _ => or_congr (and_congr_right fun hn => ?_) Iff.rfl
    constructor
    · rintro ⟨p, _, hnp, hdeq⟩; rw [hdeq, apply_eq_of_mem hsFn hnp]
    · intro hd
      have hpair := pair_apply_mem hsFn (hsDom ▸ hn)
      exact ⟨apply s (ρ 0), mem_ran.mpr ⟨ρ 0, hpair⟩, hpair, hd⟩
  let domAt : ZFSet.{u} → ZFSet.{u} := fun n =>
    open Classical in if n ∈ ZFSet.omega then dom (apply s n) else ∅
  have hDomAtDef : Definable2 M (fun n d => d = domAt n) := by
    refine hDomFuncDef.of_iff fun ρ _ => ?_
    dsimp only [domAt]
    split_ifs with hn
    · simp [hn]
    · simp [hn]
  have hDomAtMem : ∀ n ∈ ZFSet.omega, domAt n ∈ M := fun n hn => by
    dsimp only [domAt]; split_ifs
    exact dom_mem (apply_mem hsM (hTrans hW hn))
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hW hDomAtMem hDomAtDef
  have hdomq : dom q = ZFSet.sUnion (ran F) := by
    ext x
    rw [mem_dom, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨y, hxy⟩
      obtain ⟨p, hp, hxyp⟩ := ZFSet.mem_sUnion.mp hxy
      obtain ⟨n, hnp⟩ := mem_ran.mp hp
      have hnw : n ∈ ZFSet.omega := hsDom ▸ mem_dom.mpr ⟨p, hnp⟩
      have hpeq : p = apply s n := (apply_eq_of_mem hsFn hnp).symm
      refine ⟨apply F n, mem_ran.mpr ⟨n, pair_apply_mem hFFn (hFdom ▸ hnw)⟩, ?_⟩
      rw [hFapp n hnw]
      dsimp only [domAt]; split_ifs
      exact mem_dom.mpr ⟨y, hpeq ▸ hxyp⟩
    · rintro ⟨d, hdran, hxd⟩
      obtain ⟨n, hnd⟩ := mem_ran.mp hdran
      have hnw : n ∈ ZFSet.omega := hFdom ▸ mem_dom.mpr ⟨d, hnd⟩
      have hdeq : d = dom (apply s n) := by
        have := (apply_eq_of_mem hFFn hnd).symm.trans (hFapp n hnw)
        dsimp only [domAt] at this; split_ifs at this
        exact this
      obtain ⟨y, hxy⟩ := mem_dom.mp (hdeq ▸ hxd)
      exact ⟨y, ZFSet.mem_sUnion.mpr ⟨apply s n,
        mem_ran.mpr ⟨n, pair_apply_mem hsFn (hsDom ▸ hnw)⟩, hxy⟩⟩
  have hdomCnt : IsCountableIn M (dom q) := by
    rw [hdomq]
    refine hasInjectionIn_sUnion_of_indexed_countable hW hasInjectionIn_omega_prod_omega
      hFM hFFn hFdom fun n hn => ?_
    rw [hFapp n hn]
    dsimp only [domAt]; split_ifs
    exact (mem_collapsePoset_P.mp (apply_mem_codomain hsFunc hn)).2.2.2
  have hqP : q ∈ (collapsePoset M).P := mem_collapsePoset_P.mpr ⟨hqM, hqsub, hqFn, hdomCnt⟩
  refine ⟨q, hqP, fun n => collapsePoset_le_iff.mpr
    ⟨hqP, apply_mem_codomain hsFunc (zfNat_mem_omega n), fun z hz =>
      ZFSet.mem_sUnion.mpr ⟨apply s (zfNat.{u} n),
        mem_ran.mpr ⟨zfNat.{u} n, pair_apply_mem hsFn (hsDom ▸ zfNat_mem_omega n)⟩, hz⟩⟩⟩

/-! ### Density and `CH` in the Generic Extension -/

/-- For every `x ∈ P^M(ω)`, the set of conditions in `collapsePoset M` having `x` in their range
is in `M` and dense in `collapsePoset M`. -/
private theorem collapsePoset_dense_surj {x : ZFSet.{u}}
    (hx : x ∈ TransitiveModel.powersetIn M ZFSet.omega) :
    let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α x ∈ p) (collapsePoset M).P
    D ∈ M ∧ (collapsePoset M).IsDense D := by
  intro D
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPowM := TransitiveModel.powersetIn_mem (M := M) TransitiveModel.omega_mem
  have hxM : x ∈ M := hTrans hPowM hx
  have hDM : D ∈ M := by
    have hP : Definable1 M (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α x ∈ p) :=
      (Delta0Pred.bex_const hTrans aleph1In_mem
        ((Delta0Pred.pair_mem hTrans hNe 1 0 2).spec hxM)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (collapsePoset M).P_mem
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpsub, hpFn, hpCnt⟩ := mem_collapsePoset_P.mp hpP
  -- Since `dom p` is countable and `ω₁^M` is uncountable, pick `α ∈ ω₁^M \ dom p`.
  have hex : ∃ α ∈ aleph1In M, α ∉ dom p := by
    by_contra hno
    push Not at hno
    exact not_isCountableIn_aleph1In
      (isCountableIn_of_hasInjectionIn aleph1In_mem (dom_mem hpM)
        (hasInjectionIn_of_subset aleph1In_mem hno) hpCnt)
  obtain ⟨α, hα1, hαdom⟩ := hex
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  let q := insert (ZFSet.pair α x) p
  have hqM : q ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hαM hxM) hpM
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
      · exact ⟨α, x, rfl⟩
      · exact hpFn.1 z h'
    · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
      · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
        exact (hαdom (mem_dom.mpr ⟨b₂, h2'⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
        exact (hαdom (mem_dom.mpr ⟨b₁, h1'⟩)).elim
      · exact hpFn.2 a b₁ b₂ h1' h2'
  have hdomq : dom q = insert α (dom p) := by
    ext z; simp only [mem_dom, q, ZFSet.mem_insert_iff, ZFSet.pair_inj]
    exact ⟨fun ⟨y, h⟩ => h.elim (fun ⟨h1, _⟩ => Or.inl h1) (fun hp => Or.inr ⟨y, hp⟩),
      fun h => h.elim (fun h1 => ⟨x, Or.inl ⟨h1, rfl⟩⟩) (fun ⟨y, hp⟩ => ⟨y, Or.inr hp⟩)⟩
  have hqP : q ∈ (collapsePoset M).P := by
    rw [mem_collapsePoset_P]
    refine ⟨hqM, fun z hz => ?_, hqFn, hdomq ▸ isCountableIn_insert hαM (dom_mem hpM) hpCnt⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
    · exact ZFSet.pair_mem_prod.mpr ⟨hα1, hx⟩
    · exact hpsub h'
  have hqD : q ∈ D := ZFSet.mem_sep.mpr ⟨hqP, α, hα1, ZFSet.mem_insert _ _⟩
  exact ⟨q, hqD, collapsePoset_le_iff.mpr ⟨hqP, hpP, fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩

/-- **Consistency of `CH` via `σ`-closed collapse forcing:** forcing with `collapsePoset M.carrier`
over any countable transitive model `M` produces a generic extension `M[G]` satisfying `CH`. -/
theorem collapsePoset_CH (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (collapsePoset M.carrier) G) :
    CHIn (M.extend (collapsePoset M.carrier) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := collapsePoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hclosed : IsSigmaClosed M.carrier poset := collapsePoset_isSigmaClosed
  have hPowEq : TransitiveModel.powersetIn MG ZFSet.omega =
      TransitiveModel.powersetIn M.carrier ZFSet.omega :=
    sigmaClosed_powersetIn_omega_eq M poset hclosed hG
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    sigmaClosed_aleph1In_eq M poset hclosed hG
  -- `F = ⋃₀ G ∈ MG` is a partial function `ω₁^{M[G]} ⇀ P^{M[G]}(ω)` surjective onto `P^{M[G]}(ω)`.
  let F := ZFSet.sUnion (genericSet poset G)
  have hFMG : F ∈ MG :=
    TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hFsub : F ⊆ ZFSet.prod (aleph1In MG) (TransitiveModel.powersetIn MG ZFSet.omega) := by
    rw [h1Eq, hPowEq]
    intro z hz
    obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
    rw [mem_genericSet hG.subset] at hpG
    exact (mem_collapsePoset_P.mp (hG.subset hpG)).2.1 hzp
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      rw [mem_genericSet hG.subset] at hpG
      exact (mem_collapsePoset_P.mp (hG.subset hpG)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2'⟩ := ZFSet.mem_sUnion.mp h2
      rw [mem_genericSet hG.subset] at hp₁G hp₂G
      obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hp₁G hp₂G
      have hrsub1 := (collapsePoset_le_iff.mp hr1).2.2
      have hrsub2 := (collapsePoset_le_iff.mp hr2).2.2
      have hrFn := (mem_collapsePoset_P.mp (hG.subset hrG)).2.2.1
      exact hrFn.2 a b₁ b₂ (hrsub1 h1') (hrsub2 h2')
  -- Extend `F` by mapping every `α ∈ ω₁^{M[G]} \ dom F` to `∅ ∈ P^{M[G]}(ω)`.
  have h0MG : (∅ : ZFSet.{u}) ∈ MG := TransitiveModel.empty_mem MG
  have h0Pow : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn MG ZFSet.omega :=
    (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
      ⟨h0MG, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  let domF := dom F
  have hdomFMG : domF ∈ MG := dom_mem hFMG
  let pad := ZFSet.sep (fun pr => ∃ α ∈ aleph1In MG, α ∉ domF ∧ pr = ZFSet.pair α ∅)
    (ZFSet.prod (aleph1In MG) {∅})
  have hpadMG : pad ∈ MG := by
    have hP : Definable1 MG (fun pr => ∃ α ∈ aleph1In MG, α ∉ domF ∧ pr = ZFSet.pair α ∅) :=
      (Delta0Pred.bex_const hTransMG (aleph1In_mem (M := MG))
        ((Delta0Pred.mem_const hdomFMG 0).not.and
          ((Delta0Pred.isPair hTransMG hNeMG 1 0 2).spec h0MG))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP
      (TransitiveModel.prod_mem (aleph1In_mem (M := MG)) (TransitiveModel.singleton_mem h0MG))
  let g := F ∪ pad
  have hgMG : g ∈ MG := TransitiveModel.union_mem hFMG hpadMG
  have hgFunc : ZFSet.IsFunc (aleph1In MG) (TransitiveModel.powersetIn MG ZFSet.omega) g := by
    refine ⟨fun z hz => ?_, fun α hα => ?_⟩
    · rcases ZFSet.mem_union.mp hz with hF | hpad
      · exact hFsub hF
      · obtain ⟨_, α, hα1, _, rfl⟩ := ZFSet.mem_sep.mp hpad
        exact ZFSet.pair_mem_prod.mpr ⟨hα1, h0Pow⟩
    · by_cases hαF : α ∈ domF
      · obtain ⟨y, hαy⟩ := mem_dom.mp hαF
        refine ⟨y, ZFSet.mem_union.mpr (Or.inl hαy), fun y' hy' => ?_⟩
        rcases ZFSet.mem_union.mp hy' with h1 | h2
        · exact hFFn.2 α y' y h1 hαy
        · obtain ⟨_, α', _, hα'n, heq⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp heq
          exact (hα'n hαF).elim
      · refine ⟨∅, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.mem_singleton.mpr rfl⟩, α, hα, hαF, rfl⟩)),
          fun y' hy' => ?_⟩
        rcases ZFSet.mem_union.mp hy' with h1 | h2
        · exact (hαF (mem_dom.mpr ⟨y', h1⟩)).elim
        · obtain ⟨_, α', _, _, heq⟩ := ZFSet.mem_sep.mp h2
          exact (ZFSet.pair_inj.mp heq).2
  have hgSurj : HasSurjectionIn MG (aleph1In MG) (TransitiveModel.powersetIn MG ZFSet.omega) := by
    refine ⟨g, hgMG, hgFunc, fun x hx => ?_⟩
    have hxM : x ∈ TransitiveModel.powersetIn M.carrier ZFSet.omega := hPowEq ▸ hx
    obtain ⟨hDM, hDdense⟩ := collapsePoset_dense_surj (M := M.carrier) hxM
    obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDdense
    obtain ⟨_, α, hα1, hαxp⟩ := ZFSet.mem_sep.mp hpD
    have hαxF : ZFSet.pair α x ∈ F :=
      ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, hαxp⟩
    exact ⟨α, h1Eq ▸ hα1, ZFSet.mem_union.mpr (Or.inl hαxF)⟩
  exact (chIn_iff_hasSurjectionIn (M := MG)).mpr hgSurj

/-- Every countable transitive model of ZFC has a generic extension in which `CH` holds. -/
theorem exists_extension_CH (M : CTM.{u}) :
    ∃ (poset : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric poset G),
      CHIn (M.extend poset hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := collapsePoset M.carrier
  obtain ⟨G, hG, _⟩ := exists_generic M poset poset.one_mem_P
  exact ⟨poset, G, hG, collapsePoset_CH M hG⟩

/-- There exists a countable transitive model of ZFC in which the Continuum Hypothesis holds. -/
theorem exists_ctm_CH : ∃ M : CTM.{u}, CHIn M.carrier := by
  obtain ⟨M₀⟩ := exists_ctm.{u}
  obtain ⟨poset, G, hG, hCH⟩ := exists_extension_CH M₀
  exact ⟨M₀.extend poset hG, hCH⟩

end TopologyByExample.Forcing

end
end _Consolidated_003
