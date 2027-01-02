/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CondensedTopology.Cardinals
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.EfimovModel
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.EfimovMeasure
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.EfimovTranslate
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.BanachCK.ConvergentCopy
import TopologyByExample.Theorems.ScatteredDyadic

/-!
# TBE-OP-11793. Null uniformity and the convergence number

We prove that the minimum of the bounding number and the covering number
of the null ideal is a lower bound on the weight of any infinite compact
Hausdorff space without a nontrivial convergent sequence.

A nonscattered compactum maps onto the unit interval. Measurable tests
for basic open sets lift finite patterns of decisions to the fibres of
this map. Compactness makes the decisions simultaneous, and stability of
the tests along small translations gives an injective convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Function Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CTEfimov

open CardinalCharacteristics CompactaAndHomogeneity

variable {K ι : Type} [TopologicalSpace K] [CompactSpace K]

private theorem lift_decisions (f : K → ℝ) (hf : Continuous f)
    (U : ι → Set K) (hu : ∀ i, IsOpen (U i)) (E : ι → Set ℝ) (x : ℝ)
    (h : ∀ s t : Finset ι, (∀ i ∈ s, x ∈ E i) → (∀ i ∈ t, x ∉ E i) →
      x ∈ f '' closure ((⋂ i ∈ s, U i) ∩ (⋂ i ∈ t, (U i)ᶜ))) :
    ∃ p : K, f p = x ∧ ∀ i, (p ∈ U i → x ∈ E i) ∧ (x ∈ E i → p ∈ closure (U i)) := by
  classical
  let V (i : ι) := if x ∈ E i then closure (U i) else (U i)ᶜ
  have hv (i : ι) : IsClosed (V i) := by
    unfold V
    split
    · exact isClosed_closure
    · exact (hu i).isClosed_compl
  have hc : IsCompact {p | f p = x} := (isClosed_eq hf continuous_const).isCompact
  have hfin (a : Finset ι) : ({p | f p = x} ∩ ⋂ i ∈ a, V i).Nonempty := by
    let s := a.filter fun i ↦ x ∈ E i
    let t := a.filter fun i ↦ x ∉ E i
    obtain ⟨p, hp, he⟩ := h s t (fun _ hi ↦ (Finset.mem_filter.mp hi).2)
      (fun _ hi ↦ (Finset.mem_filter.mp hi).2)
    refine ⟨p, he, mem_iInter₂.mpr fun i hi ↦ ?_⟩
    apply closure_minimal _ (hv i) hp
    intro q hq
    unfold V
    split
    · rename_i hx
      exact subset_closure (mem_iInter₂.mp hq.1 i (Finset.mem_filter.mpr ⟨hi, hx⟩))
    · rename_i hx
      exact mem_iInter₂.mp hq.2 i (Finset.mem_filter.mpr ⟨hi, hx⟩)
  obtain ⟨p, hp, hV⟩ := hc.inter_iInter_nonempty V hv hfin
  refine ⟨p, hp, fun i ↦ ?_⟩
  have hpi := mem_iInter.mp hV i
  by_cases hx : x ∈ E i
  · exact ⟨fun _ ↦ hx, fun _ ↦ by simpa [V, hx] using hpi⟩
  · have h' : p ∉ U i := by simpa [V, hx] using hpi
    exact ⟨fun h ↦ (h' h).elim, fun h ↦ (hx h).elim⟩

variable [T2Space K] [Infinite K]

private theorem sequence_of_quotient (f : K → ℝ) (hf : Continuous f)
    (hs : Icc 0 1 ⊆ range f) {B : Set (Set K)} (hB : IsTopologicalBasis B)
    (hb : #B < CardinalCharacteristics.boundingNumber) (hc : #B < nullCoveringNumber) :
    HasNontrivialConvergentSequence K := by
  have hi : Injective (fun x : K ↦ {b : B | x ∈ b.val}) :=
    fun _ _ e ↦ (hB.inseparable_iff.mpr fun U hu ↦ Set.ext_iff.mp e ⟨U, hu⟩).eq
  have : Infinite B := by
    by_contra! h
    exact not_finite_iff_infinite.mpr ‹Infinite K› (Finite.of_injective _ hi)
  let U : B → Set K := Subtype.val
  obtain ⟨E, he, h⟩ := exists_decisions f hf hs U
  let J := Finset B × Finset B
  let P (j : J) (x : ℝ) := (∀ i ∈ j.1, x ∈ E i) → (∀ i ∈ j.2, x ∉ E i) →
    x ∈ f '' closure ((⋂ i ∈ j.1, U i) ∩ (⋂ i ∈ j.2, (U i)ᶜ))
  have hj : #(B × J) < nullCoveringNumber := by
    unfold J
    simpa only [mk_prod, lift_id, mk_finset_of_infinite, mul_eq_self (aleph0_le_mk B)] using hc
  obtain ⟨x, y, hy, hx, hy', hlim⟩ :=
    exists_stable_sequence hb hj E he P fun j ↦ h j.1 j.2
  have hopen (i : B) : IsOpen (U i) := hB.isOpen i.property
  obtain ⟨p, -, hp⟩ := lift_decisions f hf U hopen E x fun s t ↦ hx (s, t)
  choose z hz hz' using fun n ↦
    lift_decisions f hf U hopen E (y n) fun s t ↦ hy' n (s, t)
  refine ⟨z, p, fun a b hab ↦ hy ((hz a).symm.trans ((congrArg f hab).trans (hz b))), ?_⟩
  refine tendsto_def.mpr fun W hw ↦ ?_
  obtain ⟨F, hF, hclosed, hsub⟩ := exists_mem_nhds_isClosed_subset hw
  obtain ⟨O, ho, hpo, hof⟩ := hB.mem_nhds_iff.mp hF
  let i : B := ⟨O, ho⟩
  filter_upwards [hlim i ((hp i).1 hpo)] with n hn
  exact hsub (closure_minimal hof hclosed ((hz' n i).2 hn))

/-- Every infinite compact Hausdorff space of weight below both the bounding
number and the null covering number contains an injective convergent sequence. -/
theorem has_sequence (hb : topWeight K < CardinalCharacteristics.boundingNumber)
    (hc : topWeight K < nullCoveringNumber) : HasNontrivialConvergentSequence K := by
  by_cases h : ScatteredSpace K
  · exact CompactHausdorff.hasNontrivialConvergentSequence_of_infinite_scattered
  obtain ⟨q, hq, hs⟩ := exists_surjective_unitInterval_of_not_scattered h
  have hn : {κ : Cardinal | ∃ B : Set (Set K), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hB, he⟩ := csInf_mem hn
  change #B = topWeight K at he
  refine sequence_of_quotient (fun p ↦ (q p : ℝ)) (continuous_subtypeVal.comp hq) ?_ hB
    (he.trans_lt hb) (he.trans_lt hc)
  intro x hx
  obtain ⟨p, hp⟩ := hs ⟨x, hx⟩
  exact ⟨p, congrArg Subtype.val hp⟩

/-- The ZFC lower bound on the convergence number. -/
theorem min_le_minNoConvSeqWeight :
    min CardinalCharacteristics.boundingNumber nullCoveringNumber ≤ minNoConvSeqWeight := by
  open MeasureAlgebraStoneSpace in
    refine le_csInf ⟨_, Space, _, compactSpace, t2Space, infinite,
      not_hasNontrivialConvergentSequence, rfl⟩ ?_
  rintro κ ⟨X, _, _, _, _, hx, rfl⟩
  exact not_lt.mp fun h ↦ hx (has_sequence (lt_min_iff.mp h).1 (lt_min_iff.mp h).2)

/-- Brian and Dow's Question 6.4 in the model certified by `consistent`. -/
theorem nullUniformityLtMinNoConvSeqWeight
    (h : nullUniformityNumber = ℵ₁ ∧ nullCoveringNumber = 𝔠 ∧
      CardinalCharacteristics.boundingNumber ≠ ℵ₁) :
    CondensedTopology.NullUniformityLtMinNoConvSeqWeight := by
  have hb := aleph_one_le_boundingNumber.lt_of_ne (Ne.symm h.2.2)
  apply lt_of_lt_of_le _ min_le_minNoConvSeqWeight
  rw [h.1, h.2.1, min_eq_left boundingNumber_le_continuum]
  exact hb

assert_standard_axioms min_le_minNoConvSeqWeight
assert_standard_axioms nullUniformityLtMinNoConvSeqWeight
assert_standard_axioms consistent

end TopologyByExample.OpenProblems.Resolved.CTEfimov
