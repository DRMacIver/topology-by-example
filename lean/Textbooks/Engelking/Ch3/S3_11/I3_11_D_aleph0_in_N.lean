import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.aleph0-in-N. The cardinal `ℵ₀` is non-measurable, i.e. it belongs to the class `𝒩`
of non-measurable cardinal numbers. The book states this as obvious and gives no proof. -/
theorem aleph0_mem_nonMeasurableCardinals :
    (Cardinal.aleph0.{u}) ∈ nonMeasurableCardinals.{u} := by
  intro X hX μ hμ hsing A
  -- A countable set `X` is enumerated by a bijection `e : ℕ ≃ X`.
  have hc : Countable X := Cardinal.mk_le_aleph0_iff.mp hX.le
  have hi : Infinite X := Cardinal.infinite_iff.mpr hX.ge
  obtain ⟨e⟩ : Nonempty (ℕ ≃ X) := nonempty_equiv_of_countable
  -- The empty set has measure `0`: otherwise the countable additivity would force `1 = ∞`.
  have h0 : μ ∅ = 0 := by
    have hadd := hμ.2 (fun _ => ∅) (fun _ => mem_univ _) (fun i j _ => by simp)
    simp only [iUnion_const] at hadd
    rcases hμ.1 ∅ (mem_univ _) with h | h
    · exact h
    · rw [h, ENNReal.tsum_const_eq_top_of_ne_zero one_ne_zero] at hadd
      exact absurd hadd ENNReal.one_ne_top
  -- The pieces `{x | x = e i ∧ x ∈ A}` are pairwise disjoint, and together they cover `A`.
  let B : ℕ → Set X := fun i => {x | x = e i ∧ x ∈ A}
  have hdisj : ∀ i j, i ≠ j → B i ∩ B j = ∅ := by
    intro i j hij
    ext x
    constructor
    · rintro ⟨⟨h1, -⟩, ⟨h2, -⟩⟩
      exact absurd (e.injective (h1.symm.trans h2)) hij
    · intro h
      exact h.elim
  have hcover : A = ⋃ i, B i := by
    ext x
    simp only [B, mem_iUnion]
    constructor
    · intro hx
      exact ⟨e.symm x, by simp, hx⟩
    · rintro ⟨i, -, hx⟩
      exact hx
  -- Each piece has measure `0`: it is either a singleton or empty.
  have hpiece : ∀ i, μ (B i) = 0 := by
    intro i
    by_cases h : e i ∈ A
    · have : B i = {e i} := by
        ext x
        simp only [B, mem_singleton_iff]
        exact ⟨fun hx => hx.1, fun hx => ⟨hx, hx ▸ h⟩⟩
      rw [this]
      exact hsing _
    · have : B i = ∅ := by
        ext x
        constructor
        · rintro ⟨rfl, hx⟩
          exact h hx
        · intro hx
          exact hx.elim
      rw [this]
      exact h0
  rw [hcover, hμ.2 B (fun _ => mem_univ _) hdisj]
  simp [hpiece]

end Engelking
