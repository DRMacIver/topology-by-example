/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Boundary

/-!
# Clopen decompositions at club many closed cuts

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology Order Cardinal

open scoped Function

variable {X ι : Type*} [TopologicalSpace X] [LinearOrder ι]

/-- Union up to but excluding the given stage. -/
@[expose] def before (U : ι → Set X) (a : ι) : Set X := ⋃ b : Iio a, U b

omit [TopologicalSpace X] in
/-- Membership in a union before a stage. -/
theorem mem_before {U : ι → Set X} {a : ι} {x : X} :
    x ∈ before U a ↔ ∃ b < a, x ∈ U b := by
  simp [before]

/-- A set clopen relative to an open ambient region. -/
structure Patch (Y D : Set X) : Prop where
  /-- The patch is open. -/
  isOpen : IsOpen D
  /-- The patch stays inside the region. -/
  sub : D ⊆ Y
  /-- No point of the region lies on the outer boundary. -/
  closed : Y ∩ closure D ⊆ D

variable {Y D E : Set X}

/-- The intersection of two patches is a patch. -/
theorem Patch.inter (hd : Patch Y D) (he : Patch Y E) : Patch Y (D ∩ E) :=
  ⟨hd.isOpen.inter he.isOpen, inter_subset_left.trans hd.sub, fun _ h ↦
    ⟨hd.closed ⟨h.1, closure_mono inter_subset_left h.2⟩,
     he.closed ⟨h.1, closure_mono inter_subset_right h.2⟩⟩⟩

