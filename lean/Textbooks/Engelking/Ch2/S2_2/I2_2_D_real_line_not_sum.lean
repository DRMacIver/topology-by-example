import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- Engelking 2.2.D.real-line-not-sum. The real line is not the sum of two non-empty subspaces.
A representation `ℝ = X₁ ⊕ X₂` means that `X₁` and `X₂` are disjoint and cover `ℝ`, and that a set
`U ⊆ ℝ` is open in `ℝ` exactly when its trace on each of `X₁`, `X₂` is open in that subspace
(the open sets of the sum). The statement says that no such representation exists with both parts
non-empty. -/
theorem not_exists_nonempty_sum_decomposition_real :
    ¬ ∃ X₁ X₂ : Set ℝ, X₁.Nonempty ∧ X₂.Nonempty ∧ Disjoint X₁ X₂ ∧ X₁ ∪ X₂ = univ ∧
      ∀ U : Set ℝ, IsOpen U ↔
        (IsOpen (Subtype.val ⁻¹' U : Set X₁) ∧ IsOpen (Subtype.val ⁻¹' U : Set X₂)) := by
  rintro ⟨X₁, X₂, hne₁, hne₂, hdisj, hcover, hopen⟩
  -- Each part is open: its trace on itself is everything, and its trace on the other part is empty.
  have h1 : IsOpen X₁ := by
    refine (hopen X₁).2 ⟨?_, ?_⟩
    · have : (Subtype.val ⁻¹' X₁ : Set X₁) = univ := by
        ext y; simp
      rw [this]; exact isOpen_univ
    · have : (Subtype.val ⁻¹' X₁ : Set X₂) = ∅ := by
        ext y
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        exact Set.disjoint_right.mp hdisj y.2
      rw [this]; exact isOpen_empty
  have h2 : IsOpen X₂ := by
    refine (hopen X₂).2 ⟨?_, ?_⟩
    · have : (Subtype.val ⁻¹' X₂ : Set X₁) = ∅ := by
        ext y
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        exact fun h => Set.disjoint_left.mp hdisj y.2 h
      rw [this]; exact isOpen_empty
    · have : (Subtype.val ⁻¹' X₂ : Set X₂) = univ := by
        ext y; simp
      rw [this]; exact isOpen_univ
  -- The complement of X₁ is X₂, so X₁ is also closed.
  have hcompl : X₁ᶜ = X₂ := by
    ext x
    constructor
    · intro hx
      exact (hcover ▸ mem_univ x : x ∈ X₁ ∪ X₂).resolve_left hx
    · intro hx hx1
      exact Set.disjoint_left.mp hdisj hx1 hx
  have hc : IsClosed X₁ := isOpen_compl_iff.mp (by rw [hcompl]; exact h2)
  -- ℝ is connected, so the clopen set X₁ is empty or all of ℝ; both are impossible.
  rcases isClopen_iff.mp ⟨hc, h1⟩ with h | h
  · obtain ⟨x₁, hx₁⟩ := hne₁
    rw [h] at hx₁; exact hx₁
  · obtain ⟨x₂, hx₂⟩ := hne₂
    have : x₂ ∈ X₁ := by rw [h]; exact mem_univ x₂
    exact Set.disjoint_left.mp hdisj this hx₂

end Engelking
