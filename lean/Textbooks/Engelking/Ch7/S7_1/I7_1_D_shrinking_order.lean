import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- Helper: if every level satisfying `P` also satisfies `Q`, then `levelValue Q ≤ levelValue P`. -/
private theorem levelValue_anti_aux {P Q : ℕ → Prop} (h : ∀ k, P k → Q k) :
    levelValue Q ≤ levelValue P := by
  classical
  by_cases hP : ∃ k, P k
  · have hQ : ∃ k, Q k := ⟨Nat.find hP, h _ (Nat.find_spec hP)⟩
    unfold levelValue
    simp only [hP, hQ, reduceDIte]
    apply WithTop.coe_le_coe.2
    have := Nat.find_min' hQ (h _ (Nat.find_spec hP))
    omega
  · unfold levelValue
    simp only [hP, reduceDIte]
    exact le_top

/-- Engelking 7.1.D.shrinking-order. If `A` is a cover of `X` and `B` is a shrinking of `A`, then the order of `B`
is at most the order of `A`. -/
theorem ord_shrinking_le_ord {X : Type u} {S : Type*} (A B : S → Set X) (hA : IsCover A)
    (hB : IsShrinking A B) :
    ord B ≤ ord A := by
  -- A shrinking only shrinks the members, so any order bound for `A` is one for `B`
  -- (the intersections of `B` are contained in those of `A`); this is compared level by level.
  have hBA : ∀ s, B s ⊆ A s := hB.2
  unfold ord
  -- The cover hypothesis is not needed for the inequality itself.
  have _ := hA
  apply levelValue_anti_aux
  intro k hk F hF
  apply Set.eq_empty_of_subset_empty
  intro x hx
  have hx' : x ∈ ⋂ s ∈ F, A s :=
    Set.mem_iInter₂.2 fun s hs => hBA s (Set.mem_iInter₂.1 hx s hs)
  rw [hk F hF] at hx'
  exact hx'

end Engelking
