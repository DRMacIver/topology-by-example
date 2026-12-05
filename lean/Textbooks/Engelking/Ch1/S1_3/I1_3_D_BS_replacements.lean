import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-! Small set-theoretic helpers, used to pass between a set and its complement
relative to the whole space. -/

theorem univ_diff_univ_diff_bsrep {X : Type u} (A : Set X) : univ \ (univ \ A) = A := by
  ext x
  simp

theorem univ_diff_iInter_bsrep {X : Type u} (A : ℕ → Set X) :
    univ \ (⋂ i, univ \ A i) = ⋃ i, A i := by
  ext x
  simp

theorem univ_diff_iUnion_bsrep {X : Type u} (A : ℕ → Set X) :
    univ \ (⋃ i, univ \ A i) = ⋂ i, A i := by
  ext x
  simp

theorem isOpen_univ_diff_of_isClosed_bsrep {X : Type u} [TopologicalSpace X] {F : Set X}
    (hF : IsClosed F) : IsOpen (univ \ F) := by
  rw [← compl_eq_univ_sdiff]
  exact hF.isOpen_compl

theorem isClosed_univ_diff_of_isOpen_bsrep {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsOpen U) : IsClosed (univ \ U) := by
  rw [← compl_eq_univ_sdiff]
  exact hU.isClosed_compl

/-- Engelking 1.3.D.BS-replacements. Under the complement condition (BS2), the pair (BS1') and
(BS2) carries the same content as the pair (BS1) and (BS2): a family containing all closed sets
and closed under complements is exactly one containing all open sets and closed under complements. -/
theorem bs1'_and_bs2_iff_bs1_and_bs2 {X : Type u} [TopologicalSpace X] (S : Set (Set X)) :
    ((∀ F : Set X, IsClosed F → F ∈ S) ∧ (∀ A : Set X, A ∈ S → univ \ A ∈ S)) ↔
      ((∀ U : Set X, IsOpen U → U ∈ S) ∧ (∀ A : Set X, A ∈ S → univ \ A ∈ S)) := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun U hU => ?_, h2⟩
    have h3 := h2 _ (h1 _ (isClosed_univ_diff_of_isOpen_bsrep hU))
    rwa [univ_diff_univ_diff_bsrep] at h3
  · rintro ⟨h1, h2⟩
    refine ⟨fun F hF => ?_, h2⟩
    have h3 := h2 _ (h1 _ (isOpen_univ_diff_of_isClosed_bsrep hF))
    rwa [univ_diff_univ_diff_bsrep] at h3

/-- Engelking 1.3.D.BS-replacements. Under the complement condition (BS2), the pair (BS2) and
(BS3') carries the same content as the pair (BS2) and (BS3): a family closed under complements
is closed under countable intersections exactly when it is closed under countable unions. -/
theorem bs2_and_bs3'_iff_bs2_and_bs3 {X : Type u} [TopologicalSpace X] (S : Set (Set X)) :
    ((∀ A : Set X, A ∈ S → univ \ A ∈ S) ∧
        (∀ A : ℕ → Set X, (∀ i, A i ∈ S) → (⋂ i, A i) ∈ S)) ↔
      ((∀ A : Set X, A ∈ S → univ \ A ∈ S) ∧
        (∀ A : ℕ → Set X, (∀ i, A i ∈ S) → (⋃ i, A i) ∈ S)) := by
  constructor
  · rintro ⟨h2, h3⟩
    refine ⟨h2, fun A hA => ?_⟩
    have h4 : univ \ (⋂ i, univ \ A i) ∈ S :=
      h2 _ (h3 (fun i => univ \ A i) (fun i => h2 _ (hA i)))
    rwa [univ_diff_iInter_bsrep] at h4
  · rintro ⟨h2, h3⟩
    refine ⟨h2, fun A hA => ?_⟩
    have h4 : univ \ (⋃ i, univ \ A i) ∈ S :=
      h2 _ (h3 (fun i => univ \ A i) (fun i => h2 _ (hA i)))
    rwa [univ_diff_iUnion_bsrep] at h4

/-- Engelking 1.3.D.BS-replacements. The family of Borel sets does not change if (BS1) is replaced
by (BS1'): it is the intersection of all families that contain the closed sets, are closed under
complements and under countable unions. -/
theorem borelSets_eq_sInter_of_bs1' {X : Type u} [TopologicalSpace X] :
    borelSets X =
      ⋂₀ {S : Set (Set X) | (∀ F : Set X, IsClosed F → F ∈ S) ∧
        (∀ A : Set X, A ∈ S → univ \ A ∈ S) ∧
        (∀ A : ℕ → Set X, (∀ i, A i ∈ S) → (⋃ i, A i) ∈ S)} := by
  refine Set.Subset.antisymm ?_ ?_
  · refine Set.subset_sInter fun S hS => ?_
    obtain ⟨h1, h2, h3⟩ := hS
    have hS' : BSConditions S :=
      ⟨((bs1'_and_bs2_iff_bs1_and_bs2 S).1 ⟨h1, h2⟩).1, h2, h3⟩
    exact borelSets_subset hS'
  · refine Set.sInter_subset_of_mem ?_
    rw [Set.mem_ofPred_eq]
    have hB := (bs1'_and_bs2_iff_bs1_and_bs2 (borelSets X)).2
      ⟨bsConditions_borelSets.bs1, bsConditions_borelSets.bs2⟩
    exact ⟨hB.1, hB.2, bsConditions_borelSets.bs3⟩

/-- Engelking 1.3.D.BS-replacements. The family of Borel sets does not change if (BS3) is replaced
by (BS3'): it is the intersection of all families that contain the open sets, are closed under
complements and under countable intersections. -/
theorem borelSets_eq_sInter_of_bs3' {X : Type u} [TopologicalSpace X] :
    borelSets X =
      ⋂₀ {S : Set (Set X) | (∀ U : Set X, IsOpen U → U ∈ S) ∧
        (∀ A : Set X, A ∈ S → univ \ A ∈ S) ∧
        (∀ A : ℕ → Set X, (∀ i, A i ∈ S) → (⋂ i, A i) ∈ S)} := by
  refine Set.Subset.antisymm ?_ ?_
  · refine Set.subset_sInter fun S hS => ?_
    obtain ⟨h1, h2, h3⟩ := hS
    have hS' : BSConditions S :=
      ⟨h1, h2, ((bs2_and_bs3'_iff_bs2_and_bs3 S).1 ⟨h2, h3⟩).2⟩
    exact borelSets_subset hS'
  · refine Set.sInter_subset_of_mem ?_
    rw [Set.mem_ofPred_eq]
    have hB := (bs2_and_bs3'_iff_bs2_and_bs3 (borelSets X)).2
      ⟨bsConditions_borelSets.bs2, bsConditions_borelSets.bs3⟩
    exact ⟨bsConditions_borelSets.bs1, hB.1, hB.2⟩

end Engelking
