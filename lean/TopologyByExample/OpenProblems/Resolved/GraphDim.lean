/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic

/-!
# The relative dimension of a product with the line

Let `Q` be a subset of a metrizable space `X`. If the relative dimension `dim*` of `Q × ℝ` in
`X × ℝ` is at most `n`, then the covering dimension of `Q` is at most `n`. Indeed, an open subset
`G ⊇ Q` of `X` is homeomorphic to a closed subset of `X × ℝ`, the graph of the inverse of the
distance to the complement of `G`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.StarProduct

open QagtPartQ1

/-- An open subset of a metrizable space is the set where a continuous function is not zero. -/
theorem exists_continuous_ne_zero {X : Type*} [TopologicalSpace X] [MetrizableSpace X] {G : Set X}
    (hG : IsOpen G) : ∃ g : X → ℝ, Continuous g ∧ ∀ x, g x ≠ 0 ↔ x ∈ G := by
  let _ := metrizableSpaceMetric X
  rcases (Gᶜ).eq_empty_or_nonempty with h | h
  · refine ⟨fun _ ↦ 1, continuous_const, fun x ↦ ?_⟩
    simp [compl_empty_iff.1 h]
  · refine ⟨fun x ↦ Metric.infDist x Gᶜ, Metric.continuous_infDist_pt _, fun x ↦ ?_⟩
    rw [ne_eq, ← hG.isClosed_compl.mem_iff_infDist_zero h, notMem_compl_iff]

/-- The covering dimension of `Q` is at most the relative dimension of `Q × ℝ` in `X × ℝ`. -/
theorem coveringDimLe_of_prod_real {X : Type} [TopologicalSpace X] [MetrizableSpace X] {Q : Set X}
    {n : ℕ} (h : RelDimStarLe n (Q ×ˢ (univ : Set ℝ))) : CoveringDimLe n Q := by
  intro k U hU hc
  choose O hO hOU using fun i ↦ isOpen_induced_iff.1 (hU i)
  obtain ⟨g, hg, hgG⟩ := exists_continuous_ne_zero (isOpen_iUnion hO)
  have hQ : ∀ q : Q, g q ≠ 0 := fun q ↦ (hgG q).2 <| by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hc ▸ mem_univ q)
    exact mem_iUnion.2 ⟨i, by rw [← hOU] at hi; exact hi⟩
  let W : Fin (k + 1) → Set (X × ℝ) :=
    Fin.cons {p : X × ℝ | g p.1 * p.2 ≠ 1} fun i ↦ Prod.fst ⁻¹' O i
  have hW0 : W 0 = {p : X × ℝ | g p.1 * p.2 ≠ 1} := rfl
  have hWs : ∀ i : Fin k, W i.succ = Prod.fst ⁻¹' O i := fun _ ↦ rfl
  obtain ⟨m, V, hV, hVc, ho⟩ := h (k + 1) W
    (Fin.cases (isOpen_ne_fun ((hg.comp continuous_fst).mul continuous_snd) continuous_const)
      fun i ↦ (hO i).preimage continuous_fst) (eq_univ_of_forall fun p ↦ by
        by_cases hp : g p.1 * p.2 = 1
        · obtain ⟨i, hi⟩ := mem_iUnion.1 ((hgG p.1).1 fun h0 ↦ by simp [h0] at hp)
          exact mem_iUnion.2 ⟨i.succ, hi⟩
        · exact mem_iUnion.2 ⟨0, hp⟩)
  let e : Q → X × ℝ := fun q ↦ (q, (g q)⁻¹)
  have he : Continuous e :=
    continuous_subtypeVal.prodMk ((hg.comp continuous_subtypeVal).inv₀ hQ)
  let J : Set (Fin m) := {j | (e ⁻¹' V j).Nonempty}
  have : Fintype J := Fintype.ofFinite J
  let c : J ≃ Fin (Fintype.card J) := Fintype.equivFin J
  refine ⟨Fintype.card J, fun j ↦ e ⁻¹' V (c.symm j).val,
    fun j ↦ ⟨(hV _).1.preimage he, ?_⟩, eq_univ_of_forall fun q ↦ ?_, fun q ↦ ?_⟩
  · obtain ⟨q, hq⟩ := (c.symm j).property
    obtain ⟨i, hi⟩ := (hV (c.symm j).val).2
    induction i using Fin.cases with
    | zero => exact absurd (mul_inv_cancel₀ (hQ q)) (hi hq)
    | succ i =>
      refine ⟨i, fun p hp ↦ ?_⟩
      rw [← hOU]
      exact hi hp
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (hVc (show e q ∈ Q ×ˢ univ from ⟨q.property, mem_univ _⟩))
    refine mem_iUnion.2 ⟨c ⟨j, q, hj⟩, ?_⟩
    change e q ∈ V (c.symm (c ⟨j, q, hj⟩)).val
    rwa [c.symm_apply_apply]
  · refine le_trans (ncard_le_ncard_of_injOn (fun j ↦ (c.symm j).val) (fun j hj ↦ hj)
      (fun i _ j _ hij ↦ c.symm.injective (Subtype.ext hij)) (toFinite _)) (ho (e q))

end TopologyByExample.OpenProblems.Resolved.StarProduct
