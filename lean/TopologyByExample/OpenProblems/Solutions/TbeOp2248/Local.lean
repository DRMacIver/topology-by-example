/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2248.LocalComplete
public import TopologyByExample.OpenProblems.Solutions.TbeOp2248.LocalSize

/-!
# Disjoint closed target and probes in an incompletely metrizable space

On the nowhere completely metrizable part, choose a smallest somewhere dense set.
One closed region retains a dense subset of at most this size. A disjoint region
contains a closed discrete set of at least this size.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Function Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

private theorem bad_superset {B : Type} [MetricSpace B] {U T : Set B}
    (hn : ¬ IsCompletelyMetrizableSpace U) (hU : IsOpen U) (hUT : U ⊆ T) :
    ¬ IsCompletelyMetrizableSpace T := by
  intro hc
  have he : IsOpenEmbedding (inclusion hUT) :=
    .inclusion _ (hU.preimage continuous_subtypeVal)
  have := he.isOpen_range.isCompletelyMetrizableSpace
  exact hn ((Homeomorph.isCompletelyMetrizableSpace_iff he.isEmbedding.toHomeomorph).2 this)

private theorem on_core {B : Type} [MetricSpace B] [Nonempty B]
    (hbad : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ IsCompletelyMetrizableSpace U) :
    ∃ P Y : Set B, IsClosed P ∧ IsClosed Y ∧ Disjoint Y P ∧ IsDiscrete P ∧
      ¬ IsCompletelyMetrizableSpace Y ∧ ∃ c : P → Y, DenseRange c := by
  classical
  let K := {κ : Cardinal | ∃ D : Set B, (interior (closure D)).Nonempty ∧ #D = κ}
  have hK : K.Nonempty := ⟨_, univ, by simp, rfl⟩
  obtain ⟨D, hD, heq⟩ := csInf_mem hK
  let A := interior (closure D)
  obtain ⟨x, hx⟩ := hD
  have hntriv : ∃ y : B, y ≠ x := by
    by_contra! h
    have : Subsingleton B := ⟨fun a b => (h a).trans (h b).symm⟩
    exact hbad univ isOpen_univ univ_nonempty inferInstance
  obtain ⟨y, hy⟩ := hntriv
  obtain ⟨U, hxU, hU, V, hyV, hV, huv⟩ := exists_open_nhds_disjoint_closure hy.symm
  let O := U ∩ A
  have hO : IsOpen O := hU.inter isOpen_interior
  have hOne : O.Nonempty := ⟨x, hxU, hx⟩
  let S := O ∩ D
  have hOS : O ⊆ closure S := fun z hz => hO.inter_closure ⟨hz, interior_subset hz.2⟩
  let Y := closure S
  have hY : ¬ IsCompletelyMetrizableSpace Y := bad_superset (hbad O hO hOne) hO hOS
  let W := (closure U)ᶜ
  have hVW : closure V ⊆ W := huv.subset_compl_left
  have hnc : ¬ IsCompact (closure V) := by
    intro hc
    have := isCompact_iff_compactSpace.1 hc
    exact bad_superset (hbad V hV ⟨y, hyV⟩) hV subset_closure inferInstance
  obtain ⟨R, hlf, hR⟩ := exists_probe_regions isClosed_closure hnc
    isClosed_closure.isOpen_compl hVW
  obtain ⟨P, hPW, hPc, hPd, hPk⟩ := exists_large_probe (sInf K)
    (fun E hE => csInf_le' (show #E ∈ K from ⟨E, hE, rfl⟩)) W R hlf hR
  have hSY : Y ⊆ closure U := closure_mono (inter_subset_left.trans inter_subset_left)
  refine ⟨P, Y, hPc, isClosed_closure, disjoint_compl_right.mono hSY hPW, hPd, hY, ?_⟩
  have hSn : S.Nonempty := by
    by_contra! hs
    exact hOne.ne_empty (eq_empty_of_subset_empty (by simpa [hs] using hOS))
  obtain ⟨f, hf⟩ : ∃ f : P → S, Surjective f := exists_surjective_iff.2
    ⟨⟨fun _ => ⟨hSn.choose, hSn.choose_spec⟩⟩,
      (mk_le_mk_of_subset (show S ⊆ D from inter_subset_right)).trans (heq ▸ hPk)⟩
  exact ⟨inclusion subset_closure ∘ f,
    ((denseRange_inclusion_iff subset_closure).2 Subset.rfl).comp hf.denseRange
      (continuous_inclusion _)⟩

/-- Every incompletely metrizable space contains disjoint closed subsets, one still
incompletely metrizable and the other discrete with a map of dense range into the first. -/
theorem exists_probe_target {X : Type} [MetricSpace X] (h : ¬ IsCompletelyMetrizableSpace X) :
    ∃ P Y : Set X, IsClosed P ∧ IsClosed Y ∧ Disjoint Y P ∧ DiscreteTopology P ∧
      ¬ IsCompletelyMetrizableSpace Y ∧ ∃ c : P → Y, DenseRange c := by
  obtain ⟨B, hB, hBn, hb⟩ := exists_bad_core h
  have := hBn.to_subtype
  obtain ⟨P, Y, hP, hY, hd, hdisc, hn, c, hc⟩ := on_core hb
  let eP := IsEmbedding.subtypeVal.homeomorphImage P
  let eY := IsEmbedding.subtypeVal.homeomorphImage Y
  refine ⟨Subtype.val '' P, Subtype.val '' Y, hB.isClosedMap_subtypeVal _ hP,
    hB.isClosedMap_subtypeVal _ hY, disjoint_image_of_injective Subtype.val_injective hd,
    isDiscrete_iff_discreteTopology.1 (hdisc.image IsInducing.subtypeVal), ?_, eY ∘ c ∘ eP.symm, ?_⟩
  · exact fun h => hn ((Homeomorph.isCompletelyMetrizableSpace_iff eY).2 h)
  · exact eY.surjective.denseRange.comp (hc.mono (by rw [range_comp, eP.symm.surjective.range_eq,
      image_univ])) eY.continuous

end TopologyByExample.OpenProblems.Solutions.TbeOp2248
