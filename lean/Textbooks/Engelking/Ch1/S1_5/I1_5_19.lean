import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_5.I1_5_13
import Engelking.Ch1.S1_5.I1_5_14
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.19. Vedenissoff's characterization of perfect normality for a `T₁`-space:
the following are equivalent: perfect normality; every open set is functionally open;
every closed set is functionally closed; and any two disjoint closed sets are exactly the
zero set and the one set of some continuous function to the unit interval. -/
theorem vedenissoff_tfae {X : Type u} [TopologicalSpace X] [T1Space X] :
    [ Engelking.IsPerfectlyNormal X,
      ∀ U : Set X, IsOpen U → IsFunctionallyOpen U,
      ∀ F : Set X, IsClosed F → IsFunctionallyClosed F,
      ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
        ∃ f : X → unitInterval, Continuous f ∧ f ⁻¹' {0} = A ∧ f ⁻¹' {1} = B ].TFAE := by
  tfae_have 1 → 2 := by
    intro h U hU
    obtain ⟨hN, hG⟩ := h
    -- An open set is `F_σ` because its complement is a closed `G_δ`-set.
    have hUF : IsFsigma U := by
      rw [isFsigma_iff_isGδ_compl]
      exact hG Uᶜ hU.isClosed_compl
    -- Normality plus `F_σ` gives a function `f` with `U = f⁻¹((0,1])` (1.5.13).
    obtain ⟨f, hf, hUeq⟩ := (isOpen_and_isFsigma_iff_exists_continuous_preimage_Ioc hN U).1
      ⟨hU, hUF⟩
    refine ⟨f, hf, ?_⟩
    ext x
    rw [hUeq]
    simp only [mem_compl_iff, mem_preimage, mem_Ioc, mem_singleton_iff]
    constructor
    · intro h0
      by_contra h1
      exact h0 ⟨lt_of_le_of_ne unitInterval.nonneg' (Ne.symm h1), unitInterval.le_one'⟩
    · intro h1 hmem
      exact not_lt.2 h1.le hmem.1
  tfae_have 2 → 3 := by
    intro h F hF
    -- The complement of a closed set is open, so it is functionally open.
    have h' := h Fᶜ hF.isOpen_compl
    unfold IsFunctionallyOpen at h'
    rwa [compl_compl] at h'
  tfae_have 3 → 4 := by
    intro h A B hA hB hAB
    obtain ⟨f, hf, hA', hB'⟩ := exists_continuous_zero_set_eq_A_one_set_eq_B
      (h A hA) (h B hB) (disjoint_iff_inter_eq_empty.1 hAB)
    exact ⟨f, hf, hA'.symm, hB'.symm⟩
  tfae_have 4 → 1 := by
    intro h
    unfold IsPerfectlyNormal IsNormalSpace
    refine ⟨⟨inferInstance, ?_⟩, ?_⟩
    · -- Normality: separate `A` and `B` by the open sets `{f < 1/2}` and `{f > 1/2}`.
      intro A B hA hB hAB
      obtain ⟨f, hf, hA0, hB1⟩ := h A B hA hB (disjoint_iff_inter_eq_empty.2 hAB)
      have hfc : Continuous fun x => (f x : ℝ) := continuous_subtype_val.comp hf
      refine ⟨{x | (f x : ℝ) < 1 / 2}, {x | 1 / 2 < (f x : ℝ)},
        isOpen_lt hfc continuous_const, isOpen_lt continuous_const hfc, ?_, ?_, ?_⟩
      · intro x hx
        have hfx : f x = 0 := by
          rw [← hA0] at hx
          exact hx
        show (f x : ℝ) < 1 / 2
        rw [hfx]
        norm_num
      · intro x hx
        have hfx : f x = 1 := by
          rw [← hB1] at hx
          exact hx
        show 1 / 2 < (f x : ℝ)
        rw [hfx]
        norm_num
      · ext x
        simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
        intro h1 h2
        linarith
    · -- Each closed `F` is the zero set of some `f` (take the pair `F`, `∅`), hence a `G_δ`.
      intro F hF
      obtain ⟨g, hg, hg0, -⟩ := h F ∅ hF isClosed_empty (Set.disjoint_empty F)
      have hgc : Continuous fun x => (g x : ℝ) := continuous_subtype_val.comp hg
      have hset : F = ⋂ n : ℕ, {x | (g x : ℝ) < 1 / ((n : ℝ) + 1)} := by
        rw [← hg0]
        ext x
        simp only [mem_preimage, mem_singleton_iff, mem_iInter, mem_ofPred_eq]
        constructor
        · intro h0 n
          have h0' : (g x : ℝ) = 0 := by rw [h0]; simp
          rw [h0']
          positivity
        · intro hn
          by_contra h0
          have hne : (g x : ℝ) ≠ 0 := fun e => h0 (Subtype.ext (e.trans (by simp)))
          have hpos : (0 : ℝ) < (g x : ℝ) :=
            lt_of_le_of_ne (unitInterval.nonneg (g x)) (Ne.symm hne)
          obtain ⟨n, hn'⟩ := exists_nat_one_div_lt hpos
          exact absurd (hn n) (not_lt.2 hn'.le)
      rw [hset]
      exact IsGδ.iInter_of_isOpen fun n => isOpen_lt hgc continuous_const
  tfae_finish

end Engelking
