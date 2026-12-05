import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_2.I2_2_2
import Engelking.Ch3.S3_3.I3_3_8
open Set Topology
namespace Engelking

universe u

/-- If an embedding `f` maps `A` into a Hausdorff set `K`, then `A` is Hausdorff. -/
private theorem t2Space_of_image_subset {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (hf : IsEmbedding f) (A : Set Y) (K : Set Z) [T2Space K]
    (hsub : f '' A ⊆ K) : T2Space ↥A := by
  let g : ↥A → ↥K := fun c => ⟨f c.1, hsub ⟨c.1, c.2, rfl⟩⟩
  have h1 : IsEmbedding (Subtype.val ∘ g) := hf.comp IsEmbedding.subtypeVal
  have h2 : IsEmbedding g := (IsEmbedding.subtypeVal.of_comp_iff).1 h1
  exact h2.t2Space

/-- The image of a Hausdorff set `K` under an embedding `f` is Hausdorff. -/
private theorem t2Space_image {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (hf : IsEmbedding f) (K : Set Y) [T2Space K] : T2Space ↥(f '' K) := by
  have key : ∀ c : ↥(f '' K), ∃ y, y ∈ K ∧ f y = c.1 := fun c => c.2
  let g : ↥(f '' K) → ↥K := fun c => ⟨Classical.choose (key c), (Classical.choose_spec (key c)).1⟩
  have hcomp : f ∘ (Subtype.val ∘ g) = (Subtype.val : ↥(f '' K) → Z) := by
    funext c
    exact (Classical.choose_spec (key c)).2
  have h1 : IsEmbedding (Subtype.val ∘ g) := (hf.of_comp_iff).1 (by
    rw [hcomp]
    exact IsEmbedding.subtypeVal)
  have h2 : IsEmbedding g := (IsEmbedding.subtypeVal.of_comp_iff).1 h1
  exact h2.t2Space

/-- Engelking 3.3.12. A topological sum of spaces is locally compact exactly when each summand
is locally compact. No separation axioms are assumed on the summands. -/
theorem isLocallyCompactSpace_sigma_iff {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] :
    Engelking.IsLocallyCompactSpace (Σ s, X s) ↔ ∀ s, Engelking.IsLocallyCompactSpace (X s) := by
  constructor
  · -- Forward: shrink a compact neighbourhood in the sum to the summand `X s`.
    intro hL s x
    obtain ⟨U, ⟨hUo, hpU⟩, hK⟩ := hL ⟨s, x⟩
    obtain ⟨hT2K, hcpK⟩ := Engelking.isCompactSpace_iff.1 hK
    have hKc : IsCompact (closure U) := isCompact_iff_compactSpace.2 hcpK
    have hcl : IsClosedEmbedding (Sigma.mk s : X s → Σ s, X s) := IsClosedEmbedding.sigmaMk
    have hemb : IsEmbedding (Sigma.mk s : X s → Σ s, X s) := hcl.isEmbedding
    have hfc : Continuous (Sigma.mk s : X s → Σ s, X s) := continuous_sigmaMk
    refine ⟨Sigma.mk s ⁻¹' U, ⟨hUo.preimage hfc, hpU⟩, ?_⟩
    have hsub : Sigma.mk s '' closure (Sigma.mk s ⁻¹' U) ⊆ closure U :=
      (image_closure_subset_closure_image hfc).trans (closure_mono (image_preimage_subset _ _))
    have hclosedImg : IsClosed (Sigma.mk s '' closure (Sigma.mk s ⁻¹' U)) :=
      hcl.isClosedMap _ isClosed_closure
    have hcompImg : IsCompact (Sigma.mk s '' closure (Sigma.mk s ⁻¹' U)) :=
      IsCompact.of_isClosed_subset hKc hclosedImg hsub
    have hcompA : IsCompact (closure (Sigma.mk s ⁻¹' U)) := hemb.isCompact_iff.2 hcompImg
    have hT2A : T2Space ↥(closure (Sigma.mk s ⁻¹' U)) :=
      t2Space_of_image_subset hemb _ _ hsub
    exact Engelking.isCompactSpace_iff.2 ⟨hT2A, isCompact_iff_compactSpace.1 hcompA⟩
  · -- Backward: a compact neighbourhood of `x` in `X s` maps to one of `⟨s, x⟩` in the sum.
    intro h
    rintro ⟨s, x⟩
    obtain ⟨U, ⟨hUo, hxU⟩, hK⟩ := h s x
    obtain ⟨hT2K, hcpK⟩ := Engelking.isCompactSpace_iff.1 hK
    have hKc : IsCompact (closure U) := isCompact_iff_compactSpace.2 hcpK
    have hcl : IsClosedEmbedding (Sigma.mk s : X s → Σ s, X s) := IsClosedEmbedding.sigmaMk
    have hop : IsOpenEmbedding (Sigma.mk s : X s → Σ s, X s) := IsOpenEmbedding.sigmaMk
    have hfc : Continuous (Sigma.mk s : X s → Σ s, X s) := continuous_sigmaMk
    refine ⟨Sigma.mk s '' U, ⟨hop.isOpenMap U hUo, ⟨x, hxU, rfl⟩⟩, ?_⟩
    rw [hcl.closure_image_eq]
    have hcompImg : IsCompact (Sigma.mk s '' closure U) := hKc.image hfc
    have hemb : IsEmbedding (Sigma.mk s : X s → Σ s, X s) := hcl.isEmbedding
    exact Engelking.isCompactSpace_iff.2
      ⟨t2Space_image hemb (closure U), isCompact_iff_compactSpace.1 hcompImg⟩

end Engelking
