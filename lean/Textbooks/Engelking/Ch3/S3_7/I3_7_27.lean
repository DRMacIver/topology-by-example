import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_11
open Set Topology
namespace Engelking

universe u

/-- Index family for the diagonal: the coordinate `false` carries `Y` and the coordinate `true`
carries `Z`. The index type is `ULift Bool` so that it lives in the universe `u`. -/
private def pairFam (Y Z : Type u) (s : ULift.{u} Bool) : Type u :=
  cond s.down Z Y

private instance pairFam_top (Y Z : Type u) [TopologicalSpace Y] [TopologicalSpace Z]
    (s : ULift.{u} Bool) : TopologicalSpace (pairFam Y Z s) := by
  obtain ⟨b⟩ := s
  cases b
  · exact inferInstanceAs (TopologicalSpace Y)
  · exact inferInstanceAs (TopologicalSpace Z)

/-- The mappings `f` (into `Y`) and `g` (into `Z`) packaged as one family over `ULift Bool`. -/
private def pairMap {X Y Z : Type u} (f : X → Y) (g : X → Z) (s : ULift.{u} Bool) :
    X → pairFam Y Z s :=
  match s with
  | ⟨false⟩ => f
  | ⟨true⟩ => g

/-- Engelking 3.7.27. Let `P` be a topological property that is hereditary with respect to closed
subsets and finitely multiplicative. If a space `X` admits a one-to-one continuous map into a
Hausdorff space `Y` with `P`, and a perfect map onto a space `Z` with `P`, then `X` has `P`. -/
theorem hasProperty_of_injective_into_t2_and_perfect_image {P : SpaceProperty.{u}}
    (hP : IsTopologicalProperty P) (hHer : IsHereditaryWrtClosed P)
    (hMul : IsFinitelyMultiplicative P)
    (X Y Z : Type u) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : X → Z}
    (hf : Continuous f) (hfinj : Function.Injective f)
    (hYHaus : T2Space Y) (hYP : P Y)
    (hg : IsPerfectMapping g) (hZP : P Z) :
    P X := by
  -- The diagonal of `f` and `g` is perfect by 3.7.11, since `g` is perfect and `Y` is Hausdorff.
  have hfam : ∀ s, Continuous (pairMap f g s) := by
    intro s
    obtain ⟨b⟩ := s
    cases b
    · exact hf
    · exact hg.continuous
  have hex : ∃ s₀ : ULift.{u} Bool, IsPerfectMapping (pairMap f g s₀) ∧
      ∀ s : ULift.{u} Bool, s ≠ s₀ → T2Space (pairFam Y Z s) := by
    refine ⟨⟨true⟩, hg, ?_⟩
    intro s hs
    obtain ⟨b⟩ := s
    cases b
    · exact hYHaus
    · exact absurd rfl hs
  have hperf := isPerfectMapping_diagonalMap_of_exists_perfect hfam hex
  have hDproper : IsProperMap (diagonalMap (pairMap f g)) :=
    (isPerfectMapping_iff_isProperMap.1 hperf).2
  -- The diagonal is injective because its `false` coordinate is `f`.
  have hDinj : Function.Injective (diagonalMap (pairMap f g)) := by
    intro x x' h
    exact hfinj (congrFun h ⟨false⟩)
  have hDemb : IsClosedEmbedding (diagonalMap (pairMap f g)) :=
    IsClosedEmbedding.of_continuous_injective_isClosedMap (continuous_pi hfam) hDinj
      hDproper.isClosedMap
  -- The finite product of the spaces `Y` and `Z` has `P`.
  have hfamP : ∀ s, P (pairFam Y Z s) := by
    intro s
    obtain ⟨b⟩ := s
    cases b
    · exact hYP
    · exact hZP
  have hprod : P (∀ s, pairFam Y Z s) := hMul (ULift.{u} Bool) (pairFam Y Z) inferInstance hfamP
  -- The image of `X` is a closed subspace of this product, hence has `P`.
  have hclosed : IsClosed (Set.range (diagonalMap (pairMap f g))) := hDemb.isClosed_range
  have hPR : P (Set.range (diagonalMap (pairMap f g))) :=
    hHer (∀ s, pairFam Y Z s) hprod _ hclosed
  have hEq : Homeomorphic X (Set.range (diagonalMap (pairMap f g))) :=
    homeomorphic_iff_nonempty.2 ⟨hDemb.isEmbedding.toHomeomorph⟩
  exact (isTopologicalProperty_iff.1 hP X _ hEq).2 hPR

end Engelking
