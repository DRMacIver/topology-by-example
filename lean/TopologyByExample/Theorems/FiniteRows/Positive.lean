/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Negative
public import TopologyByExample.Theorems.CompactTests
import all TopologyByExample.Theorems.CoverGames

/-!
# Compact-cover selections from finite row traces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open CoverGames CompactTests

universe u v

variable {X : Type u} {I : Type v} [TopologicalSpace X] {p : X → I}

namespace Rows

omit [TopologicalSpace X] in
private theorem countable_preimage (hr : ∀ i, (p ⁻¹' {i}).Countable)
    {A : Set I} (hc : A.Countable) : (p ⁻¹' A).Countable :=
  (hc.biUnion fun i _ ↦ hr i).mono fun x hx ↦ mem_iUnion₂.mpr ⟨p x, hx, rfl⟩

/-- Countable rows with at most countably many infinite rows suffice to thin
any k-cover. Keep one representative for each pair consisting of finitely
many labels and finitely many prescribed points. -/
theorem kLindelof (h : Rows p) (hr : ∀ i, (p ⁻¹' {i}).Countable)
    (hc : (large p).Countable) : CountableSubcover .compact X := by
  classical
  constructor
  intro 𝒰 hu
  have hn : Nonempty X := by
    by_contra he
    obtain ⟨U, hm⟩ := hu.1
    exact hu.2.2.1 (by intro h; cases h) ((eq_univ_of_forall fun x ↦ (he ⟨x⟩).elim) ▸ hm)
  obtain ⟨x⟩ := hn
  let P (a : Set I × Set X) (U : Set X) := U ∈ 𝒰 ∧ p '' Uᶜ ⊆ a.1 ∧ a.2 ⊆ U
  let W := {a : Set I × Set X | ∃ U, P a U}
  choose! f hf using (show ∀ a ∈ W, ∃ U, P a U from fun _ hw ↦ hw)
  let S := ({J | Set.Finite J ∧ J ⊆ large p} ×ˢ
    {T | Set.Finite T ∧ T ⊆ p ⁻¹' large p}) ∩ W
  have cs : S.Countable := ((countable_ofPred_finite_subset hc).prod
    (countable_ofPred_finite_subset (countable_preimage hr hc))).mono inter_subset_left
  refine ⟨f '' S, image_subset_iff.mpr fun a ha ↦ (hf a ha.2).1, cs.image _, ?_⟩
  intro K hk
  obtain ⟨U, hm, hs⟩ := hu.2.2.2 _ (((show IsCompact K from hk).union
    h.compact_smallPart).insert x)
  let J := p '' Uᶜ
  have hj : J.Finite := (h U).mp (hu.2.1 U hm) ⟨x, hs (mem_insert _ _)⟩
  have hsub : J ⊆ large p := by
    rintro _ ⟨y, hy, rfl⟩
    by_contra hn
    exact hy (hs (Or.inr (Or.inr hn)))
  let T := K ∩ p ⁻¹' J
  have hw : (J, T) ∈ W := ⟨U, hm, Subset.rfl, fun _ hy ↦ hs (Or.inr (Or.inl hy.1))⟩
  have hmem : (J, T) ∈ S :=
    ⟨⟨⟨hj, hsub⟩, h.finite_trace hk hj, fun _ hy ↦ hsub hy.2⟩, hw⟩
  refine ⟨_, mem_image_of_mem f hmem, fun y hy ↦ by_contra fun he ↦ ?_⟩
  exact he ((hf _ hw).2.2 ⟨hy, (hf _ hw).2.1 (mem_image_of_mem p he)⟩)

/-- The exact threshold for k-Lindelöfness. -/
theorem kLindelof_iff (h : Rows p) :
    CountableSubcover .compact X ↔ (∀ i, (p ⁻¹' {i}).Countable) ∧ (large p).Countable :=
  ⟨fun hl ↦ ⟨h.countable_row hl, h.large_countable hl⟩, fun hh ↦ h.kLindelof hh.1 hh.2⟩

/-- If only finitely many rows are infinite and those are countable,
adjoining finitely many points to the union of all finite rows gives
a countable cofinal family of compact sets. -/
theorem hemicompact (h : Rows p) (hr : ∀ i, (p ⁻¹' {i}).Countable)
    (hf : (large p).Finite) : Hemicompact X := by
  classical
  have hc := countable_ofPred_finite_subset (countable_preimage hr hf.countable)
  obtain ⟨A, ha⟩ := countable_iff_exists_subset_range.mp hc
  let F := fun n ↦ if (A n).Finite then A n else ∅
  have hF : ∀ n, (F n).Finite := fun n ↦ by
    by_cases hn : (A n).Finite <;> simp [F, hn]
  refine ⟨fun n ↦ smallPart p ∪ F n, fun n ↦ h.compact_smallPart.union (hF n).isCompact,
    fun K hk ↦ ?_⟩
  have ht := h.finite_trace hk hf
  obtain ⟨n, he⟩ := ha ⟨ht, inter_subset_right⟩
  refine ⟨n, fun x hx ↦ ?_⟩
  by_cases hp : p x ∈ large p
  · right
    rw [show F n = _ from ite_eq_left (show (A n).Finite from he.symm ▸ ht), he]
    exact ⟨hx, hp⟩
  exact Or.inl hp

/-- In this class even the nonstrategic k-Menger principle implies
hemicompactness. -/
theorem hemi_of_kMenger (h : Rows p) (hm : Wins .compact .fin .sequence X) :
    Hemicompact X :=
  h.hemicompact (h.countable_row hm.countable) (h.large_finite hm)

end Rows

end TopologyByExample.FiniteRows
