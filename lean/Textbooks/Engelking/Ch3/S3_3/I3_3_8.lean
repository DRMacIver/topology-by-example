import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_2
open Set Topology
namespace Engelking

universe u

/-- A space that embeds into a Hausdorff subspace `K` of `X` is Hausdorff. -/
private theorem t2Space_of_isEmbedding_range_subset {X : Type u} [TopologicalSpace X]
    {Y : Type u} [TopologicalSpace Y] {K : Set X} [T2Space K] {f : Y → X}
    (hf : IsEmbedding f) (hK : Set.range f ⊆ K) : T2Space Y := by
  let g : Y → K := fun y => ⟨f y, hK ⟨y, rfl⟩⟩
  have hg : IsEmbedding g := (IsEmbedding.subtypeVal.of_comp_iff).1 hf
  exact hg.t2Space

/-- Engelking 3.3.8. A subspace of a locally compact space that can be written as the intersection
of a closed set with an open set is itself locally compact. -/
theorem isLocallyCompactSpace_subspace_of_closed_inter_open
    {X : Type u} [TopologicalSpace X] (hX : Engelking.IsLocallyCompactSpace X) :
    ∀ Z : Set X, (∃ F V : Set X, IsClosed F ∧ IsOpen V ∧ Z = F ∩ V) →
      Engelking.IsLocallyCompactSpace ↥Z := by
  rintro Z ⟨F, V, hF, hV, rfl⟩
  intro z
  obtain ⟨W, ⟨hWo, hzW⟩, hK⟩ := hX z.1
  obtain ⟨hT2, hcpt⟩ := Engelking.isCompactSpace_iff.1 hK
  have : T2Space ↥(closure W) := hT2
  have : CompactSpace ↥(closure W) := hcpt
  have hKc : IsCompact (closure W) := isCompact_iff_compactSpace.2 hcpt
  have hzK : z.1 ∈ closure W := subset_closure hzW
  -- Shrink to a closed neighbourhood of `z` inside `V`, using regularity of the compact
  -- Hausdorff space `closure W`.
  have hVK : (Subtype.val ⁻¹' V : Set ↥(closure W)) ∈ nhds (⟨z.1, hzK⟩ : ↥(closure W)) :=
    (hV.preimage continuous_subtype_val).mem_nhds z.2.2
  obtain ⟨t, htn, htc, hts⟩ := exists_mem_nhds_isClosed_subset hVK
  obtain ⟨u, hu, hut⟩ := (mem_nhds_subtype _ _ _).1 htn
  obtain ⟨O0, hO0u, hO0o, hzO0⟩ := mem_nhds_iff.1 hu
  -- The closed set `C ⊆ V` in `X`, compact, contains a neighbourhood of `z`.
  have hCcl : IsClosed (Subtype.val '' t) :=
    (IsClosed.isClosedEmbedding_subtypeVal isClosed_closure).isClosedMap t htc
  have hCK : Subtype.val '' t ⊆ closure W := Subtype.coe_image_subset _ _
  have hCV : Subtype.val '' t ⊆ V := by
    rintro _ ⟨c, hc, rfl⟩
    exact hts hc
  have hCc : IsCompact (Subtype.val '' t) :=
    IsCompact.of_isClosed_subset hKc hCcl hCK
  set O : Set X := O0 ∩ W with hOdef
  have hOC : O ⊆ Subtype.val '' t := by
    rintro y ⟨hyO0, hyW⟩
    exact ⟨⟨y, subset_closure hyW⟩, hut (hO0u hyO0), rfl⟩
  have hOo : IsOpen O := hO0o.inter hWo
  have hzO : z.1 ∈ O := ⟨hzO0, hzW⟩
  have hclO : closure O ⊆ Subtype.val '' t := closure_minimal hOC hCcl
  -- The neighbourhood of `z` in the subspace `F ∩ V`.
  set N : Set ↥(F ∩ V) := Subtype.val ⁻¹' O with hNdef
  have hNo : IsOpen N := hOo.preimage continuous_subtype_val
  have hzN : z ∈ N := hzO
  have hImg : Subtype.val '' N ⊆ O := by
    rintro _ ⟨c, hc, rfl⟩
    exact hc
  have hGC : closure (Subtype.val '' N) ⊆ Subtype.val '' t := (closure_mono hImg).trans hclO
  have hGV : closure (Subtype.val '' N) ⊆ V := hGC.trans hCV
  have hcl : ∀ c : ↥(F ∩ V), c ∈ closure N ↔ c.1 ∈ closure (Subtype.val '' N) := fun c => by
    rw [Topology.IsEmbedding.subtypeVal.isInducing.closure_eq_preimage_closure_image]
    rfl
  have hEq : Subtype.val '' closure N = F ∩ closure (Subtype.val '' N) := by
    ext y
    constructor
    · rintro ⟨c, hc, rfl⟩
      exact ⟨c.2.1, (hcl c).1 hc⟩
    · rintro ⟨hyF, hyG⟩
      have hyV : y ∈ V := hGV hyG
      exact ⟨⟨y, ⟨hyF, hyV⟩⟩, (hcl _).2 hyG, rfl⟩
  have hFG : F ∩ closure (Subtype.val '' N) ⊆ Subtype.val '' t := fun y hy => hGC hy.2
  have hFGc : IsCompact (F ∩ closure (Subtype.val '' N)) :=
    IsCompact.of_isClosed_subset hCc (hF.inter isClosed_closure) hFG
  have hcptN : IsCompact (closure N) := by
    rw [Topology.IsInducing.isCompact_iff Topology.IsEmbedding.subtypeVal.isInducing, hEq]
    exact hFGc
  have hcptNs : CompactSpace ↥(closure N) := isCompact_iff_compactSpace.1 hcptN
  have hemb : IsEmbedding (fun c : ↥(closure N) => (c.1.1 : X)) :=
    IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hrange : Set.range (fun c : ↥(closure N) => (c.1.1 : X)) ⊆ closure W := by
    rintro _ ⟨c, rfl⟩
    have hmem : c.1.1 ∈ Subtype.val '' closure N := ⟨c.1, c.2, rfl⟩
    rw [hEq] at hmem
    exact hCK (hFG hmem)
  refine ⟨N, ⟨hNo, hzN⟩, ?_⟩
  exact Engelking.isCompactSpace_iff.2
    ⟨t2Space_of_isEmbedding_range_subset hemb hrange, hcptNs⟩

end Engelking
