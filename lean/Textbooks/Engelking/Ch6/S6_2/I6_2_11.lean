import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_2.I6_2_4
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.11. Hereditary disconnectedness passes to every subspace. -/
theorem totallyDisconnectedSpace_subtype_of_totallyDisconnectedSpace {X : Type u} [TopologicalSpace X]
    (hX : TotallyDisconnectedSpace X) (M : Set X) :
    TotallyDisconnectedSpace ↥M := by
  have :=hX
  infer_instance

/-- Engelking 6.2.11. Zero-dimensionality passes to every non-empty subspace. -/
theorem isZeroDimensional_subtype_of_isZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsZeroDimensional X) (M : Set X) (hM : M.Nonempty) :
    IsZeroDimensional ↥M := by
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hX
  have :=ht1
  have :=hZ
  refine isZeroDimensional_iff.2 ⟨hM.to_subtype, inferInstance, ?_⟩
  refine ZeroDimensionalSpace.of_isTopologicalBasis
    (u := (preimage Subtype.val) '' {s : Set X | IsClopen s}) ?_ ?_
  · rintro _ ⟨C, hC, rfl⟩
    exact hC.preimage continuous_subtype_val
  · exact Topology.IsInducing.subtypeVal.isTopologicalBasis isTopologicalBasis_isClopen

/-- Engelking 6.2.11. If a strongly zero-dimensional space `X` has a non-empty subspace `M` such that every
continuous map from `M` to the unit interval extends continuously over `X`, then `M` is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_subtype_of_extendable {X : Type u} [TopologicalSpace X]
    (hX : IsStronglyZeroDimensional X) (M : Set X) (hM : M.Nonempty)
    (hext : ∀ f : ↥M → unitInterval, Continuous f → IsContinuouslyExtendable M f) :
    IsStronglyZeroDimensional ↥M := by
  have hXne : Nonempty X := hX.1
  have hXT : IsTychonoff X := hX.2.1
  have hXsep := (isStronglyZeroDimensional_iff_clopen_between hXne hXT).1 hX
  have hMne : Nonempty ↥M := hM.to_subtype
  have hMT : IsTychonoff ↥M := by
    obtain ⟨h1, h2⟩ := isTychonoff_iff.1 hXT
    have :=h1
    have :=h2
    exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  refine (isStronglyZeroDimensional_iff_clopen_between hMne hMT).2 ?_
  intro A B hAB
  obtain ⟨f, hfc, hf0, hf1⟩ := hAB
  obtain ⟨F, hF, hFM⟩ := hext f hfc
  have hFA : CompletelySeparated (Subtype.val '' A) (Subtype.val '' B) := by
    refine ⟨F, hF, ?_, ?_⟩
    · rintro _ ⟨a, ha, rfl⟩
      have h := congrFun hFM a
      rw [Set.domRestrict_apply] at h
      rw [h]
      exact hf0 a ha
    · rintro _ ⟨b, hb, rfl⟩
      have h := congrFun hFM b
      rw [Set.domRestrict_apply] at h
      rw [h]
      exact hf1 b hb
  obtain ⟨U, hUc, hAU, hUB⟩ := hXsep _ _ hFA
  refine ⟨Subtype.val ⁻¹' U, hUc.preimage continuous_subtype_val, ?_, ?_⟩
  · intro a ha
    exact hAU ⟨a, ha, rfl⟩
  · intro a ha haB
    exact hUB ha ⟨a, haB, rfl⟩

/-- Engelking 6.2.11. In a normal space, a strongly zero-dimensional space has the property that each of its
non-empty closed subspaces is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_subtype_of_isClosed_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hN : IsNormalSpace X) (hX : IsStronglyZeroDimensional X) (M : Set X) (hMc : IsClosed M)
    (hM : M.Nonempty) :
    IsStronglyZeroDimensional ↥M := by
  have :=(isNormalSpace_iff.1 hN).2
  refine isStronglyZeroDimensional_subtype_of_extendable hX M hM ?_
  intro f hf
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq (X := X) hMc ⟨f, hf⟩
  refine ⟨g, g.continuous, ?_⟩
  funext x
  have h := DFunLike.congr_fun hg x
  simpa [Set.domRestrict_apply] using h

end Engelking
