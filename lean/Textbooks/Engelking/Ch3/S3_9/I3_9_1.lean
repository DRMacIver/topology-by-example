import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_5.I3_5_6
import Engelking.Ch3.S3_5.I3_5_7
import Engelking.Ch3.S3_6.I3_6_1
open Set Topology
namespace Engelking

universe u

/-- The restriction of `f` to the range of `K₁.c` is a homeomorphism onto the range of `K₂.c`
(the same argument as in the proof of 3.5.7). -/
private lemma restrict_isHomeomorphism_range {X : Type u} [TopologicalSpace X] (K₁ K₂ : Compactification X)
    (f : K₁.Y → K₂.Y) (hr : f '' Set.range K₁.c = Set.range K₂.c) (hf : f ∘ K₁.c = K₂.c) :
    IsHomeomorphism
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

/-- A point of `K₁.Y` lies in the remainder of `K₁` exactly when its image under a map `f` over `X`
lies in the remainder of `K₂`. This is the preimage form of 3.5.7. -/
private lemma mem_remainder_iff_of_map {X : Type u} [TopologicalSpace X] (K₁ K₂ : Compactification X)
    (f : K₁.Y → K₂.Y) (hf_cont : Continuous f) (hf : f ∘ K₁.c = K₂.c) (x : K₁.Y) :
    x ∈ K₁.remainder ↔ f x ∈ K₂.remainder := by
  have hr : f '' Set.range K₁.c = Set.range K₂.c := by
    rw [← Set.range_comp, hf]
  have hdisj := image_compl_inter_image_eq_empty_of_dense_of_isHomeomorphism_restrict
    K₁.dense hf_cont (restrict_isHomeomorphism_range K₁ K₂ f hr hf)
  constructor
  · intro hx
    have hx' : x ∉ Set.range K₁.c := hx
    show f x ∉ Set.range K₂.c
    intro hy
    have hmem : f x ∈ f '' (Set.range K₁.c)ᶜ ∩ f '' Set.range K₁.c :=
      ⟨Set.mem_image_of_mem f hx, by rw [hr]; exact hy⟩
    rw [hdisj] at hmem
    simp at hmem
  · intro hy
    have hy' : f x ∉ Set.range K₂.c := hy
    show x ∉ Set.range K₁.c
    rintro ⟨a, rfl⟩
    exact hy' ⟨a, (congrFun hf a).symm⟩

/-- Engelking 3.9.1. For a Tychonoff space `X`, the following are equivalent:
(i) the remainder of every compactification of `X` is an `F_σ`-set; (ii) the remainder of the Stone–Čech
compactification `βX` is an `F_σ`-set; (iii) the remainder of some compactification of `X` is an `F_σ`-set.
Stated as a list of three propositions in `List.TFAE` form. -/
theorem tfae_isFsigma_remainder {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    List.TFAE
      [ ∀ K : Compactification X, IsFsigma K.remainder,
        IsFsigma (betaCompactification X hX).remainder,
        ∃ K : Compactification X, IsFsigma K.remainder ] := by
  -- Maximality of `βX`: every compactification `K` receives a map `f : βX → K` with `f ∘ β = K.c`.
  have hext : ∀ K : Compactification X, ∃ f : (betaCompactification X hX).Y → K.Y,
      Continuous f ∧ f ∘ (betaCompactification X hX).c = K.c := by
    intro K
    obtain ⟨F, hF, hFc⟩ :=
      exists_continuous_extension_betaCompactification hX K.isCompactSpace_Y K.c K.isEmbedding.continuous
    exact ⟨F, hF, funext hFc⟩
  tfae_have 1 → 2 := fun h => h (betaCompactification X hX)
  tfae_have 2 → 3 := fun h => ⟨betaCompactification X hX, h⟩
  tfae_have 3 → 2 := by
    rintro ⟨K₀, hK₀⟩
    unfold IsFsigma at hK₀
    obtain ⟨F, hFc, hFu⟩ := hK₀
    obtain ⟨f, hf, hfc⟩ := hext K₀
    have key : ∀ x, x ∈ (betaCompactification X hX).remainder ↔ f x ∈ K₀.remainder :=
      fun x => mem_remainder_iff_of_map _ K₀ f hf hfc x
    unfold IsFsigma
    refine ⟨fun n => f ⁻¹' F n, fun n => (hFc n).preimage hf, ?_⟩
    ext x
    rw [key x, hFu]
    simp
  tfae_have 2 → 1 := by
    intro h K
    unfold IsFsigma at h ⊢
    obtain ⟨G, hGc, hGu⟩ := h
    obtain ⟨f, hf, hfc⟩ := hext K
    refine ⟨fun n => f '' G n, fun n => ((hGc n).isCompact.image hf).isClosed, ?_⟩
    rw [← compactification_image_remainder_eq X (betaCompactification X hX) K f hf hfc, hGu,
      Set.image_iUnion]
  tfae_finish

end Engelking
