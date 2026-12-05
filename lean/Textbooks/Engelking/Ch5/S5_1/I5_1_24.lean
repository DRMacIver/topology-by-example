import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.24. In a Lindelöf space, a locally finite indexed family of nonempty sets has a
countable index set. -/
theorem countable_index_of_locallyFiniteFamily_of_isLindelofSpace
    {X : Type u} [TopologicalSpace X] {S : Type u} (hX : IsLindelofSpace X)
    {A : S → Set X} (hA : LocallyFiniteFamily A) (hne : ∀ s, (A s).Nonempty) :
    Countable S := by
  -- Each point has a neighbourhood meeting only finitely many members of the family.
  have hLF : LocallyFinite A := locallyFiniteFamily_iff.1 hA
  choose U hUnhds hUfin using hLF
  -- The interiors of these neighbourhoods form an open cover of `X`.
  have hcov : IsOpenCover (fun x : X => interior (U x)) := by
    refine ⟨eq_univ_of_forall fun y => ?_, fun x => isOpen_interior⟩
    exact mem_iUnion.2 ⟨y, mem_interior_iff_mem_nhds.2 (hUnhds y)⟩
  -- Pass to a countable subcover.
  have hH : HasCountableOpenSubcovers X := hX.2
  obtain ⟨T, hTc, hTcov⟩ := hH (fun x : X => interior (U x)) hcov
  -- Every index is caught by one of the finitely many members meeting some `U x`, `x ∈ T`.
  have hsub : (univ : Set S) ⊆ ⋃ x ∈ T, {s | (A s ∩ U x).Nonempty} := by
    intro s _
    obtain ⟨a, ha⟩ := hne s
    have haU : a ∈ ⋃ x ∈ T, interior (U x) := by
      rw [hTcov]
      exact mem_univ a
    obtain ⟨x, hxT, hax⟩ := mem_iUnion₂.1 haU
    exact mem_iUnion₂.2 ⟨x, hxT, show (A s ∩ U x).Nonempty from ⟨a, ha, interior_subset hax⟩⟩
  have hfin : (⋃ x ∈ T, {s | (A s ∩ U x).Nonempty}).Countable :=
    hTc.biUnion fun x _ => (hUfin x).countable
  exact Set.countable_univ_iff.1 (Set.Countable.mono hsub hfin)

/-- Engelking 5.1.24, for an unindexed family. In a Lindelöf space, a locally finite family of
nonempty sets is countable. -/
theorem countable_of_locallyFiniteSet_of_isLindelofSpace
    {X : Type u} [TopologicalSpace X] (hX : IsLindelofSpace X)
    {𝓐 : Set (Set X)} (hA : LocallyFiniteSet 𝓐) (hne : ∀ A ∈ 𝓐, A.Nonempty) :
    𝓐.Countable :=
  Set.countable_coe_iff.1
    (countable_index_of_locallyFiniteFamily_of_isLindelofSpace hX hA
      (fun A : 𝓐 => hne A.1 A.2))

end Engelking
