import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_21
import Engelking.Ch3.S3_4.I3_4_3
import Engelking.Ch3.S3_4.I3_4_7
open Set Topology
namespace Engelking

universe u

/-- If `Z × X` is a `k`-space, then every continuous map `g : Z → C(X, Y)` is the exponential
image of a continuous map on `Z × X`. The map `(z, x) ↦ g z x` is continuous: by 3.3.21 it
suffices to check its restriction to each compact `C`, and such a restriction lives on
`Z × X₀` with `X₀` the (compact) projection of `C` to `X`, where it is the uncurrying of a
continuous family of maps. -/
private lemma curry_surjective_of_isKSpace {Z X Y : Type u} [TopologicalSpace Z]
    [TopologicalSpace X] [TopologicalSpace Y] (hZX : IsKSpace (Z × X)) :
    Function.Surjective (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
  intro g
  let f : Z × X → Y := fun p => g p.1 p.2
  have hf : Continuous f := by
    rcases isEmpty_or_nonempty Z with hZe | hZn
    · exact continuous_of_discreteTopology
    obtain ⟨z0⟩ := hZn
    have hT2 : T2Space (Z × X) := hZX.1
    have hT2X : T2Space X := (isEmbedding_prodMkRight z0).t2Space
    rw [continuous_iff_forall_compact_restrict_continuous hZX]
    intro C hC
    obtain ⟨-, hC'⟩ := hC
    have hCc : IsCompact C := isCompact_iff_compactSpace.2 hC'
    have hX0c : IsCompact (Prod.snd '' C) := hCc.image continuous_snd
    have : CompactSpace (Prod.snd '' C : Set X) := isCompact_iff_compactSpace.1 hX0c
    let G : C(Z, C((Prod.snd '' C : Set X), Y)) :=
      ⟨fun z => (g z).restrict (Prod.snd '' C),
        (ContinuousMap.continuous_restrict (Prod.snd '' C)).comp g.continuous⟩
    have hG := ContinuousMap.continuous_uncurry_of_continuous G
    have h1 : Continuous (fun p : C =>
        ((p.1.1, ⟨p.1.2, mem_image_of_mem Prod.snd p.2⟩) : Z × (Prod.snd '' C : Set X))) :=
      (continuous_fst.comp continuous_subtype_val).prodMk
        (Continuous.subtype_mk (continuous_snd.comp continuous_subtype_val)
          (fun p => mem_image_of_mem Prod.snd p.2))
    exact hG.comp h1
  refine ⟨⟨f, hf⟩, ?_⟩
  ext z x
  rfl

/-- Engelking 3.4.9. If the product `Z × X` is a k-space, then for every space `Y` the exponential
mapping `Λ : Y^(Z × X) → (Y^X)^Z` (Mathlib's `ContinuousMap.curry`, with the compact-open topologies
on all function spaces) is a homeomorphism. -/
theorem isHomeomorphism_curry_of_isKSpace_prod
    (Z X Y : Type u) [TopologicalSpace Z] [TopologicalSpace X] [TopologicalSpace Y]
    (hZX : IsKSpace (Z × X)) :
    IsHomeomorphism (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
  classical
  have hsurj := curry_surjective_of_isKSpace (Y := Y) hZX
  rw [isHomeomorphism_iff]
  by_cases hne : Nonempty Z ∧ Nonempty X
  · obtain ⟨⟨z0⟩, ⟨x0⟩⟩ := hne
    have hT2 : T2Space (Z × X) := hZX.1
    have : T2Space Z := (isEmbedding_prodMkLeft x0).t2Space
    have : T2Space X := (isEmbedding_prodMkRight z0).t2Space
    exact isHomeomorph_iff_isEmbedding_surjective.2 ⟨isEmbedding_curry_compactOpen, hsurj⟩
  · have hempty : IsEmpty (Z × X) := by
      rw [not_and_or, not_nonempty_iff, not_nonempty_iff] at hne
      rcases hne with h | h
      · exact isEmpty_prod.2 (Or.inl h)
      · exact isEmpty_prod.2 (Or.inr h)
    have : Subsingleton C(Z × X, Y) :=
      ⟨fun f g => ContinuousMap.ext fun p => isEmptyElim p⟩
    have : Subsingleton C(Z, C(X, Y)) := by
      rw [not_and_or, not_nonempty_iff, not_nonempty_iff] at hne
      rcases hne with h | h
      · exact ⟨fun f g => ContinuousMap.ext fun z => isEmptyElim z⟩
      · exact ⟨fun f g => ContinuousMap.ext fun z =>
          ContinuousMap.ext fun x => isEmptyElim x⟩
    exact ⟨continuous_of_discreteTopology, fun _ _ => isOpen_discrete _,
      fun a b _ => Subsingleton.elim a b, hsurj⟩

end Engelking
