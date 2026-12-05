import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Finite version of (P2): if a set is close to a finite union, it is close to one of the pieces. -/
private theorem prox_exists_of_close_iUnion {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) {k : ℕ} (E : Set X) (C : Fin k → Set X) (h : δ E (⋃ i, C i)) :
    ∃ i, δ E (C i) := by
  induction k with
  | zero =>
    have h0 : (⋃ i : Fin 0, C i) = ∅ := by simp
    rw [h0] at h
    exact absurd (hδ.symm _ _ h) (hδ.empty_remote_left E)
  | succ k ih =>
    have hsplit : (⋃ i, C i) = C 0 ∪ ⋃ i : Fin k, C i.succ := by
      ext x
      simp [Fin.exists_fin_succ]
    rw [hsplit] at h
    rcases (hδ.union_right E _ _).1 h with h1 | h1
    · exact ⟨0, h1⟩
    · obtain ⟨i, hi⟩ := ih (fun i => C i.succ) h1
      exact ⟨i.succ, hi⟩

/-- Engelking 8.4.D.SI4-general. For a proximity `δ` on `X`, strong containment is preserved by
finite unions: if `A i` is strongly contained in `B i` for each of the finitely many indices `i`,
then `⋃ i, A i` is strongly contained in `⋃ i, B i`. -/
theorem stronglyContained_iUnion_of_stronglyContained {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) {k : ℕ} {A B : Fin k → Set X}
    (h : ∀ i, StronglyContained δ (A i) (B i)) :
    StronglyContained δ (⋃ i, A i) (⋃ i, B i) := by
  intro hE
  -- `hE : (⋃ A) δ (⋃ B)ᶜ`; the complement of `⋃ B` lies in every `(B i)ᶜ`.
  have hsymm := hδ.symm _ _ hE
  obtain ⟨i, hi⟩ := prox_exists_of_close_iUnion hδ _ A hsymm
  have hsub : (⋃ j, B j)ᶜ ⊆ (B i)ᶜ := Set.compl_subset_compl.2 (Set.subset_iUnion B i)
  exact h i (hδ.mono_right (hδ.symm _ _ hi) hsub)

/-- Engelking 8.4.D.SI4-general. For a proximity `δ` on `X`, strong containment is preserved by
finite intersections: if `A i` is strongly contained in `B i` for each of the finitely many indices `i`,
then `⋂ i, A i` is strongly contained in `⋂ i, B i`. -/
theorem stronglyContained_iInter_of_stronglyContained {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) {k : ℕ} {A B : Fin k → Set X}
    (h : ∀ i, StronglyContained δ (A i) (B i)) :
    StronglyContained δ (⋂ i, A i) (⋂ i, B i) := by
  intro hE
  -- `(⋂ B)ᶜ` is the union of the `(B i)ᶜ`, so closeness splits over one index.
  rw [Set.compl_iInter] at hE
  obtain ⟨i, hi⟩ := prox_exists_of_close_iUnion hδ _ (fun j => (B j)ᶜ) hE
  exact h i (hδ.mono_left hi (Set.iInter_subset A i))

end Engelking
