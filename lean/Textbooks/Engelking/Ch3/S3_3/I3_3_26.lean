import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_18
open Set Topology
namespace Engelking

universe u v

/-- Helper: the image of a Hausdorff set `K` under an embedding `f` is Hausdorff. -/
private theorem t2Space_image_sum {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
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

/-- Helper: a sum of locally compact spaces over an index type in a universe possibly smaller than
the index universe is locally compact (the argument of 3.3.12, with the universes separated). -/
private theorem isLocallyCompactSpace_sigma_of_summands {S : Type v} {Y : S → Type u}
    [∀ s, TopologicalSpace (Y s)] (h : ∀ s, Engelking.IsLocallyCompactSpace (Y s)) :
    Engelking.IsLocallyCompactSpace (Σ s, Y s) := by
  rintro ⟨s, y⟩
  obtain ⟨U, ⟨hUo, hyU⟩, hK⟩ := h s y
  obtain ⟨hT2K, hcpK⟩ := Engelking.isCompactSpace_iff.1 hK
  have hKc : IsCompact (closure U) := isCompact_iff_compactSpace.2 hcpK
  have hcl : IsClosedEmbedding (Sigma.mk s : Y s → Σ s, Y s) := IsClosedEmbedding.sigmaMk
  have hop : IsOpenEmbedding (Sigma.mk s : Y s → Σ s, Y s) := IsOpenEmbedding.sigmaMk
  have hfc : Continuous (Sigma.mk s : Y s → Σ s, Y s) := continuous_sigmaMk
  refine ⟨Sigma.mk s '' U, ⟨hop.isOpenMap U hUo, ⟨y, hyU, rfl⟩⟩, ?_⟩
  rw [hcl.closure_image_eq]
  have hcompImg : IsCompact (Sigma.mk s '' closure U) := hKc.image hfc
  have hemb : IsEmbedding (Sigma.mk s : Y s → Σ s, Y s) := hcl.isEmbedding
  exact Engelking.isCompactSpace_iff.2
    ⟨t2Space_image_sum hemb (closure U), isCompact_iff_compactSpace.1 hcompImg⟩

/-- Engelking 3.3.26. A topological sum of a family of spaces is a k-space exactly when every
summand is a k-space. The sum is Mathlib's `Sigma` type, with the glossary's `IsKSpace`. The
index type `S` may be of any size; the sum then lives in the universe `max u v`. -/
theorem isKSpace_sigma_iff {S : Type v} {X : S → Type u} [∀ s, TopologicalSpace (X s)] :
    IsKSpace (Σ s, X s) ↔ ∀ s, IsKSpace (X s) := by
  constructor
  · intro hk s
    have : T2Space (Σ s, X s) := hk.1
    have hcl : IsClosedEmbedding (Sigma.mk s : X s → Σ s, X s) := IsClosedEmbedding.sigmaMk
    have hemb : IsEmbedding (Sigma.mk s : X s → Σ s, X s) := hcl.isEmbedding
    have : T2Space (X s) := hemb.t2Space
    refine isKSpace_iff_isClosed_of_forall_compact_inter.2 ?_
    intro B hB
    -- The image of `B` in the sum is closed, by the compact-subspace test on the sum.
    have hImg : IsClosed (Sigma.mk s '' B) := by
      refine (isKSpace_iff_isClosed_of_forall_compact_inter.1 hk) _ ?_
      intro Z' hZ'
      have hZc : IsCompact Z' := isCompact_iff_compactSpace.2 hZ'.2
      have hpre : IsCompact (Sigma.mk s ⁻¹' Z' : Set (X s)) :=
        hcl.isProperMap.isCompact_preimage hZc
      have hcompZ : Engelking.IsCompactSpace ↥(Sigma.mk s ⁻¹' Z' : Set (X s)) :=
        Engelking.isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hpre⟩
      have : CompactSpace ↥(Sigma.mk s ⁻¹' Z' : Set (X s)) := isCompact_iff_compactSpace.1 hpre
      have hCcpt : IsCompact (Subtype.val ⁻¹' B : Set ↥(Sigma.mk s ⁻¹' Z' : Set (X s))) :=
        (hB _ hcompZ).isCompact
      let φ : ↥(Sigma.mk s ⁻¹' Z' : Set (X s)) → ↥Z' :=
        fun z => ⟨Sigma.mk s z.1, z.2⟩
      have hφ : Continuous φ :=
        Continuous.subtype_mk (continuous_sigmaMk.comp continuous_subtype_val) _
      have hclosedImg : IsClosed (φ '' (Subtype.val ⁻¹' B)) :=
        (hCcpt.image hφ).isClosed
      have hset : (Subtype.val ⁻¹' (Sigma.mk s '' B) : Set ↥Z') = φ '' (Subtype.val ⁻¹' B) := by
        ext ⟨w, hw⟩
        constructor
        · intro h
          obtain ⟨b, hb, hbw⟩ := h
          subst hbw
          exact ⟨⟨b, hw⟩, hb, rfl⟩
        · rintro ⟨z, hz, hzeq⟩
          have hw : Sigma.mk s z.1 = w := congrArg Subtype.val hzeq
          exact ⟨z.1, hz, hw⟩
      rw [hset]
      exact hclosedImg
    have h2 : IsClosed (Sigma.mk s ⁻¹' (Sigma.mk s '' B)) := hImg.preimage continuous_sigmaMk
    rwa [hemb.injective.preimage_image] at h2
  · intro h
    choose Y instY f hLC hQ using fun s => (h s).2
    have : ∀ s, T2Space (X s) := fun s => (h s).1
    have hcont : Continuous (fun p : Σ s, Y s => (⟨p.1, f p.1 p.2⟩ : Σ s, X s)) := by
      refine continuous_sigma_iff.2 fun s => ?_
      exact continuous_sigmaMk.comp (isQuotientMapping_iff.1 (hQ s)).1
    have hqm : IsQuotientMap (fun p : Σ s, Y s => (⟨p.1, f p.1 p.2⟩ : Σ s, X s)) := by
      rw [isQuotientMap_iff_isClosed]
      refine ⟨fun ⟨s, x⟩ => ?_, fun B => ?_⟩
      · obtain ⟨y, hy⟩ := (isQuotientMapping_iff.1 (hQ s)).2.surjective x
        exact ⟨⟨s, y⟩, by simp [hy]⟩
      · constructor
        · intro hB
          exact hB.preimage hcont
        · intro hB
          rw [isClosed_sigma_iff]
          intro s
          have hs : IsClosed (f s ⁻¹' (Sigma.mk s ⁻¹' B)) := hB.preimage continuous_sigmaMk
          exact ((isQuotientMap_iff_isClosed.1 (isQuotientMapping_iff.1 (hQ s)).2).2 _).mpr hs
    exact ⟨inferInstance, Σ s, Y s, inferInstance, fun p => ⟨p.1, f p.1 p.2⟩,
      isLocallyCompactSpace_sigma_of_summands hLC, isQuotientMapping_iff.2 ⟨hcont, hqm⟩⟩

end Engelking
