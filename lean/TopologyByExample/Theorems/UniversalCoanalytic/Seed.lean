/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Diagonal

/-!
# A coanalytic set of well-founded codes

The ill-founded codes are the projection of a Gδ given by the finite
tests on the branch. The diagonal argument for well-founded codes then
supplies a coanalytic non-Borel set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.UniversalCoanalytic

open DescriptiveSetTheory MeasureTheory

open JacksonMauldin

private theorem prefix_open (n : ℕ) :
    IsOpen {w : Cantor × (ℕ → ℕ) | accepted w.1 (initial w.2 n)} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro ⟨z, g⟩ h
  have hp : Continuous (fun w : Cantor × (ℕ → ℕ) ↦ fun i : Fin n ↦ w.2 i) :=
    continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_snd
  have hi := (isOpen_discrete {fun i : Fin n ↦ g i}).preimage hp
  have ho : IsOpen {w : Cantor × (ℕ → ℕ) | accepted w.1 (initial g n)} :=
    (tree_open (0 :: initial g n)).preimage continuous_fst
  filter_upwards [hi.eventually_mem (show (z, g) ∈ _ from rfl), ho.eventually_mem h] with w hw h'
  have he : initial w.2 n = initial g n := congrArg List.ofFn
    (show (fun i : Fin n ↦ w.2 i) = (fun i : Fin n ↦ g i) from hw)
  rw [he]
  exact h'

/-- The set of well-founded codes is coanalytic. -/
theorem coanalytic_good : AnalyticSet goodᶜ := by
  have : PolishSpace (Cantor × (ℕ → ℕ)) := {}
  let R : Set (Cantor × (ℕ → ℕ)) := ⋂ n, {w | accepted w.1 (initial w.2 n)}
  have hR : AnalyticSet R :=
    (MeasurableSet.iInter fun n ↦ (prefix_open n).measurableSet).analyticSet
  have he : goodᶜ = Prod.fst '' R := by
    ext z
    simp only [mem_compl_iff, has_branch, mem_image, R, Prod.exists, mem_iInter, mem_ofPred_eq]
    exact ⟨fun ⟨g, h⟩ ↦ ⟨z, g, h, rfl⟩, fun ⟨_, g, h, he⟩ ↦ ⟨g, he ▸ h⟩⟩
  rw [he]
  exact hR.image_of_continuous continuous_fst

theorem exists_proper_coanalytic :
    ∃ W : Set Cantor, AnalyticSet Wᶜ ∧ ¬MeasurableSet W := by
  have : PolishSpace Cantor := {}
  exact ⟨good, coanalytic_good, fun hm ↦ good_not_analytic hm.analyticSet⟩

end TopologyByExample.UniversalCoanalytic
