/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import Mathlib.Topology.Algebra.Group.Subgroup
import TopologyByExample.Theorems.GroupCellularity
import all TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions

/-!
# Countable coordinate tests for clopens

In a compact group embedded in a product, the closure of any open set
is determined by countably many coordinates. A countable union of
cylinders is dense in that open set, and its closure inherits invariance
under translations by the kernel of the corresponding projection.

Consequently, a connected subset seen in every countable projection
of a dense subgroup cannot cross a clopen partition of the subgroup.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Solenoid

variable {I E : Type} [Group E] [TopologicalSpace E] [IsTopologicalGroup E]
  {L : Subgroup (I → E)} [CompactSpace L]

/-- The closure of an open set is saturated on the fibres of a
projection onto countably many coordinates. -/
theorem closure_tests {O : Set L} (ho : IsOpen O) :
    ∃ B : Set I, B.Countable ∧
      ∀ x y : L, EqOn x.val y.val B → x ∈ closure O → y ∈ closure O := by
  classical
  let A := {U : Set L | IsOpen U ∧ U ⊆ O ∧ ∃ F : Finset I,
    ∀ x y : L, EqOn x.val y.val F → x ∈ U → y ∈ U}
  have ha : O ⊆ ⋃₀ A := by
    intro x hx
    obtain ⟨V, hv, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp ho
    obtain ⟨F, u, hu, hs⟩ := isOpen_pi_iff.mp hv x.val (show x.val ∈ V by
      exact (Set.ext_iff.mp he x).mpr hx)
    let U := (F : Set I).pi u
    refine mem_sUnion.mpr ⟨Subtype.val ⁻¹' U,
      ⟨(isOpen_set_pi F.finite_toSet fun i hi ↦ (hu i hi).1).preimage continuous_subtypeVal,
        ?_, F, ?_⟩, fun i hi ↦ (hu i hi).2⟩
    · rw [← he]
      exact preimage_mono hs
    · exact fun x y e h i hi ↦ e hi ▸ h i hi
  obtain ⟨C, hca, hc, hd⟩ := CompactHausdorff.ccc_exists_countable_dense_subfamily_b9
    GroupCellularity.sigmaCCC (show ∀ U ∈ A, IsOpen U from fun _ hu ↦ hu.1)
  choose F hF using fun U : C ↦ (hca U.property).2.2
  let : Countable C := hc.to_subtype
  let B := ⋃ U : C, (F U : Set I)
  refine ⟨B, countable_iUnion fun U ↦ (F U).countable_toSet, fun x y he hx ↦ ?_⟩
  have hm : x ∈ closure (⋃₀ C) :=
    closure_minimal (ha.trans hd) isClosed_closure hx
  let f : L → L := fun z ↦ y * x⁻¹ * z
  have hf : Continuous f := continuous_const.mul continuous_id
  have hs : MapsTo f (⋃₀ C) O := by
    intro z hz
    obtain ⟨U, hu, hz⟩ := mem_sUnion.mp hz
    apply (hca hu).2.1
    refine hF ⟨U, hu⟩ z _ ?_ hz
    intro i hi
    have e := he (mem_iUnion.mpr ⟨⟨U, hu⟩, hi⟩)
    change z.val i = y.val i * (x.val i)⁻¹ * z.val i
    rw [e, mul_inv_cancel, one_mul]
  have hy := hs.closure hf hm
  simpa [f] using hy

omit [IsTopologicalGroup E] [CompactSpace L] in
private theorem trace_closure {G : Subgroup L} (hd : Dense (G : Set L)) {O : Set L}
    (ho : IsOpen O) {U : Set G} (hu : IsClosed U) (he : Subtype.val ⁻¹' O = U)
    {x : G} (hx : x.val ∈ closure O) : x ∈ U := by
  rw [← hu.closure_eq, IsInducing.subtypeVal.closure_eq_preimage_closure_image, mem_preimage]
  refine closure_minimal ?_ isClosed_closure hx
  intro y hy
  refine mem_closure_iff.mpr fun V hv hyv ↦ ?_
  obtain ⟨z, ⟨hz, hzo⟩, hzg⟩ := hd.inter_open_nonempty (V ∩ O)
    (hv.inter ho) ⟨y, hyv, hy⟩
  refine ⟨z, hz, ⟨z, hzg⟩, ?_, rfl⟩
  rw [← he]
  exact hzo

/-- If every countable projection of a dense subgroup contains the
corresponding projection of a connected set, the subgroup's points
on that set cannot be separated by a clopen. -/
theorem clopen_projection {G : Subgroup L} (hd : Dense (G : Set L)) {S : Set L}
    (hs : IsPreconnected S)
    (hp : ∀ B : Set I, B.Countable → ∀ x ∈ S, ∃ y : G, EqOn x.val y.val.val B)
    {x y : G} (hx : x.val ∈ S) (hy : y.val ∈ S)
    {U : Set G} (hu : IsClopen U) (hxu : x ∈ U) : y ∈ U := by
  obtain ⟨O, ho, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp hu.isOpen
  obtain ⟨V, hv, hf⟩ := IsInducing.subtypeVal.isOpen_iff.mp hu.compl.isOpen
  obtain ⟨B, hb, hB⟩ := closure_tests ho
  obtain ⟨D, hd', hD⟩ := closure_tests hv
  have hc : S ⊆ (closure V)ᶜ ∪ (closure O)ᶜ := by
    intro z hz
    obtain ⟨w, hw⟩ := hp (B ∪ D) (hb.union hd') z hz
    by_cases h : w ∈ U
    · exact Or.inl fun e ↦ trace_closure hd hv hu.compl.isClosed hf
        (hD z w.val (hw.mono subset_union_right) e) h
    · exact Or.inr fun e ↦ h (trace_closure hd ho hu.isClosed he
        (hB z w.val (hw.mono subset_union_left) e))
  have hdis : Disjoint (closure V)ᶜ (closure O)ᶜ := by
    refine disjoint_left.mpr fun z hz hzo ↦ ?_
    have h : (G : Set L) ⊆ V ∪ O := by
      intro t ht
      by_cases ht' : (⟨t, ht⟩ : G) ∈ U
      · exact Or.inr ((Set.ext_iff.mp he ⟨t, ht⟩).mpr ht')
      · exact Or.inl ((Set.ext_iff.mp hf ⟨t, ht⟩).mpr ht')
    have hm := closure_mono h (hd z)
    rw [closure_union] at hm
    exact hm.elim hz hzo
  have hstart : x.val ∉ closure V :=
    fun e ↦ trace_closure hd hv hu.compl.isClosed hf e hxu
  have hfinish := hs.subset_left_of_subset_union isClosed_closure.isOpen_compl
    isClosed_closure.isOpen_compl hdis hc ⟨_, hx, hstart⟩ hy
  by_contra hn
  exact hfinish (subset_closure ((Set.ext_iff.mp hf y).mpr hn))

end TopologyByExample.OpenProblems.Resolved.Solenoid
