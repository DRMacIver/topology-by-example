import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- If `P k → Q k` for all `k`, then the value of `Q` is at most the value of `P`. -/
private theorem levelValue_mono {P Q : ℕ → Prop} (h : ∀ k, P k → Q k) :
    levelValue Q ≤ levelValue P := by
  classical
  unfold levelValue
  by_cases hP : ∃ k : ℕ, P k
  · have hQ : ∃ k : ℕ, Q k := ⟨_, h _ (Nat.find_spec hP)⟩
    rw [dite_eq_left_of_eq_true (eq_true hP), dite_eq_left_of_eq_true (eq_true hQ)]
    have hle : Nat.find hQ ≤ Nat.find hP := Nat.find_min' hQ (h _ (Nat.find_spec hP))
    exact WithTop.coe_le_coe.mpr (by omega)
  · rw [dite_eq_right_of_eq_false (eq_false hP)]
    by_cases hQ : ∃ k : ℕ, Q k
    · rw [dite_eq_left_of_eq_true (eq_true hQ)]
      exact le_top
    · rw [dite_eq_right_of_eq_false (eq_false hQ)]

/-- Engelking 7.1.D.shrinking-order-bound. If `A` is a cover of `X` and `B` is a shrinking of `A`, then the order of
`B` is at most the order of `A`. -/
theorem ord_shrinking_le_ord {X : Type u} {S : Type*} (A B : S → Set X) (hA : IsCover A) (hB : IsShrinking A B) :
    ord B ≤ ord A := by
  -- The cover hypothesis is not needed for this bound.
  have _hcover := hA
  -- A shrinking only makes intersections smaller, so an order bound for `A` is one for `B`.
  have hsub : ∀ s, B s ⊆ A s := hB.2
  have key : ∀ n : ℤ, OrderLE A n → OrderLE B n := by
    intro n h F hF
    apply Set.subset_empty_iff.1
    rw [← h F hF]
    exact Set.iInter₂_mono fun s _ => hsub s
  unfold ord
  apply levelValue_mono
  intro k hk
  exact key _ hk

end Engelking
