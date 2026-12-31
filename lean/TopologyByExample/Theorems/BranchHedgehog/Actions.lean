/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.TypeStar

/-!
# Open contractible neighbourhoods from an action of the unit interval

Suppose a continuous action of the multiplicative unit
interval sends every point to a common point at time zero.
The points whose whole orbits lie in an open set form an open
invariant set. This supplies contractible neighbourhoods at
the common point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X] {o : X} {H : I → X → X}
    (hc : Continuous (uncurry H)) (hz : ∀ x, H 0 x = o) (he : ∀ x, H 1 x = x)

include hc hz he

theorem contraction : ContractibleSpace X := by
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨o, ⟨{
    toFun := fun z ↦ H (σ z.1) z.2
    continuous_toFun := hc.comp
      ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd)
    map_zero_left := fun x ↦ by simp [he]
    map_one_left := fun x ↦ by simp [hz] }⟩⟩

theorem invariant_nhds (hm : ∀ s t x, H s (H t x) = H (s * t) x)
    (U : Set X) (hu : U ∈ 𝓝 o) :
    ∃ V ∈ 𝓝 o, IsOpen V ∧ V ⊆ U ∧ ContractibleSpace V := by
  obtain ⟨W, hwu, hw, ho⟩ := mem_nhds_iff.mp hu
  let V := {x | ∀ t, H t x ∈ W}
  have hv : IsOpen V := by
    let K := uncurry H ⁻¹' Wᶜ
    have hk : IsClosed K := hw.isClosed_compl.preimage hc
    have he' : V = (Prod.snd '' K)ᶜ := by
      ext x
      simp [V, K, uncurry, Set.mem_image]
    rw [he']
    exact (isClosedMap_snd_of_compactSpace _ hk).isOpen_compl
  have h₀ (s : I) : H s o = o := by
    calc
      H s o = H s (H 0 o) := congrArg _ (hz o).symm
      _ = o := by rw [hm, mul_zero, hz]
  have hi : o ∈ V := fun s ↦ (h₀ s).symm ▸ ho
  refine ⟨V, hv.mem_nhds hi, hv, fun x hx ↦ hwu ((he x) ▸ hx 1), ?_⟩
  let F (s : I) (x : V) : V :=
    ⟨H s x.val, fun t ↦ (hm t s x.val).symm ▸ x.property _⟩
  have cf : Continuous (uncurry F) :=
    (hc.comp (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
  exact contraction (o := ⟨o, hi⟩) cf
    (fun x ↦ Subtype.ext (hz x.val)) (fun x ↦ Subtype.ext (he x.val))

end TopologyByExample.BranchHedgehog
