/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CylinderHeights
import Mathlib.Topology.Connected.Clopen

/-!
# Removing a point of a mapping cylinder

A separation after deleting a base point must distinguish two
labels attached there. Above the base a missing point cannot
separate if its label can be approximated by other labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.IsMappingCylinder

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X]
  {q : I × K → X} (h : IsMappingCylinder q)

/-- Deleting a base point with a unique label preserves
connectedness. Any separation would extend up to the missing
point by using the value at the top of its interval. -/
theorem isPreconnected_compl_base [PreconnectedSpace X] (h : IsMappingCylinder q)
    {s : K} (hs : ∀ b, q (0, b) = q (0, s) → b = s) :
    IsPreconnected {q (0, s)}ᶜ := by
  classical
  let x := q (0, s)
  have hn (b : K) (t : I) (ht : 0 < t) : q (t, b) ≠ x := by
    intro he
    exact ht.ne' (congrArg Prod.fst (h.unique (t, b) (0, s) ht.ne' he))
  apply isPreconnected_of_forall_constant
  intro f hf
  let F : X → Bool := fun y ↦ if y = x then f (q (1, s)) else f y
  have he (t : I) (b : K) : F (q (t, b)) = f (q (1, b)) := by
    unfold F
    split_ifs with ht
    · have ht₀ : t = 0 := by
        by_contra hne
        exact hn b t (lt_of_le_of_ne unitInterval.nonneg' (Ne.symm hne)) ht
      subst t
      rw [hs b ht]
    have hp : Continuous (fun u ↦ q (u, b)) :=
      h.quotient.continuous.comp (continuous_id.prodMk continuous_const)
    refine isPreconnected_Icc.constant (hf.comp hp.continuousOn ?_)
      (left_mem_Icc.mpr (show t ≤ (1 : I) from unitInterval.le_one'))
      (right_mem_Icc.mpr unitInterval.le_one')
    intro u hu
    rcases hu.1.eq_or_lt with e | e
    · rwa [← e]
    · exact hn b u (lt_of_le_of_lt unitInterval.nonneg' e)
  have hF : Continuous F := by
    rw [h.quotient.continuous_iff]
    have hg : Continuous (fun p : I × K ↦ q (1, p.2)) :=
      h.quotient.continuous.comp (continuous_const.prodMk continuous_snd)
    exact (hf.comp_continuous hg (fun p ↦ hn p.2 1 zero_lt_one)).congr
      fun p ↦ (he p.1 p.2).symm
  intro y hy z hz
  have hy' : y ≠ x := hy
  have hz' : z ≠ x := hz
  simpa only [F, ite_eq_right hy', ite_eq_right hz'] using hF.isConst_of_preconnectedSpace y z

/-- At positive height the other intervals approximate the entire
interval with the deleted point. -/
theorem isPreconnected_compl_positive [T1Space X] [PreconnectedSpace (cylinderBase q)]
    (h : IsMappingCylinder q) {s : K} [NeBot (𝓝[≠] s)] {a : I} (ha : a ≠ 0) :
    IsPreconnected {q (a, s)}ᶜ := by
  let x := q (a, s)
  have hb : cylinderBase q ⊆ {x}ᶜ := by
    rintro _ ⟨b, rfl⟩ he
    exact ha (congrArg Prod.fst (h.unique (a, s) (0, b) ha (Eq.symm he)))
  apply isPreconnected_of_forall_constant
  intro f hf
  have hp : IsPreconnected (cylinderBase q) := isPreconnected_iff_preconnectedSpace.mpr
    inferInstance
  have hconst (y : X) (hy : y ∈ ({x}ᶜ : Set X)) : f y = f (q (0, s)) := by
    obtain ⟨⟨t, b⟩, rfl⟩ := h.quotient.surjective y
    have hu : Continuous (fun u ↦ q (t, u)) :=
      h.quotient.continuous.comp (continuous_const.prodMk continuous_id)
    have hc : ContinuousAt (f ∘ (fun u ↦ q (t, u))) b :=
      (hf.continuousAt (isClosed_singleton.isOpen_compl.mem_nhds hy)).comp
        (f := fun u ↦ q (t, u)) hu.continuousAt
    have ho : {u | f (q (t, u)) = f (q (t, b))} ∈ 𝓝 b :=
      hc.preimage_mem_nhds (isOpen_discrete _ |>.mem_nhds (mem_singleton _))
    obtain ⟨u, hu', hn⟩ := mem_closure_iff_nhds.mp (dense_compl_singleton s b) _ ho
    have hq : Continuous (fun v ↦ q (v, u)) :=
      h.quotient.continuous.comp (continuous_id.prodMk continuous_const)
    have hfu : Continuous (fun v ↦ f (q (v, u))) := hf.comp_continuous hq (by
      intro v hv
      exact hn (congrArg Prod.snd (h.unique (a, s) (v, u) ha (Eq.symm hv))).symm)
    exact (Eq.symm hu').trans ((hfu.isConst_of_preconnectedSpace t 0).trans
      (hp.constant (hf.mono hb) ⟨u, rfl⟩ ⟨s, rfl⟩))
  exact fun y hy z hz ↦ (hconst y hy).trans (hconst z hz).symm

end TopologyByExample.IsMappingCylinder
