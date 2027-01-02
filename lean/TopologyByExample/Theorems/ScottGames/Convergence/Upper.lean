/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Selecting

/-!
# Coherence raises the limit into the larger open

Starting inside V way below U, first find some cluster point in U,
then approach it by a sequence with indices tending to infinity.
Compact saturated intersections supply the order comparison.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.External

variable {X : Type*} [TopologicalSpace X] {s : ℕ → X} {x y : X} {C V U : Set X}

/-- Index selection using the decreasing tail images. -/
theorem follow (hf : StronglyFrechetUrysohn X) (hy : MapClusterPt y atTop s) :
    ∃ r : ℕ → ℕ, Tendsto r atTop atTop ∧ Tendsto (s ∘ r) atTop (𝓝 y) := by
  let A n := s '' Ici n
  have hd : Antitone A := fun _ _ h ↦ image_mono (Ici_subset_Ici.mpr h)
  have he (n) : y ∈ closure (A n) := by
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    obtain ⟨j, hj, he⟩ := ((mapClusterPt_iff_frequently.mp hy V hv).and_eventually
      (eventually_ge_atTop n)).exists
    exact ⟨s j, hj, mem_image_of_mem _ he⟩
  obtain ⟨t, ht, h⟩ := hf A y hd he
  choose r hr hr' using ht
  exact ⟨r, tendsto_atTop_mono (fun n ↦ hr n) tendsto_id, (show s ∘ r = t from funext hr').symm ▸ h⟩

/-- Avoidance of the terms persists upon taking a subsequence. -/
theorem misses {r : ℕ → ℕ} (hr : Tendsto r atTop atTop)
    (hn : ∀ n, ¬MapClusterPt (s n) atTop s) (n : ℕ) :
    ¬MapClusterPt ((s ∘ r) n) atTop (s ∘ r) := by
  intro h
  refine hn (r n) (mapClusterPt_iff_frequently.mpr fun U hu ↦ ?_)
  exact fun h' ↦ (mapClusterPt_iff_frequently.mp h U hu) (hr.eventually h')

variable [CoherentSpace X]

/-- Applying coherence to two simultaneous limits. -/
theorem upper_two (hC : IsClosed C) (hs : ∀ n, s n ∈ C)
    (hx : Tendsto s atTop (𝓝 x)) (hy : Tendsto s atTop (𝓝 y))
    (hn : ∀ n, ¬MapClusterPt (s n) atTop s) :
    ∃ z ∈ C, SpecLE x z ∧ SpecLE y z := by
  let A := fun p ↦ saturation (insert p (range s))
  have hcomp : IsCompact (A x ∩ A y) := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation hx.isCompact_insert_range) (isSaturated_saturation _)
    (IsCompact.saturation hy.isCompact_insert_range) (isSaturated_saturation _)
  have hall (p : X) (i : ℕ) : s i ∈ A p := subset_saturation _ (Or.inr (mem_range_self i))
  obtain ⟨z, hz, hcz⟩ := (hcomp.inter_right hC).exists_mapClusterPt (f := atTop) (u := s)
    (tendsto_principal.mpr (Eventually.of_forall fun i ↦ ⟨⟨hall x i, hall y i⟩, hs i⟩))
  have above (p : X) (hp : z ∈ A p) : SpecLE p z := by
    obtain ⟨_, (rfl | ⟨i, rfl⟩), he⟩ := mem_saturation_iff.mp hp
    · exact he
    · exact (hn i (mapClusterPt_iff_frequently.mpr fun _ hu ↦
        mapClusterPt_iff_frequently.mp hcz _ ((specLE_iff_specializes.mp he) hu))).elim
  exact ⟨z, hz.2, above x hz.1.1, above y hz.1.2⟩

/-- The additional limit may be anywhere in U. -/
theorem upper_open (hf : StronglyFrechetUrysohn X) (ho : IsOpen U) (hw : WayBelowOpen V U)
    (hC : IsClosed C) (hs : ∀ n, s n ∈ C ∩ V)
    (hx : Tendsto s atTop (𝓝 x)) (hn : ∀ n, ¬MapClusterPt (s n) atTop s) :
    ∃ z ∈ C ∩ U, SpecLE x z := by
  obtain ⟨y, hy, h⟩ := hw.exists_mapClusterPt (s := s) (Eventually.of_forall fun n ↦ (hs n).2)
  obtain ⟨r, hr, ht⟩ := follow hf h
  obtain ⟨z, hz, he, hz'⟩ := upper_two hC (fun j ↦ (hs (r j)).1)
    (hx.comp hr) ht (misses hr hn)
  exact ⟨z, ⟨hz, specLE_iff_forall_isOpen.mp hz' U ho hy⟩, he⟩

end TopologyByExample.ScottGame.External
