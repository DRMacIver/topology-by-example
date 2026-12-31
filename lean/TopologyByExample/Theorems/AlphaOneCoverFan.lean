/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeOneMeta
public import TopologyByExample.Theorems.AlphaGroupSelection
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.AlphaTypeOneMeta

/-!
# Radiality and fan tightness from selection at infinity

Fréchet selection at the new point gives radiality there. The fourth
α-property yields a sparse diagonal from the selected rows. Filling
in the remaining indices suffices for countable strong fan tightness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {r : CoverGames.Size}

/-- Fréchet selection at infinity suffices to transfer radiality. -/
theorem radial_onePoint_of_escape
    (he : ∀ A : Set (OnePoint X), ∞ ∈ closure A → ∞ ∈ seqClosure A)
    (h : RadialSpace X) : RadialSpace (OnePoint X) := by
  constructor
  intro A y hy
  cases y with
  | infty =>
    obtain ⟨u, hu, ht⟩ := he A hy
    exact exists_wellOrdered_subset_of_net hu ht
  | coe x =>
    obtain ⟨S, _, _, _, hs, ht⟩ := h.out _ x
      (isOpenMap_coe.preimage_closure_subset_closure_preimage hy)
    exact exists_wellOrdered_subset_of_net (I := S) (f := fun z ↦ (z.val : OnePoint X))
      (fun z ↦ hs z.property) ((continuous_coe.tendsto x).comp ht)

/-- Transfer either version of fan tightness using a choice of points
at infinity whose range has infinity in its closure. -/
private theorem fan_of_points
    (he : ∀ S : ℕ → Set (OnePoint X), (∀ n, ∞ ∈ closure (S n)) →
      ∃ f : ℕ → OnePoint X, (∀ n, f n ∈ S n) ∧ ∞ ∈ closure (range f))
    (h : FanTightness r X) : FanTightness r (OnePoint X) := by
  constructor
  intro y S hs
  cases y with
  | coe x =>
    let j := ((↑) : X → OnePoint X)
    obtain ⟨B, hb, hr, hx⟩ := h.out x (fun n ↦ j ⁻¹' S n) fun n ↦
      isOpenMap_coe.preimage_closure_subset_closure_preimage (hs n)
    refine ⟨fun n ↦ j '' B n, fun n ↦ image_subset_iff.mpr (hb n),
      fun n ↦ CoverGames.Size.allows_image (hr n) j, ?_⟩
    rw [← image_iUnion]
    exact image_closure_subset_closure_image continuous_coe (mem_image_of_mem j hx)
  | infty =>
    obtain ⟨f, hf, ht⟩ := he S hs
    refine ⟨fun n ↦ {f n}, fun n ↦ singleton_subset_iff.mpr (hf n),
      fun _ ↦ r.allows_singleton _, closure_mono ?_ ht⟩
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, rfl⟩

/-- With α₄ on the compactification, Fréchet selection at infinity
suffices to transfer either version of fan tightness. -/
theorem fan_onePoint_of_escape
    (he : ∀ A : Set (OnePoint X), ∞ ∈ closure A → ∞ ∈ seqClosure A)
    (ha : Space .four (OnePoint X)) (h : FanTightness r X) : FanTightness r (OnePoint X) := by
  refine fan_of_points (fun S hs ↦ ?_) h
  choose u hu ht using fun n ↦ he _ (hs n)
  obtain ⟨i, j, hi, hd⟩ := sequence_diagonal ht
  let v (n : ℕ) := u (i n) (j n)
  let f := Function.extend i v (fun n ↦ u n 0)
  refine ⟨f, ?_, mem_closure_of_tendsto hd (Eventually.of_forall fun n ↦
    ⟨i n, hi.injective.extend_apply v _ n⟩)⟩
  intro n
  by_cases hn : ∃ m, i m = n
  · obtain ⟨m, rfl⟩ := hn
    rw [show f (i m) = v m from hi.injective.extend_apply _ _ _]
    exact hu _ _
  rw [show f n = u n 0 from Function.extend_apply' _ _ _ hn]
  exact hu _ _

/-- A point-countable cover with compact closures gives radial selection
at infinity. -/
theorem radial_relative_meta [LocallyRelativelyCompactSpace X] [MetaLindelofSpace X] :
    RadialSpace X → RadialSpace (OnePoint X) :=
  radial_onePoint_of_escape fun A h ↦ strict_at_infty_meta (fun _ ↦ A) fun _ ↦ h

/-- Strict selection at infinity also gives both fan properties there. -/
theorem fan_relative_meta [LocallyRelativelyCompactSpace X] [MetaLindelofSpace X] :
    FanTightness r X → FanTightness r (OnePoint X) := by
  apply fan_of_points
  intro S hs
  obtain ⟨f, hf, ht⟩ := strict_at_infty_meta S hs
  exact ⟨f, hf, mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)⟩

end TopologyByExample.Alpha
