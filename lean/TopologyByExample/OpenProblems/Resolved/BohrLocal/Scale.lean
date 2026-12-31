/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Pattern

/-!
# Multiples and torsion along an additive pattern

Subtract the central row. The result is additive in the letter,
so a multiple of the letter produces the same multiple of the
difference of rows. Evaluating on elements killed by the multiplier,
or using that it kills the target, gives two dual obstructions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D E X : Type} [AddCommGroup D] [AddCommGroup E] [AddCommGroup X]
    {r : D → E} {n l : ℕ} {F : X →+ Dual E}

theorem Pattern.scale (p : Pattern r n F l) (q : ℕ) (x : X) :
    p.W (p.b + F (q • x)) - p.W p.b = q • (p.W (p.b + F x) - p.W p.b) := by
  obtain ⟨u, v, h⟩ := p.affine
  let φ : X →+ (Fin l → Dual D) := {
    toFun := fun y ↦ p.W (p.b + F y) - p.W p.b
    map_zero' := by simp
    map_add' := by
      intro a b
      have ha := h a 0
      have hb := h 0 b
      have hz := h 0 0
      simp only [add_zero, zero_add, map_zero] at ha hb hz
      rw [h, ha, hb, hz]
      abel }
  exact map_nsmul φ q x

theorem Pattern.apply_scale (p : Pattern r n F l) (q : ℕ) (x : X) (j : Fin l) (z : D) :
    p.W (p.b + F (q • x)) j z - p.W p.b j z =
      p.W (p.b + F x) j (q • z) - p.W p.b j (q • z) := by
  have h := DFunLike.congr_fun (congrFun (p.scale q x) j) z
  simpa only [Pi.sub_apply, Pi.smul_apply, AddMonoidHom.sub_apply,
    AddMonoidHom.smul_apply, smul_sub, map_nsmul] using h

theorem Pattern.vanish (p : Pattern r n F l) (x : X) {z : D} (hz : z ∈ K (p.W p.b))
    (he : ∀ j, p.W (p.b + F x) j z = p.W p.b j z) : F x (r z) = 0 := by
  have h₀ : p.b (r z) = 0 := (show Good r p.b (p.W p.b) by simpa using p.good 0) z hz
  have h₁ := p.good x z (mem_K.mpr fun j ↦ (he j).trans (mem_K.mp hz j))
  simpa only [AddMonoidHom.add_apply, h₀, zero_add] using h₁

theorem Pattern.torsion (p : Pattern r n F l) (q : ℕ) (x : X) {z : D} (hz : z ∈ K (p.W p.b))
    (he : q • z = 0) : F x (q • r z) = 0 := by
  rw [map_nsmul, ← AddMonoidHom.smul_apply, ← map_nsmul]
  apply p.vanish _ hz
  intro j
  apply sub_eq_zero.mp
  rw [p.apply_scale, he, map_zero, map_zero, sub_self]

theorem Pattern.multiple (p : Pattern r n F l) (q : ℕ) (x : X) {z : D} (hz : z ∈ K (p.W p.b))
    (he : ∃ y, q • y = z) (hE : ∀ y : E, q • y = 0) : F x (r z) = 0 := by
  have hq : F (q • x) = 0 := by
    ext y
    rw [map_nsmul, AddMonoidHom.smul_apply, ← map_nsmul, hE, map_zero]
    rfl
  apply p.vanish _ hz
  intro j
  obtain ⟨y, rfl⟩ := he
  apply sub_eq_zero.mp
  rw [← p.apply_scale, hq, add_zero, sub_self]

end TopologyByExample.OpenProblems.Resolved.BohrLocal
