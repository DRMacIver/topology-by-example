/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorRelations
public import Mathlib.Topology.MetricSpace.Thickening

/-!
# Finite steps for relative Cantor fusion

Fresh finite approximations to a compact countable reserved set can be chosen
from any prescribed dense set, while avoiding finitely many closed obstacles.
The resulting neighborhood restrictions retain the reserved points and can
be made to hold on the closure of the next open neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Conj5Cantor

variable {X : Type*} [MetricSpace X]

/-- A compact countable subset of a perfect compact metric space is nowhere dense. -/
theorem isNowhereDense_of_isCompact_countable [CompactSpace X] [PerfectSpace X]
    {S : Set X} (hSc : IsCompact S) (hS : S.Countable) : IsNowhereDense S := by
  have hs (x : X) : IsNowhereDense ({x} : Set X) :=
    (isClosed_isNowhereDense_iff_compl.mpr ⟨isOpen_compl_singleton, dense_compl_singleton x⟩).2
  have hm : IsMeagre S := by
    simpa using isMeagre_biUnion hS (fun x _ ↦ (hs x).isMeagre)
  exact hSc.isClosed.isNowhereDense_iff.mpr
    (interior_eq_empty_iff_dense_compl.mpr (dense_of_mem_residual hm))

/-- Removing a closed nowhere-dense set preserves density within any open window. -/
theorem exists_dense_point_avoiding {D F U : Set X} (hD : Dense D)
    (hFc : IsClosed F) (hF : IsNowhereDense F) (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ x ∈ D ∩ U, x ∉ F := by
  have hd : Dense Fᶜ :=
    (isClosed_isNowhereDense_iff_compl.mp ⟨hFc, hF⟩).2
  have hn : (U ∩ Fᶜ).Nonempty := hd.inter_open_nonempty U hU hUne
  obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty (U ∩ Fᶜ) (hU.inter hFc.isOpen_compl) hn
  exact ⟨x, ⟨hxD, hx.1⟩, hx.2⟩

/-- A compact set has a finite approximation drawn from a dense set and avoiding a thin set. -/
theorem exists_finite_fresh_approximation [CompactSpace X] [PerfectSpace X]
    {D S U F : Set X} (hD : Dense D) (hSc : IsCompact S) (hS : S.Countable)
    (hU : IsOpen U) (hSU : S ⊆ U) (hFc : IsClosed F) (hF : IsNowhereDense F)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ A : Finset X, (↑A : Set X) ⊆ (D ∩ U) ∩ (S ∪ F)ᶜ ∧
      ∀ x ∈ S, ∃ a ∈ A, dist x a < ε := by
  classical
  let G : Set X := (D ∩ U) ∩ (S ∪ F)ᶜ
  have hc : S ⊆ ⋃ a ∈ G, ball a ε := by
    intro x hx
    obtain ⟨a, ⟨haD, haU⟩, haF⟩ := exists_dense_point_avoiding hD
      (hSc.isClosed.union hFc) ((isNowhereDense_of_isCompact_countable hSc hS).union hF)
      (hU.inter isOpen_ball) ⟨x, hSU hx, mem_ball_self hε⟩
    exact mem_iUnion.mpr ⟨a, mem_iUnion.mpr ⟨⟨⟨haD, haU.1⟩, haF⟩,
      by simpa [dist_comm] using haU.2⟩⟩
  obtain ⟨A, hAG, hAf, hAc⟩ := hSc.elim_finite_subcover_image
    (fun _ (_ : _ ∈ G) ↦ isOpen_ball) hc
  refine ⟨hAf.toFinset, ?_, ?_⟩
  · intro a ha
    exact hAG (hAf.mem_toFinset.mp ha)
  · intro x hx
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp (hAc hx)
    exact ⟨a, hAf.mem_toFinset.mpr ha, hxa⟩

/-- Localizing an obstacle to an allowed closed set leaves an open neighborhood of the reserve. -/
theorem exists_open_localization {S A B : Set X} (hB : IsClosed B)
    (hSB : S ∩ B ⊆ A) {ε : ℝ} (hε : 0 < ε) :
    ∃ V : Set X, IsOpen V ∧ S ⊆ V ∧ V ∩ B ⊆ thickening ε A := by
  refine ⟨thickening ε A ∪ Bᶜ, isOpen_thickening.union hB.isOpen_compl, ?_, ?_⟩
  · intro x hx
    by_cases hxB : x ∈ B
    · exact Or.inl (self_subset_thickening hε A (hSB ⟨hx, hxB⟩))
    · exact Or.inr hxB
  · rintro x ⟨hx | hx, hxB⟩
    · exact hx
    · exact (hx hxB).elim

/-- A countable compact reserve admits a permanent open gap for a closed thin relation. -/
theorem exists_relation_gap [CompactSpace X]
    {R : Set (X × X)} (hRc : IsClosed R)
    (hRs : ∀ x y, (x, y) ∈ R → (y, x) ∈ R)
    (hR : ∀ x, IsNowhereDense {y | (x, y) ∈ R})
    {S V : Set X} (hSc : IsCompact S) (hS : S.Countable)
    (hV : IsOpen V) (hVn : V.Nonempty) :
    ∃ W O : Set X, IsOpen W ∧ W.Nonempty ∧ closure W ⊆ V ∧ IsOpen O ∧
      S ⊆ O ∧ Disjoint (relationImage R (closure W)) O := by
  have hi := isNowhereDense_relationImage_of_countable hRc hR hSc hS
  have hc := (isCompact_relationImage hRc hSc).isClosed
  have hd := (isClosed_isNowhereDense_iff_compl.mp ⟨hc, hi⟩).2
  obtain ⟨x, hxV, hxS⟩ := hd.inter_open_nonempty V hV hVn
  obtain ⟨W, hW, hxW, hWV⟩ := isCompact_singleton.exists_isOpen_closure_subset
    ((hV.inter hc.isOpen_compl).mem_nhdsSet.mpr (singleton_subset_iff.mpr ⟨hxV, hxS⟩))
  let O := (relationImage R (closure W))ᶜ
  have hOc : IsOpen O :=
    (isCompact_relationImage hRc isClosed_closure.isCompact).isClosed.isOpen_compl
  refine ⟨W, O, hW, ⟨x, hxW (mem_singleton x)⟩,
    hWV.trans inter_subset_left, hOc, ?_, disjoint_compl_right⟩
  intro s hs hso
  obtain ⟨w, hw, hws⟩ := hso
  exact (hWV hw).2 ⟨s, hs, hRs w s hws⟩

end TopologyByExample.Conj5Cantor
