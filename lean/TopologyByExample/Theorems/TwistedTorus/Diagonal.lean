/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Motion
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic.Linarith

/-!
# A fixed-point-free translation

Seven copies of one seventh sum to an integer. Subtracting the first
basis vector gives a point in the real hyperplane whose class modulo
the lattice is still invariant under permutations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

/-- A lift of the diagonal point with all entries one seventh modulo integers. -/
def diagonal : Plane (Fin 7) :=
  ⟨fun i ↦ 1 / 7 - if i = 0 then 1 else 0, by
    change ∑ i : Fin 7, ((1 : ℝ) / 7 - if i = 0 then 1 else 0) = 0
    norm_num [Finset.sum_sub_distrib]⟩

theorem diagonal_compatible : Compatible diagonal := by
  intro σ
  refine ⟨root (σ 0) 0, ?_⟩
  ext i
  simp [embed_apply, root_apply, permute_apply, diagonal, Equiv.symm_apply_eq]

theorem diagonal_nonintegral : diagonal ∉ Set.range embed := by
  rintro ⟨n, hn⟩
  have h := congrArg (fun v : Plane (Fin 7) ↦ v.val 1) hn
  norm_num [embed_apply, diagonal] at h
  have he : (7 : ℝ) * n.val 1 = 1 := by linarith
  have : 7 * n.val 1 = 1 := by exact_mod_cast he
  omega

/-- Translation by the diagonal class has no fixed point. -/
theorem no_hfpp {Γ U : Type*} [Group Γ] [TopologicalSpace U] [MulAction Γ U]
    [IsCancelSMul Γ U] (ρ : Γ →* Equiv.Perm (Fin 7)) :
    ¬HomeomorphismFixedPointProperty (Bundle ρ U) := by
  intro h
  obtain ⟨z, hz⟩ := h.out (motion ρ diagonal diagonal_compatible)
  exact motion_ne ρ diagonal diagonal_compatible diagonal_nonintegral z hz

end TopologyByExample.TwistedTorus
