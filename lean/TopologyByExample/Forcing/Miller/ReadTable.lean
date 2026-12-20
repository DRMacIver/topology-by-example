/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ReflectGround

/-!
# A ground table on five sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox.Site

open TransitiveModel

/-- Transfer a definable relation restricted to five fixed ground sets to a
larger model. The lifted formula reads a ground table on two pairs and
one remaining argument. -/
theorem lift_five {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (h : M ⊆ N) {A B C D E : ZFSet.{u}}
    (ha : A ∈ M) (hb : B ∈ M) (hc : C ∈ M) (hd : D ∈ M) (he : E ∈ M)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : DefinablePred M (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4))) :
    DefinablePred N (fun ρ ↦ ρ 0 ∈ A ∧ ρ 1 ∈ B ∧ ρ 2 ∈ C ∧ ρ 3 ∈ D ∧ ρ 4 ∈ E ∧
      R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  let Q (p q z) := ∃ x ∈ A, ∃ y ∈ B, ∃ u ∈ C, ∃ v ∈ D,
    p = ZFSet.pair x y ∧ q = ZFSet.pair u v ∧ R x y u v z
  have hq : Definable3 M Q :=
    DefinablePred.bex_const trans ha (DefinablePred.bex_const trans hb
      (DefinablePred.bex_const trans hc (DefinablePred.bex_const trans hd
        ((PureDelta0.isPair 3 2 4).toDefinablePred.and
          ((PureDelta0.isPair 1 0 5).toDefinablePred.and
            (hr.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | _ => 6)))))))
  have hf := MillerReflect.lift_def h (prod_mem ha hb) (prod_mem hc hd) he hq
  refine (DefinablePred.bex_const trans (h (prod_mem ha hb))
    (DefinablePred.bex_const trans (h (prod_mem hc hd))
      ((PureDelta0.isPair 2 3 1).toDefinablePred.and
        ((PureDelta0.isPair 4 5 0).toDefinablePred.and
          (hf.reindex (fun | 0 => 1 | 1 => 0 | _ => 6)))))).of_iff fun ρ _ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, Q]
  constructor
  · rintro ⟨_, _, _, _, rfl, rfl, _, _, hz, x, hx, y, hy, u, hu, v, hv, hxy, huv, hR⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp huv
    exact ⟨hx, hy, hu, hv, hz, hR⟩
  rintro ⟨hx, hy, hu, hv, hz, hR⟩
  have hp := ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  have hq := ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩
  exact ⟨_, hp, _, hq, rfl, rfl, hp, hq, hz, _, hx, _, hy, _, hu, _, hv, rfl, rfl, hR⟩

end TopologyByExample.Forcing.MillerApprox.Site
