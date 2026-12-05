import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_3.I8_3_12
import Engelking.Ch8.S8_3.I8_3_16
open Set Topology
namespace Engelking

universe u v

/-- Auxiliary: uniform continuity for two uniformities possibly living in different universes, read through the
Mathlib uniform structures (the glossary bridge `isUniformlyContinuous_iff` forces one universe). -/
private theorem isUniformlyContinuous_iff_uniformContinuous {X : Type u} {Y : Type v} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V) {f : X → Y} :
    IsUniformlyContinuous U V f ↔ @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f := by
  rw [@uniformContinuous_def X Y hU.uniformSpace hV.uniformSpace, hU.uniformity_eq, hV.uniformity_eq]
  constructor
  · intro h r hr
    obtain ⟨W, hW, hWr⟩ := (hV.mem_filter_iff).1 hr
    obtain ⟨W', hW', hW'f⟩ := h W hW
    exact Filter.mem_of_superset ((hU.mem_filter_iff).2 ⟨W', hW', subset_rfl⟩)
      fun p hp => hWr (hW'f p.1 p.2 hp)
  · intro h W hW
    obtain ⟨W', hW', hW'f⟩ := (hU.mem_filter_iff).1 (h W ((hV.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩))
    exact ⟨W', hW', fun x x' hx => hW'f hx⟩

/-- Auxiliary: the subspace uniformity of `A ⊆ Y` has the Mathlib subtype uniform structure. -/
private theorem uniformSpace_subspace_eq {Y : Type v} {V : Set (Set (Y × Y))} (hV : IsUniformity V) (A : Set Y) :
    (isUniformity_subspaceUniformity hV A).uniformSpace =
      @instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace :=
  UniformSpace.ext ((isUniformity_subspaceUniformity hV A).uniformity_eq.trans
    (uniformity_subspaceUniformity_eq hV A).symm)

/-- Auxiliary: uniform continuity of a map into a subspace `A ⊆ Y`, read through the Mathlib subtype structure. -/
private theorem isUniformlyContinuous_into_subspace_iff {X : Type u} {Y : Type v} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V) (A : Set Y) (f : X → A) :
    IsUniformlyContinuous U (subspaceUniformity V A) f ↔
      @UniformContinuous X A hU.uniformSpace (@instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace) f := by
  have h := isUniformlyContinuous_iff_uniformContinuous hU (isUniformity_subspaceUniformity hV A) (f := f)
  rw [uniformSpace_subspace_eq hV A] at h
  exact h

/-- Auxiliary: uniform continuity of a map out of a subspace `A ⊆ Y`, read through the Mathlib subtype structure. -/
private theorem isUniformlyContinuous_from_subspace_iff {X : Type u} {Y : Type v} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V) (A : Set Y) (g : A → X) :
    IsUniformlyContinuous (subspaceUniformity V A) U g ↔
      @UniformContinuous A X (@instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace) hU.uniformSpace g := by
  have h := isUniformlyContinuous_iff_uniformContinuous (isUniformity_subspaceUniformity hV A) hU (f := g)
  rw [uniformSpace_subspace_eq hV A] at h
  exact h

/-- Auxiliary: if `(X, 𝒰)` is uniformly isomorphic to a dense subspace `A` of `(Y, 𝒱)`, then `𝒱` is totally bounded
exactly when `𝒰` is. The forward direction pulls total boundedness of `Y` back to `A` and then maps it onto `X`;
the backward direction pushes total boundedness of `X` onto `A`, passes to `Y` and takes closures. -/
private theorem isTotallyBoundedUniform_iff_of_isUniformIsomorphism {X : Type u} {Y : Type v}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V)
    (A : Set Y) (hAd : IsUniformDense V A) (f : X → A) (g : A → X)
    (hlf : Function.LeftInverse g f) (hrf : Function.RightInverse g f)
    (hf : IsUniformlyContinuous U (subspaceUniformity V A) f)
    (hg : IsUniformlyContinuous (subspaceUniformity V A) U g) :
    IsTotallyBoundedUniform V ↔ IsTotallyBoundedUniform U := by
  let : UniformSpace X := hU.uniformSpace
  let : UniformSpace Y := hV.uniformSpace
  have hfc : UniformContinuous f := (isUniformlyContinuous_into_subspace_iff hU hV A f).1 hf
  have hgc : UniformContinuous g := (isUniformlyContinuous_from_subspace_iff hU hV A g).1 hg
  rw [isTotallyBoundedUniform_iff hU, isTotallyBoundedUniform_iff hV]
  constructor
  · intro hY
    have hA : TotallyBounded (univ : Set A) := by
      have := totallyBounded_preimage (isUniformInducing_val A) hY
      simpa using this
    have hX : TotallyBounded (g '' univ) := hA.image hgc
    rwa [Set.image_univ_of_surjective hlf.surjective] at hX
  · intro hX
    have hA : TotallyBounded (f '' univ) := hX.image hfc
    rw [Set.image_univ_of_surjective hrf.surjective] at hA
    have hAY : TotallyBounded (Subtype.val '' (univ : Set A)) :=
      (totallyBounded_image_iff (isUniformInducing_val A)).2 hA
    rw [Set.image_univ, Subtype.range_coe] at hAY
    have hcl : TotallyBounded (closure A) := hAY.closure
    have hdense : closure A = univ := (isUniformDense_iff_dense hV).1 hAd |>.closure_eq
    rwa [hdense] at hcl

/-- Engelking 8.3.17. Let `(X, 𝒰)` be a uniform space and `(Y, 𝒱)` its completion in the sense of Theorem 8.3.12.
Then `(Y, 𝒱)` is compact if and only if `(X, 𝒰)` is totally bounded. -/
theorem isCompactUniform_completion_iff_isTotallyBoundedUniform {X : Type u} {Y : Type v}
    (U : Set (Set (X × X))) (V : Set (Set (Y × Y))) (hc : IsUniformCompletion U V) :
    IsCompactUniform V ↔ IsTotallyBoundedUniform U := by
  obtain ⟨hU, hV, hcV, A, hAd, f, g, hlf, hrf, hf, hg⟩ := hc
  rw [isCompactUniform_iff_isTotallyBoundedUniform_and_isCompleteUniform V hV]
  have key := isTotallyBoundedUniform_iff_of_isUniformIsomorphism hU hV A hAd f g hlf hrf hf hg
  constructor
  · exact fun h => key.1 h.1
  · intro h
    exact ⟨key.2 h, hcV⟩

end Engelking
