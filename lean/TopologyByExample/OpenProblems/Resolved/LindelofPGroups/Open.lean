/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups1Part02
public import TopologyByExample.OpenProblems.Resolved.LindelofPGroups.Branches

/-!
# Open normal subgroups of Lindelöf P-groups

An open subgroup of a Lindelöf group has countable index. In a P-group this
makes its normal core open as well. In a nondiscrete group, use open normal
subgroups to form a strictly decreasing sequence of length `ω₁`.

This file adapts the open subgroup construction written by Claude (Anthropic's AI model) working
under the direction of Lucas Wiman. This file was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.LindelofPGroups

open DowkerAlephTwo (Omega1 mk_omega1 countable_Iio_omega1)
open Solutions.TbeOp2343
open ThinTrees Topology

theorem bounded : CountablyBounded Omega1 := by
  intro S hS
  by_contra h
  push Not at h
  have he : (univ : Set Omega1) = ⋃ s ∈ S, Iic s :=
    (eq_univ_of_forall fun i ↦ by simpa using h i).symm
  have hc : (univ : Set Omega1).Countable := by
    rw [he]
    refine hS.biUnion fun s _ ↦ ?_
    rw [← insert_Iio]
    exact (countable_Iio_omega1 _).insert _
  have hm := le_aleph0_iff_set_countable.mpr hc
  rw [mk_univ, mk_omega1] at hm
  exact aleph0_lt_aleph_one.not_ge hm

variable {G : Type} [Group G]

/-- The left coset of H represented by x. -/
def coset (H : Subgroup G) (x : G) : Set G := {y | x⁻¹ * y ∈ H}

theorem mem_coset (H : Subgroup G) (x : G) : x ∈ coset H x := by
  change x⁻¹ * x ∈ H
  rw [inv_mul_cancel]
  exact H.one_mem

theorem coset_eq {H : Subgroup G} {x y : G} :
    coset H x = coset H y ↔ x⁻¹ * y ∈ H := by
  refine ⟨fun h ↦ show y ∈ coset H x from h.symm ▸ mem_coset H y, fun h ↦ ?_⟩
  ext z
  change x⁻¹ * z ∈ H ↔ y⁻¹ * z ∈ H
  exact ⟨fun he ↦ by simpa [mul_assoc] using H.mul_mem (H.inv_mem h) he,
    fun he ↦ by simpa [mul_assoc] using H.mul_mem h he⟩

variable [TopologicalSpace G] [IsTopologicalGroup G] [LindelofSpace G]

theorem transversal (H : Subgroup G) (ho : IsOpen (H : Set G)) :
    ∃ S : Set G, S.Countable ∧ ∀ x, ∃ y ∈ S, x ∈ coset H y := by
  obtain ⟨S, hc, h⟩ := isLindelof_univ.elim_countable_subcover (coset H)
    (fun x ↦ ho.preimage (continuous_const.mul continuous_id))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_coset H x⟩)
  refine ⟨S, hc, fun x ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (h (mem_univ x))
  exact ⟨i, hi, hx⟩

theorem core_open (hP : IsPSpace G) (H : Subgroup G) (ho : IsOpen (H : Set G)) :
    IsOpen (H.normalCore : Set G) := by
  obtain ⟨S, hc, hs⟩ := transversal H ho
  have eq : (H.normalCore : Set G) = ⋂ y ∈ S, {x : G | y⁻¹ * x * y ∈ H} := by
    ext x
    rw [mem_iInter₂]
    refine ⟨fun hx y _ ↦ ?_, fun h z ↦ ?_⟩
    · simpa using (show ∀ a, a * x * a⁻¹ ∈ H from hx) y⁻¹
    · obtain ⟨y, hy, hh⟩ := hs z⁻¹
      have hzy : z * y ∈ H := by
        simpa using H.inv_mem (show y⁻¹ * z⁻¹ ∈ H from hh)
      have hm := H.mul_mem (H.mul_mem hzy (show y⁻¹ * x * y ∈ H from h y hy))
        (H.inv_mem hzy)
      simpa [mul_assoc] using hm
  rw [eq]
  exact isOpen_biInter_of_isPSpace hP hc fun y _ ↦
    ho.preimage ((continuous_const.mul continuous_id).mul continuous_const)

variable [T1Space G]

/-- The subgroup at each level omits an element of the intersection so far. -/
theorem decreasing (hP : IsPSpace G) (hnd : ¬ DiscreteTopology G) :
    ∃ N : Omega1 → Subgroup G, (∀ i, IsOpen (N i : Set G)) ∧
      (∀ i, (N i).Normal) ∧ ∀ i, N i < ⨅ j ∈ Iio i, N j := by
  classical
  let step (L : Subgroup G) : Subgroup G :=
    if h : IsOpen (L : Set G) then (exists_openSubgroup_lt hP hnd L h).choose.normalCore
    else ⊤
  have ok (L) : IsOpen (step L : Set G) ∧ (step L).Normal := by
    by_cases h : IsOpen (L : Set G)
    · simp only [step, dite_eq_left h]
      exact ⟨core_open hP _ (exists_openSubgroup_lt hP hnd L h).choose_spec.1, inferInstance⟩
    · simp only [step, dite_eq_right h, Subgroup.coe_top]
      exact ⟨isOpen_univ, inferInstance⟩
  let N : Omega1 → Subgroup G :=
    wellFounded_lt.fix fun i p ↦ step (⨅ j, ⨅ h : j < i, p j h)
  have eq (i) : N i = step (⨅ j ∈ Iio i, N j) := wellFounded_lt.fix_eq _ i
  have ho (i) : IsOpen (N i : Set G) := by rw [eq]; exact (ok _).1
  refine ⟨N, ho, fun i ↦ by rw [eq]; exact (ok _).2, fun i ↦ ?_⟩
  have hopen : IsOpen ((⨅ j ∈ Iio i, N j : Subgroup G) : Set G) := by
    simp only [Subgroup.coe_iInf]
    exact isOpen_biInter_of_isPSpace hP (countable_Iio_omega1 i) fun j _ ↦ ho j
  rw [eq]
  simp only [step, dite_eq_left hopen]
  exact lt_of_le_of_lt (Subgroup.normalCore_le _)
    (exists_openSubgroup_lt hP hnd _ hopen).choose_spec.2

end TopologyByExample.OpenProblems.Resolved.LindelofPGroups
