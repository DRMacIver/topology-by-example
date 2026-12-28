/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Pieces

/-!
# Assembling clopen partitions

Intersect the pieces of each enlargement with the part to which they apply,
then take the dependent sum of the resulting partitions.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

variable {X I : Type} [TopologicalSpace X] {Y Z V : Set X} {κ μ : Cardinal.{0}}

/-- Cut a partition down to a relatively clopen subset. -/
theorem Divided.restrict (h : Divided Y κ Z) (hv : Patch Y V) (hs : V ⊆ Z) :
    Divided Y κ V := by
  obtain ⟨-, I, hi, Q, hq, hσ, hd, he⟩ := h
  refine ⟨hv, I, hi, fun i ↦ V ∩ Q i, fun i ↦ hv.inter (hq i),
    fun i ↦ (hv.inter (hq i)).sigma (hσ i) (hq i).sub inter_subset_right,
    fun _ _ h ↦ (hd h).mono inter_subset_right inter_subset_right, ?_⟩
  rw [← inter_iUnion, he, inter_eq_left.mpr hs]

/-- Increase a bound on the number of pieces. -/
theorem Divided.raise (h : Divided Y κ Z) (hm : κ ≤ μ) : Divided Y μ Z := by
  obtain ⟨hz, I, hi, Q, hq⟩ := h
  exact ⟨hz, I, hi.trans hm, Q, hq⟩

/-- A disjoint union of partitioned patches is partitioned if the union itself
is relatively clopen. -/
theorem combine (hκ : ℵ₀ ≤ κ) (hi : #I ≤ κ) {D : I → Set X}
    (hd : ∀ i, Divided Y κ (D i)) (hdis : Pairwise (Disjoint on D))
    (hp : Patch Y Z) (he : ⋃ i, D i = Z) : Divided Y κ Z := by
  choose J hj Q hq hs hpair hcov using fun i ↦ (hd i).2
  have h : #(Σ i, J i) ≤ κ := by
    rw [mk_sigma]
    refine (sum_le_sum _ (fun _ ↦ κ) hj).trans ?_
    rw [sum_const']
    exact (mul_le_mul' hi le_rfl).trans_eq (mul_eq_self hκ)
  have hsub (i) (j) : Q i j ⊆ D i := (subset_iUnion _ j).trans (hcov i).subset
  refine ⟨hp, _, h, fun p ↦ Q p.1 p.2, fun p ↦ hq _ _, fun p ↦ hs _ _, ?_, ?_⟩
  · rintro ⟨i, j⟩ ⟨a, b⟩ hne
    by_cases hia : i = a
    · subst a
      exact hpair i (show j ≠ b from fun h ↦ hne (by rw [h]))
    exact (hdis hia).mono (hsub i j) (hsub a b)
  · rw [iUnion_sigma]
    exact (iUnion_congr hcov).trans he

/-- Paracompactness at the end of the induction. -/
theorem Divided.paracompact [RegularSpace X] (h : Divided Y κ Y) : ParacompactSpace Y := by
  obtain ⟨-, I, -, Q, hq, hs, hd, he⟩ := h
  let P (i) := (Subtype.val : Y → X) ⁻¹' Q i
  refine paracompactSpace_of_clopen_lindelof_partition (P := P) ?_
    (fun _ _ h ↦ (hd h).preimage _) ?_ ?_
  · intro i
    refine ⟨IsInducing.subtypeVal.isClosed_iff.mpr
      ⟨closure (Q i), isClosed_closure, ?_⟩, (hq i).isOpen.preimage continuous_subtypeVal⟩
    exact le_antisymm (fun x h ↦ (hq i).closed ⟨x.property, h⟩) (preimage_mono subset_closure)
  · unfold P
    rw [← preimage_iUnion, he, Subtype.coe_preimage_self]
  · intro i
    apply IsInducing.subtypeVal.isLindelof_iff.mpr
    unfold P
    rw [Subtype.image_preimage_val, inter_eq_right.mpr (hq i).sub]
    exact (hs i).isLindelof

/-- A disjoint open cover of a patch can be used to count the pieces that meet
a Lindelöf subset of the ambient open subspace. -/
theorem count_hits {Q : I → Set X} (hp : Patch Y Z) (ho : ∀ i, IsOpen (Q i))
    (hd : Pairwise (Disjoint on Q)) (he : ⋃ i, Q i = Z)
    (hl : IsLindelof V) (hv : V ⊆ Y) :
    {i | (V ∩ Q i).Nonempty}.Countable := by
  obtain ⟨A, ha, hc⟩ := (hl.inter_right isClosed_closure).elim_countable_subcover Q ho
    (show V ∩ closure Z ⊆ ⋃ i, Q i by
      rw [he]
      exact fun _ h ↦ hp.closed ⟨hv h.1, h.2⟩)
  refine ha.mono ?_
  rintro i ⟨x, hx, hi⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp
    (hc ⟨hx, subset_closure (he ▸ mem_iUnion.mpr ⟨i, hi⟩)⟩)
  have hij : i = j := Classical.byContradiction fun hn ↦ disjoint_left.mp (hd hn) hi hj'
  exact hij.symm ▸ hj

end TopologyByExample.TightReflection
