import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_2.I8_2_6
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: for a compact space `X`, every entourage `V̂` of uniform convergence is one of the sets of formula (3)
(take `Z = X`, which is compact), and conversely each such set contains some `V̂`. Hence the uniformity of uniform
convergence and the uniformity of uniform convergence on compacta coincide. -/
private theorem uniformityOfUniformConvergence_eq_compactConvergence {X : Type u} [TopologicalSpace X]
    [CompactSpace X] {Y : Type u} [TopologicalSpace Y] (U : Set (Set (Y × Y))) :
    uniformityOfUniformConvergence (X := X) U = uniformityOfCompactConvergence (X := X) U := by
  unfold uniformityOfUniformConvergence uniformityOfCompactConvergence uniformityOfBase
  ext V
  constructor
  · rintro ⟨hd, W, ⟨V₀, hV₀, rfl⟩, hWV⟩
    have hB : hatEntourage (X := X) V₀ ∈ compactaBase (X := X) U := by
      refine mem_compactaBase.2 ⟨V₀, hV₀, univ, isCompact_univ, ?_⟩
      ext p
      simp [hatEntourage]
    exact ⟨hd, _, hB, hWV⟩
  · rintro ⟨hd, B, hB, hBV⟩
    obtain ⟨V₀, hV₀, _, -, rfl⟩ := mem_compactaBase.1 hB
    refine ⟨hd, hatEntourage (X := X) V₀, ⟨V₀, hV₀, rfl⟩, ?_⟩
    intro p hp
    exact hBV fun x _ => hp x

/-- Engelking 8.2.7. For a compact space `X` and a uniform space `(Y, 𝒰)` whose uniformity induces the
topology of `Y`, the topology on `Y^X = C(X, Y)` induced by the uniformity of uniform convergence `𝒰̂`
is the compact-open topology. -/
theorem topOfUniformity_uniformityOfUniformConvergence_eq_compactOpen
    {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X)
    {Y : Type u} [TopologicalSpace Y] {U : Set (Set (Y × Y))} (hU : IsUniformityOnSpace Y U) :
    topOfUniformity (uniformityOfUniformConvergence (X := X) U)
        (isUniformity_uniformityOfUniformConvergence (X := X) hU.1) =
      ContinuousMap.compactOpen := by
  have : T2Space X := hX.1
  have : CompactSpace X := hX.2
  have h := topOfUniformity_compactConvergence_eq_compactOpen (X := X) hU.1 hU.2
  have key : ∀ (S : Set (Set (C(X, Y) × C(X, Y)))) (hS : IsUniformity S),
      S = uniformityOfCompactConvergence (X := X) U →
        topOfUniformity S hS = ContinuousMap.compactOpen := by
    rintro S hS rfl
    exact h
  exact key _ _ (uniformityOfUniformConvergence_eq_compactConvergence (X := X) U)

/-- Engelking 8.2.7. For a compact space `X`, the topology on `Y^X = C(X, Y)` induced by the uniformity of
uniform convergence `𝒰̂` depends only on the topology that the uniformity `𝒰` induces on `Y`: two uniformities
`𝒰` and `𝒱` on `Y`, each inducing the topology of `Y`, give the same topology on `Y^X`. -/
theorem topOfUniformity_uniformityOfUniformConvergence_eq_of_inducedBy
    {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X)
    {Y : Type u} [TopologicalSpace Y] {U V : Set (Set (Y × Y))}
    (hU : IsUniformityOnSpace Y U) (hV : IsUniformityOnSpace Y V) :
    topOfUniformity (uniformityOfUniformConvergence (X := X) U)
        (isUniformity_uniformityOfUniformConvergence (X := X) hU.1) =
      topOfUniformity (uniformityOfUniformConvergence (X := X) V)
        (isUniformity_uniformityOfUniformConvergence (X := X) hV.1) := by
  exact (topOfUniformity_uniformityOfUniformConvergence_eq_compactOpen hX hU).trans
    (topOfUniformity_uniformityOfUniformConvergence_eq_compactOpen hX hV).symm

end Engelking
