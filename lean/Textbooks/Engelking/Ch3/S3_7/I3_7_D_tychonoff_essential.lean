import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_26
import Engelking.Ch3.S3_7.I3_7_D_separation_axioms_not_inverse
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.tychonoff-essential: the Tychonoff property is hereditary with respect to closed
subsets: every closed subspace of a Tychonoff space is Tychonoff. -/
theorem isHereditaryWrtClosed_isTychonoff :
    IsHereditaryWrtClosed (fun (X : Type u) [TopologicalSpace X] => IsTychonoff X) := by
  intro X _ hX M _
  -- A subspace of a completely regular space is completely regular, and `T1` passes to subspaces.
  rw [isTychonoff_iff] at hX ⊢
  obtain ⟨_, _⟩ := hX
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.7.D.tychonoff-essential: the Tychonoff property is invariant under Cartesian
multiplication by a compact space: if `K` is compact and `Y` is Tychonoff, then `K × Y` is Tychonoff. -/
theorem isTychonoff_prod_of_isCompactSpace (K Y : Type u) [TopologicalSpace K] [TopologicalSpace Y]
    (hK : IsCompactSpace K) (hY : IsTychonoff Y) :
    IsTychonoff (K × Y) := by
  obtain ⟨hT2, hKc⟩ := hK
  rw [isTychonoff_iff] at hY ⊢
  obtain ⟨hY1, hYr⟩ := hY
  have : T2Space K := hT2
  have : CompactSpace K := hKc
  have : T1Space Y := hY1
  have : CompletelyRegularSpace Y := hYr
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.7.D.tychonoff-essential: the Tychonoff property is not an inverse invariant of perfect
mappings. That is, there is a perfect mapping onto a Tychonoff space whose domain is not Tychonoff. The book gives
no argument here. It cites the counterexample elsewhere (Problem 3.12.20(e), Example 5.1.40), so it is the `Cited`
hypothesis of 3.7.D.separation-axioms-not-inverse (D4). -/
theorem not_isInverseInvariantOf_isTychonoff_perfectMappingClass
    (h : Cited.tychonoff_not_inverse_invariant_of_perfect.{u}) :
    ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsTychonoff X) perfectMappingClass :=
  h

end Engelking
