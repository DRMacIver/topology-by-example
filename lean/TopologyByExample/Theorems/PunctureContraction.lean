/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Homotopy.Contractible
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A deformation constant on a closed subset of a contractible puncture

Run a contraction with a cutoff in space. Its endpoint is constant on the
prescribed closed set, and a neighbourhood of the puncture stays fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CWComplexes

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X] [T4Space X]

/-- Contract a closed set away from a given point by a deformation of the
identity fixing that point. -/
theorem contract_away {b : X} [ContractibleSpace ({b}ᶜ : Set X)]
    {A : Set X} (hA : IsClosed A) (hb : b ∉ A) :
    ∃ K : C(I × X, X), (∀ x, K (0, x) = x) ∧ (∀ t, K (t, b) = b) ∧
      ∃ y, ∀ x ∈ A, K (1, x) = y := by
  classical
  let U := ({b}ᶜ : Set X)
  have hu : IsOpen U := isClosed_singleton.isOpen_compl
  obtain ⟨V, hv, hbv, hv'⟩ := normal_exists_closure_subset
    (isClosed_singleton (x := b)) hA.isOpen_compl (singleton_subset_iff.mpr hb)
  obtain ⟨l, hl, hl', hr⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure hA
    (disjoint_left.mpr fun _ hx ↦ hv' hx)
  let r : X → I := fun x ↦ ⟨l x, hr x⟩
  have hrc : Continuous r := l.continuous.subtype_mk _
  obtain ⟨y, ⟨H⟩⟩ := (contractible_iff_id_nullhomotopic U).mp inferInstance
  let K (z : I × X) := if hz : z.2 ∈ U then (H (z.1 * r z.2, ⟨z.2, hz⟩)).val else z.2
  have h₀ (z : I × X) (hz : z.1 * r z.2 = 0) : K z = z.2 := by
    unfold K
    split
    next h => rw [hz, H.apply_zero]; rfl
    next => rfl
  have hc : Continuous K := by
    rw [continuous_iff_continuousAt]
    intro z
    by_cases hz : z.2 ∈ U
    · have hs : ContinuousOn K (Prod.snd ⁻¹' U) := by
        rw [continuousOn_iff_continuous_domRestrict]
        have h : Continuous (fun v : ↥(Prod.snd ⁻¹' U : Set (I × X)) ↦
            (H (v.val.1 * r v.val.2, ⟨v.val.2, v.property⟩)).val) := by fun_prop
        exact h.congr fun v ↦ by
          have hv : v.val.2 ∈ U := v.property
          simp only [domRestrict, K, dite_eq_left hv]
      exact hs.continuousAt ((hu.preimage continuous_snd).mem_nhds hz)
    · have he : z.2 = b := not_not.mp hz
      have hV : z.2 ∈ V := he.symm ▸ hbv (mem_singleton b)
      refine continuous_snd.continuousAt.congr ?_
      filter_upwards [(hv.preimage continuous_snd).mem_nhds (x := z) hV] with w hw
      have h : r w.2 = 0 := Subtype.ext (hl (subset_closure hw))
      exact (h₀ w (by rw [h, mul_zero])).symm
  refine ⟨⟨K, hc⟩, fun x ↦ h₀ (0,x) (zero_mul _), fun t ↦ ?_, y.val, fun x hx ↦ ?_⟩
  · exact dite_eq_right (show b ∉ U from fun h ↦ h rfl)
  · have hu' : x ∈ U := fun h ↦ hb ((show x = b from h) ▸ hx)
    change K (1, x) = y.val
    have h : r x = 1 := Subtype.ext (hl' hx)
    simp only [K, dite_eq_left hu', one_mul, h, H.apply_one, ContinuousMap.const_apply]

assert_standard_axioms contract_away

end TopologyByExample.CWComplexes
