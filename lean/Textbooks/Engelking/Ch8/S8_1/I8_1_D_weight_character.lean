import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_3
import Engelking.Ch8.S8_1.I8_1_6
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: in a discrete space with at least two points, every base contains all singletons,
so the weight is at least `2`. -/
private theorem one_lt_weight_of_discrete {Y : Type u} [TopologicalSpace Y] [DiscreteTopology Y]
    [Nontrivial Y] : 1 < weight Y := by
  have hsing : ∀ B : Set (Set Y), IsBase B → ∀ y : Y, ({y} : Set Y) ∈ B := by
    intro B hB y
    obtain ⟨A, hAB, hA⟩ := hB.2 {y} (isOpen_discrete _) (singleton_nonempty y)
    have hyA : y ∈ ⋃₀ A := by
      rw [← hA]
      exact mem_singleton y
    obtain ⟨S, hSA, hyS⟩ := hyA
    have hSy : S ⊆ {y} := by
      rw [hA]
      exact subset_sUnion_of_mem hSA
    have hS : S = {y} := subset_antisymm hSy (singleton_subset_iff.2 hyS)
    have hmem := hAB hSA
    rwa [hS] at hmem
  have h2 : (2 : Cardinal.{u}) ≤ weight Y := by
    refine le_csInf ⟨_, _, isBase_isOpen, rfl⟩ ?_
    rintro κ ⟨B, hB, rfl⟩
    obtain ⟨a, b, hab⟩ := exists_pair_ne Y
    have hne : ({a} : Set Y) ≠ {b} := by
      rw [Ne, Set.singleton_eq_singleton_iff]
      exact hab
    have hsub : ({{a}, {b}} : Set (Set Y)) ⊆ B :=
      Set.insert_subset_iff.2 ⟨hsing B hB a, Set.singleton_subset_iff.2 (hsing B hB b)⟩
    have hcard : Cardinal.mk ({{a}, {b}} : Set (Set Y)) = 2 := by
      rw [Cardinal.mk_insert (by rw [Set.mem_singleton_iff]; exact hne), Cardinal.mk_singleton,
        one_add_one_eq_two]
    rw [← hcard]
    exact Cardinal.mk_le_mk_of_subset hsub
  exact lt_of_lt_of_le Cardinal.one_lt_two h2

set_option linter.unusedVariables false in
/-- Engelking 8.1.D.weight-character. Weight of an induced space can exceed the weight of the
uniformity: there is a uniform space whose induced topology has weight strictly larger than `w(𝒰)`
(this follows from the discrete uniformity of Example 8.1.6 on an infinite set). -/
theorem exists_uniformityWeight_lt_weight :
    ∃ (X : Type u) (T : TopologicalSpace X) (U : Set (Set (X × X))) (hU : IsUniformity U),
      InducedBy U T ∧ uniformityWeight U < @weight X T := by
  refine ⟨ULift ℕ, topOfUniformity (discreteUniformity (ULift ℕ))
      (discreteUniformity_isUniformity _), discreteUniformity (ULift ℕ),
      discreteUniformity_isUniformity _, inducedBy_topOfUniformity _, ?_⟩
  rw [discreteUniformity_uniformityWeight_eq_one]
  exact @one_lt_weight_of_discrete (ULift ℕ)
    (topOfUniformity (discreteUniformity (ULift ℕ)) (discreteUniformity_isUniformity _))
    (discreteUniformity_topOfUniformity_discrete (ULift ℕ)) _

/-- Engelking 8.1.D.weight-character. The character of a space whose topology is induced by a
uniformity `𝒰` is at most the weight of `𝒰`. -/
theorem character_le_uniformityWeight {X : Type u} [TopologicalSpace X] {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hind : InducedBy U inferInstance) :
    character X ≤ uniformityWeight U := by
  -- Choose a base `B0` for `𝒰` realising `w(𝒰)`.
  have hex : ∃ B0 : Set (Set (X × X)), IsBaseForUniformity U B0 ∧
      Cardinal.mk B0 = uniformityWeight U := by
    have h : uniformityWeight U ∈
        {κ | ∃ B : Set (Set (X × X)), IsBaseForUniformity U B ∧ κ = Cardinal.mk B} :=
      csInf_mem ⟨_, U, ⟨subset_rfl, fun V hV => ⟨V, hV, subset_rfl⟩⟩, rfl⟩
    obtain ⟨B, hB, e⟩ := h
    exact ⟨B, hB, e.symm⟩
  obtain ⟨B0, hB0, hcard⟩ := hex
  rw [character_le_iff]
  intro x
  rw [charAt_le_iff]
  -- The interiors of the balls `B(x, W)`, `W ∈ ℬ`, form a base at `x`.
  refine ⟨(fun W => interior (ballOf x W)) '' B0, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨W, hW, rfl⟩
    exact isNbhd_interior_ballOf_of_isUniformityOnSpace (X := X) U ⟨hU, hind⟩ x W (hB0.1 hW)
  · intro V hV
    obtain ⟨W, hW, hWV⟩ := (hind V).1 hV.1 x hV.2
    obtain ⟨W', hW', hW'W⟩ := hB0.2 W hW
    refine ⟨interior (ballOf x W'), ⟨W', hW', rfl⟩, ?_, ?_⟩
    · exact (isNbhd_interior_ballOf_of_isUniformityOnSpace (X := X) U ⟨hU, hind⟩ x W'
        (hB0.1 hW')).2
    · intro y hy
      exact hWV (mem_ballOf.2 (hW'W (mem_ballOf.1 (interior_subset hy))))
  · exact (Cardinal.mk_image_le).trans hcard.le

end Engelking
