/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Small

/-!
# Countable incidence and stationary colour classes on the second uncountable ordinal

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology Order Cardinal

local notation "I" => OrdinalCombinatorics.OmegaOne
local notation "J" => RudinDowker.Index 1

/-- Every uncountable well-ordered set has an uncountable initial segment
all of whose proper initial segments are countable. -/
theorem first_uncountable {ι : Type*} [LinearOrder ι] [WellFoundedLT ι] {A : Set ι}
    (h : ¬ A.Countable) :
    ∃ B ⊆ A, ¬ B.Countable ∧ ∀ b ∈ B, (B ∩ Iic b).Countable := by
  let B := {b | b ∈ A ∧ (A ∩ Iio b).Countable}
  refine ⟨B, fun _ hb ↦ hb.1, ?_, ?_⟩
  · intro hb
    have he : (A \ B).Nonempty := not_subset.mp fun hs ↦ h (hb.mono hs)
    let a := wellFounded_lt.min _ he
    obtain ⟨ha, hn⟩ := show a ∈ A \ B from wellFounded_lt.min_mem _ he
    refine hn ⟨ha, hb.mono fun b h' ↦ ?_⟩
    by_contra hh
    exact wellFounded_lt.not_lt_min (A \ B) (show b ∈ A \ B from ⟨h'.1, hh⟩) h'.2
  · intro b hb
    apply (hb.2.insert b).mono
    intro a ha
    rcases (show a ≤ b from ha.2).eq_or_lt with h | h
    · exact .inl h
    exact .inr ⟨ha.1.1, h⟩

variable {X : Type*} [TopologicalSpace X] [FirstCountableTopology X] {Y : Set X}
    {U : J → Set X} {B : Set J} {y : J → X}

private theorem compact_marks (hu : ∀ a, Patch Y (U a))
    (hg : ∀ a, before U a ⊆ U a) (hy : ∀ a ∈ B, y a ∈ U a)
    (hn : ∀ a ∈ B, y a ∉ before U a)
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
  have hsub (a : A) : before V a ⊆ V a := by
    intro x hx
    obtain ⟨b, hb, hxb⟩ := mem_before.mp hx
    exact hg a (mem_before.mpr ⟨b, hb, hxb⟩)
  have hcl : Y ∩ closure (⋃ a, V a) ⊆ ⋃ a, V a :=
    closed_chain (fun a ↦ (inter_subset_inter_right _ (closure_mono (hsub a))).trans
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
    (mem_before.mpr ⟨a, h, hba⟩)⟩

/-- A σ-compact subset of a first countable space contains only countably many
marks introduced at distinct stages of a chain of clopen sets. -/
theorem sigma_marks (hu : ∀ a, Patch Y (U a))
    (hg : ∀ a, before U a ⊆ U a) (hy : ∀ a ∈ B, y a ∈ U a)
    (hn : ∀ a ∈ B, y a ∉ before U a)
    {K : Set X} (hk : IsSigmaCompact K) (hky : K ⊆ Y) :
    {a | a ∈ B ∧ y a ∈ K}.Countable := by
  obtain ⟨K, hk, rfl⟩ := hk
  apply (countable_iUnion fun n ↦ compact_marks hu hg hy hn (hk n)
    ((subset_iUnion K n).trans hky)).mono
  rintro b ⟨hb, h⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact mem_iUnion.mpr ⟨n, hb, hn⟩

/-- Cofinality of the second uncountable ordinal exceeds ℵ₁. -/
theorem large_cof : #I < cof J := by
  rw [RudinDowker.cardinal_index 0, RudinDowker.cof_index 1]
  simp

/-- The second uncountable ordinal has uncountable cofinality. -/
theorem large_cof_ne : cof J ≠ ℵ₀ :=
  ne_of_gt (lt_trans (by rw [RudinDowker.cardinal_index 0]; simp) large_cof)

/-- Thin to a stationary set on which an ℵ₁-valued function is constant. -/
theorem stationary_fibre (hb : IsStationary B) (f : J → I) :
    ∃ i, IsStationary {a | a ∈ B ∧ f a = i} := by
  apply (isStationary_iUnion_iff large_cof_ne (by simp :
    lift #I < lift (cof J))).mp
  exact hb.mono fun a ha ↦ mem_iUnion.mpr ⟨f a, ha, rfl⟩

/-- A stationary free set for a countable-valued mapping on ω₂, with
avoidance imposed on earlier indices only. -/
theorem stationary_free (hb : IsStationary B) {T : J → Set J}
    (ht : ∀ a ∈ B, (T a).Countable) :
    ∃ A ⊆ B, IsStationary A ∧ ∀ a ∈ A, ∀ b ∈ A, b < a → b ∉ T a := by
  classical
  have hs (a : J) (v : ∀ b, b < a → I) :
      ∃ i : I, a ∈ B → ∀ b (h : b < a), b ∈ T a → v b h ≠ i := by
    by_cases ha : a ∈ B
    · let s := T a ∩ Iio a
      have : Countable s := ((ht a ha).mono inter_subset_left).to_subtype
      obtain ⟨i, hi⟩ := OrdinalCombinatorics.exists_bound_of_countable
        (countable_range (fun b : s ↦ v b b.property.2))
      exact ⟨i, fun _ b h hb ↦ ne_of_lt (hi ⟨⟨b, hb, h⟩, rfl⟩)⟩
    exact ⟨Classical.arbitrary _, fun h ↦ (ha h).elim⟩
  choose g hg using hs
  let f := wellFounded_lt.fix (C := fun _ : J ↦ I) g
  obtain ⟨i, hi⟩ := stationary_fibre hb f
  refine ⟨{a | a ∈ B ∧ f a = i}, fun _ h ↦ h.1, hi, fun a ha b hb h ht ↦ ?_⟩
  apply hg a (fun b _ ↦ f b) ha.1 b h ht
  exact hb.2.trans (ha.2.symm.trans (WellFounded.fix_eq _ _ _))

end TopologyByExample.CompactHausdorff
