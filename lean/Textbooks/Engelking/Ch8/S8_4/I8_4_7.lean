import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- If the remote-or-close relation of a proximity holds between a set and a finite union, it holds with one of
the pieces. -/
private lemma prox_exists_of_iUnion {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {ι : Type*}
    [Fintype ι] (F : ι → Set X) (E : Set X) (h : δ (⋃ i, F i) E) : ∃ i, δ (F i) E := by
  classical
  have key : ∀ s : Finset ι, δ (⋃ i ∈ s, F i) E → ∃ i ∈ s, δ (F i) E := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      intro h'
      rw [show (⋃ i ∈ (∅ : Finset ι), F i) = ∅ by simp] at h'
      exact absurd h' (hδ.empty_remote_left E)
    | insert a s ha ih =>
      intro h'
      rw [Finset.set_biUnion_insert] at h'
      rcases (hδ.union_right E (F a) _).1 (hδ.symm _ _ h') with h1 | h2
      · exact ⟨a, Finset.mem_insert_self _ _, hδ.symm _ _ h1⟩
      · obtain ⟨i, hi, hi'⟩ := ih (hδ.symm _ _ h2)
        exact ⟨i, Finset.mem_insert_of_mem hi, hi'⟩
  obtain ⟨i, _, hi⟩ := key Finset.univ (by
    rw [show (⋃ i ∈ (Finset.univ : Finset ι), F i) = ⋃ i, F i by simp]
    exact h)
  exact ⟨i, hi⟩

/-- Engelking 8.4.7. For a proximity `δ` on `X` and sets `A`, `B ⊆ X`, we have `A δ B` if and only if every
finite `δ`-uniform cover `{A_i}_{i=1}^k` of `X` has a member `A_j` meeting both `A` and `B`. -/
theorem proximity_iff_forall_deltaUniformCover {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) (A B : Set X) :
    δ A B ↔ ∀ (k : ℕ) (Ai : Fin k → Set X), IsDeltaUniformCover δ Ai →
      ∃ j : Fin k, (A ∩ Ai j).Nonempty ∧ (B ∩ Ai j).Nonempty := by
  constructor
  · intro h k Ai hcov
    unfold IsDeltaUniformCover at hcov
    obtain ⟨_, Bc, hBcov, hBA⟩ := hcov
    by_contra hno
    -- The star of `A` in the strong-inclusion cover `Bc`, and its counterpart `D` in `Ai`.
    let G : Fin k → Set X := fun j => {x | (A ∩ Ai j).Nonempty ∧ x ∈ Ai j}
    let F : Fin k → Set X := fun j => {x | (A ∩ Ai j).Nonempty ∧ x ∈ Bc j}
    let D : Set X := ⋃ j, G j
    have hBD : B ⊆ Dᶜ := by
      intro x hxB hxD
      obtain ⟨j, hj⟩ : ∃ j, x ∈ G j := Set.mem_iUnion.1 hxD
      have hj' : (A ∩ Ai j).Nonempty ∧ x ∈ Ai j := hj
      exact hno ⟨j, hj'.1, x, hxB, hj'.2⟩
    have hAsub : A ⊆ ⋃ j, F j := by
      intro a ha
      have hmem : a ∈ ⋃ j, Bc j := by rw [hBcov]; exact Set.mem_univ a
      obtain ⟨j, hj⟩ : ∃ j, a ∈ Bc j := Set.mem_iUnion.1 hmem
      have hai : a ∈ Ai j := StronglyContained.subset hδ (hBA j) hj
      exact Set.mem_iUnion.2 ⟨j, show (A ∩ Ai j).Nonempty ∧ a ∈ Bc j from ⟨⟨a, ha, hai⟩, hj⟩⟩
    have hFG : ∀ j, ¬ δ (F j) Dᶜ := by
      intro j hF
      by_cases hP : (A ∩ Ai j).Nonempty
      · have hsub : F j ⊆ Bc j := fun x hx => (show (A ∩ Ai j).Nonempty ∧ x ∈ Bc j from hx).2
        have h1 : StronglyContained δ (F j) (Ai j) :=
          StronglyContained.mono hδ (hBA j) hsub subset_rfl
        have h1' : ¬ δ (F j) (Ai j)ᶜ := h1
        have hDA : Ai j ⊆ D := fun x hx =>
          Set.mem_iUnion.2 ⟨j, show (A ∩ Ai j).Nonempty ∧ x ∈ Ai j from ⟨hP, hx⟩⟩
        exact h1' (hδ.mono_right hF (Set.compl_subset_compl.2 hDA))
      · have hempty : F j = ∅ := by
          ext x
          constructor
          · intro hx
            exact absurd (show (A ∩ Ai j).Nonempty ∧ x ∈ Bc j from hx).1 hP
          · intro hx
            exact absurd hx (Set.notMem_empty x)
        rw [hempty] at hF
        exact hδ.empty_remote_left _ hF
    have hA' : δ (⋃ j, F j) Dᶜ := hδ.mono_left (hδ.mono_right h hBD) hAsub
    obtain ⟨j, hj⟩ := prox_exists_of_iUnion hδ F Dᶜ hA'
    exact hFG j hj
  · intro h
    by_contra hnot
    obtain ⟨S, T, hAS, hBT, hST⟩ := (hδ.remote_split_iff_strong A B).1 hnot
    have hAB : A ∩ B = ∅ := by
      by_contra hne
      exact hnot (hδ.of_inter_nonempty (Set.ne_empty_iff_nonempty.1 hne))
    have hcov : IsDeltaUniformCover δ ![Aᶜ, Bᶜ] := by
      refine ⟨?_, ![Sᶜ, Tᶜ], ?_, ?_⟩
      · apply Set.eq_univ_of_forall
        intro x
        by_cases hx : x ∈ A
        · have hxB : x ∉ B := fun hB => (Set.eq_empty_iff_forall_notMem.1 hAB) x ⟨hx, hB⟩
          exact Set.mem_iUnion.2 ⟨1, show x ∈ Bᶜ from hxB⟩
        · exact Set.mem_iUnion.2 ⟨0, show x ∈ Aᶜ from hx⟩
      · apply Set.eq_univ_of_forall
        intro x
        by_cases hx : x ∈ S
        · have hxT : x ∉ T := fun hT => (Set.eq_empty_iff_forall_notMem.1 hST) x ⟨hx, hT⟩
          exact Set.mem_iUnion.2 ⟨1, show x ∈ Tᶜ from hxT⟩
        · exact Set.mem_iUnion.2 ⟨0, show x ∈ Sᶜ from hx⟩
      · intro i
        fin_cases i
        · exact StronglyContained.compl hδ hAS
        · exact StronglyContained.compl hδ hBT
    have key : ∀ j : Fin 2, ¬ ((A ∩ ![Aᶜ, Bᶜ] j).Nonempty ∧ (B ∩ ![Aᶜ, Bᶜ] j).Nonempty) := by
      rintro j ⟨⟨x, hxA, hxU⟩, ⟨y, hyB, hyU⟩⟩
      fin_cases j
      · exact (show x ∈ Aᶜ from hxU) hxA
      · exact (show y ∈ Bᶜ from hyU) hyB
    obtain ⟨j, hj⟩ := h 2 ![Aᶜ, Bᶜ] hcov
    exact key j hj

end Engelking
