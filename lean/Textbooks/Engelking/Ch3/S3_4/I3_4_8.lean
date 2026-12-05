import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_4.I3_4_3
import Engelking.Ch3.S3_4.I3_4_7
open Set Topology
namespace Engelking

universe u

/-- Helper: a space in which every point has an open neighbourhood with Hausdorff compact closure is
Hausdorff. If `x ≠ y` and `y` lies in the closure `K` of a neighbourhood `U` of `x`, separate `x`
and `y` inside the Hausdorff space `K`; the traces of the separating open sets on `U` and on the
second set are then disjoint in `X`. If `y ∉ K`, the complement of `K` does the job. -/
private theorem t2Space_of_isLocallyCompact {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) : T2Space X := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨U, ⟨hUo, hxU⟩, hK⟩ := hX x
  rw [isCompactSpace_iff] at hK
  obtain ⟨hT2K, _⟩ := hK
  by_cases hyK : y ∈ closure U
  · have hne : (⟨x, subset_closure hxU⟩ : closure U) ≠ ⟨y, hyK⟩ :=
      fun h => hxy (congrArg Subtype.val h)
    obtain ⟨V, W, hV, hW, hxV, hyW, hVW⟩ := t2_separation hne
    obtain ⟨G, hG, rfl⟩ := isOpen_induced_iff.1 hV
    obtain ⟨H, hH, rfl⟩ := isOpen_induced_iff.1 hW
    refine ⟨G ∩ U, H, hG.inter hUo, hH, ⟨hxV, hxU⟩, hyW, ?_⟩
    rw [Set.disjoint_left]
    rintro z ⟨hzG, hzU⟩ hzH
    exact Set.disjoint_left.1 hVW (show (⟨z, subset_closure hzU⟩ : closure U) ∈
      Subtype.val ⁻¹' G from hzG) (show (⟨z, subset_closure hzU⟩ : closure U) ∈
      Subtype.val ⁻¹' H from hzH)
  · refine ⟨U, (closure U)ᶜ, hUo, isClosed_closure.isOpen_compl, hxU, hyK, ?_⟩
    rw [Set.disjoint_left]
    intro z hzU hzc
    exact hzc (subset_closure hzU)

/-- Engelking 3.4.8. For spaces `Y`, `Z` and `X`, with `Z` Hausdorff and `X` locally compact, the
exponential mapping `Λ : Y^(Z × X) → (Y^X)^Z` is a homeomorphism when all function spaces carry the
compact-open topology. Here `Λ` is Mathlib's `ContinuousMap.curry` and the function spaces are
`C(·, ·)` with their default compact-open topology. -/
theorem isHomeomorph_curry_of_t2Space_of_isLocallyCompactSpace
    (Y Z X : Type u) [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace X]
    [T2Space Z] (hX : IsLocallyCompactSpace X) :
    IsHomeomorph (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
  -- The book's route: Theorem 3.4.7 gives that `Λ` is an embedding (this needs `X` Hausdorff,
  -- which the local-compactness hypothesis provides); surjectivity is by uncurrying, which is
  -- continuous because `X` is locally compact.
  have : T2Space X := t2Space_of_isLocallyCompact hX
  have : LocallyCompactSpace X := (isLocallyCompactSpace_iff_locallyCompactSpace).1 hX
  rw [isHomeomorph_iff_isEmbedding_surjective]
  refine ⟨isEmbedding_curry_compactOpen, fun F => ⟨ContinuousMap.uncurry F, ?_⟩⟩
  exact ContinuousMap.ext fun z => ContinuousMap.ext fun x => rfl

end Engelking
