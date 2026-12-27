/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductDetection
public import TopologyByExample.Theorems.WeakProductDirectSum
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Differences in a group detect every connected line

Only the group coordinates active at a proposed identity need to
detect differences, since the others stay inactive on connected
sets through the identity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

open Cardinal

variable {I G : Type} [One G] {L : Set I}

theorem active_bound (h : L.Infinite) (x : Mixed G L) :
    #{i | active (x.val i) = true} ≤ #L := by
  have hk := aleph0_le_mk_set.mpr h
  refine (mk_le_mk_of_subset (t := L ∪ supp x) ?_).trans ((mk_union_le _ _).trans_eq
    (add_eq_left hk ((supp_finite x).countable.le_aleph0.trans hk)))
  intro i hi
  by_cases he : x.val i = base G L i
  · exact Or.inl ((baseBit_true L i).mp ((active_base L i).symm.trans
      ((congrArg active he.symm).trans hi)))
  exact Or.inr he

variable [TopologicalSpace G] [T1Space G] [FirstCountableTopology G] [PreconnectedSpace G]

/-- An insufficient supply of initially active slots prevents a compatible group structure. -/
theorem small_not_group [Nontrivial G] (h : L.Infinite) (hl : #L < #I) :
    ¬ AdmitsTopologicalGroupStructure (Mixed G L) := by
  intro hg
  obtain ⟨g, ht⟩ := hg.out
  let _ : Group (Mixed G L) := g
  let _ : IsTopologicalGroup (Mixed G L) := ht
  let q : Mixed G L := 1
  let f : Mixed G L × Mixed G L → Mixed G L := fun p ↦ p.1⁻¹ * p.2
  have hf : Continuous f := continuous_fst.inv.mul continuous_snd
  have he (x) : f (x, x) = q := inv_mul_cancel _
  let S := {j | active (q.val j) = true}
  choose F hc hd using fun j : I ↦ detect (value_continuous.comp
    ((continuous_coord (b := base G L) j).comp hf))
  have hk := aleph0_le_mk_set.mpr h
  have hs : #(⋃ j ∈ S, F j) < #I :=
    ((mk_biUnion_le F S).trans
      (mul_le_of_le hk (active_bound h q) (ciSup_le' fun j ↦
        (hc j.val).le_aleph0.trans hk))).trans_lt hl
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ j ∈ S, F j := by
    by_contra! hn
    rw [eq_univ_of_forall hn, mk_univ] at hs
    exact hs.false
  obtain ⟨t, ht⟩ := exists_ne (1 : G)
  have hdiff : f (line L i 1, line L i t) = q := by
    apply Subtype.ext
    funext j
    have hc : Continuous (fun v : G ↦ f (line L i 1, line L i v)) :=
      hf.comp (continuous_const.prodMk (line_continuous i))
    have hz := fixed_status hc t 1 j
    simp only [he] at hz
    by_cases hj : j ∈ S
    · have hu := hd j i (fun h' ↦ hi (mem_iUnion₂.mpr ⟨j, hj, h'⟩)) 1 t
      simp only [Function.comp_apply, he] at hu
      exact (recover _).symm.trans ((congrArg₂ slot hz hu).trans (recover _))
    have hq := Bool.eq_false_iff.mpr hj
    exact (inactive (hz.trans hq)).trans (inactive hq).symm
  exact ht (line_injective i (inv_mul_eq_one.mp hdiff).symm)

end Switch

end TopologyByExample.WeakProduct
