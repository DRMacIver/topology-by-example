/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Match
public import TopologyByExample.Theorems.FixedPointSweep.CompressionRules
import Mathlib.Tactic.Linarith

/-!
# Finite affine selections around each fixed point

During the central phase the inverse motion is a composition of
two fixed compressions and the reversed route. Because both ends
are well inside the cube, all three have finite affine descriptions
near the point under consideration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}
variable {H : E m → E m} {a : ℝ} {t : Weight}

/-- A finite selection on some neighbourhood of the point. -/
def LocalRules (H : E m → E m) (x : E m) : Prop := ∃ U ∈ 𝓝 x, Rules U H

theorem phase_rules (t : Weight) : Rules univ (phase t) := by
  have h := Rules.identity (univ : Set ℝ)
  unfold phase
  simpa only [div_eq_inv_mul, smul_eq_mul] using
    ((h.mul t.val⁻¹).sub (Rules.const _ 1)).minimum ((Rules.const _ 3).sub (h.mul 4))

/-- The compressed input to the route, recovered from its output. -/
def back (R : Route m δ) (Q : Tiling m) (t : Weight) (w : E m) : V m :=
  (R.e.symm (Q.extend t w.1, phase t w.2)).1

theorem Route.Launch.back_eq (J : R.Launch) (P : Tiling m) (h : 0 ≤ phase t w.2) :
    back R Q t w = P.extend t ((J.motion P Q t).symm w).1 := by
  have hs : 0 ≤ phase t ((J.motion P Q t).symm w).2 := h
  have he := J.match_eq hs ((J.motion P Q t).apply_symm_apply w)
  exact congrArg Prod.fst ((R.e.symm_apply_eq.mpr he.symm : R.e.symm
    (Q.extend t w.1, phase t w.2) = (P.extend t ((J.motion P Q t).symm w).1, phase t w.2)))

theorem Route.Launch.inverse_local (J : R.Launch)
    (hs : 0 < phase t w.2) (hw : w ∈ tiny m) (hz : ‖back R Q t w‖ < 1 / 4) (P : Tiling m) :
    LocalRules (J.motion P Q t).symm w := by
  let U := {y : E m | 0 < phase t y.2 ∧ ‖y.1‖ < 1 / 4 ∧ ‖back R Q t y‖ < 1 / 4}
  have hb : Continuous (back R Q t) := by unfold back; fun_prop
  have hu : IsOpen U := (isOpen_lt continuous_const
    ((continuous_phase _).comp continuous_snd)).inter
    ((isOpen_lt continuous_fst.norm continuous_const).inter
      (isOpen_lt hb.norm continuous_const))
  refine ⟨U, hu.mem_nhds ⟨hs, hw.1.trans (by norm_num), hz⟩, ?_⟩
  have hi := Rules.identity U
  have h₁ := (Q.extend_rules t).comp hi.fst (fun _ h ↦ h.2.1)
  have h₂ : Rules U (back R Q t) :=
    (R.rules.symm.after (h₁.pair ((phase_rules t).after hi.snd))).fst
  have h₃ := (P.extend_rules (flipWeight t)).comp h₂ (fun _ h ↦ h.2.2)
  apply (h₃.pair hi.snd).congr
  intro y hy
  refine Prod.ext ?_ rfl
  exact ((congrArg (P.extend (flipWeight t)) (J.back_eq (Q := Q) P hy.1.le)).trans
    (P.extend_inverse _ _)).symm

theorem LocalRules.after_affine {f : E m → E m} (hf : LocalRules f w)
    (hc : Continuous f) (hh : AffineAt H (f w)) : LocalRules (H ∘ f) w := by
  obtain ⟨U, hu, h⟩ := hf
  obtain ⟨A, b, he⟩ := hh
  obtain ⟨V, hv, hs⟩ := (eventually_iff_exists_mem.mp (hc.continuousAt.eventually he))
  exact ⟨U ∩ V, inter_mem hu hv, ((Rules.affine univ A b).after
    (h.mono inter_subset_left)).congr fun _ hy ↦ hs _ hy.2⟩

end TopologyByExample.FixedPointIndex.Sweep
