import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_11
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.UP1-UP2, property (UP1). For a uniformity `𝒰` on a set `X`, the maximum of two
pseudometrics that are uniform with respect to `𝒰` is again uniform with respect to `𝒰`. -/
theorem isUniformPseudometric_max_of_isUniformPseudometric {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U)
    {ρ₁ ρ₂ : X → X → ℝ} (h₁ : IsUniformPseudometric U ρ₁) (h₂ : IsUniformPseudometric U ρ₂) :
    IsUniformPseudometric U (fun x y => max (ρ₁ x y) (ρ₂ x y)) := by
  obtain ⟨⟨r1, n1, s1, t1⟩, u1⟩ := h₁
  obtain ⟨⟨r2, n2, s2, t2⟩, u2⟩ := h₂
  refine ⟨⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩, fun ε hε => ?_⟩
  · show max (ρ₁ x x) (ρ₂ x x) = 0
    rw [r1 x, r2 x, max_self]
  · show 0 ≤ max (ρ₁ x y) (ρ₂ x y)
    exact le_max_of_le_left (n1 x y)
  · show max (ρ₁ x y) (ρ₂ x y) = max (ρ₁ y x) (ρ₂ y x)
    rw [s1 x y, s2 x y]
  · show max (ρ₁ x z) (ρ₂ x z) ≤ max (ρ₁ x y) (ρ₂ x y) + max (ρ₁ y z) (ρ₂ y z)
    refine max_le ?_ ?_
    · linarith [t1 x y z, le_max_left (ρ₁ x y) (ρ₂ x y), le_max_left (ρ₁ y z) (ρ₂ y z)]
    · linarith [t2 x y z, le_max_right (ρ₁ x y) (ρ₂ x y), le_max_right (ρ₁ y z) (ρ₂ y z)]
  · obtain ⟨V₁, hV₁, hV₁ε⟩ := u1 ε hε
    obtain ⟨V₂, hV₂, hV₂ε⟩ := u2 ε hε
    refine ⟨V₁ ∩ V₂, hU.inter V₁ hV₁ V₂ hV₂, fun x y hxy => ?_⟩
    show max (ρ₁ x y) (ρ₂ x y) < ε
    exact max_lt (hV₁ε x y hxy.1) (hV₂ε x y hxy.2)

/-- Engelking 8.1.D.UP1-UP2, property (UP2). For a uniformity `𝒰` on a set `X`, any two distinct
points `x` and `y` are separated by some pseudometric that is uniform with respect to `𝒰`, i.e.
that pseudometric takes a positive value at `(x, y)`. -/
theorem exists_isUniformPseudometric_pos_of_ne {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) (x y : X) (hxy : x ≠ y) :
    ∃ ρ : X → X → ℝ, IsUniformPseudometric U ρ ∧ 0 < ρ x y := by
  -- By (U4), `(x, y)` misses some entourage `V ∈ 𝒰`, since `x ≠ y`.
  obtain ⟨V, hV, hxV⟩ : ∃ V ∈ U, (x, y) ∉ V := by
    by_contra hcon
    have hmem : (x, y) ∈ ⋂₀ U := Set.mem_sInter.2 (fun V hV => by
      by_contra h
      exact hcon ⟨V, hV, h⟩)
    rw [hU.sInter_eq] at hmem
    exact hxy hmem
  -- Corollary 8.1.11 gives a uniform pseudometric whose small pairs lie in `V`.
  obtain ⟨ρ, hρ, hball⟩ := exists_isUniformPseudometric_setOf_lt_one_subset_of_mem U hU V hV
  refine ⟨ρ, hρ, ?_⟩
  by_contra hle
  have hle' : ρ x y ≤ 0 := not_lt.1 hle
  have hmem : (x, y) ∈ {p : X × X | ρ p.1 p.2 < 1} := by
    show ρ x y < 1
    linarith
  exact hxV (hball hmem)

end Engelking
