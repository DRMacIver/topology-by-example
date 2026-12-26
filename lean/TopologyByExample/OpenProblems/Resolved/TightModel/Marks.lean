/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Separation

/-!
# Countable traces of marks in a clopen chain

The compactness argument in TreeIncidence.Marks by Deklan Webster only requires
the Fréchet property. We give the argument for arbitrary well ordered
index sets, together with the stationary colouring step.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

section

variable {X ι : Type*} [TopologicalSpace X] {Y : Set X}

/-- Countable collections of stages have an upper stage containing their
relative closure, so the whole chain has relatively closed union. -/
theorem closed_long_chain [FrechetUrysohnSpace X] [LinearOrder ι] {U : ι → Set X}
    (hg : ∀ a, Y ∩ closure (CompactHausdorff.before U a) ⊆ U a)
    (hb : ∀ u : ℕ → ι, ∃ a, ∀ n, u n < a) :
    Y ∩ closure (⋃ a, U a) ⊆ ⋃ a, U a := by
  rintro x ⟨hx, hc⟩
  obtain ⟨z, hz, hl⟩ := mem_closure_iff_seq_limit.mp hc
  choose u hu using fun n ↦ mem_iUnion.mp (hz n)
  obtain ⟨a, ha⟩ := hb u
  exact mem_iUnion.mpr ⟨a, hg a ⟨hx, mem_closure_iff_seq_limit.mpr
    ⟨z, fun n ↦ CompactHausdorff.mem_before.mpr ⟨u n, ha n, hu n⟩, hl⟩⟩⟩

end

section

variable {J X : Type} [LinearOrder J] [WellFoundedLT J] [TopologicalSpace X]
    [FrechetUrysohnSpace X] {Y : Set X}
    {U : J → Set X} {B : Set J} {y : J → X}

