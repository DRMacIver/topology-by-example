/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Order.Ideal

/-!
# A directed order with countable proper ideals

The elements at each level record finitely many countable ordinals.
Extension to a higher level requires adding a finite list of predecessors
of each recorded ordinal. An ideal meeting unboundedly many levels
therefore records an initial segment of ω₁. Only the top ideal can be
uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.Alpha.ScottLadder

/-- The records at level zero are empty. All other levels permit every finite set. -/
@[ext]
structure Stage where
  /-- The ordinals recorded. -/
  labels : Set OmegaOne
  /-- The level. -/
  level : ℕ
  /-- Each record is finite. -/
  finite : labels.Finite
  /-- There is just one record at level zero. -/
  zero : level = 0 → labels = ∅

namespace Stage

/-- Number the predecessors of each ordinal injectively. -/
noncomputable def code (a : OmegaOne) : OmegaOne → ℕ :=
  (countable_iff_exists_injOn.mp (OmegaOne.countable_Iio a)).choose

/-- Each predecessor is distinguished by its number. -/
theorem code_inj (a : OmegaOne) : InjOn (code a) (Iio a) :=
  (countable_iff_exists_injOn.mp (OmegaOne.countable_Iio a)).choose_spec

/-- Passing to level `m` requires adding these predecessors. -/
def expand (F : Set OmegaOne) (m : ℕ) : Set OmegaOne :=
  F ∪ ⋃ a ∈ F, {b | b < a ∧ code a b < m}

/-- No label is lost. -/
theorem subset_expand (F : Set OmegaOne) (m : ℕ) : F ⊆ expand F m :=
  subset_union_left

/-- Larger records require at least the same predecessors. -/
theorem expand_mono {F G : Set OmegaOne} (h : F ⊆ G) (m : ℕ) :
    expand F m ⊆ expand G m :=
  union_subset_union h (biUnion_mono h fun _ _ ↦ Subset.rfl)

/-- Finitely many requirements at one level have finite expansion. -/
theorem expand_finite {F : Set OmegaOne} (h : F.Finite) (m : ℕ) : (expand F m).Finite :=
  h.union (h.biUnion fun a _ ↦ (finite_Iio m).of_injOn (f := code a)
    (fun _ hb ↦ hb.2) ((code_inj a).mono fun _ hb ↦ hb.1))

instance : PartialOrder Stage where
  le a b := a = b ∨ a.level < b.level ∧ expand a.labels b.level ⊆ b.labels
  le_refl _ := Or.inl rfl
  le_trans a b c hab hbc := by
    rcases hab with rfl | ⟨hab, ha⟩
    · exact hbc
    rcases hbc with rfl | ⟨hbc, hb⟩
    · exact Or.inr ⟨hab, ha⟩
    exact Or.inr ⟨hab.trans hbc, (expand_mono ((subset_expand _ _).trans ha) _).trans hb⟩
  le_antisymm a b hab hba := by
    rcases hab with h | ⟨h, -⟩
    · exact h
    rcases hba with h' | ⟨h', -⟩
    · exact h'.symm
    exact (h.not_ge h'.le).elim

/-- An extension is either the original stage or a higher record
containing all the required predecessors. -/
theorem le_iff (a b : Stage) :
    a ≤ b ↔ a = b ∨ a.level < b.level ∧ expand a.labels b.level ⊆ b.labels := Iff.rfl

/-- Levels do not decrease under extension. -/
theorem level_mono {a b : Stage} (h : a ≤ b) : a.level ≤ b.level := by
  rcases (le_iff a b).mp h with rfl | hl
  · exact le_rfl
  exact hl.1.le

/-- Every extension records the old labels. -/
theorem labels_mono {a b : Stage} (h : a ≤ b) : a.labels ⊆ b.labels := by
  rcases (le_iff a b).mp h with rfl | hl
  · exact Subset.rfl
  exact (subset_expand _ _).trans hl.2

/-- A specified record at positive level. -/
def atLevel (F : Set OmegaOne) (hf : F.Finite) (n : ℕ) : Stage :=
  ⟨F, n + 1, hf, fun h ↦ (Nat.succ_ne_zero _ h).elim⟩

/-- The first stage requiring the test `a`. -/
def single (a : OmegaOne) : Stage := atLevel {a} (finite_singleton _) 0

instance : OrderBot Stage where
  bot := ⟨∅, 0, finite_empty, fun _ ↦ rfl⟩
  bot_le a := by
    by_cases h : a.level = 0
    · exact Or.inl (Stage.ext (a.zero h).symm h.symm)
    refine Or.inr ⟨Nat.pos_of_ne_zero h, ?_⟩
    simp [expand]

instance : IsDirectedOrder Stage := by
  constructor
  intro a b
  let n := max a.level b.level
  let F := a.labels ∪ b.labels
  let r := atLevel (expand F (n + 1)) (expand_finite (a.finite.union b.finite) _) n
  exact ⟨r, Or.inr ⟨Nat.lt_succ_of_le (le_max_left _ _), expand_mono subset_union_left _⟩,
    Or.inr ⟨Nat.lt_succ_of_le (le_max_right _ _), expand_mono subset_union_right _⟩⟩

/-- All the labels occurring in an ideal. -/
def pool (I : Ideal Stage) : Set OmegaOne := ⋃ a ∈ (I : Set Stage), a.labels

/-- Each individual record contributes its labels. -/
theorem labels_subset_pool {I : Ideal Stage} {a : Stage} (ha : a ∈ I) :
    a.labels ⊆ pool I :=
  fun _ hb ↦ mem_iUnion₂.mpr ⟨a, ha, hb⟩

/-- An ideal with uncountably many labels admits extensions to arbitrarily high levels. -/
theorem higher {I : Ideal Stage} (hu : ¬(pool I).Countable) (a : Stage) (ha : a ∈ I)
    (n : ℕ) : ∃ b ∈ I, a ≤ b ∧ n ≤ b.level := by
  induction n with
  | zero => exact ⟨a, ha, le_rfl, Nat.zero_le _⟩
  | succ n ih =>
    obtain ⟨b, hb, hab, hn⟩ := ih
    obtain ⟨i, hi, hi'⟩ := not_subset.mp (show ¬pool I ⊆ b.labels from fun h ↦
      hu (b.finite.countable.mono h))
    obtain ⟨c, hc, hic⟩ := mem_iUnion₂.mp hi
    obtain ⟨d, hd, hbd, hcd⟩ := I.directed b hb c hc
    have hne : b ≠ d := fun h ↦ hi' (h.symm ▸ labels_mono hcd hic)
    exact ⟨d, hd, hab.trans hbd, Nat.succ_le_of_lt
      (hn.trans_lt (((le_iff _ _).mp hbd).resolve_left hne).1)⟩

