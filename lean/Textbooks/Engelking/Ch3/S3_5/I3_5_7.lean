import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_5.I3_5_6
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.5.7 (first equality). Let `c₁X` and `c₂X` be compactifications of `X`, and let `f : c₁X → c₂X` be
continuous with `f ∘ c₁ = c₂`. Then `f` maps `c₁(X)` onto `c₂(X)`. -/
theorem compactification_image_range_eq (X : Type u) [TopologicalSpace X] (K₁ K₂ : Compactification X)
    (f : K₁.Y → K₂.Y) (hf_cont : Continuous f) (hf : f ∘ K₁.c = K₂.c) :
    f '' Set.range K₁.c = Set.range K₂.c := by
  -- Continuity is not needed for this equality, so the hypothesis is only acknowledged here.
  have _hf_cont_unused := hf_cont
  rw [← Set.range_comp, hf]

/-- Engelking 3.5.7 (second equality). In the same setting, `f` maps the remainder `c₁X \ c₁(X)` onto the remainder
`c₂X \ c₂(X)`. The proof uses the first equality and Lemma 3.5.6 (the image of the complement of a dense subspace is
disjoint from the image of that subspace), applied to `c₁X`, its dense subspace `c₁(X)`, and the target `c₂X`. -/
theorem compactification_image_remainder_eq (X : Type u) [TopologicalSpace X] (K₁ K₂ : Compactification X)
    (f : K₁.Y → K₂.Y) (hf_cont : Continuous f) (hf : f ∘ K₁.c = K₂.c) :
    f '' K₁.remainder = K₂.remainder := by
  have hr : f '' Set.range K₁.c = Set.range K₂.c :=
    compactification_image_range_eq X K₁ K₂ f hf_cont hf
  -- `f` is onto: its image is compact, hence closed, and contains the dense set `c₂(X)`.
  have hsurj : Function.Surjective f := by
    have hclosed : IsClosed (f '' Set.univ) := (isCompact_univ.image hf_cont).isClosed
    have hsub : Set.range K₂.c ⊆ f '' Set.univ := by
      rw [← hr]
      exact Set.image_mono (Set.subset_univ _)
    have hcl : closure (Set.range K₂.c) ⊆ f '' Set.univ := closure_minimal hsub hclosed
    intro y
    have hy : y ∈ closure (Set.range K₂.c) := by
      rw [K₂.dense.closure_range]
      exact Set.mem_univ y
    obtain ⟨x, _, hx⟩ := hcl hy
    exact ⟨x, hx⟩
  -- The restriction of `f` to the dense set `c₁(X)` is a homeomorphism onto `c₂(X)`.
  have hHom : IsHomeomorphism
      (Set.MapsTo.restrict f (Set.range K₁.c) (f '' Set.range K₁.c) (mapsTo_image f _)) := by
    rw [isHomeomorphism_iff_exists_homeomorph]
    let e₁ : X ≃ₜ Set.range K₁.c := K₁.isEmbedding.toHomeomorph
    let e₂ : X ≃ₜ Set.range K₂.c := K₂.isEmbedding.toHomeomorph
    refine ⟨e₁.symm.trans (e₂.trans (Homeomorph.setCongr hr.symm)), ?_⟩
    funext x
    obtain ⟨_, a, rfl⟩ := x
    have h1 : e₁.symm ⟨K₁.c a, a, rfl⟩ = a := (e₁.symm_apply_eq).mpr rfl
    simp only [Homeomorph.trans_apply, h1, Homeomorph.setCongr]
    exact Subtype.ext (congrFun hf a).symm
  -- By Lemma 3.5.6, the image of the remainder misses `c₂(X)`.
  have hdisj := image_compl_inter_image_eq_empty_of_dense_of_isHomeomorphism_restrict
    K₁.dense hf_cont hHom
  unfold Compactification.remainder
  apply Set.Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩ hy
    have hmem : f x ∈ f '' (Set.range K₁.c)ᶜ ∩ f '' Set.range K₁.c :=
      ⟨⟨x, hx, rfl⟩, by rw [hr]; exact hy⟩
    rw [hdisj] at hmem
    simp at hmem
  · intro y hy
    obtain ⟨x, rfl⟩ := hsurj y
    refine ⟨x, ?_, rfl⟩
    intro hx
    apply hy
    rw [← hr]
    exact ⟨x, hx, rfl⟩

end Engelking
