import Engelking.Glossary.Ch8
import Engelking.Ch3.S3_1.I3_1_5
import Engelking.Ch8.S8_1.I8_1_12
import Engelking.Ch8.S8_1.I8_1_20
open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u} [TopologicalSpace X]

/-- The given topology of `X` is the topology induced by any uniformity on `X` inducing it. -/
private lemma topology_eq_topOfUniformity {U : Set (Set (X × X))} (hU : IsUniformityOnSpace X U) :
    (inferInstance : TopologicalSpace X) = topOfUniformity U hU.1 := by
  refine TopologicalSpace.ext (funext fun G => propext ?_)
  exact (hU.2 G).trans (inducedBy_topOfUniformity hU.1 G).symm

/-- The uniform product topology of `U` is the product topology of `X × X`. -/
private lemma prod_topology_eq {U : Set (Set (X × X))} (hU : IsUniformityOnSpace X U) :
    uniformProductTopology U hU.1 = (inferInstance : TopologicalSpace (X × X)) := by
  unfold uniformProductTopology
  dsimp only
  rw [← topology_eq_topOfUniformity hU]

/-- Every member of `U` contains an entourage of the diagonal which is open in `X × X` (from 8.1.12). -/
private lemma exists_open_diag_subset {U : Set (Set (X × X))} (hU : IsUniformityOnSpace X U)
    {V : Set (X × X)} (hV : V ∈ U) :
    ∃ W ∈ U, IsDiagEntourage W ∧ IsOpen W ∧ W ⊆ V := by
  obtain ⟨W, ⟨hWU, hWopen⟩, hWV⟩ := (isBaseForUniformity_open_members U hU.1).2 V hV
  rw [prod_topology_eq hU] at hWopen
  exact ⟨W, hWU, hU.1.diag W hWU, hWopen, hWV⟩

/-- An entourage of the diagonal which is open in `X × X` belongs to `U` (compactness argument). -/
private lemma mem_of_open_diag {U : Set (Set (X × X))} (hU : IsUniformityOnSpace X U)
    (hX : IsCompactSpace X) {W : Set (X × X)} (hWd : IsDiagEntourage W) (hWo : IsOpen W) :
    W ∈ U := by
  classical
  have hXX : IsCompactSpace (X × X) := by
    have := hX.1
    have := hX.2
    exact ⟨inferInstance, inferInstance⟩
  have hcl := isBaseForUniformity_closed_members U hU.1
  rw [prod_topology_eq hU] at hcl
  have hsub : (⋂ s : {C : Set (X × X) // C ∈ U ∧ IsClosed C}, s.1) ⊆ W := by
    intro p hp
    have hp' : p ∈ ⋂₀ U := by
      refine mem_sInter.2 fun V hV => ?_
      obtain ⟨C, ⟨hCU, hCc⟩, hCV⟩ := hcl.2 V hV
      exact hCV (mem_iInter.1 hp ⟨C, hCU, hCc⟩)
    rw [hU.1.sInter_eq] at hp'
    exact hWd.1 hp'
  obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace hWo hXX
    (fun s : {C : Set (X × X) // C ∈ U ∧ IsClosed C} => s.1) (fun s => s.2.2) hsub
  have key : ∀ T : Finset {C : Set (X × X) // C ∈ U ∧ IsClosed C}, ∃ V ∈ U, V ⊆ ⋂ s ∈ T, s.1 := by
    intro T
    induction T using Finset.induction_on with
    | empty =>
      obtain ⟨V0, hV0⟩ := hU.1.nonempty
      exact ⟨V0, hV0, by simp⟩
    | @insert a T _ ih =>
      obtain ⟨V, hV, hVsub⟩ := ih
      refine ⟨V ∩ a.1, hU.1.inter V hV a.1 a.2.1, fun p hp => ?_⟩
      rw [Finset.set_biInter_insert]
      exact ⟨hp.2, hVsub hp.1⟩
  obtain ⟨V, hV, hVsub⟩ := key T
  exact hU.1.up V hV W hWd (hVsub.trans hT)

/-- For a uniformity on `X` inducing its topology (`X` compact), the uniformity is the family of all
diagonal entourages containing an open diagonal entourage. -/
private lemma eq_generated_of_isCompactSpace {U : Set (Set (X × X))} (hU : IsUniformityOnSpace X U)
    (hX : IsCompactSpace X) :
    U = {V | IsDiagEntourage V ∧ ∃ W ∈ {W : Set (X × X) | IsDiagEntourage W ∧ IsOpen W}, W ⊆ V} := by
  ext V
  constructor
  · intro hV
    obtain ⟨W, hWU, hWd, hWo, hWV⟩ := exists_open_diag_subset hU hV
    exact ⟨hU.1.diag V hV, W, ⟨hWd, hWo⟩, hWV⟩
  · rintro ⟨hVd, W, ⟨hWd, hWo⟩, hWV⟩
    exact hU.1.up W (mem_of_open_diag hU hX hWd hWo) V hVd hWV

end Helpers

/-- Engelking 8.3.13. On a compact space `X` there is exactly one uniformity `𝒰` that induces the topology of `X`. -/
theorem existsUnique_isUniformityOnSpace_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    ∃! U : Set (Set (X × X)), IsUniformityOnSpace X U := by
  have hTych : IsTychonoff X := by
    rw [isTychonoff_iff]
    have := hX.1
    have := hX.2
    exact ⟨inferInstance, inferInstance⟩
  obtain ⟨U, hU1, hU2⟩ := (isUniformizable_iff_isTychonoff X).2 hTych
  refine ⟨U, ⟨hU1, hU2⟩, fun V hV => ?_⟩
  exact (eq_generated_of_isCompactSpace hV hX).trans (eq_generated_of_isCompactSpace ⟨hU1, hU2⟩ hX).symm

/-- Engelking 8.3.13. On a compact space `X`, the diagonal entourages that are open in the product topology of
`X × X` form a base for the unique uniformity inducing the topology of `X`. -/
theorem isBaseForUniformity_diagEntourage_isOpen_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U) :
    IsBaseForUniformity U {W : Set (X × X) | IsDiagEntourage W ∧ IsOpen W} := by
  refine ⟨fun W hW => mem_of_open_diag hU hX hW.1 hW.2, fun V hV => ?_⟩
  obtain ⟨W, hWU, hWd, hWo, hWV⟩ := exists_open_diag_subset hU hV
  exact ⟨W, ⟨hWd, hWo⟩, hWV⟩

end Engelking
