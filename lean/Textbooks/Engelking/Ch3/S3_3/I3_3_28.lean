import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_4.I2_4_5
open Set Topology
namespace Engelking

universe u₁ u₂ v₁ v₂

/-! Helpers. The book's argument is in three steps: (a) a product with a compact factor, (b) a
product with a locally compact first factor, (c) the general case via a locally compact cover.
Step (a) is proved below by reducing to compact subsets (the k-space property) and to the
compact case of the Whitehead theorem. The lemmas are copied in the universes they need, so that
this file does not depend on the files that come after 3.3.28. -/

/-- Helper (Whitehead, tube-lemma form): a point of an open set `A` in a locally compact space has
a compact set `K ⊆ A` containing an open neighbourhood `U` of it. -/
private lemma exists_open_compact_between_28 {X : Type*} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) {A : Set X} (hA : IsOpen A) {x : X} (hx : x ∈ A) :
    ∃ U K : Set X, IsOpen U ∧ x ∈ U ∧ IsCompact K ∧ U ⊆ K ∧ K ⊆ A := by
  obtain ⟨U₀, ⟨hU₀o, hxU₀⟩, hc⟩ := hX x
  obtain ⟨hT2, hcpt⟩ := isCompactSpace_iff.1 hc
  have : CompactSpace ↥(closure U₀) := hcpt
  have : T2Space ↥(closure U₀) := hT2
  let x' : ↥(closure U₀) := ⟨x, subset_closure hxU₀⟩
  have hO' : IsOpen (Subtype.val ⁻¹' A : Set ↥(closure U₀)) :=
    hA.preimage continuous_subtype_val
  obtain ⟨C', hC'c, hx'C', hC'O⟩ := exists_compact_subset hO' (show x' ∈ Subtype.val ⁻¹' A from hx)
  have hC : IsCompact (Subtype.val '' C' : Set X) := hC'c.image continuous_subtype_val
  have hnhd : C' ∈ 𝓝 x' := mem_interior_iff_mem_nhds.1 hx'C'
  obtain ⟨u, hu, huC⟩ := (mem_nhds_subtype _ x' C').1 hnhd
  obtain ⟨t, htu, hto, hxt⟩ := mem_nhds_iff.1 hu
  refine ⟨t ∩ U₀, Subtype.val '' C', hto.inter hU₀o, ⟨hxt, hxU₀⟩, hC, ?_, ?_⟩
  · rintro y ⟨hyt, hyU₀⟩
    refine ⟨⟨y, subset_closure hyU₀⟩, huC (htu hyt), rfl⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact hC'O hs

/-- Helper (Whitehead theorem, left locally compact factor): if `X` is locally compact and
`g` is a quotient mapping, then `id_X × g` is a quotient mapping. -/
private theorem isQuotientMapping_prodMap_id_lc_28 {X : Type*} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) {Y : Type*} [TopologicalSpace Y] {Z : Type*}
    [TopologicalSpace Z] {g : Y → Z} (hg : IsQuotientMapping g) :
    IsQuotientMapping (Prod.map (id : X → X) g) := by
  have hgq : IsQuotientMap g := (isQuotientMapping_iff.1 hg).2
  have hgc : Continuous g := (isQuotientMapping_iff.1 hg).1
  have hf : Continuous (Prod.map (id : X → X) g) := continuous_id.prodMap hgc
  have hsurj : Function.Surjective (Prod.map (id : X → X) g) :=
    Function.Surjective.prodMap Function.surjective_id hgq.surjective
  refine isQuotientMapping_iff.2 ⟨hf, ?_⟩
  refine ⟨IsCoinducing.of_isOpen_preimage_iff_isOpen fun W => ⟨fun hW => ?_, fun hW => hW.preimage hf⟩, hsurj⟩
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨x0, z0⟩ hz
  obtain ⟨y0, rfl⟩ := hgq.surjective z0
  have hA : IsOpen {x : X | (x, y0) ∈ Prod.map (id : X → X) g ⁻¹' W} :=
    hW.preimage (continuous_id.prodMk continuous_const)
  obtain ⟨U, K, hUo, hx0U, hKc, hUK, hKA⟩ :=
    exists_open_compact_between_28 hX hA
      (show x0 ∈ {x : X | (x, y0) ∈ Prod.map (id : X → X) g ⁻¹' W} from hz)
  obtain ⟨V, hV⟩ : ∃ V : Set Z, V = {z | ∀ x ∈ K, (x, z) ∈ W} := ⟨_, rfl⟩
  have hVmem : ∀ z, z ∈ V ↔ ∀ x ∈ K, (x, z) ∈ W := by
    intro z
    rw [hV]
    rfl
  have hGopen : IsOpen (g ⁻¹' V) := by
    rw [isOpen_iff_forall_mem_open]
    intro y hy
    rw [Set.mem_preimage, hVmem] at hy
    have hsub : K ×ˢ ({y} : Set Y) ⊆ Prod.map (id : X → X) g ⁻¹' W := by
      rintro ⟨x, y'⟩ ⟨hxK, hy'⟩
      rw [Set.mem_singleton_iff] at hy'
      subst hy'
      exact hy x hxK
    obtain ⟨u, v, _, hv, hKu, hyv, huv⟩ :=
      generalized_tube_lemma hKc isCompact_singleton hW hsub
    refine ⟨v, fun y' hy' => ?_, hv, hyv (Set.mem_singleton y)⟩
    rw [Set.mem_preimage, hVmem]
    intro x hxK
    exact huv (show (x, y') ∈ u ×ˢ v from ⟨hKu hxK, hy'⟩)
  refine ⟨U ×ˢ V, ?_, ?_, ?_⟩
  · rintro ⟨x, z⟩ ⟨hx, hz'⟩
    exact (hVmem z).1 hz' x (hUK hx)
  · exact hUo.prod (hgq.isCoinducing.isOpen_preimage.1 hGopen)
  · exact ⟨hx0U, (hVmem _).2 (fun x hx => hKA hx)⟩

/-- Helper: the mirror image of the previous lemma, with the locally compact factor on the right.
It follows from the previous lemma by conjugating with the swap homeomorphism. -/
private theorem isQuotientMapping_prodMap_id_right_28 {X : Type*} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) {Y : Type*} [TopologicalSpace Y] {Z : Type*}
    [TopologicalSpace Z] {g : Y → Z} (hg : IsQuotientMapping g) :
    IsQuotientMapping (Prod.map g (id : X → X)) := by
  obtain ⟨hc, hq⟩ := isQuotientMapping_iff.1 (isQuotientMapping_prodMap_id_lc_28 hX hg)
  have hsw : Prod.map g (id : X → X) = Prod.swap ∘ Prod.map (id : X → X) g ∘ Prod.swap := by
    funext p
    rfl
  rw [hsw]
  exact isQuotientMapping_iff.2
    ⟨continuous_swap.comp (hc.comp continuous_swap),
      (Homeomorph.prodComm _ _).isQuotientMap.comp (hq.comp (Homeomorph.prodComm _ _).isQuotientMap)⟩

/-- Helper: a composite of quotient mappings is a quotient mapping. -/
private theorem isQuotientMapping_comp_28 {X : Type*} [TopologicalSpace X] {Y : Type*}
    [TopologicalSpace Y] {Z : Type*} [TopologicalSpace Z] {f : X → Y} {g : Y → Z}
    (hf : IsQuotientMapping f) (hg : IsQuotientMapping g) : IsQuotientMapping (g ∘ f) :=
  isQuotientMapping_iff.2
    ⟨(isQuotientMapping_iff.1 hg).1.comp (isQuotientMapping_iff.1 hf).1,
      (isQuotientMapping_iff.1 hg).2.comp (isQuotientMapping_iff.1 hf).2⟩

/-- Helper: a k-space is compactly coherent, i.e. a set is closed as soon as its trace on every
compact set is closed. -/
private theorem compactlyCoherentSpace_of_isKSpace_28 {Y : Type*} [TopologicalSpace Y]
    (hY : IsKSpace Y) : CompactlyCoherentSpace Y := by
  obtain ⟨hT2, W, _hWt, g, hW, hg⟩ := hY
  have : T2Space Y := hT2
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  refine CompactlyCoherentSpace.of_isClosed fun B hB => ?_
  apply hgq.isCoinducing.isClosed_preimage.1
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hW x
  set K := closure U with hK_def
  have hKc : IsCompact K := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hc).2
  have hKn : K ∈ 𝓝 x := Filter.mem_of_superset (hUo.mem_nhds hxU) subset_closure
  have hcl : IsClosed (Subtype.val ⁻¹' B : Set (g '' K)) := hB _ (hKc.image hgc)
  have hcl2 : IsClosed ((fun k : K => (⟨g k.1, mem_image_of_mem g k.2⟩ : g '' K)) ⁻¹'
      (Subtype.val ⁻¹' B : Set (g '' K)) : Set K) :=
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

/-- Helper (step (a) of the book): if `T × X` is a k-space and `g` is a quotient mapping, then
`g × id_X` is a quotient mapping. The book reduces to compact subsets: every compact set `K` of
`T × X` lies in `T × S` with `S` the (compact) projection of `K` to `X`, and there the map is the
Whitehead product of a quotient with the identity of a compact space. -/
private theorem isQuotientMapping_prodMap_id_of_isKSpace_28 {T : Type*} [TopologicalSpace T]
    {X : Type*} [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]
    (hk : IsKSpace (T × X)) {g : Y → T} (hg : IsQuotientMapping g) :
    IsQuotientMapping (Prod.map g (id : X → X)) := by
  have hcc := compactlyCoherentSpace_of_isKSpace_28 hk
  have hT2 : T2Space (T × X) := hk.1
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  have hcont : Continuous (Prod.map g (id : X → X)) := hgc.prodMap continuous_id
  have hsurj : Function.Surjective (Prod.map g (id : X → X)) :=
    Function.Surjective.prodMap hgq.surjective Function.surjective_id
  refine isQuotientMapping_iff.2 ⟨hcont, ⟨Topology.IsCoinducing.of_isClosed_preimage_iff_isClosed
    fun F => ⟨fun hF => ?_, fun hF => hF.preimage hcont⟩, hsurj⟩⟩
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro K hK
  rcases K.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
  · have : IsEmpty ↥(∅ : Set (T × X)) := Set.isEmpty_coe_sort.2 rfl
    rw [Set.eq_empty_of_isEmpty (Subtype.val ⁻¹' F : Set (↥(∅ : Set (T × X))))]
    exact isClosed_empty
  -- from a point `(t, x₀)` of `K`, the space `X` embeds in `T × X`, so `X` is Hausdorff
  have hXT2 : T2Space X :=
    (isEmbedding_prodMkRight p.1).t2Space (X := X) (Y := T × X)
  set S : Set X := Prod.snd '' K with hS_def
  have hSc : IsCompact S := hK.image continuous_snd
  have : CompactSpace ↥S := isCompact_iff_compactSpace.1 hSc
  have : T2Space ↥S := inferInstance
  have hSlc : IsLocallyCompactSpace ↥S :=
    isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance
  -- the restricted map `Y × S → T × S` is quotient
  have hq : IsQuotientMap (Prod.map g (id : ↥S → ↥S)) :=
    (isQuotientMapping_iff.1 (isQuotientMapping_prodMap_id_right_28 hSlc hg)).2
  -- the preimage of `F` in `T × S`
  have hF' : IsClosed ((fun q : T × ↥S => (q.1, q.2.1)) ⁻¹' F) := by
    apply hq.isCoinducing.isClosed_preimage.1
    have : (Prod.map g (id : ↥S → ↥S)) ⁻¹' ((fun q : T × ↥S => (q.1, q.2.1)) ⁻¹' F) =
        (Prod.map (id : Y → Y) (Subtype.val : ↥S → X)) ⁻¹' (Prod.map g (id : X → X) ⁻¹' F) := by
      ext q
      rfl
    rw [this]
    exact hF.preimage (continuous_id.prodMap continuous_subtype_val)
  -- the map `K → T × S`
  have hφ : Continuous (fun k : ↥K => ((k : T × X).1,
      (⟨(k : T × X).2, ⟨(k : T × X), k.2, rfl⟩⟩ : ↥S))) :=
    (continuous_fst.comp continuous_subtype_val).prodMk
      ((continuous_snd.comp continuous_subtype_val).subtype_mk _)
  have hset : (Subtype.val ⁻¹' F : Set ↥K) =
      (fun k : ↥K => ((k : T × X).1,
        (⟨(k : T × X).2, ⟨(k : T × X), k.2, rfl⟩⟩ : ↥S))) ⁻¹'
        ((fun q : T × ↥S => (q.1, q.2.1)) ⁻¹' F) := by
    ext k
    rfl
  rw [hset]
  exact hF'.preimage hφ

/-- Helper (step (b) of the book): if `X₁` is locally compact, `f₁` and `f₂` are quotient mappings
and `Y₁ × Y₂` is a k-space, then `f₁ × f₂` is a quotient mapping. It factors as
`(f₁ × id) ∘ (id × f₂)`: the second factor is quotient by the Whitehead argument since `X₁` is
locally compact, the first by step (a). -/
private theorem isQuotientMapping_prodMap_of_lc_28 {X₁ : Type u₁} [TopologicalSpace X₁]
    (hX₁ : IsLocallyCompactSpace X₁) {X₂ : Type u₂} [TopologicalSpace X₂] {Y₁ : Type v₁}
    [TopologicalSpace Y₁] {Y₂ : Type v₂} [TopologicalSpace Y₂] {f₁ : X₁ → Y₁} {f₂ : X₂ → Y₂}
    (hf₁ : IsQuotientMapping f₁) (hf₂ : IsQuotientMapping f₂) (hY : IsKSpace (Y₁ × Y₂)) :
    IsQuotientMapping (Prod.map f₁ f₂) := by
  have h1 : IsQuotientMapping (Prod.map (id : X₁ → X₁) f₂) :=
    isQuotientMapping_prodMap_id_lc_28 hX₁ hf₂
  have h2 : IsQuotientMapping (Prod.map f₁ (id : Y₂ → Y₂)) :=
    isQuotientMapping_prodMap_id_of_isKSpace_28 hY hf₁
  have hcomp : Prod.map f₁ f₂ = Prod.map f₁ (id : Y₂ → Y₂) ∘ Prod.map (id : X₁ → X₁) f₂ := by
    funext p
    rfl
  rw [hcomp]
  exact isQuotientMapping_comp_28 h1 h2

/-- Engelking 3.3.28. Product of two quotient mappings: if `f₁` and `f₂` are quotient mappings and
`X₁` and `Y₁ × Y₂` are k-spaces, then `f₁ × f₂` is a quotient mapping. The four spaces are kept in
separate universes. -/
theorem isQuotientMapping_prodMap_of_isKSpace
    {X₁ : Type u₁} {X₂ : Type u₂} {Y₁ : Type v₁} {Y₂ : Type v₂}
    [TopologicalSpace X₁] [TopologicalSpace X₂] [TopologicalSpace Y₁] [TopologicalSpace Y₂]
    {f₁ : X₁ → Y₁} {f₂ : X₂ → Y₂}
    (hf₁ : IsQuotientMapping f₁) (hf₂ : IsQuotientMapping f₂)
    (hX₁ : IsKSpace X₁) (hY : IsKSpace (Y₁ × Y₂)) :
    IsQuotientMapping (Prod.map f₁ f₂) := by
  -- step (c): a k-space is a quotient of a locally compact space `X'`
  obtain ⟨-, X', _, f', hX', hf'⟩ := hX₁
  have hlc : IsQuotientMapping (Prod.map (f₁ ∘ f') f₂) :=
    isQuotientMapping_prodMap_of_lc_28 hX' (isQuotientMapping_comp_28 hf' hf₁) hf₂ hY
  have hcomp : Prod.map (f₁ ∘ f') f₂ = Prod.map f₁ f₂ ∘ Prod.map f' (id : X₂ → X₂) := by
    funext p
    rfl
  rw [hcomp] at hlc
  exact isQuotientMapping_of_isQuotientMapping_comp _
    (Prod.map f₁ f₂)
    ((isQuotientMapping_iff.1 hf').1.prodMap continuous_id)
    ((isQuotientMapping_iff.1 hf₁).1.prodMap (isQuotientMapping_iff.1 hf₂).1) hlc

end Engelking
