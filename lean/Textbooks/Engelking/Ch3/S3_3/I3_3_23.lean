import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- Helper: a k-space `X` has the open-set characterisation. A set `A` is open as soon as each
intersection `A ∩ L` is open in the subspace `L` for every compact `L ⊆ X`. The proof pulls `A` back
along the locally compact witness `g : Z → X`: near a point, a compact closed neighbourhood `C`
maps onto a compact set `g(C)`, so the preimage of `A` is open relative to `C`, and this gives an
open neighbourhood inside the preimage. -/
private theorem isOpen_of_isKSpace_of_compact {X : Type u} [TopologicalSpace X] (hX : IsKSpace X)
    (A : Set X) (hA : ∀ L : Set X, IsCompact L → IsOpen (Subtype.val ⁻¹' A : Set ↥L)) :
    IsOpen A := by
  obtain ⟨_, Z, _, g, hZ, hg⟩ := hX
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  apply hgq.isCoinducing.isOpen_preimage.1
  refine isOpen_iff_forall_mem_open.2 fun z hz => ?_
  obtain ⟨U, ⟨hUo, hzU⟩, hc⟩ := hZ z
  have hCc : IsCompact (closure U) := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hc).2
  have hC : IsOpen (Subtype.val ⁻¹' (g ⁻¹' A) : Set ↥(closure U)) := by
    have hL := hA (g '' closure U) (hCc.image hgc)
    have hφ : Continuous (fun c : ↥(closure U) => (⟨g c, mem_image_of_mem g c.2⟩ : ↥(g '' closure U))) :=
      (hgc.comp continuous_subtype_val).subtype_mk _
    exact hL.preimage hφ
  obtain ⟨t, ht, htV⟩ := isOpen_induced_iff.1 hC
  have h1 : ∀ w (hw : w ∈ closure U), w ∈ t ↔ w ∈ g ⁻¹' A :=
    fun w hw => Set.ext_iff.1 htV ⟨w, hw⟩
  exact ⟨t ∩ U, fun w hw => (h1 w (subset_closure hw.2)).1 hw.1, ht.inter hUo,
    (h1 z (subset_closure hzU)).2 hz, hzU⟩

/-- Helper: the topological sum `Xtilde Y` over the family of non-empty compact subspaces of a
Hausdorff space `Y` is locally compact. Each summand is clopen and compact, so it serves as a compact
neighbourhood of each of its points. -/
private theorem isLocallyCompactSpace_xtilde (Y : Type v) [TopologicalSpace Y] [T2Space Y] :
    IsLocallyCompactSpace (Xtilde Y) := by
  rintro ⟨Z, y⟩
  have hUo : IsOpen (Sigma.fst ⁻¹' {Z} : Set (Xtilde Y)) := isOpen_sigma_fst_preimage {Z}
  have hUc : IsClosed (Sigma.fst ⁻¹' {Z} : Set (Xtilde Y)) := by
    rw [← isOpen_compl_iff]
    convert isOpen_sigma_fst_preimage ({Z}ᶜ : Set (nonemptyCompactFamily Y)) using 1
    ext q
    simp
  have hrange : (Sigma.fst ⁻¹' {Z} : Set (Xtilde Y)) = Set.range (Sigma.mk Z) := by
    ext ⟨Z', w⟩
    constructor
    · intro h
      have h' : Z' = Z := h
      subst h'
      exact ⟨w, rfl⟩
    · rintro ⟨w', hw'⟩
      exact (congrArg Sigma.fst hw').symm
  have hZc : CompactSpace ↥Z.1 := (isCompactSpace_iff.1 Z.2.2).2
  have hcompact : IsCompact (Sigma.fst ⁻¹' {Z} : Set (Xtilde Y)) := by
    rw [hrange]
    exact isCompact_range continuous_sigmaMk
  refine ⟨Sigma.fst ⁻¹' {Z}, ⟨hUo, rfl⟩, ?_⟩
  rw [hUc.closure_eq]
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcompact⟩

/-- Engelking 3.3.23. A quotient image of a k-space onto a Hausdorff space is a k-space. The
hypotheses are: `X` is a k-space, `Y` is Hausdorff, and `f : X → Y` is a quotient mapping onto `Y`. -/
theorem isKSpace_of_quotient_image_of_isKSpace {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] [T2Space Y] (hX : IsKSpace X) (f : X → Y)
    (hf : IsQuotientMapping f) : IsKSpace Y := by
  obtain ⟨hfc, hfq⟩ := isQuotientMapping_iff.1 hf
  -- The sum over the non-empty compact subspaces of `Y` is the locally compact witness.
  have hsing : ∀ y : Y, ({y} : Set Y) ∈ nonemptyCompactFamily Y := fun y =>
    ⟨Set.singleton_nonempty y, isCompactSpace_iff.2 ⟨inferInstance,
      isCompact_iff_compactSpace.1 isCompact_singleton⟩⟩
  have hsurj : Function.Surjective (Xtilde.fold Y) := fun y =>
    ⟨⟨⟨{y}, hsing y⟩, ⟨y, rfl⟩⟩, rfl⟩
  -- Open sets of `Y` are detected on the compact pieces, using the k-space property of `X`.
  have hopen : ∀ U : Set Y, IsOpen (Xtilde.fold Y ⁻¹' U) ↔ IsOpen U := by
    intro U
    refine ⟨fun hU => ?_, fun hU => (Xtilde.continuous_fold Y).isOpen_preimage U hU⟩
    have hcomp : ∀ L : Set Y, IsCompact L → IsOpen (Subtype.val ⁻¹' U : Set ↥L) := by
      intro L hL
      rcases L.eq_empty_or_nonempty with h | hne
      · subst h
        convert isOpen_empty
        ext x
        exact x.2.elim
      · have hZ : L ∈ nonemptyCompactFamily Y :=
          ⟨hne, isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hL⟩⟩
        have hcont : Continuous (fun p : ↥L => (⟨⟨L, hZ⟩, p⟩ : Xtilde Y)) :=
          continuous_sigmaMk (σ := fun Z : nonemptyCompactFamily Y => ↥Z.1) (i := ⟨L, hZ⟩)
        exact hcont.isOpen_preimage _ hU
    have hLX : ∀ L : Set X, IsCompact L → IsOpen (Subtype.val ⁻¹' (f ⁻¹' U) : Set ↥L) := by
      intro L hL
      have hφ : Continuous (fun x : ↥L => (⟨f x, mem_image_of_mem f x.2⟩ : ↥(f '' L))) :=
        (hfc.comp continuous_subtype_val).subtype_mk _
      exact (hcomp (f '' L) (hL.image hfc)).preimage hφ
    exact hfq.isCoinducing.isOpen_preimage.1 (isOpen_of_isKSpace_of_compact hX (f ⁻¹' U) hLX)
  refine ⟨inferInstance, Xtilde Y, inferInstance, Xtilde.fold Y,
    isLocallyCompactSpace_xtilde Y, isQuotientMapping_iff.2 ⟨Xtilde.continuous_fold Y, ?_⟩⟩
  exact ⟨IsCoinducing.of_isOpen_preimage_iff_isOpen hopen, hsurj⟩

end Engelking
