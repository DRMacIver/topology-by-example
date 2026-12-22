/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sober
public import Mathlib.Topology.Constructions.SumProd
import Mathlib.Tactic.TypeStar

/-!
# Quasi-sobriety of a binary product

Generic points of the closures of the two projections form a generic
point of the original irreducible closed set. This requires no separation
axiom on the factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of two quasi-sober spaces is quasi-sober. -/
theorem quasiSober_prod [QuasiSober X] [QuasiSober Y] : QuasiSober (X × Y) where
  sober {F} hF hc := by
    obtain ⟨x, hx⟩ := QuasiSober.sober
      (hF.image Prod.fst continuous_fst.continuousOn).closure isClosed_closure
    obtain ⟨y, hy⟩ := QuasiSober.sober
      (hF.image Prod.snd continuous_snd.continuousOn).closure isClosed_closure
    have hm : (x, y) ∈ F := by
      rw [← hc.closure_eq, mem_closure_iff]
      intro W hw hwxy
      obtain ⟨U, V, hu, hv, hxu, hyv, hsub⟩ := isOpen_prod_iff.mp hw x y hwxy
      obtain ⟨_, ha, a, hfa, rfl⟩ := mem_closure_iff.mp hx.mem U hu hxu
      obtain ⟨_, hb, b, hfb, rfl⟩ := mem_closure_iff.mp hy.mem V hv hyv
      obtain ⟨p, hp, hpu, hpv⟩ := hF.isPreirreducible _ _
        (hu.preimage continuous_fst) (hv.preimage continuous_snd)
        ⟨a, hfa, ha⟩ ⟨b, hfb, hb⟩
      exact ⟨p, hsub ⟨hpu, hpv⟩, hp⟩
    refine ⟨(x, y), isGenericPoint_iff_specializes.mpr fun p ↦ ⟨fun h ↦ h.mem_closed hc hm,
      fun hp ↦ ?_⟩⟩
    exact (hx.specializes (subset_closure ⟨p, hp, rfl⟩)).prod
      (hy.specializes (subset_closure ⟨p, hp, rfl⟩))

private theorem quasiSober_of_retract [QuasiSober Y] {i : X → Y} {r : Y → X}
    (hi : Continuous i) (hr : Continuous r) (h : ∀ x, r (i x) = x) : QuasiSober X where
  sober {F} hF hc := by
    have hg := (hF.image i hi.continuousOn).isGenericPoint_genericPoint_closure.image hr
    rw [closure_image_closure hr, image_image, show (fun x ↦ r (i x)) = id from funext h,
      image_id, hc.closure_eq] at hg
    exact ⟨_, hg⟩

/-- For nonempty factors quasi-sobriety of the product is equivalent to
quasi-sobriety of both factors. -/
theorem quasiSober_prod_iff [Nonempty X] [Nonempty Y] :
    QuasiSober (X × Y) ↔ QuasiSober X ∧ QuasiSober Y := by
  refine ⟨fun _ ↦ ?_, fun ⟨_, _⟩ ↦ quasiSober_prod⟩
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  exact ⟨quasiSober_of_retract (i := fun a ↦ (a, y)) (continuous_id.prodMk continuous_const)
      continuous_fst (fun _ ↦ rfl),
    quasiSober_of_retract (i := fun b ↦ (x, b)) (continuous_const.prodMk continuous_id)
      continuous_snd (fun _ ↦ rfl)⟩

end TopologyByExample
