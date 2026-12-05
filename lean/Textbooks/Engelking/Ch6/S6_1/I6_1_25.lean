import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_23
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.25. Let `A` be a closed, non-empty, proper subset of a continuum `X`. Then every
component of the subspace `A` meets the boundary `Fr A` of `A` in `X`. -/
theorem component_inter_frontier_nonempty {X : Type u} [TopologicalSpace X] (hX : IsContinuum X)
    {A : Set X} (hA : IsClosed A) (hne : A.Nonempty) (hproper : A ≠ univ) :
    ∀ C ∈ Set.range (fun x : ↥A => connectedComponent x),
      ((Subtype.val '' C) ∩ frontier A).Nonempty := by
  -- Non-emptiness of `A` is already witnessed by the point `x`, so `hne` is not needed.
  have _hAne := hne
  rintro C ⟨x, rfl⟩
  obtain ⟨hT2, hCS, hPC⟩ := isContinuum_iff.1 hX
  -- `A` is compact, so the subspace `A` is a compact space in Engelking's sense.
  have hAc : IsCompact A := hA.isCompact
  have : CompactSpace A := isCompact_iff_compactSpace.1 hAc
  have hAE : Engelking.IsCompactSpace A := ⟨inferInstance, inferInstance⟩
  -- By 6.1.23 in the compact space `A`, the component of `x` is its quasi-component.
  have hQ := connectedComponent_eq_quasiComponent_of_isCompactSpace hAE x
  by_contra hcon
  -- No point of the component of `x` lies in the frontier of `A`.
  have hdisj : ∀ y ∈ quasiComponent x, (y : X) ∉ frontier A := by
    intro y hy hfr
    rw [← hQ] at hy
    exact hcon ⟨(y : X), ⟨y, hy, rfl⟩, hfr⟩
  -- The frontier, viewed inside `A`, is closed and hence compact.
  have hFc : IsClosed (Subtype.val ⁻¹' frontier A : Set A) :=
    isClosed_frontier.preimage continuous_subtype_val
  -- The clopen sets of `A` containing `x` have intersection quasi-component, which misses
  -- the frontier; compactness gives a single clopen set `K ∋ x` missing the frontier.
  have hsub : (⋂ s : {F : Set A // IsClopen F ∧ x ∈ F}, s.1) ⊆
      (Subtype.val ⁻¹' frontier A : Set A)ᶜ := by
    intro y hy hyF
    exact hdisj y (mem_quasiComponent.2 fun F hF hxF => mem_iInter.1 hy ⟨F, hF, hxF⟩) hyF
  obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace hFc.isOpen_compl hAE
    (fun s : {F : Set A // IsClopen F ∧ x ∈ F} => s.1) (fun s => s.2.1.isClosed) hsub
  have hKc : IsClopen (⋂ s ∈ T, s.1) :=
    isClopen_biInter_finset (f := fun s : {F : Set A // IsClopen F ∧ x ∈ F} => s.1)
      (fun s _ => s.2.1)
  have hxK : x ∈ ⋂ s ∈ T, s.1 := mem_iInter₂.2 fun s _ => s.2.2
  generalize hKdef : (⋂ s ∈ T, s.1) = K at hKc hxK hT
  -- `K` is open in `A`: `K = O ∩ A` for some open `O ⊆ X`.
  obtain ⟨O, hO, hOK⟩ := isOpen_induced_iff.1 hKc.isOpen
  -- Points of `K` avoid the frontier, so they lie in the interior of `A`.
  have himg : Subtype.val '' K = O ∩ interior A := by
    ext z
    constructor
    · rintro ⟨y, hy, rfl⟩
      have hyO : (y : X) ∈ O := by
        rw [← hOK] at hy
        exact hy
      have hyI : (y : X) ∈ interior A := by
        by_contra h
        have hyF : (y : X) ∈ frontier A := by
          rw [hA.frontier_eq]
          exact ⟨y.2, h⟩
        exact hT hy hyF
      exact ⟨hyO, hyI⟩
    · rintro ⟨hzO, hzI⟩
      have hzA : z ∈ A := interior_subset hzI
      have hmem : (⟨z, hzA⟩ : A) ∈ K := by
        rw [← hOK]
        exact hzO
      exact ⟨⟨z, hzA⟩, hmem, rfl⟩
  -- The image of `K` in `X` is compact, hence closed; it is open by the display above.
  have hWc : IsClopen (Subtype.val '' K : Set X) := by
    constructor
    · exact (hKc.isClosed.isCompact.image continuous_subtype_val).isClosed
    · rw [himg]
      exact hO.inter isOpen_interior
  -- `X` is connected and the image is non-empty (it contains `x`), so it is all of `X`.
  have hW : Subtype.val '' K = univ := by
    rcases isClopen_iff.1 hWc with h | h
    · exact absurd (mem_image_of_mem Subtype.val hxK) (by rw [h]; exact notMem_empty _)
    · exact h
  have hAu : A = univ := by
    apply eq_univ_of_forall
    intro z
    have hz : z ∈ Subtype.val '' K := by
      rw [hW]
      exact mem_univ z
    obtain ⟨y, _, rfl⟩ := hz
    exact y.2
  exact hproper hAu

end Engelking
