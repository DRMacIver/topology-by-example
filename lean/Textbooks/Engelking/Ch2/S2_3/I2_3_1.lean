import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_8

open Set Topology

namespace Engelking

/-- Engelking 2.3.1. The canonical base of a Cartesian product, consisting of the products
`∏ W_s` of open sets `W_s` that are proper (`W_s ≠ X_s`) for only finitely many indices, is a
base for the product topology. -/
theorem isBase_canonicalBase_product {S : Type*} {X : S → Type*} [∀ s, TopologicalSpace (X s)] :
    IsBase (canonicalBase (X := X)) := by
  -- The bridge lemma for the canonical base (glossary, item 2.3.D.canonical-base) is exactly
  -- this statement, so it is used directly.
  exact isBase_canonicalBase

/-- Engelking 2.3.1. Given a base `B_s` for each factor, the products `∏ W_s` of open sets with
only finitely many proper factors, where each proper factor `W_s` is taken from `B_s`, still form
a base for the product topology. -/
theorem isBase_pi_of_factorBases {S : Type*} {X : S → Type*} [∀ s, TopologicalSpace (X s)]
    (B : ∀ s, Set (Set (X s))) (hB : ∀ s, IsBase (B s)) :
    IsBase {P : Set (∀ s, X s) | ∃ W : ∀ s, Set (X s), (∀ s, IsOpen (W s)) ∧
      {s | W s ≠ univ}.Finite ∧ (∀ s, W s ≠ univ → W s ∈ B s) ∧ P = Set.pi univ W} := by
  classical
  rw [isBase_iff_forall_isNbhd]
  constructor
  · -- Members are open: factors equal to `univ` are harmless, and the others are basic open sets.
    rintro _ ⟨W, hW, hfin, _, rfl⟩
    have heq : Set.pi univ W = Set.pi {s | W s ≠ univ} W := by
      ext x
      simp only [Set.mem_pi, Set.mem_univ, true_implies, Set.mem_ofPred_eq]
      constructor
      · intro h s _
        exact h s
      · intro h s
        by_cases hs : W s = univ
        · rw [hs]
          trivial
        · exact h s hs
    rw [heq]
    exact isOpen_set_pi hfin fun s _ => hW s
  · -- Given a neighbourhood `V` of `x`, shrink each relevant factor to a basic set inside it.
    rintro x V ⟨hV, hxV⟩
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hV x hxV
    have hb : ∀ s, s ∈ I → ∃ b ∈ B s, x s ∈ b ∧ b ⊆ u s := fun s hs =>
      (isBase_iff_forall_isNbhd.1 (hB s)).2 (x s) (u s) ⟨(hu s hs).1, (hu s hs).2⟩
    choose! b hbB hxb hbu using hb
    let W : ∀ s, Set (X s) := fun s => if s ∈ I then b s else univ
    have hWI : ∀ s ∈ I, W s = b s := fun s hs => by simp [W, hs]
    have hWn : ∀ s, s ∉ I → W s = univ := fun s hs => by simp [W, hs]
    refine ⟨Set.pi univ W, ⟨W, fun s => ?_, ?_, fun s hs => ?_, rfl⟩, ?_, ?_⟩
    · by_cases hs : s ∈ I
      · rw [hWI s hs]
        exact (isBase_iff_forall_isNbhd.1 (hB s)).1 (b s) (hbB s hs)
      · rw [hWn s hs]
        exact isOpen_univ
    · refine I.finite_toSet.subset ?_
      intro s hs
      by_contra hsI
      exact absurd (hWn s hsI) hs
    · by_cases hsI : s ∈ I
      · rw [hWI s hsI]
        exact hbB s hsI
      · exact absurd (hWn s hsI) hs
    · rw [Set.mem_pi]
      intro i _
      by_cases hi : i ∈ I
      · rw [hWI i hi]
        exact hxb i hi
      · rw [hWn i hi]
        exact mem_univ _
    · intro y hy
      apply hsub
      rw [Set.mem_pi]
      intro i hi
      have hyi := hy i (mem_univ i)
      rw [hWI i hi] at hyi
      exact hbu i hi hyi

end Engelking
