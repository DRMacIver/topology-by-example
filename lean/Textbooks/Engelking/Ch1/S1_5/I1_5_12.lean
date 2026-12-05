import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_7
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.12. In a normal space, a set is a closed `G_δ`-set exactly when it is the
zero set of a continuous function into the unit interval. -/
theorem isClosed_and_isGδ_iff_exists_continuous_preimage_zero {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (A : Set X) :
    (IsClosed A ∧ IsGδ A) ↔
      ∃ f : X → unitInterval, Continuous f ∧ A = f ⁻¹' {0} := by
  constructor
  · rintro ⟨hAc, hAG⟩
    have : NormalSpace X := (isNormalSpace_iff.1 hX).2
    -- Write `A` as the intersection of open sets `U n`; the complements are closed and miss `A`.
    obtain ⟨U, hUo, hU⟩ := hAG.eq_iInter_nat
    have hAU : ∀ n, A ⊆ U n := fun n => by rw [hU]; exact iInter_subset _ n
    -- Urysohn functions: `0` on `A`, `1` on the closed set `(U n)ᶜ`.
    choose f hf0 hf1 hfI using fun n =>
      exists_continuous_zero_one_of_isClosed hAc (hUo n).isClosed_compl
        (disjoint_compl_right_iff_subset.2 (hAU n))
    -- Weights `1/2^(n+1)`, which sum to `1`.
    set u : ℕ → ℝ := fun n => 1 / 2 / 2 ^ n with hu_def
    have hu_pos : ∀ n, 0 < u n := fun n => by simp only [hu_def]; positivity
    have hu_sum : Summable u := summable_geometric_two' 1
    have hu_tsum : ∑' n, u n = 1 := tsum_geometric_two' 1
    have hbound : ∀ n x, ‖u n * f n x‖ ≤ u n := by
      intro n x
      have h0 : 0 ≤ f n x := (hfI n x).1
      have h1 : f n x ≤ 1 := (hfI n x).2
      rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hu_pos n).le h0)]
      exact mul_le_of_le_one_right (hu_pos n).le h1
    let g : X → ℝ := fun x => ∑' n, u n * f n x
    have hgc : Continuous g :=
      continuous_tsum (fun n => continuous_const.mul (f n).continuous) hu_sum hbound
    have hgI : ∀ x, g x ∈ Icc (0 : ℝ) 1 := by
      intro x
      refine ⟨tsum_nonneg fun n => mul_nonneg (hu_pos n).le (hfI n x).1, ?_⟩
      rw [← hu_tsum]
      exact Summable.tsum_le_tsum (fun n => mul_le_of_le_one_right (hu_pos n).le (hfI n x).2)
        (Summable.of_nonneg_of_le (fun n => mul_nonneg (hu_pos n).le (hfI n x).1)
          (fun n => mul_le_of_le_one_right (hu_pos n).le (hfI n x).2) hu_sum) hu_sum
    refine ⟨fun x => ⟨g x, hgI x⟩, hgc.subtype_mk hgI, ?_⟩
    ext x
    simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff]
    change x ∈ A ↔ g x = 0
    constructor
    · intro hx
      have hfx : ∀ n, f n x = 0 := fun n => by simpa using hf0 n hx
      simp [g, hfx]
    · intro hg
      by_contra hx
      -- Some `U n` misses `x`, so `f n x = 1` and the series is positive.
      have : ∃ n, x ∉ U n := by
        by_contra h
        push Not at h
        exact hx (hU ▸ mem_iInter.2 h)
      obtain ⟨n, hn⟩ := this
      have h1 : f n x = 1 := by simpa using hf1 n hn
      have hpos : 0 < g x := by
        have hle : u n * f n x ≤ g x :=
          (Summable.of_nonneg_of_le (fun m => mul_nonneg (hu_pos m).le (hfI m x).1)
            (fun m => mul_le_of_le_one_right (hu_pos m).le (hfI m x).2) hu_sum).le_tsum n
            (fun m _ => mul_nonneg (hu_pos m).le (hfI m x).1)
        rw [h1, mul_one] at hle
        exact lt_of_lt_of_le (hu_pos n) hle
      linarith
  · rintro ⟨f, hf, rfl⟩
    refine ⟨isClosed_singleton.preimage hf, ?_⟩
    exact IsGδ.preimage hf isClosed_singleton.isGδ

end Engelking
