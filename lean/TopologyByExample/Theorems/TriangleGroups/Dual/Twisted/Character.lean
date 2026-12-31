/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Commutator.Basic

/-!
# Relative commutators and additive characters

If the relative commutator subgroup fills a normal subgroup,
then every conjugation-invariant additive character of that
subgroup vanishes, with arbitrary abelian coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Subgroup

variable {G A : Type} [Group G] [AddCommGroup A] (K : Subgroup G) [K.Normal]

/-- Conjugation inside a normal subgroup. -/
def conjugate (g : G) (k : K) : K :=
  ⟨g * k.val * g⁻¹, (inferInstance : K.Normal).conj_mem _ k.property g⟩

theorem character_zero (h : ⁅(⊤ : Subgroup G), K⁆ = K) (f : K → A)
    (hm : ∀ k l, f (k * l) = f k + f l) (hc : ∀ g k, f (conjugate K g k) = f k)
    (k : K) : f k = 0 := by
  have hu : f 1 = 0 := by
    have he := hm 1 1
    rw [one_mul] at he
    exact (add_left_cancel ((add_zero (f 1)).trans he)).symm
  let F : K →* Multiplicative A := {
    toFun k := Multiplicative.ofAdd (f k)
    map_one' := congrArg Multiplicative.ofAdd hu
    map_mul' k l := congrArg Multiplicative.ofAdd (hm k l) }
  have he : ⁅(⊤ : Subgroup G), K⁆ ≤ F.ker.map K.subtype := by
    apply commutator_le.mpr
    intro g _ l hl
    let a : K := ⟨l, hl⟩
    refine ⟨conjugate K g a * a⁻¹, MonoidHom.mem_ker.mpr ?_, rfl⟩
    rw [map_mul, map_inv, show F (conjugate K g a) = F a from
      congrArg Multiplicative.ofAdd (hc _ _), mul_inv_cancel]
  rw [h] at he
  obtain ⟨x, hx, hxk⟩ := he k.property
  have e : x = k := Subtype.ext hxk
  rw [← e]
  exact MonoidHom.mem_ker.mp hx

end TopologyByExample.TriangleGroups.Dual.Twisted
