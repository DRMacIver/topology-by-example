import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.borel-well-defined. The family of all subsets of a space satisfies (BS1)-(BS3). -/
theorem univ_bsConditions {X : Type u} [TopologicalSpace X] :
    BSConditions (univ : Set (Set X)) := by
  -- every condition only asks for membership in the family of all subsets, which is trivial
  exact ⟨fun _ _ => mem_univ _, fun _ _ => mem_univ _, fun _ _ => mem_univ _⟩

/-- Engelking 1.3.D.borel-well-defined. The common part of any collection of families satisfying
(BS1)-(BS3) again satisfies (BS1)-(BS3). -/
theorem bsConditions_sInter_of_forall {X : Type u} [TopologicalSpace X]
    (𝒞 : Set (Set (Set X))) (h𝒞 : ∀ S ∈ 𝒞, BSConditions S) :
    BSConditions (⋂₀ 𝒞) := by
  -- membership in an intersection means membership in each member, and each member satisfies
  -- the conditions, so we check them one family at a time
  refine ⟨fun U hU => mem_sInter.2 fun S hS => (h𝒞 S hS).bs1 U hU,
    fun A hA => mem_sInter.2 fun S hS => (h𝒞 S hS).bs2 A (mem_sInter.1 hA S hS),
    fun A hA => mem_sInter.2 fun S hS => (h𝒞 S hS).bs3 A fun i => mem_sInter.1 (hA i) S hS⟩

/-- Engelking 1.3.D.borel-well-defined. There exists a smallest family of subsets of a space
satisfying (BS1)-(BS3). -/
theorem exists_smallest_bsConditions {X : Type u} [TopologicalSpace X] :
    ∃ S : Set (Set X), BSConditions S ∧ ∀ T : Set (Set X), BSConditions T → S ⊆ T := by
  -- take the common part of all such families
  refine ⟨⋂₀ {S : Set (Set X) | BSConditions S}, ?_, fun T hT => sInter_subset_of_mem hT⟩
  exact bsConditions_sInter_of_forall _ fun S hS => hS

/-- Engelking 1.3.D.borel-well-defined. The common part of all families satisfying (BS1)-(BS3)
itself satisfies (BS1)-(BS3). -/
theorem bsConditions_sInter_all {X : Type u} [TopologicalSpace X] :
    BSConditions (⋂₀ {S : Set (Set X) | BSConditions S}) :=
  bsConditions_sInter_of_forall _ fun _S hS => hS

/-- Engelking 1.3.D.borel-well-defined. The common part of all families satisfying (BS1)-(BS3)
is contained in every family satisfying (BS1)-(BS3), so it is the smallest such family. -/
theorem sInter_bsConditions_subset {X : Type u} [TopologicalSpace X]
    (T : Set (Set X)) (hT : BSConditions T) :
    ⋂₀ {S : Set (Set X) | BSConditions S} ⊆ T :=
  sInter_subset_of_mem hT

/-- Engelking 1.3.D.borel-well-defined. The family of Borel sets of a space may be defined as the
common part of all families satisfying (BS1)-(BS3). -/
theorem borelSets_eq_sInter_bsConditions {X : Type u} [TopologicalSpace X] :
    borelSets X = ⋂₀ {S : Set (Set X) | BSConditions S} :=
  rfl

end Engelking
