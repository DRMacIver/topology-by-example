/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseStrataCovers
public import TopologyByExample.Theorems.TailStrata
import TopologyByExample.Theorems.SeparationVariants
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# Refinements of the Cantor set and the Hilbert cube by uncountably many strata

We stratify the Cantor set and the Hilbert cube by the tails of coded sequences, with strata
indexed by one of two partially ordered sets of size continuum. The first has a least element and
otherwise only incomparable elements. The second consists of the finite partial functions from the
Cantor set to a two-point set, ordered by extension. The refinements are first countable,
metacompact, semiregular, pseudocompact and meagre in themselves, and are neither separable nor
Lindelöf. Only the second order gives the countable chain condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

namespace UncountableStrata

/-! ### The two orders -/

theorem uncountable_sequences : Uncountable (ℕ → Bool) := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  simpa using Cardinal.aleph0_lt_continuum

/-- A least element and the binary sequences, which are pairwise incomparable. -/
inductive Flat
  /-- The least element. -/
  | base
  /-- A maximal element. -/
  | tip (y : ℕ → Bool)

namespace Flat

instance : PartialOrder Flat where
  le p q := p = base ∨ p = q
  le_refl _ := .inr rfl
  le_trans p q r := by
    rintro (rfl | rfl) (rfl | rfl)
    exacts [.inl rfl, .inl rfl, .inl rfl, .inr rfl]
  le_antisymm p q := by
    rintro (rfl | rfl) (rfl | h)
    exacts [rfl, h.symm, rfl, rfl]

instance : OrderBot Flat where
  bot := base
  bot_le _ := .inl rfl

theorem le_iff {p q : Flat} : p ≤ q ↔ p = base ∨ p = q := Iff.rfl

theorem finite_Iic (p : Flat) : (Iic p).Finite :=
  (toFinite {base, p}).subset fun _ h ↦ h

