/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfRetraction

/-!
# Detecting the first positive homology group on representative cycles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

/-- Choose a least-degree class together with a homogeneous dual functional. -/
theorem Split.detect {X : Type*} [TopologicalSpace X] (s : Split X)
    (h : ∃ n, 0 < n ∧ ¬Subsingleton (SingularHomology 𝕜 X n)) :
    ∃ m : ℕ, 0 < m ∧ (∀ n, 0 < n → n < m → ∀ x ∈ G (sing X).g n, s.P x = 0) ∧
      ∃ z ∈ G (sing X).g m, s.P z = z ∧ ∃ u : V (SX X) →ₗ[𝕜] 𝕜, u z = 1 ∧
        ∀ n, n ≠ m → ∀ x ∈ G (sing X).g n, u x = 0 := by
  classical
  have he := h
  let m := Nat.find he
  obtain ⟨hm, hh⟩ := Nat.find_spec he
  have : Nontrivial (SingularHomology 𝕜 X m) := not_subsingleton_iff_nontrivial.mp hh
  obtain ⟨v, hv⟩ := exists_ne (0 : SingularHomology 𝕜 X m)
  obtain ⟨f, hf, _⟩ := Submodule.exists_le_ker_of_notMem
    (show v ∉ (⊥ : Submodule 𝕜 (SingularHomology 𝕜 X m)) from hv)
  refine ⟨m, hm, ?_, incl X m (s.i m v), incl_mem X m _, ?_,
    (f v)⁻¹ • f.comp ((s.p m).comp (proj X m)), ?_, ?_⟩
  · intro n hn hnm x hx
    have : Subsingleton (SingularHomology 𝕜 X n) :=
      Classical.byContradiction fun ht ↦ (Nat.find_min he hnm) ⟨hn, ht⟩
    rw [← incl_proj X n hx, s.P_incl, Subsingleton.elim (s.p n _) 0, map_zero, map_zero]
  · rw [s.P_incl, s.pi]
  · simp [s.pi, hf]
  intro n hn x hx
  rw [← incl_proj X n hx]
  simp [proj_ne X hn.symm]

end TopologyByExample.CWComplexes.Hopf
