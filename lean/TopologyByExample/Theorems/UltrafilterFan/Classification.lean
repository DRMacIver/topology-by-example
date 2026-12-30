/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterFan.Local
public import TopologyByExample.Theorems.UltrafilterFan.Rapid

/-!
# A local characterization by P-points and rapid P-points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterFan

noncomputable section

open SetTheory SingleUltrafilter

variable {X : Type*} [TopologicalSpace X] {r : CoverGames.Size}

/-- Neighbourhoods at nonisolated points modeled by ultrafilters satisfying P. -/
def Charts (P : Ultrafilter ℕ → Prop) (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ¬IsOpen ({x} : Set X) → ∃ U : Ultrafilter ℕ, P U ∧
    ∃ g : SingleUltrafilter U → X, IsOpenEmbedding g ∧ g (point U) = x

/-- Both extremal disconnectedness and the selection rule are local. -/
theorem of_charts {P : Ultrafilter ℕ → Prop} (h : Charts P X)
    (hp : ∀ U, P U → FanTightness r (SingleUltrafilter U)) :
    ExtremallyDisconnected X ∧ FanTightness r X := by
  constructor
  · refine ⟨fun A ha ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_⟩
    by_cases he : IsOpen ({x} : Set X)
    · exact mem_of_superset (he.mem_nhds rfl) (singleton_subset_iff.mpr hx)
    obtain ⟨U, -, g, hg, rfl⟩ := h x he
    have : ExtremallyDisconnected (SingleUltrafilter U) := extremallyDisconnected
    have ho : IsOpen (g ⁻¹' closure A) := by
      rw [hg.isOpenMap.preimage_closure_eq_closure_preimage hg.continuous]
      exact ExtremallyDisconnected.open_closure _ (ha.preimage hg.continuous)
    exact mem_of_superset ((hg.isOpenMap _ ho).mem_nhds ⟨_, hx, rfl⟩) (image_preimage_subset _ _)
  constructor
  intro x S hs
  by_cases he : IsOpen ({x} : Set X)
  · refine ⟨fun _ ↦ {x}, fun n ↦ singleton_subset_iff.mpr ?_,
      fun _ ↦ r.allows_singleton _, subset_closure (mem_iUnion.mpr ⟨0, rfl⟩)⟩
    obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp (hs n) _ he rfl
    exact (show y = x from hy) ▸ hys
  obtain ⟨U, hu, g, hg, rfl⟩ := h x he
  obtain ⟨B, hb, hr, hc⟩ := (hp U hu).out (point U) (fun n ↦ g ⁻¹' S n)
    (fun n ↦ hg.isOpenMap.preimage_closure_subset_closure_preimage (hs n))
  refine ⟨fun n ↦ g '' B n, fun n ↦ image_subset_iff.mpr (hb n),
    fun n ↦ CoverGames.Size.allows_image (hr n) g, ?_⟩
  rw [← image_iUnion]
  exact hg.continuous.closure_preimage_subset _ (closure_mono (subset_preimage_image g _) hc)

variable [T2Space X]

/-- The finite selection rule gives P-point neighbourhoods. -/
theorem local_iff :
    ExtremallyDisconnected X ∧ FanTightness .fin X ↔ Charts IsPPointUltrafilter X := by
  constructor
  · rintro ⟨hd, ht⟩ x hx
    obtain ⟨U, hf, g, hg, he⟩ := exists_chart ht hx
    exact ⟨U, (fan_iff hf).mp (FanTightness.of_isEmbedding hg.toIsEmbedding ht), g, hg, he⟩
  · exact fun h ↦ of_charts h fun _ hu ↦ (fan_iff hu.1).mpr hu

/-- The singleton selection rule gives rapid P-point neighbourhoods. -/
theorem strong_local_iff :
    ExtremallyDisconnected X ∧ FanTightness .one X ↔
      Charts (fun U ↦ IsPPointUltrafilter U ∧ Rapid U) X := by
  constructor
  · rintro ⟨hd, ht⟩ x hx
    obtain ⟨U, hf, g, hg, he⟩ := exists_chart (FanTightness.of_strong ht) hx
    exact ⟨U, (strong_iff hf).mp (FanTightness.of_isEmbedding hg.toIsEmbedding ht), g, hg, he⟩
  · exact fun h ↦ of_charts h fun _ hu ↦ (strong_iff hu.1.1).mpr hu

/-- Existence of a nondiscrete Hausdorff example at either selection size. -/
def HasExample (r : CoverGames.Size) : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ ExtremallyDisconnected Y ∧
    FanTightness r Y ∧ ¬DiscreteTopology Y

theorem example_of_filter {U : Ultrafilter ℕ} (hf : IsFreeUltrafilter U)
    (ht : FanTightness r (SingleUltrafilter U)) : HasExample r := by
  have : TotallySeparatedSpace (SingleUltrafilter U) := totallySeparatedSpace hf
  exact ⟨_, inferInstance, inferInstance, extremallyDisconnected, ht, fun h ↦
    not_isOpen_singleton_point (discreteTopology_iff_isOpen_singleton.mp h _)⟩

theorem existence : HasExample .fin ↔ ExistsPPointUltrafilter := by
  constructor
  · rintro ⟨Y, t, h₂, hd, ht, hn⟩
    obtain ⟨y, hy⟩ := not_forall.mp (mt discreteTopology_iff_isOpen_singleton.mpr hn)
    obtain ⟨U, hu, -⟩ := local_iff.mp ⟨hd, ht⟩ y hy
    exact ⟨U, hu⟩
  · rintro ⟨U, hu⟩
    exact example_of_filter hu.1 ((fan_iff hu.1).mpr hu)

theorem strong_existence :
    HasExample .one ↔ ∃ U, IsPPointUltrafilter U ∧ Rapid U := by
  constructor
  · rintro ⟨Y, t, h₂, hd, ht, hn⟩
    obtain ⟨y, hy⟩ := not_forall.mp (mt discreteTopology_iff_isOpen_singleton.mpr hn)
    obtain ⟨U, hu, -⟩ := strong_local_iff.mp ⟨hd, ht⟩ y hy
    exact ⟨U, hu⟩
  · rintro ⟨U, hu⟩
    exact example_of_filter hu.1.1 ((strong_iff hu.1.1).mpr hu)

end

end TopologyByExample.UltrafilterFan
