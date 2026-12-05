import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_5.I1_5_12

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.5.D.functionally-closed-via-R. The real line is perfectly normal. -/
theorem isPerfectlyNormal_real : IsPerfectlyNormal ℝ := by
  -- `ℝ` is metrizable, hence perfectly normal (and `T₁`).
  exact isPerfectlyNormal_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 1.5.D.functionally-closed-via-R. A subset of a space is functionally closed exactly
when it is the inverse image, under some continuous real-valued function, of a closed subset of ℝ. -/
theorem isFunctionallyClosed_iff_exists_continuous_real_preimage_closed
    {X : Type u} [TopologicalSpace X] {A : Set X} :
    IsFunctionallyClosed A ↔
      ∃ f : X → ℝ, Continuous f ∧ ∃ C : Set ℝ, IsClosed C ∧ A = f ⁻¹' C := by
  constructor
  · intro hA
    -- Take the real-valued zero function `g` and the closed set `{0}`.
    obtain ⟨g, hg, hAg⟩ := isFunctionallyClosed_iff_exists_real.1 hA
    exact ⟨g, hg, {0}, isClosed_singleton, hAg⟩
  · rintro ⟨f, hf, C, hC, rfl⟩
    -- Since `ℝ` is perfectly normal, `C` is a closed `G_δ`, so by Corollary 1.5.12 it is the
    -- zero set of a continuous function `h : ℝ → I`; then `h ∘ f` works for `f⁻¹ C`.
    obtain ⟨hR, hG⟩ := isPerfectlyNormal_real
    obtain ⟨h, hh, hCh⟩ :=
      (isClosed_and_isGδ_iff_exists_continuous_preimage_zero hR C).1 ⟨hC, hG C hC⟩
    refine ⟨h ∘ f, hh.comp hf, ?_⟩
    rw [hCh, Set.preimage_comp]

/-- Engelking 1.5.D.functionally-closed-via-R. A subset of a space is functionally open exactly
when it is the inverse image, under some continuous real-valued function, of an open subset of ℝ. -/
theorem isFunctionallyOpen_iff_exists_continuous_real_preimage_open
    {X : Type u} [TopologicalSpace X] {A : Set X} :
    IsFunctionallyOpen A ↔
      ∃ f : X → ℝ, Continuous f ∧ ∃ C : Set ℝ, IsOpen C ∧ A = f ⁻¹' C := by
  unfold IsFunctionallyOpen
  rw [isFunctionallyClosed_iff_exists_continuous_real_preimage_closed]
  constructor
  · rintro ⟨f, hf, C, hC, hAc⟩
    refine ⟨f, hf, Cᶜ, hC.isOpen_compl, ?_⟩
    rw [← compl_compl A, hAc, Set.preimage_compl]
  · rintro ⟨f, hf, C, hC, hA⟩
    refine ⟨f, hf, Cᶜ, hC.isClosed_compl, ?_⟩
    rw [hA, Set.preimage_compl]

end Engelking
