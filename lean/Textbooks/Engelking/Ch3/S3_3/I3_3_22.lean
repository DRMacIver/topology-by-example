import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_1.I2_1_4
import Engelking.Ch2.S2_4.I2_4_15
open Set Topology
namespace Engelking

universe u

/-- Helper: the image of the trace of `A` under the restriction of `f` to `f⁻¹(Z)` is the trace
of `f(A)` on `Z`. -/
private theorem restrictPreimage_image_val {X : Type*} {Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (f : X → Y) (Z : Set Y) (A : Set X) :
    Set.restrictPreimage Z f '' (Subtype.val ⁻¹' A) = (Subtype.val : Z → Y) ⁻¹' (f '' A) := by
  ext z
  constructor
  · rintro ⟨w, hw, rfl⟩
    exact ⟨w.1, hw, rfl⟩
  · rintro ⟨x, hx, hfx⟩
    have hxZ : x ∈ f ⁻¹' Z := by
      show f x ∈ Z
      rw [hfx]
      exact z.2
    exact ⟨⟨x, hxZ⟩, hx, Subtype.ext hfx⟩

/-- Helper: a compact set of a Hausdorff space is a compact space in Engelking's sense. -/
private theorem isCompactSpace_of_isCompact {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    {K : Set Y} (hK : IsCompact K) : IsCompactSpace ↥K :=
  isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hK⟩

/-- Helper: a compact subspace in Engelking's sense is compact. -/
private theorem isCompact_of_isCompactSpace {Y : Type u} [TopologicalSpace Y] {K : Set Y}
    (hK : IsCompactSpace ↥K) : IsCompact K :=
  isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hK).2

/-- Helper: the map `K → g '' K` sending `k` to its image. -/
private def restrictImage {W : Type*} {Y : Type*} (g : W → Y) (K : Set W) : K → g '' K :=
  fun k => ⟨g k.1, mem_image_of_mem g k.2⟩

private theorem continuous_restrictImage {W : Type*} {Y : Type*} [TopologicalSpace W]
    [TopologicalSpace Y] {g : W → Y} (hg : Continuous g) (K : Set W) :
    Continuous (restrictImage g K) :=
  (hg.comp continuous_subtype_val).subtype_mk _

/-- Helper: a k-space (Hausdorff quotient of a locally compact space) is compactly coherent,
i.e. a set is closed as soon as its trace on every compact set is closed. -/
private theorem compactlyCoherentSpace_of_isKSpace {Y : Type u} [TopologicalSpace Y]
    (hY : IsKSpace Y) : CompactlyCoherentSpace Y := by
  obtain ⟨-, W, _hWt, g, hW, hg⟩ := hY
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  refine CompactlyCoherentSpace.of_isClosed fun B hB => ?_
  apply hgq.isCoinducing.isClosed_preimage.1
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hW x
  set K := closure U with hK_def
  have hKc : IsCompact K := isCompact_of_isCompactSpace hc
  have hKn : K ∈ 𝓝 x := Filter.mem_of_superset (hUo.mem_nhds hxU) subset_closure
  have hcl : IsClosed (Subtype.val ⁻¹' B : Set (g '' K)) := hB _ (hKc.image hgc)
  have hcl2 : IsClosed (restrictImage g K ⁻¹' (Subtype.val ⁻¹' B) : Set K) :=
    hcl.preimage (continuous_restrictImage hgc K)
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

/-- Engelking 3.3.22 (closed case). For a continuous map `f` into a k-space `Y`, `f` is a closed
mapping exactly when each restriction of `f` to the full preimage of a compact subspace `Z ⊆ Y` is a closed mapping. -/
theorem isClosedMapping_iff_restrictPreimage_isClosedMapping
    {X : Type*} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hY : IsKSpace Y) {f : X → Y} (hf : Continuous f) :
    IsClosedMapping f ↔
      ∀ Z : Set Y, IsCompactSpace ↥Z → IsClosedMapping (Set.restrictPreimage Z f) := by
  have := compactlyCoherentSpace_of_isKSpace hY
  have hT2 : T2Space Y := hY.1
  constructor
  · intro hcl Z _
    exact isClosedMapping_restrict_preimage_of_isClosedMapping hcl Z
  · intro h
    refine ⟨hf, fun A hA => ?_⟩
    refine (CompactlyCoherentSpace.isClosed_iff (f '' A)).2 fun K hK => ?_
    have key := (h K (isCompactSpace_of_isCompact hK)).2 (Subtype.val ⁻¹' A)
      (hA.preimage continuous_subtype_val)
    rw [restrictPreimage_image_val] at key
    exact key

/-- Engelking 3.3.22 (open case). For a continuous map `f` into a k-space `Y`, `f` is an open
mapping exactly when each restriction of `f` to the full preimage of a compact subspace `Z ⊆ Y` is an open mapping. -/
theorem isOpenMapping_iff_restrictPreimage_isOpenMapping
    {X : Type*} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hY : IsKSpace Y) {f : X → Y} (hf : Continuous f) :
    IsOpenMapping f ↔
      ∀ Z : Set Y, IsCompactSpace ↥Z → IsOpenMapping (Set.restrictPreimage Z f) := by
  have := compactlyCoherentSpace_of_isKSpace hY
  have hT2 : T2Space Y := hY.1
  constructor
  · intro hop Z _
    exact isOpenMapping_restrict_preimage_of_isOpenMapping hop Z
  · intro h
    refine ⟨hf, fun A hA => ?_⟩
    refine CompactlyCoherentSpace.isOpen_iff.2 fun K hK => ?_
    have key := (h K (isCompactSpace_of_isCompact hK)).2 (Subtype.val ⁻¹' A)
      (hA.preimage continuous_subtype_val)
    rw [restrictPreimage_image_val] at key
    exact key

/-- Engelking 3.3.22 (quotient case). For a continuous map `f` into a k-space `Y`, `f` is a
quotient mapping exactly when each restriction of `f` to the full preimage of a compact subspace
`Z ⊆ Y` is a quotient mapping. -/
theorem isQuotientMapping_iff_restrictPreimage_isQuotientMapping
    {X : Type*} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hY : IsKSpace Y) {f : X → Y} (hf : Continuous f) :
    IsQuotientMapping f ↔
      ∀ Z : Set Y, IsCompactSpace ↥Z → IsQuotientMapping (Set.restrictPreimage Z f) := by
  have := compactlyCoherentSpace_of_isKSpace hY
  have hT2 : T2Space Y := hY.1
  constructor
  · intro hq Z hZ
    have hZc : IsClosed (Z : Set Y) := (isCompact_of_isCompactSpace hZ).isClosed
    exact isQuotientMapping_restrictPreimage_of_isClosed_or_isOpen f hq Z (Or.inl hZc)
  · intro h
    refine isQuotientMapping_iff.2 ⟨hf, ?_⟩
    have hsurj : Function.Surjective f := by
      intro y
      obtain ⟨x, hx⟩ := (isQuotientMapping_iff.1
        (h {y} (isCompactSpace_of_isCompact isCompact_singleton))).2.surjective
        ⟨y, Set.mem_singleton y⟩
      exact ⟨x.1, congrArg Subtype.val hx⟩
    refine ⟨Topology.IsCoinducing.of_isClosed_preimage_iff_isClosed fun s =>
      ⟨fun hs => ?_, fun hs => hs.preimage hf⟩, hsurj⟩
    refine (CompactlyCoherentSpace.isClosed_iff s).2 fun K hK => ?_
    have hqK := isQuotientMapping_iff.1 (h K (isCompactSpace_of_isCompact hK))
    have hcl : IsClosed (Subtype.val ⁻¹' (f ⁻¹' s) : Set (f ⁻¹' K)) := hs.preimage continuous_subtype_val
    exact hqK.2.isCoinducing.isClosed_preimage.1 hcl

end Engelking
