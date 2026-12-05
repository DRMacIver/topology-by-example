import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Layer `n` of the sets reachable from `A₀` in `𝒜` by a chain of length at most `n + 1`. -/
private def starLayer {X : Type u} (𝒜 : Set (Set X)) (A₀ : Set X) : ℕ → Set (Set X)
  | 0 => {A₀}
  | n + 1 => {B | B ∈ 𝒜 ∧ ∃ C ∈ starLayer 𝒜 A₀ n, (C ∩ B).Nonempty}

private lemma starLayer_subset {X : Type u} (𝒜 : Set (Set X)) (A₀ : Set X) (hA₀ : A₀ ∈ 𝒜) :
    ∀ n, starLayer 𝒜 A₀ n ⊆ 𝒜
  | 0 => by simp [starLayer, hA₀]
  | n + 1 => fun B hB => by
    simp only [starLayer, mem_ofPred_eq] at hB
    exact hB.1

/-- Each layer is countable: it is covered by the countably many members of `𝒜` meeting a given earlier
member, and there are countably many such members because the family is star-countable. -/
private lemma starLayer_countable {X : Type u} (𝒜 : Set (Set X)) (hstar : IsStarCountableSet 𝒜)
    (A₀ : Set X) (hA₀ : A₀ ∈ 𝒜) : ∀ n, (starLayer 𝒜 A₀ n).Countable
  | 0 => by simp [starLayer]
  | n + 1 => by
    have hstar' := hstar
    unfold IsStarCountableSet IsStarCountable at hstar'
    have key : starLayer 𝒜 A₀ (n + 1) ⊆
        ⋃ C ∈ starLayer 𝒜 A₀ n, {B | B ∈ 𝒜 ∧ (B ∩ C).Nonempty} := by
      intro B hB
      simp only [starLayer, mem_ofPred_eq] at hB
      obtain ⟨hB𝒜, C, hC, hne⟩ := hB
      refine mem_iUnion₂.2 ⟨C, hC, hB𝒜, ?_⟩
      rw [Set.inter_comm]
      exact hne
    refine Set.Countable.mono key (Set.Countable.biUnion (starLayer_countable 𝒜 hstar A₀ hA₀ n) ?_)
    intro C hC
    have h := hstar' ⟨C, starLayer_subset 𝒜 A₀ hA₀ n hC⟩
    refine (h.image Subtype.val).mono ?_
    rintro B ⟨hB𝒜, hne⟩
    exact ⟨⟨B, hB𝒜⟩, hne, rfl⟩

/-- A chain (a list of members of `𝒜` with consecutive members meeting) from `A` to `B` gives a
`ReflTransGen` path from `A` to `B` in the relation "both in `𝒜` and meeting". -/
private lemma reflTransGen_of_isChain {X : Type u} (𝒜 : Set (Set X)) :
    ∀ (l : List (Set X)), List.IsChain (fun C D : Set X => (C ∩ D).Nonempty) l →
      (∀ C ∈ l, C ∈ 𝒜) → ∀ A B : Set X, l.head? = some A → l.getLast? = some B →
        Relation.ReflTransGen (fun C D : Set X => C ∈ 𝒜 ∧ D ∈ 𝒜 ∧ (C ∩ D).Nonempty) A B
  | [], _, _, A, _, hA, _ => by simp at hA
  | [C], _, hmem, A, B, hA, hB => by
    simp at hA hB
    subst hA
    subst hB
    exact Relation.ReflTransGen.refl
  | C :: D :: t, hch, hmem, A, B, hA, hB => by
    rw [List.isChain_cons_cons] at hch
    have hB' : (D :: t).getLast? = some B := by
      rw [← hB]
      simp
    have ih := reflTransGen_of_isChain 𝒜 (D :: t) hch.2 (fun E hE => hmem E (List.mem_cons_of_mem _ hE))
      D B rfl hB'
    have hA' : C = A := by simpa using hA
    subst hA'
    exact Relation.ReflTransGen.head ⟨hmem C (by simp), hmem D (by simp), hch.1⟩ ih

private lemma exists_layer_of_reflTransGen {X : Type u} (𝒜 : Set (Set X)) (A₀ : Set X) {B : Set X}
    (h : Relation.ReflTransGen (fun C D : Set X => C ∈ 𝒜 ∧ D ∈ 𝒜 ∧ (C ∩ D).Nonempty) A₀ B) :
    ∃ n, B ∈ starLayer 𝒜 A₀ n := by
  induction h with
  | refl => exact ⟨0, mem_singleton A₀⟩
  | tail _ hbc ih =>
    obtain ⟨n, hn⟩ := ih
    obtain ⟨_, hc, hne⟩ := hbc
    refine ⟨n + 1, ?_⟩
    simp only [starLayer, mem_ofPred_eq]
    exact ⟨hc, _, hn, hne⟩

/-- Engelking 5.3.9. A connected family of sets whose members are star-countable (in the sense of
5.2.D.star-finite, unindexed version) is countable as a family. -/
theorem countable_of_isConnectedFamily_of_isStarCountableSet {X : Type u} (𝒜 : Set (Set X))
    (hconn : IsConnectedFamily 𝒜) (hstar : IsStarCountableSet 𝒜) : 𝒜.Countable := by
  rcases 𝒜.eq_empty_or_nonempty with h | ⟨A₀, hA₀⟩
  · simp [h]
  · have hcov : 𝒜 ⊆ ⋃ n, starLayer 𝒜 A₀ n := by
      intro B hB
      have hc := hconn A₀ hA₀ B hB
      unfold IsChainFromTo at hc
      obtain ⟨l, hmem, hhead, hlast, hch⟩ := hc
      have hR := reflTransGen_of_isChain 𝒜 l hch hmem A₀ B hhead hlast
      exact mem_iUnion.2 (exists_layer_of_reflTransGen 𝒜 A₀ hR)
    exact Set.Countable.mono hcov (Set.countable_iUnion fun n => starLayer_countable 𝒜 hstar A₀ hA₀ n)

end Engelking