theorem separative (p q : Flat) (h : ∀ s, q ≤ s → ∃ t, s ≤ t ∧ p ≤ t) : p ≤ q := by
  cases p with
  | base => exact .inl rfl
  | tip y =>
    have key : ∀ w, Flat.tip w = q ∨ q = base → w = y := fun w hw ↦ by
      obtain ⟨t, ht, ht'⟩ := h (tip w) (hw.symm.imp id Eq.symm)
      simp only [le_iff, reduceCtorEq, false_or] at ht ht'
      exact tip.inj (ht.trans ht'.symm)
    cases q with
    | base =>
      have h' : (fun _ ↦ true : ℕ → Bool) = fun _ ↦ false :=
        (key _ (.inr rfl)).trans (key _ (.inr rfl)).symm
      simpa using congrFun h' 0
    | tip w => exact .inr (congrArg tip (key w (.inl rfl)).symm)

/-- The label of an element other than the least one. -/
def label : {p : Flat // p ≠ ⊥} → ℕ → Bool
  | ⟨base, h⟩ => (h rfl).elim
  | ⟨tip y, _⟩ => y

theorem label_injective : Function.Injective label := by
  rintro ⟨_ | y, hy⟩ ⟨_ | w, hw⟩ h
  exacts [rfl, (hy rfl).elim, (hw rfl).elim, Subtype.ext (congrArg tip h)]

theorem label_surjective : Function.Surjective label :=
  fun y ↦ ⟨⟨tip y, nofun⟩, rfl⟩

theorem tip_injective : Function.Injective tip := fun _ _ ↦ tip.inj

theorem not_countable_range_tip : ¬(range tip).Countable := fun h ↦
  have := uncountable_sequences
  not_countable (α := ℕ → Bool)
    (countable_univ_iff.1 (countable_of_injective_of_countable_image tip_injective.injOn
      (image_univ ▸ h)))

theorem not_countable_minimal : ¬{p : Flat | p ≠ ⊥ ∧ ∀ q ≤ p, q = ⊥ ∨ q = p}.Countable :=
  fun h ↦ not_countable_range_tip (h.mono (by rintro _ ⟨y, rfl⟩; exact ⟨nofun, fun _ hq ↦ hq⟩))

instance : Uncountable Flat := ⟨fun _ ↦ not_countable_range_tip (to_countable _)⟩

instance : Nontrivial Flat := ⟨base, tip fun _ ↦ true, nofun⟩

theorem incompatible : ∀ p ∈ range tip, ∀ q ∈ range tip, p ≠ q → ∀ s, p ≤ s → ¬q ≤ s := by
  rintro _ ⟨y, rfl⟩ _ ⟨w, rfl⟩ hne s h h'
  simp only [le_iff, reduceCtorEq, false_or] at h h'
  exact hne (h.trans h'.symm)

end Flat

/-- The finite partial functions from the binary sequences to a two-point set. -/
def Cond := {F : Finset ((ℕ → Bool) × Bool) // ∃ g : (ℕ → Bool) → Bool, ∀ x ∈ F, g x.1 = x.2}

namespace Cond

instance : PartialOrder Cond := inferInstanceAs (PartialOrder {_F // _})

instance : OrderBot Cond where
  bot := ⟨∅, fun _ ↦ true, nofun⟩
  bot_le _ := Finset.empty_subset _

theorem le_iff {p q : Cond} : p ≤ q ↔ p.val ⊆ q.val := Iff.rfl

theorem finite_Iic (p : Cond) : (Iic p).Finite :=
  (p.val.powerset.finite_toSet.preimage Subtype.val_injective.injOn).subset fun _ hq ↦
    Finset.mem_coe.2 (Finset.mem_powerset.2 hq)

theorem separative (p q : Cond) (h : ∀ s, q ≤ s → ∃ t, s ≤ t ∧ p ≤ t) : p ≤ q := by
  classical
  rintro ⟨c, i⟩ hci
  by_contra hq
  obtain ⟨g, hg⟩ := q.property
  let s : Cond := ⟨insert (c, !i) q.val, Function.update g c !i, fun x hx ↦ by
    rcases Finset.mem_insert.1 hx with rfl | hx
    · simp
    · by_cases hc : x.1 = c
      · have : x.2 = !i := by
          have hne : x.2 ≠ i := fun hi ↦ hq (by rwa [← hc, ← hi])
          exact Bool.eq_not_of_ne hne
        rw [hc, Function.update_self, this]
      · rw [Function.update_of_ne hc, hg x hx]⟩
  obtain ⟨t, hst, hpt⟩ := h s (Finset.subset_insert _ _)
  obtain ⟨g', hg'⟩ := t.property
  have h₁ := hg' _ (hst (Finset.mem_insert_self _ _))
  have h₂ := hg' _ (hpt hci)
  exact Bool.not_ne_self i (h₁.symm.trans h₂)

/-- The partial function with a single value. -/
def single (y : ℕ → Bool) : Cond := ⟨{(y, true)}, fun _ ↦ true, by simp⟩

theorem single_injective : Function.Injective single := fun _ _ h ↦
  congrArg Prod.fst (Finset.singleton_injective (congrArg Subtype.val h))

theorem single_ne_bot (y : ℕ → Bool) : single y ≠ ⊥ := fun h ↦
  (Finset.singleton_nonempty (y, true)).ne_empty (congrArg Subtype.val h)

theorem mk_ne_bot : Cardinal.mk {p : Cond // p ≠ ⊥} = Cardinal.mk (ℕ → Bool) := by
  refine le_antisymm ?_ (Cardinal.mk_le_of_injective (f := fun y ↦ ⟨single y, single_ne_bot y⟩)
    fun y w h ↦ single_injective (congrArg Subtype.val h))
  calc Cardinal.mk {p : Cond // p ≠ ⊥} ≤ Cardinal.mk (Finset ((ℕ → Bool) × Bool)) :=
        Cardinal.mk_le_of_injective (Subtype.val_injective.comp Subtype.val_injective)
    _ = Cardinal.mk (ℕ → Bool) := by simp

/-- A labelling of the nonempty partial functions by all binary sequences. -/
noncomputable def label : {p : Cond // p ≠ ⊥} ≃ (ℕ → Bool) := (Cardinal.eq.1 mk_ne_bot).some

theorem not_countable_minimal : ¬{p : Cond | p ≠ ⊥ ∧ ∀ q ≤ p, q = ⊥ ∨ q = p}.Countable :=
  fun h ↦
  have := uncountable_sequences
  not_countable (α := ℕ → Bool)
    (countable_univ_iff.1 (countable_of_injective_of_countable_image single_injective.injOn
      (h.mono (by
        rintro _ ⟨y, -, rfl⟩
        exact ⟨single_ne_bot y, fun q hq ↦
          (Finset.subset_singleton_iff.1 hq).imp Subtype.ext Subtype.ext⟩))))

instance : Uncountable Cond := ⟨fun _ ↦ not_countable_minimal (to_countable _)⟩

instance : Nontrivial Cond := ⟨⊥, single fun _ ↦ true, (single_ne_bot _).symm⟩

/-- A finite partial function only depends on finitely many terms of its argument. -/
theorem exists_code (p : Cond) : ∃ c : Σ n : ℕ, (Fin n → Bool) → Bool,
    ∀ x ∈ p.val, c.2 (fun i ↦ x.1 i) = x.2 := by
  classical
  obtain ⟨g, hg⟩ := p.property
  have hd : ∀ y w : ℕ → Bool, ∃ i, y ≠ w → y i ≠ w i := fun y w ↦ by
    by_cases h : y = w
    · exact ⟨0, fun h' ↦ (h' h).elim⟩
    · obtain ⟨i, hi⟩ := Function.ne_iff.1 h
      exact ⟨i, fun _ ↦ hi⟩
  choose d hd using hd
  let n := (p.val ×ˢ p.val).sup (fun q ↦ d q.1.1 q.2.1) + 1
  refine ⟨⟨n, fun w ↦ decide (∃ x ∈ p.val, (∀ i : Fin n, x.1 i = w i) ∧ x.2 = true)⟩,
    fun x hx ↦ ?_⟩
  cases hx2 : x.2 with
  | true => exact decide_eq_true ⟨x, hx, fun _ ↦ rfl, hx2⟩
  | false =>
    refine decide_eq_false fun ⟨y, hy, hyx, hy2⟩ ↦ ?_
    have hne : y.1 ≠ x.1 := fun h ↦ by
      have := (hg y hy).symm.trans ((congrArg g h).trans (hg x hx))
      simp [hx2, hy2] at this
    exact hd _ _ hne (hyx ⟨d y.1 x.1, Nat.lt_succ_of_le (Finset.le_sup
      (f := fun q : ((ℕ → Bool) × Bool) × ((ℕ → Bool) × Bool) ↦ d q.1.1 q.2.1)
      (Finset.mk_mem_product hy hx))⟩)

theorem exists_countable_code : ∃ c : Cond → Σ n : ℕ, (Fin n → Bool) → Bool,
    ∀ p q, c p = c q → ∃ s, p ≤ s ∧ q ≤ s := by
  classical
  choose c hc using exists_code
  refine ⟨c, fun p q h ↦ ⟨⟨p.val ∪ q.val, fun y ↦ (c p).2 fun i ↦ y i, fun x hx ↦ ?_⟩,
    Finset.subset_union_left, Finset.subset_union_right⟩⟩
  rcases Finset.mem_union.1 hx with hx | hx
  · exact hc p x hx
  · have := hc q x hx
    rw [← h] at this
    exact this

end Cond

end UncountableStrata

open UncountableStrata

namespace FlatCantor

/-- The stratification. -/
noncomputable def data : DenseStrata (ℕ → Bool) Flat :=
  TailStrata.data (a := true) (b := false) (by simp) Flat.label_injective

/-- The Cantor set with uncountably many disjoint dense sets declared open. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm fun _ ↦ false⟩

instance : MetacompactSpace Space := data.metacompactSpace Flat.finite_Iic

instance : SemiregularSpace Space :=
  have : SemiregularSpace (ℕ → Bool) := semiregularSpace_of_regularSpace
  data.semiregularSpace Flat.separative

theorem not_separableSpace : ¬SeparableSpace Space := data.not_separableSpace Flat.finite_Iic

theorem not_lindelofSpace : ¬LindelofSpace Space :=
  TailStrata.not_lindelofSpace _ _ Flat.label_surjective Flat.not_countable_minimal

theorem isMeagre_univ : IsMeagre (univ : Set Space) := TailStrata.isMeagre_univ _ _

theorem pseudocompactSpace : PseudocompactSpace Space :=
  data.pseudocompactSpace_iff.2 ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  simp

/-- The countable chain condition fails. -/
theorem exists_pairwiseDisjoint : ¬∀ S : Set (Set Space),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  data.exists_pairwiseDisjoint Flat.not_countable_range_tip Flat.incompatible

theorem not_regularSpace : ¬RegularSpace Space := by
  obtain ⟨p, hp⟩ := exists_ne (⊥ : Flat)
  obtain ⟨x, hx⟩ := (data.dense_fibre p).nonempty
  exact data.not_regularSpace (x := x) (Eq.trans_ne hx hp)

end FlatCantor

namespace CohenCantor

/-- The stratification. -/
noncomputable def data : DenseStrata (ℕ → Bool) Cond :=
  TailStrata.data (a := true) (b := false) (by simp) Cond.label.injective

/-- The Cantor set stratified by finite partial functions. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm fun _ ↦ false⟩

instance : MetacompactSpace Space := data.metacompactSpace Cond.finite_Iic

instance : SemiregularSpace Space :=
  have : SemiregularSpace (ℕ → Bool) := semiregularSpace_of_regularSpace
  data.semiregularSpace Cond.separative

theorem not_separableSpace : ¬SeparableSpace Space := data.not_separableSpace Cond.finite_Iic

theorem not_lindelofSpace : ¬LindelofSpace Space :=
  TailStrata.not_lindelofSpace _ _ Cond.label.surjective Cond.not_countable_minimal

theorem isMeagre_univ : IsMeagre (univ : Set Space) := TailStrata.isMeagre_univ _ _

theorem pseudocompactSpace : PseudocompactSpace Space :=
  data.pseudocompactSpace_iff.2 ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  simp

/-- The countable chain condition. -/
theorem countable_of_pairwiseDisjoint : ∀ S : Set (Set Space),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  let ⟨c, hc⟩ := Cond.exists_countable_code
  data.countable_of_pairwiseDisjoint c hc

theorem not_regularSpace : ¬RegularSpace Space := by
  obtain ⟨p, hp⟩ := exists_ne (⊥ : Cond)
  obtain ⟨x, hx⟩ := (data.dense_fibre p).nonempty
  exact data.not_regularSpace (x := x) (Eq.trans_ne hx hp)

end CohenCantor

section Cube

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

local instance : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace

namespace FlatCube

/-- The stratification. -/
noncomputable def data : DenseStrata (ℕ → I) Flat :=
  TailStrata.data (a := 1) (b := 0) (by simp) Flat.label_injective

/-- The Hilbert cube with uncountably many disjoint dense sets declared open. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm fun _ ↦ 0⟩

instance : MetacompactSpace Space := data.metacompactSpace Flat.finite_Iic

instance : SemiregularSpace Space :=
  have : SemiregularSpace (ℕ → I) := semiregularSpace_of_regularSpace
  data.semiregularSpace Flat.separative

theorem not_separableSpace : ¬SeparableSpace Space := data.not_separableSpace Flat.finite_Iic

theorem not_lindelofSpace : ¬LindelofSpace Space :=
  TailStrata.not_lindelofSpace _ _ Flat.label_surjective Flat.not_countable_minimal

theorem isMeagre_univ : IsMeagre (univ : Set Space) := TailStrata.isMeagre_univ _ _

theorem pseudocompactSpace : PseudocompactSpace Space :=
  data.pseudocompactSpace_iff.2 ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  simp [Cardinal.mk_unitInterval]

/-- The countable chain condition fails. -/
theorem exists_pairwiseDisjoint : ¬∀ S : Set (Set Space),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  data.exists_pairwiseDisjoint Flat.not_countable_range_tip Flat.incompatible

instance : InjectivelyPathConnectedSpace Space :=
  DenseStrata.injectivelyPathConnectedSpace (TailStrata.powerTail_subset _ _)

instance : LocallyInjectivelyPathConnectedSpace Space :=
  DenseStrata.locallyInjectivelyPathConnectedSpace (TailStrata.powerTail_subset _ _)

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space :=
  DenseStrata.not_hasCountableDispersionSet (TailStrata.powerTail_subset _ _)

theorem not_regularSpace : ¬RegularSpace Space := by
  obtain ⟨p, hp⟩ := exists_ne (⊥ : Flat)
  obtain ⟨x, hx⟩ := (data.dense_fibre p).nonempty
  exact data.not_regularSpace (x := x) (Eq.trans_ne hx hp)

end FlatCube

namespace CohenCube

/-- The stratification. -/
noncomputable def data : DenseStrata (ℕ → I) Cond :=
  TailStrata.data (a := 1) (b := 0) (by simp) Cond.label.injective

/-- The Hilbert cube stratified by finite partial functions. -/
abbrev Space := data.Space

instance : Nonempty Space := ⟨data.forget.symm fun _ ↦ 0⟩

instance : MetacompactSpace Space := data.metacompactSpace Cond.finite_Iic

instance : SemiregularSpace Space :=
  have : SemiregularSpace (ℕ → I) := semiregularSpace_of_regularSpace
  data.semiregularSpace Cond.separative

theorem not_separableSpace : ¬SeparableSpace Space := data.not_separableSpace Cond.finite_Iic

theorem not_lindelofSpace : ¬LindelofSpace Space :=
  TailStrata.not_lindelofSpace _ _ Cond.label.surjective Cond.not_countable_minimal

theorem isMeagre_univ : IsMeagre (univ : Set Space) := TailStrata.isMeagre_univ _ _

theorem pseudocompactSpace : PseudocompactSpace Space :=
  data.pseudocompactSpace_iff.2 ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr data.forget]
  simp [Cardinal.mk_unitInterval]

/-- The countable chain condition. -/
theorem countable_of_pairwiseDisjoint : ∀ S : Set (Set Space),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  let ⟨c, hc⟩ := Cond.exists_countable_code
  data.countable_of_pairwiseDisjoint c hc

instance : InjectivelyPathConnectedSpace Space :=
  DenseStrata.injectivelyPathConnectedSpace (TailStrata.powerTail_subset _ _)

instance : LocallyInjectivelyPathConnectedSpace Space :=
  DenseStrata.locallyInjectivelyPathConnectedSpace (TailStrata.powerTail_subset _ _)

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space :=
  DenseStrata.not_hasCountableDispersionSet (TailStrata.powerTail_subset _ _)

theorem not_regularSpace : ¬RegularSpace Space := by
  obtain ⟨p, hp⟩ := exists_ne (⊥ : Cond)
  obtain ⟨x, hx⟩ := (data.dense_fibre p).nonempty
  exact data.not_regularSpace (x := x) (Eq.trans_ne hx hp)

end CohenCube

end Cube

end TopologyByExample
