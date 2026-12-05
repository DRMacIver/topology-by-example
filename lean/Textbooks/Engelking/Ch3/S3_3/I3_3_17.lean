import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- Helper: in an Engelking locally compact space, every point `x` of an open set `A` has an open
neighbourhood `U` whose closure-sized compact cover `K` satisfies `U ⊆ K ⊆ A`. The compact
closure `closure U₀` is compact Hausdorff, hence regular, so we can shrink inside it. -/
private lemma exists_open_compact_between {X : Type u} [TopologicalSpace X]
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

/-- Engelking 3.3.17. Taking the product of a locally compact space with a quotient mapping
gives a quotient mapping: the map `id × g` from `X × Y` to `X × Z` is quotient whenever `X` is
locally compact and `g` is a quotient mapping. (The Whitehead theorem.) -/
theorem isQuotientMapping_prodMap_id_of_isLocallyCompactSpace
    {X : Type u} [TopologicalSpace X] (hX : IsLocallyCompactSpace X)
    {Y : Type u} [TopologicalSpace Y] {Z : Type v} [TopologicalSpace Z]
    {g : Y → Z} (hg : IsQuotientMapping g) :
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
  -- the set of `x` such that `(x, y0)` is sent into `W`
  have hA : IsOpen {x : X | (x, y0) ∈ Prod.map (id : X → X) g ⁻¹' W} :=
    hW.preimage (continuous_id.prodMk continuous_const)
  obtain ⟨U, K, hUo, hx0U, hKc, hUK, hKA⟩ :=
    exists_open_compact_between hX hA (show x0 ∈ {x : X | (x, y0) ∈ Prod.map (id : X → X) g ⁻¹' W} from hz)
  -- the set of `z` whose whole fibre over `K` lies in `W`
  obtain ⟨V, hV⟩ : ∃ V : Set Z, V = {z | ∀ x ∈ K, (x, z) ∈ W} := ⟨_, rfl⟩
  have hVmem : ∀ z, z ∈ V ↔ ∀ x ∈ K, (x, z) ∈ W := by
    intro z
    rw [hV]
    rfl
  -- its preimage under `g` is open, by the tube lemma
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

end Engelking
