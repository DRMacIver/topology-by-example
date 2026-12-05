import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.3.21. For a k-space `X`, a map `f` from `X` to a space `Y` is continuous exactly when
its restriction to each compact subspace `Z` of `X` is continuous. -/
theorem continuous_iff_forall_compact_restrict_continuous
    {X : Type u} [TopologicalSpace X] (hX : IsKSpace X)
    {Y : Type v} [TopologicalSpace Y] (f : X → Y) :
    Continuous f ↔
      ∀ Z : Set X, IsCompactSpace ↥Z → Continuous (fun z : ↥Z => f z.1) := by
  constructor
  · intro hf Z _
    exact hf.comp continuous_subtype_val
  · intro hres
    -- Unpack the k-space structure: a locally compact `W` and a quotient map `q : W → X`.
    obtain ⟨hT2, W, _, q, hW, hq⟩ := hX
    obtain ⟨hqc, hqm⟩ := isQuotientMapping_iff.1 hq
    rw [continuous_iff_isClosed]
    intro A hA
    -- It suffices to show that the preimage of `A` in `W` is closed.
    refine hqm.isClosed_preimage.mp ?_
    rw [← closure_subset_iff_isClosed]
    intro y hy
    obtain ⟨U, ⟨hUo, hyU⟩, hUc⟩ := hW y
    have hKc : IsCompact (closure U) := isCompact_iff_compactSpace.2 hUc.2
    -- The image of a compact neighbourhood closure under `q` is a compact subspace of `X`.
    have hZc : IsCompact (q '' closure U) := hKc.image hqc
    have : T2Space X := hT2
    have hZ : IsCompactSpace ↥(q '' closure U) :=
      ⟨inferInstance, isCompact_iff_compactSpace.1 hZc⟩
    -- Hence `k ↦ f (q k)` is continuous on the compact set `closure U`.
    have hcont : Continuous (fun k : ↥(closure U) => f (q k.1)) := by
      have h1 : Continuous (fun k : ↥(closure U) =>
          (⟨q k.1, Set.mem_image_of_mem q k.2⟩ : ↥(q '' closure U))) :=
        Continuous.subtype_mk (hqc.comp continuous_subtype_val) _
      exact (hres (q '' closure U) hZ).comp h1
    -- So the trace of the preimage on `closure U` is closed there, hence closed in `W`.
    have hS : IsClosed (Subtype.val ⁻¹' (q ⁻¹' (f ⁻¹' A)) : Set ↥(closure U)) :=
      hA.preimage hcont
    have hSK : IsClosed (Subtype.val '' (Subtype.val ⁻¹' (q ⁻¹' (f ⁻¹' A)) :
        Set ↥(closure U))) :=
      (isClosed_closure.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed).1 hS
    -- `y` lies in the closure of the trace, because `U` is a neighbourhood of `y`.
    have hyK : y ∈ closure (Subtype.val '' (Subtype.val ⁻¹' (q ⁻¹' (f ⁻¹' A)) :
        Set ↥(closure U))) := by
      rw [mem_closure_iff]
      intro o ho hyo
      obtain ⟨c, hcoU, hcC⟩ := mem_closure_iff.1 hy (o ∩ U) (ho.inter hUo) ⟨hyo, hyU⟩
      exact ⟨c, hcoU.1, ⟨⟨c, subset_closure hcoU.2⟩, hcC, rfl⟩⟩
    obtain ⟨x, hxC, hxy⟩ := closure_subset_iff_isClosed.2 hSK hyK
    rw [← hxy]
    exact hxC

end Engelking