/-- The difference of two patches is a patch. -/
theorem Patch.diff (hd : Patch Y D) (he : Patch Y E) : Patch Y (D \ E) := by
  have eq : D \ E = D \ closure E :=
    le_antisymm (fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (he.closed ⟨hd.sub h.1, h'⟩)⟩)
      (fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (subset_closure h')⟩)
  refine ⟨eq.symm ▸ hd.isOpen.sdiff isClosed_closure, sdiff_subset.trans hd.sub, fun x hx ↦
    ⟨hd.closed ⟨hx.1, closure_mono sdiff_subset hx.2⟩, ?_⟩⟩
  exact closure_minimal (show D \ E ⊆ Eᶜ from fun _ h ↦ h.2) he.isOpen.isClosed_compl hx.2

/-- Restrict σ-compactness to a relatively closed subset. -/
theorem Patch.sigma (hd : Patch Y D) (he : IsSigmaCompact E) (hey : E ⊆ Y) (hde : D ⊆ E) :
    IsSigmaCompact D := by
  obtain ⟨K, hk, rfl⟩ := he
  refine ⟨fun n ↦ K n ∩ closure D, fun n ↦ (hk n).inter_right isClosed_closure, ?_⟩
  rw [← iUnion_inter]
  exact le_antisymm (fun _ h ↦ hd.closed ⟨hey h.1, h.2⟩) (subset_inter hde subset_closure)

/-- Stages where the union so far fails to be relatively closed. -/
@[expose] def badCuts (Y : Set X) (U : ι → Set X) : Set ι :=
  {a | ¬ Y ∩ closure (before U a) ⊆ before U a}

variable [WellFoundedLT ι]

omit [TopologicalSpace X] in
/-- Recursively choose stages subject to a requirement on the union so far. -/
theorem choose_stages (P : Set X → Prop) (R : ι → Set X → Set X → Prop)
    (step : ∀ a : ι, ∀ v : Iio a → Set X, (∀ b, P (v b)) →
      ∃ D, P D ∧ R a (⋃ b, v b) D) :
    ∃ U : ι → Set X, ∀ a, P (U a) ∧ R a (before U a) (U a) := by
  classical
  have hs (a : ι) (v : ∀ b, b < a → {D // P D}) :
      ∃ D : {D // P D}, R a (⋃ b : Iio a, (v b b.property).val) D := by
    obtain ⟨D, h, h'⟩ := step a _ (fun b ↦ (v b b.property).property)
    exact ⟨⟨D, h⟩, h'⟩
  choose f hf using hs
  let u := wellFounded_lt.fix (C := fun _ : ι ↦ {D // P D}) f
  refine ⟨fun a ↦ u a, fun a ↦ ⟨(u a).property, ?_⟩⟩
  have eq : u a = f a (fun b _ ↦ u b) := WellFounded.fix_eq _ _ _
  change R a _ (u a).val
  rw [eq]
  exact hf a (fun b _ ↦ u b)

/-- A club of relatively closed cuts partitions the union into patches, each
contained in one stage. -/
theorem cut_partition [NoMaxOrder ι] [Nonempty ι] {U : ι → Set X}
    (ho : ∀ a, IsOpen (U a)) (hy : ∀ a, U a ⊆ Y) (hg : ∀ a, before U a ⊆ U a)
    (hb : ¬ IsStationary (badCuts Y U)) :
    ∃ D : ι → Set X, (∀ a, Patch Y (D a)) ∧ (∀ a, ∃ b, D a ⊆ U b) ∧
      Pairwise (Disjoint on D) ∧ ⋃ a, D a = ⋃ a, U a := by
  classical
  let := WellFoundedLT.toOrderBot ι
  obtain ⟨B, hB, hd⟩ := not_isStationary_iff.mp hb
  let C := B ∪ {⊥}
  have hc : IsClub C := ⟨hB.dirSupClosed.union (dirSupClosed_singleton _),
    hB.isCofinal.mono subset_union_left⟩
  have hp (a : ι) (ha : a ∈ C) : Patch Y (before U a) := by
    refine ⟨isOpen_iUnion (fun b ↦ ho b.val), iUnion_subset (fun b ↦ hy b.val), ?_⟩
    rcases ha with ha | ha
    · exact Classical.byContradiction fun h ↦ disjoint_left.mp hd h ha
    rw [show a = ⊥ from ha, show before U ⊥ = ∅ by ext; simp [mem_before]]
    simp
  have hr (a : ι) : ∃ r ∈ C, a < r ∧ ∀ z ∈ C, a < z → r ≤ z := by
    obtain ⟨l, -, r, hr, hl, har, hm⟩ := hc.exists_between (x := a) ⟨⊥, .inr rfl, bot_le⟩
    exact ⟨r, hr, har, fun z hz h ↦ hm z hz (hl.trans_lt h)⟩
  choose r hrc har hmin using hr
  let D (a : ι) := if a ∈ C then before U (r a) \ before U a else ∅
  have hsub (a : ι) : D a ⊆ before U (r a) := by
    unfold D
    split
    · exact sdiff_subset
    exact empty_subset _
  have hdis (a b : ι) (h : a < b) : Disjoint (D a) (D b) := by
    by_cases hb : b ∈ C
    · refine disjoint_left.mpr fun x hx hx' ↦ ?_
      obtain ⟨c, hc', hxc⟩ := mem_before.mp (hsub a hx)
      rw [show D b = _ from ite_eq_left hb] at hx'
      exact hx'.2 (mem_before.mpr ⟨c, hc'.trans_le (hmin a b hb h), hxc⟩)
    simp [D, hb]
  refine ⟨D, ?_, fun a ↦ ⟨r a, (hsub a).trans (hg _)⟩, ?_, ?_⟩
  · intro a
    unfold D
    split
    · exact (hp _ (hrc a)).diff (hp a ‹_›)
    exact ⟨isOpen_empty, empty_subset _, by simp⟩
  · intro a b h
    exact (lt_or_gt_of_ne h).elim (hdis a b) (fun hh ↦ (hdis b a hh).symm)
  refine le_antisymm (iUnion_subset fun a ↦
    (hsub a).trans ((hg _).trans (subset_iUnion U _))) ?_
  intro x hx
  let s := {b | x ∈ U b}
  have hs : s.Nonempty := mem_iUnion.mp hx
  let b := wellFounded_lt.min s hs
  obtain ⟨a, ha, c, hc', hab, hbc, hnext⟩ := hc.exists_between (x := b) ⟨⊥, .inr rfl, bot_le⟩
  refine mem_iUnion.mpr ⟨a, ?_⟩
  rw [show D a = _ from ite_eq_left ha]
  have hbr := hbc.trans_le (hnext _ (hrc a) (har a))
  refine ⟨mem_before.mpr ⟨b, hbr, wellFounded_lt.min_mem s hs⟩, ?_⟩
  rintro hx'
  obtain ⟨k, hk, hkx⟩ := mem_before.mp hx'
  exact wellFounded_lt.not_lt_min s (show k ∈ s from hkx) (hk.trans_le hab)

end TopologyByExample.CompactHausdorff
