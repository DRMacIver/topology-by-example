/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Stages
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Bounds for an initial condition

The old assignments on a strip are bounded below the height.
This leaves only finitely many exceptional positions at the start
of the strip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B a p l K θ : ZFSet.{u}}
variable (h : Run M D B)

/-- A bound on the assignments which is also above the given ordinal. -/
theorem bound_above (hp : p ∈ h.order.P) (hl : l ∈ aleph1In M.carrier) :
    ∃ m ∈ aleph1In M.carrier, l ⊆ m ∧
      p ⊆ ZFSet.prod (ZFSet.prod (aleph2In M.carrier) m) ZFSet.omega := by
  have hm := (h.legal.mp hp).mem
  have hn := trans aleph1In_mem hl
  obtain ⟨θ, K, hK, hk⟩ := TreePoset.exists_model_list (V := M.carrier) [p, l]
    (by simp [hm, hn])
  simp only [List.forall_mem_cons] at hk
  have he := ZFSet.mem_inter.mpr ⟨hk.2.1, hl⟩
  exact ⟨_, hK.height_mem, (isOrdinal_aleph1In.mem hK.height_mem).subset_of_mem he,
    below_height hK hk.1 (h.legal.mp hp).count (h.legal.mp hp).sub⟩

/-- A model containing bounds for all its conditions. -/
def Bounded (K : ZFSet.{u}) : Prop :=
  ∀ r ∈ h.order.P, r ∈ K → ∃ m ∈ Model.height M.carrier K, Below r m

theorem bounded : WithParameter M.carrier h.Bounded := by
  have hm := aleph2In_mem (M := M.carrier)
  have hc := WithParameter.reflects h.order.P_mem aleph1In_mem
    (A := fun p m ↦ p ⊆ ZFSet.prod (ZFSet.prod (aleph2In M.carrier) m) ZFSet.omega)
    (by zfdef)
  refine hc.imp fun _ _ _ ht p hp hk ↦ ?_
  obtain ⟨l, hl, _, hs⟩ := h.bound_above hp (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨m, hm, hm', hsub⟩ := ht p hp hk ⟨l, hl, hs⟩
  exact ⟨m, ZFSet.mem_inter.mpr ⟨hm, hm'⟩, fun _ _ _ hx ↦
    (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hsub hx)).1).2⟩

end Run

end TopologyByExample.Forcing.VariableLadders
