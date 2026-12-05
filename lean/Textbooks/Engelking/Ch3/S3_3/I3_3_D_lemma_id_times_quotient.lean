import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_17
import Engelking.Ch3.S3_3.I3_3_22
import Engelking.Ch3.S3_3.I3_3_28
open Set Topology
namespace Engelking

universe u

/-- Helper: a compact subspace in Engelking's sense is compact. -/
private theorem isCompact_of_isCompactSpace_lemma {Y : Type u} [TopologicalSpace Y] {K : Set Y}
    (hK : IsCompactSpace ↥K) : IsCompact K :=
  isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hK).2

/-- Helper: a k-space is compactly coherent, i.e. a set is closed as soon as its trace on every
compact set is closed. -/
private theorem compactlyCoherentSpace_of_isKSpace_lemma {Y : Type u} [TopologicalSpace Y]
    (hY : IsKSpace Y) : CompactlyCoherentSpace Y := by
  obtain ⟨-, W, _hWt, g, hW, hg⟩ := hY
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  refine CompactlyCoherentSpace.of_isClosed fun B hB => ?_
  apply hgq.isCoinducing.isClosed_preimage.1
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hW x
  set K := closure U with hK_def
  have hKc : IsCompact K := isCompact_of_isCompactSpace_lemma hc
  have hKn : K ∈ 𝓝 x := Filter.mem_of_superset (hUo.mem_nhds hxU) subset_closure
  have hcl : IsClosed (Subtype.val ⁻¹' B : Set (g '' K)) := hB _ (hKc.image hgc)
  have hcl2 : IsClosed ((fun k : K => (⟨g k.1, mem_image_of_mem g k.2⟩ : g '' K)) ⁻¹'
      (Subtype.val ⁻¹' B) : Set K) :=
    hcl.preimage ((hgc.comp continuous_subtype_val).subtype_mk _)
  have hopen : IsOpen ((Subtype.val : K → W) ⁻¹' (g ⁻¹' B)ᶜ) := isOpen_compl_iff.2 hcl2
  obtain ⟨V, hV, hVK⟩ := isOpen_induced_iff.1 hopen
  have hxK : x ∈ K := mem_of_mem_nhds hKn
  refine Filter.mem_of_superset
    (IsOpen.mem_nhds (hV.inter isOpen_interior) ⟨?_, mem_interior_iff_mem_nhds.2 hKn⟩) ?_
  · have hmem : (⟨x, hxK⟩ : K) ∈ (Subtype.val : K → W) ⁻¹' V := by
      rw [hVK]
      exact hx
    exact hmem
  · rintro y ⟨hyV, hyI⟩
    have hyK : y ∈ K := interior_subset hyI
    have hmem : (⟨y, hyK⟩ : K) ∈ (Subtype.val : K → W) ⁻¹' V := hyV
    rw [hVK] at hmem
    exact hmem

/-- Engelking 3.3.D.lemma-id-times-quotient. If the product `X × T` is a k-space, then for every
quotient mapping `g : Y → T` the map `id_X × g : X × Y → X × T` is a quotient mapping.

The spaces `X`, `T`, `Y` are taken in the single universe `u`, because the glossary's
`IsQuotientMapping` fixes its domain universe and `IsKSpace` fixes the universe of its argument (D6). -/
theorem isQuotientMapping_prod_map_id_of_isKSpace_prod {X T Y : Type u}
    [TopologicalSpace X] [TopologicalSpace T] [TopologicalSpace Y]
    (hk : IsKSpace (X × T)) {g : Y → T} (hg : IsQuotientMapping g) :
    IsQuotientMapping (Prod.map (id : X → X) g) := by
  have : T2Space (X × T) := hk.1
  have hcc := compactlyCoherentSpace_of_isKSpace_lemma hk
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  have hf : Continuous (Prod.map (id : X → X) g) := continuous_id.prodMap hgc
  have hsurj : Function.Surjective (Prod.map (id : X → X) g) :=
    Function.Surjective.prodMap Function.surjective_id hgq.surjective
  refine isQuotientMapping_iff.2 ⟨hf, ?_⟩
  refine ⟨Topology.IsCoinducing.of_isClosed_preimage_iff_isClosed fun s =>
    ⟨fun hs => ?_, fun hs => hs.preimage hf⟩, hsurj⟩
  refine (CompactlyCoherentSpace.isClosed_iff s).2 fun K hK => ?_
  rcases K.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
  · -- the compact set is empty, so its trace is closed trivially
    have : IsEmpty ↥(∅ : Set (X × T)) := ⟨fun x => x.2⟩
    convert isClosed_empty using 1
    exact Set.eq_empty_of_isEmpty _
  · -- the projection `K₁` of `K` to `X` is compact, and `K ⊆ K₁ × T`
    have hK1c : IsCompact (Prod.fst '' K) := hK.image continuous_fst
    have hemb : Topology.IsEmbedding (fun x : ↥(Prod.fst '' K) => ((x : X), p.2)) :=
      (isEmbedding_prodMkLeft p.2).comp Topology.IsEmbedding.subtypeVal
    have : T2Space ↥(Prod.fst '' K) := hemb.t2Space
    have : CompactSpace ↥(Prod.fst '' K) := isCompact_iff_compactSpace.1 hK1c
    -- `K₁` is locally compact in Engelking's sense
    have hlc : IsLocallyCompactSpace ↥(Prod.fst '' K) := by
      intro x
      refine ⟨Set.univ, ⟨isOpen_univ, Set.mem_univ x⟩, ?_⟩
      rw [closure_univ]
      exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_univ⟩
    -- Whitehead: `id_{K₁} × g` is a quotient mapping
    have hq := isQuotientMapping_prodMap_id_of_isLocallyCompactSpace hlc hg
    have hqq : Topology.IsQuotientMap (Prod.map (id : ↥(Prod.fst '' K) → ↥(Prod.fst '' K)) g) :=
      (isQuotientMapping_iff.1 hq).2
    -- the preimage of `s` under `id_{K₁} × g` is closed
    have hφ : Continuous (Prod.map (Subtype.val : ↥(Prod.fst '' K) → X) (id : Y → Y)) :=
      continuous_subtype_val.prodMap continuous_id
    have hPclosed : IsClosed ((Prod.map (id : ↥(Prod.fst '' K) → ↥(Prod.fst '' K)) g) ⁻¹'
        (Prod.map (Subtype.val : ↥(Prod.fst '' K) → X) (id : T → T) ⁻¹' s)) := by
      have h2 := hs.preimage hφ
      convert h2 using 1
      ext ⟨x, y⟩
      rfl
    have hTclosed : IsClosed (Prod.map (Subtype.val : ↥(Prod.fst '' K) → X) (id : T → T) ⁻¹' s) :=
      hqq.isCoinducing.isClosed_preimage.1 hPclosed
    -- the trace of `s` on `K` is the preimage of this closed set under a continuous map
    have hmemK : ∀ k : K, k.1.1 ∈ Prod.fst '' K := fun k => ⟨k.1, k.2, rfl⟩
    have hj : Continuous (fun k : K => ((⟨k.1.1, hmemK k⟩ : ↥(Prod.fst '' K)), k.1.2)) :=
      ((continuous_fst.comp continuous_subtype_val).subtype_mk hmemK).prodMk
        (continuous_snd.comp continuous_subtype_val)
    exact hTclosed.preimage hj