/-- An uncountable pool contains every countable ordinal. -/
theorem pool_all {I : Ideal Stage} (hu : ¬(pool I).Countable) : pool I = univ := by
  refine eq_univ_of_forall fun i ↦ ?_
  obtain ⟨j, hj, hj'⟩ := not_subset.mp (show ¬pool I ⊆ Iic i from fun h ↦
    hu ((OmegaOne.countable_Iic i).mono h))
  obtain ⟨a, ha, hja⟩ := mem_iUnion₂.mp hj
  obtain ⟨b, hb, hab, hn⟩ := higher hu a ha (max (a.level + 1) (code j i + 1))
  obtain ⟨h₁, h₂⟩ := max_le_iff.mp hn
  have hne : a ≠ b := fun e ↦ (Nat.not_succ_le_self a.level) (e.symm ▸ h₁)
  have sub := (((le_iff _ _).mp hab).resolve_left hne).2
  exact labels_subset_pool hb (sub (Or.inr
    (mem_iUnion₂.mpr ⟨j, hja, lt_of_not_ge hj', h₂⟩)))

/-- Finitely many labels in a pool occur together. -/
theorem finite_record {I : Ideal Stage} {F : Set OmegaOne} (hf : F.Finite)
    (h : F ⊆ pool I) : ∃ a ∈ I, F ⊆ a.labels := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨a, ha⟩ := I.nonempty
    exact ⟨a, ha, empty_subset _⟩
  | @insert i F _ _ ih =>
    obtain ⟨a, ha, hi⟩ := mem_iUnion₂.mp (h (mem_insert i F))
    obtain ⟨b, hb, hf⟩ := ih ((subset_insert i F).trans h)
    obtain ⟨c, hc, hac, hbc⟩ := I.directed a ha b hb
    exact ⟨c, hc, insert_subset (labels_mono hac hi) (hf.trans (labels_mono hbc))⟩

/-- Every proper ideal mentions only countably many labels. -/
theorem pool_countable {I : Ideal Stage} (hne : I ≠ ⊤) : (pool I).Countable := by
  by_contra hu
  apply hne
  apply Ideal.ext
  rw [Ideal.coe_top]
  refine eq_univ_of_forall fun a ↦ ?_
  obtain ⟨b, hb, hs⟩ := finite_record a.finite (by rw [pool_all hu]; exact subset_univ _)
  obtain ⟨c, hc, hbc, hn⟩ := higher hu b hb (max (a.level + 1) (b.level + 1))
  obtain ⟨h₁, h₂⟩ := max_le_iff.mp hn
  have hnc : b ≠ c := fun e ↦ (Nat.not_succ_le_self b.level) (e.symm ▸ h₂)
  have ht := (((le_iff _ _).mp hbc).resolve_left hnc).2
  exact I.lower (Or.inr ⟨h₁, (expand_mono hs _).trans ht⟩) hc

/-- Every proper ideal of stages is countable. -/
theorem countable {I : Ideal Stage} (hne : I ≠ ⊤) : (I : Set Stage).Countable := by
  let f (a : Stage) := (a.labels, a.level)
  have hi : Function.Injective f := fun a b he ↦ Stage.ext
    (congrArg Prod.fst he) (congrArg Prod.snd he)
  have hc := (countable_ofPred_finite_subset (pool_countable hne)).prod (countable_univ (α := ℕ))
  refine (hc.preimage hi).mono ?_
  intro a ha
  exact ⟨⟨a.finite, labels_subset_pool ha⟩, mem_univ _⟩

end Stage

end TopologyByExample.Alpha.ScottLadder