private theorem compact_marks (hu : ∀ a, Patch Y (U a))
    (hg : ∀ a, CompactHausdorff.before U a ⊆ U a) (hy : ∀ a ∈ B, y a ∈ U a)
    (hn : ∀ a ∈ B, y a ∉ CompactHausdorff.before U a)
    {K : Set X} (hk : IsCompact K) (hky : K ⊆ Y) :
    {a | a ∈ B ∧ y a ∈ K}.Countable := by
  classical
  by_contra hc
  obtain ⟨A, hab, ha, hi⟩ := first_uncountable hc
  let V (i : A) := U i.val
  have hbound (u : ℕ → A) : ∃ a, ∀ n, u n < a := by
    by_contra! h
    apply ha
    apply (countable_iUnion fun n ↦ hi _ (u n).property).mono
    intro b hb
    obtain ⟨n, hn⟩ := h ⟨b, hb⟩
    exact mem_iUnion.mpr ⟨n, hb, hn⟩
  have hsub (a : A) : CompactHausdorff.before V a ⊆ V a := by
    intro x hx
    obtain ⟨b, hb, hxb⟩ := CompactHausdorff.mem_before.mp hx
    exact hg a (CompactHausdorff.mem_before.mpr ⟨b, hb, hxb⟩)
  have hcl : Y ∩ closure (⋃ a, V a) ⊆ ⋃ a, V a :=
    closed_long_chain (fun a ↦ (inter_subset_inter_right _ (closure_mono (hsub a))).trans
      (hu a).closed) hbound
  obtain ⟨t, ht⟩ := (hk.inter_right (isClosed_closure (s := ⋃ a, V a))).elim_finite_subcover
    V (fun a ↦ (hu a).isOpen) (fun _ h ↦ hcl ⟨hky h.1, h.2⟩)
  apply ha
  apply (t.countable_toSet.biUnion (fun a _ ↦ hi _ a.property)).mono
  intro b hb
  obtain ⟨hb', hbk⟩ := hab hb
  obtain ⟨a, hat, hba⟩ := mem_iUnion₂.mp (ht ⟨hbk, subset_closure
    (mem_iUnion.mpr ⟨⟨b, hb⟩, hy b hb'⟩)⟩)
  exact mem_iUnion₂.mpr ⟨a, hat, hb, le_of_not_gt fun h ↦ hn b hb'
    (CompactHausdorff.mem_before.mpr ⟨a, h, hba⟩)⟩

/-- A σ-compact subset of a Fréchet space contains only countably many
marks introduced at distinct stages of a chain of clopen sets. -/
theorem sigma_marks_wide (hu : ∀ a, Patch Y (U a))
    (hg : ∀ a, CompactHausdorff.before U a ⊆ U a) (hy : ∀ a ∈ B, y a ∈ U a)
    (hn : ∀ a ∈ B, y a ∉ CompactHausdorff.before U a)
    {K : Set X} (hk : IsSigmaCompact K) (hky : K ⊆ Y) :
    {a | a ∈ B ∧ y a ∈ K}.Countable := by
  obtain ⟨K, hk, rfl⟩ := hk
  apply (countable_iUnion fun n ↦ compact_marks hu hg hy hn (hk n)
    ((subset_iUnion K n).trans hky)).mono
  rintro b ⟨hb, h⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact mem_iUnion.mpr ⟨n, hb, hn⟩

/-- A stationary free set for a mapping with values smaller than the colour set.
The number of colours must be below the cofinality of the ambient order. -/
theorem free_earlier_lt {L : Type} (hl : ℵ₀ < #L) (hj : #L < cof J)
    (hb : IsStationary B) {T : J → Set J}
    (ht : ∀ a ∈ B, #(T a) < #L) :
    ∃ A ⊆ B, IsStationary A ∧ ∀ a ∈ A, ∀ b ∈ A, b < a → b ∉ T a := by
  classical
  have hs (a : J) (v : ∀ b, b < a → L) :
      ∃ i : L, a ∈ B → ∀ b (h : b < a), b ∈ T a → v b h ≠ i := by
    by_cases ha : a ∈ B
    · let s := T a ∩ Iio a
      let w : s → L := fun b ↦ v b b.property.2
      have hw : #(range w) < #L :=
        mk_range_le.trans_lt ((mk_le_mk_of_subset inter_subset_left).trans_lt (ht a ha))
      have hne : ∃ i, i ∉ range w := by
        by_contra! hn
        exact hw.not_ge (mk_univ.symm.trans_le (mk_le_mk_of_subset fun i _ ↦ hn i))
      obtain ⟨i, hi⟩ := hne
      exact ⟨i, fun _ b h hb he ↦ hi ⟨⟨b, hb, h⟩, he⟩⟩
    have : Nonempty L := mk_ne_zero_iff.mp (aleph0_pos.trans hl).ne'
    exact ⟨Classical.arbitrary _, fun h ↦ (ha h).elim⟩
  choose g hg using hs
  let f := wellFounded_lt.fix (C := fun _ : J ↦ L) g
  have hne : cof J ≠ ℵ₀ := (hl.trans hj).ne'
  have hf : IsStationary (⋃ i, {a | a ∈ B ∧ f a = i}) :=
    hb.mono fun a ha ↦ mem_iUnion.mpr ⟨f a, ha, rfl⟩
  obtain ⟨i, hi⟩ := (isStationary_iUnion_iff hne (by simpa only [lift_id] using hj)).mp hf
  refine ⟨{a | a ∈ B ∧ f a = i}, fun _ h ↦ h.1, hi, fun a ha b hb h ht ↦ ?_⟩
  apply hg a (fun b _ ↦ f b) ha.1 b h ht
  exact hb.2.trans (ha.2.symm.trans (WellFounded.fix_eq _ _ _))

/-- A stationary free set for a countable-valued mapping on regular orders above ω₁, with
avoidance imposed on earlier indices only. -/
theorem free_earlier (hj : #Idx < cof J) (hb : IsStationary B) {T : J → Set J}
    (ht : ∀ a ∈ B, (T a).Countable) :
    ∃ A ⊆ B, IsStationary A ∧ ∀ a ∈ A, ∀ b ∈ A, b < a → b ∉ T a :=
  free_earlier_lt (aleph0_lt_aleph_one.trans_eq card_index.symm) hj hb fun a ha ↦
    (le_aleph0_iff_set_countable.mpr (ht a ha)).trans_lt
      (aleph0_lt_aleph_one.trans_eq card_index.symm)

end

end TopologyByExample.TightReflection
