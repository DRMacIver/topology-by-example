/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Tactic

/-!
# Closed patches for a finite family

Suppose that a finite set of choices is available and each is allowed
only at prescribed points of a regular second-countable space. Local
closed covers respecting these restrictions can be joined, including
at boundary points where every choice is allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CsLift

variable {K I : Type} [TopologicalSpace K] (A : I → Set K)

/-- Patches subordinate to the allowed sets, covering some neighbourhood. -/
def Good (C : Set I) (x : K) : Prop :=
  ∃ T : I → Set K, (∀ i, IsClosed (T i) ∧ T i ⊆ A i) ∧
    ∀ᶠ y in 𝓝 x, ∃ i ∈ C, y ∈ T i

private theorem open_good (C : Set I) : IsOpen {x | Good A C x} := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨T, ht, hc⟩ := hx
  exact (eventually_eventually_nhds.mpr hc).mono fun _ h ↦ ⟨T, ht, h⟩

variable [RegularSpace K] [SecondCountableTopology K]

/-- Join local assignments using a locally finite refinement. -/
private theorem glue {x : K} {C : Set I} (hc : C.Nonempty)
    (h : ∀ᶠ y in 𝓝 x, ¬ Good A C y → ∀ i ∈ C, y ∈ A i) : Good A C x := by
  classical
  let : PseudoMetricSpace K := pseudoMetrizableSpacePseudoMetric K
  let G := {x | Good A C x}
  have hg : IsOpen G := open_good A C
  choose T ht hcov using fun z : G ↦ show Good A C z.val from z.prop
  let O (z : G) := interior {y : K | ∃ i ∈ C, y ∈ T z i}
  have ho (z : G) : z.val ∈ O z := mem_interior_iff_mem_nhds.mpr (hcov z)
  obtain ⟨V, _, hvu, hlf, hsub⟩ := precise_refinement
    (fun z : G ↦ Subtype.val ⁻¹' O z)
    (fun _ ↦ isOpen_interior.preimage continuous_subtypeVal)
    (iUnion_eq_univ_iff.mpr fun z ↦ ⟨z, ho z⟩)
  let D (i : I) : Set G := ⋃ z : G, closure (V z) ∩ (Subtype.val ⁻¹' T z i)
  have hcl (i : I) : IsClosed (D i) := by
    have hl : LocallyFinite fun z ↦ closure (V z) ∩ (Subtype.val ⁻¹' T z i) :=
      hlf.closure.subset (fun _ ↦ inter_subset_left)
    exact hl.isClosed_iUnion fun z ↦
      isClosed_closure.inter ((ht z i).1.preimage continuous_subtypeVal)
  have hd (i : I) (z : G) (hz : z ∈ D i) : z.val ∈ A i := by
    obtain ⟨w, _, hw⟩ := mem_iUnion.mp hz
    exact (ht w i).2 hw
  choose R hr hr' using fun i ↦ isClosed_induced_iff.mp (hcl i)
  obtain ⟨N, hn, hnc, hN⟩ := exists_mem_nhds_isClosed_subset
    (show {y | ¬ Good A C y → ∀ i ∈ C, y ∈ A i} ∈ 𝓝 x from h)
  let S (i : I) := if i ∈ C then N ∩ (R i ∪ Gᶜ) else ∅
  refine ⟨S, ?_, ?_⟩
  · intro i
    by_cases hi : i ∈ C
    · simp only [S, ite_eq_left hi]
      refine ⟨hnc.inter ((hr i).union hg.isClosed_compl), fun y hy ↦ ?_⟩
      by_cases hy' : y ∈ G
      · apply hd i ⟨y, hy'⟩
        rw [← hr']
        exact hy.2.resolve_right fun h' ↦ h' hy'
      exact hN hy.1 hy' i hi
    · simp [S, hi]
  · filter_upwards [hn] with y hy
    by_cases hy' : y ∈ G
    · let z : G := ⟨y, hy'⟩
      obtain ⟨w, hw⟩ := iUnion_eq_univ_iff.mp hvu z
      obtain ⟨i, hi, hyi⟩ := interior_subset (hsub w hw)
      refine ⟨i, hi, ?_⟩
      simp only [S, ite_eq_left hi]
      refine ⟨hy, Or.inl ?_⟩
      change z ∈ Subtype.val ⁻¹' R i
      rw [hr']
      exact mem_iUnion.mpr ⟨w, subset_closure hw, hyi⟩
    obtain ⟨i, hi⟩ := hc
    refine ⟨i, hi, ?_⟩
    simp only [S, ite_eq_left hi]
    exact ⟨hy, Or.inr hy'⟩

/-- At each point one may narrow the set of choices to those allowed
there before proceeding to nearby, different points. -/
theorem patches (State : Set I → K → Prop)
    (step : ∀ C y, State C y →
      (∃ i ∈ C, y ∈ A i) ∧
      ∀ᶠ z in 𝓝 y, z ≠ y → State C z ∧ State {i ∈ C | y ∈ A i} z)
    {C : Set I} (hc : C.Finite) (x : K) (hx : State C x) : Good A C x := by
  classical
  induction C using (measure fun B : Set I ↦ B.ncard).wf.induction generalizing x with
  | h C ih =>
    obtain ⟨⟨i, hi, _⟩, hs⟩ := step C x hx
    apply glue A ⟨i, hi⟩
    filter_upwards [hs] with y hy hn
    have hsy : State C y := if he : y = x then he.symm ▸ hx else (hy he).1
    intro j hj
    by_contra hnj
    let D := {i ∈ C | y ∈ A i}
    have hd : D ⊂ C := ⟨fun _ h' ↦ h'.1, fun h' ↦ hnj (h' hj).2⟩
    have hyD : Good A D y := by
      obtain ⟨⟨k, hk, hky⟩, hz⟩ := step C y hsy
      apply glue A (C := D) ⟨k, hk, hky⟩
      filter_upwards [hz] with z hsz hnz
      by_cases he : z = y
      · exact fun _ h' ↦ he.symm ▸ h'.2
      exact (hnz (ih D (ncard_lt_ncard hd hc) (hc.subset hd.1) z (hsz he).2)).elim
    obtain ⟨T, ht, hT⟩ := hyD
    exact hn ⟨T, ht, hT.mono fun z h ↦ by
      obtain ⟨k, hk, hkz⟩ := h
      exact ⟨k, hk.1, hkz⟩⟩

end TopologyByExample.OpenProblems.Resolved.CsLift
