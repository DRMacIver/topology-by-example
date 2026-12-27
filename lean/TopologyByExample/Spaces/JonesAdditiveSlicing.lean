/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveChart
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Tactic.Choose

/-!
# Counting critical values on a regular locus

Local countability of the image suffices by second countability.
At each point with a regular vanishing equation, transport the
criticality condition to the chart and use the lower dimension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff
open Module

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {S : Set E} {g : E → ℝ}

theorem countable_of_local (h : ∀ x ∈ S, ∃ V ∈ 𝓝 x, (g '' (S ∩ V)).Countable) :
    (g '' S).Countable := by
  let e : E ≃L[ℝ] Fin (finrank ℝ E) → ℝ :=
    ContinuousLinearEquiv.ofFinrankEq (finrank_fin_fun ℝ).symm
  have := e.symm.toHomeomorph.secondCountableTopology
  choose! V hv hc using h
  obtain ⟨T, ht, hu, hm⟩ := countable_cover_nhdsWithin (f := V)
    (show ∀ x ∈ S, V x ∈ 𝓝[S] x from fun x hx ↦ mem_nhdsWithin_of_mem_nhds (hv x hx))
  apply (hu.biUnion (fun x hx ↦ hc x (ht hx))).mono
  rintro y ⟨p, hp, rfl⟩
  obtain ⟨x, hx, hp'⟩ := mem_iUnion₂.mp (hm hp)
  exact mem_iUnion₂.mpr ⟨x, hx, p, ⟨hp, hp'⟩, rfl⟩

/-- Induction hypothesis for spaces of dimension strictly below a bound. -/
def CountBelow (n : ℕ) : Prop :=
  ∀ {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F],
    finrank ℝ F < n → ∀ {T : Set F} {u : F → ℝ}, Critical T u → (u '' T).Countable

theorem Critical.countable_of_equations (h : Critical S g)
    (ih : CountBelow (finrank ℝ E))
    (he : ∀ x ∈ S, ∃ a : E → ℝ, ContDiffAt ℝ ω a x ∧ (∀ y ∈ S, a y = 0) ∧
      fderiv ℝ a x ≠ 0) : (g '' S).Countable := by
  apply countable_of_local
  intro x hx
  obtain ⟨a, ha, hz, hd⟩ := he x hx
  obtain ⟨ψ, V, hv, hi⟩ := chart ha hz hd
  have hk : (fderiv ℝ a x).ker ≠ ⊤ := by
    intro ht
    apply hd
    ext v
    change v ∈ (fderiv ℝ a x).ker
    rw [ht]
    exact trivial
  let T := {z | ψ z ∈ S ∧ ContDiffAt ℝ ω ψ z}
  have hm : Critical T (g ∘ ψ) := h.comp (fun _ hy ↦ hy.2) (fun _ hy ↦ hy.1)
  refine ⟨V, hv, (ih (Submodule.finrank_lt hk) hm).mono ?_⟩
  rw [image_comp]
  exact image_mono hi

end TopologyByExample.JonesAdditive
