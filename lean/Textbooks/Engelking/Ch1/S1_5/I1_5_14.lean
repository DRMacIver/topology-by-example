import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.14. For two disjoint functionally closed sets in a space there is one continuous
function into the unit interval whose zero set is the first set and whose one set is the second. -/
theorem exists_continuous_zero_set_eq_A_one_set_eq_B {X : Type u} [TopologicalSpace X]
    {A B : Set X} (hA : IsFunctionallyClosed A) (hB : IsFunctionallyClosed B)
    (hAB : A ∩ B = ∅) :
    ∃ f : X → unitInterval, Continuous f ∧ A = f ⁻¹' {0} ∧ B = f ⁻¹' {1} := by
  -- Take `g` vanishing exactly on `A` and `h` vanishing exactly on `B`.
  obtain ⟨g, hg, rfl⟩ := hA
  obtain ⟨h, hh, rfl⟩ := hB
  -- The two functions cannot both vanish at a point, since that point would lie in `A ∩ B`.
  have hsum : ∀ x, (0 : ℝ) < (g x : ℝ) + (h x : ℝ) := by
    intro x
    rcases (add_nonneg (unitInterval.nonneg (g x)) (unitInterval.nonneg (h x))).lt_or_eq with hlt | heq
    · exact hlt
    · exfalso
      have h1 : (g x : ℝ) = 0 := by linarith [unitInterval.nonneg (g x), unitInterval.nonneg (h x)]
      have h2 : (h x : ℝ) = 0 := by linarith [unitInterval.nonneg (g x), unitInterval.nonneg (h x)]
      have hx : x ∈ g ⁻¹' {0} ∩ h ⁻¹' {0} :=
        ⟨Subtype.ext h1, Subtype.ext h2⟩
      rw [hAB] at hx
      simp at hx
  have hgc : Continuous fun x => (g x : ℝ) := continuous_subtype_val.comp hg
  have hhc : Continuous fun x => (h x : ℝ) := continuous_subtype_val.comp hh
  -- The quotient `g / (g + h)` is continuous because the denominator never vanishes.
  have hFc : Continuous fun x => (g x : ℝ) / ((g x : ℝ) + (h x : ℝ)) :=
    hgc.div (hgc.add hhc) fun x => (hsum x).ne'
  have hFI : ∀ x, (g x : ℝ) / ((g x : ℝ) + (h x : ℝ)) ∈ unitInterval := fun x =>
    ⟨div_nonneg (unitInterval.nonneg (g x)) (hsum x).le,
      (div_le_one (hsum x)).2 (by linarith [unitInterval.nonneg (h x)])⟩
  refine ⟨fun x => ⟨(g x : ℝ) / ((g x : ℝ) + (h x : ℝ)), hFI x⟩,
    Continuous.subtype_mk hFc _, ?_, ?_⟩
  · ext x
    simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff]
    simp only [Set.Icc.coe_zero]
    rw [div_eq_zero_iff]
    constructor
    · intro h0
      exact Or.inl h0
    · rintro (h0 | h0)
      · exact h0
      · linarith [hsum x]
  · ext x
    simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff]
    simp only [Set.Icc.coe_one, Set.Icc.coe_zero]
    rw [div_eq_one_iff_eq (hsum x).ne']
    constructor
    · intro h0
      linarith
    · intro h0
      linarith

/-- Engelking 1.5.14. Two disjoint functionally closed sets in a space are completely separated. -/
theorem completelySeparated_of_isFunctionallyClosed_disjoint {X : Type u} [TopologicalSpace X]
    {A B : Set X} (hA : IsFunctionallyClosed A) (hB : IsFunctionallyClosed B)
    (hAB : A ∩ B = ∅) : CompletelySeparated A B := by
  obtain ⟨f, hf, hA', hB'⟩ := exists_continuous_zero_set_eq_A_one_set_eq_B hA hB hAB
  refine ⟨f, hf, fun x hx => ?_, fun x hx => ?_⟩
  · rw [hA'] at hx
    exact hx
  · rw [hB'] at hx
    exact hx

end Engelking
