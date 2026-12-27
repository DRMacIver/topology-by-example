/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability

/-!
# Testing weak convergence on separating coordinates

On bounded subsets of a reflexive space one can test weak convergence
using any separating family of continuous linear functionals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology NormedSpace
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach.IsReflexive

variable {E I J : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {l : Filter I} {x : I → E} {y : E} {C : ℝ}

/-- Convergence on a separating family suffices to give convergence against
an arbitrary continuous linear functional on any bounded family. -/
theorem tendsto_dual_of_separating (hE : IsReflexive E)
    (f : J → StrongDual ℝ E) (hf : ∀ a b, (∀ j, f j a = f j b) → a = b)
    (hb : ∀ i, ‖x i‖ ≤ C) (ht : ∀ j, Tendsto (fun i ↦ f j (x i)) l (𝓝 (f j y)))
    (φ : StrongDual ℝ E) : Tendsto (fun i ↦ φ (x i)) l (𝓝 (φ y)) := by
  rw [tendsto_iff_ultrafilter]
  intro p hp
  obtain ⟨z, -, hz⟩ := exists_forall_tendsto_dual hE p x hb
  have he : z = y := hf z y fun j ↦ tendsto_nhds_unique (hz (f j)) ((ht j).mono_left hp)
  exact he ▸ hz φ

/-- Weak convergence of bounded families can be tested on separating coordinates. -/
theorem tendsto_weak_of_separating (hE : IsReflexive E)
    (f : J → StrongDual ℝ E) (hf : ∀ a b, (∀ j, f j a = f j b) → a = b)
    (hb : ∀ i, ‖x i‖ ≤ C) (ht : ∀ j, Tendsto (fun i ↦ f j (x i)) l (𝓝 (f j y))) :
    Tendsto (toWeakSpace ℝ E ∘ x) l (𝓝 (toWeakSpace ℝ E y)) := by
  rw [(isEmbedding_inclusionInDoubleDualWeak ℝ _).tendsto_nhds_iff]
  exact WeakDual.tendsto_iff_forall_eval_tendsto.mpr
    (hE.tendsto_dual_of_separating f hf hb ht)

end TopologyByExample.Banach.IsReflexive
