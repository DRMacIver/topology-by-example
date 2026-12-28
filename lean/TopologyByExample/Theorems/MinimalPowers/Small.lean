/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Coordinates

/-!
# Countability on finite sets of exceptional coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {p : ℕ}
variable {J : Type}

theorem countable_kernel {E : Set J} (hf : E.Finite) : Countable (project Eᶜ).ker := by
  classical
  have : Finite E := hf
  let r (v : (project Eᶜ).ker) (i : E) := v.val i
  apply Function.Injective.countable (f := r)
  intro v w h
  apply Subtype.ext
  ext i
  by_cases hi : i ∈ E
  · exact congrFun h ⟨i, hi⟩
  have he (x : (project Eᶜ).ker) : x.val i = 0 := by
    have h : project Eᶜ x.val = 0 := x.property
    simpa [project_apply, hi] using DFunLike.congr_fun h i
  exact (he v).trans (he w).symm

theorem representatives {A : Type} [AddCommGroup A] (ι : A →+ J →₀ ℚ) (E : Set J) :
    ∃ a : (project Eᶜ).ker → A, ∀ b, project Eᶜ (ι b) = 0 → ∃ i, ι (a i) = ι b := by
  classical
  have hx (v : (project Eᶜ).ker) : ∃ a, ∀ b, ι b = v.val → ι a = ι b := by
    by_cases h : v.val ∈ range ι
    · obtain ⟨a, ha⟩ := h
      exact ⟨a, fun _ hb ↦ ha.trans hb.symm⟩
    exact ⟨0, fun b hb ↦ (h ⟨b, hb⟩).elim⟩
  choose a ha using hx
  exact ⟨a, fun b hb ↦ ⟨⟨ι b, hb⟩, ha _ b rfl⟩⟩

end TopologyByExample.MinimalPowers
