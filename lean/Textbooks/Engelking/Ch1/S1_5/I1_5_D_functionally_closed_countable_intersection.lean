import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.functionally-closed-countable-intersection. The intersection of a sequence
of functionally closed subsets of a space is functionally closed. -/
theorem isFunctionallyClosed_iInter_nat (X : Type u) [TopologicalSpace X] (A : ℕ → Set X)
    (h : ∀ i, IsFunctionallyClosed (A i)) :
    IsFunctionallyClosed (⋂ i, A i) := by
  -- Pick continuous `f i : X → I` with zero set `A i`, as in the book.
  choose f hf hA using h
  -- Weights `1/2^(i+1)`: they are positive, summable, and sum to `1`.
  set c : ℕ → ℝ := fun i => 1 / 2 / 2 ^ i with hc
  have hc_pos : ∀ i, 0 < c i := fun i => by simp only [hc]; positivity
  have hcs : Summable c := summable_geometric_two' 1
  have hsum1 : ∑' i, c i = 1 := tsum_geometric_two' 1
  have hb : ∀ i x, 0 ≤ (f i x : ℝ) ∧ (f i x : ℝ) ≤ 1 := fun i x => ⟨(f i x).2.1, (f i x).2.2⟩
  -- The combined function `F = ∑ c i * f i` with values in `[0, 1]`.
  have hterm_nonneg : ∀ i x, 0 ≤ c i * (f i x : ℝ) := fun i x =>
    mul_nonneg (hc_pos i).le (hb i x).1
  have hterm_le : ∀ i x, c i * (f i x : ℝ) ≤ c i := fun i x =>
    mul_le_of_le_one_right (hc_pos i).le (hb i x).2
  have hsumm : ∀ x, Summable (fun i => c i * (f i x : ℝ)) := fun x =>
    Summable.of_nonneg_of_le (fun i => hterm_nonneg i x) (fun i => hterm_le i x) hcs
  set F : X → ℝ := fun x => ∑' i, c i * (f i x : ℝ) with hF
  -- Continuity of `F` by the Weierstrass M-test (uniform convergence).
  have hFc : Continuous F := by
    refine continuous_tsum (fun i => ?_) hcs (fun i x => ?_)
    · exact continuous_const.mul (continuous_subtype_val.comp (hf i))
    · rw [Real.norm_eq_abs, abs_of_nonneg (hterm_nonneg i x)]
      exact hterm_le i x
  have hF0 : ∀ x, 0 ≤ F x := fun x => tsum_nonneg (fun i => hterm_nonneg i x)
  have hF1 : ∀ x, F x ≤ 1 := fun x => by
    calc F x ≤ ∑' i, c i := Summable.tsum_le_tsum (fun i => hterm_le i x) (hsumm x) hcs
      _ = 1 := hsum1
  -- `F x = 0` exactly when every `f i x = 0`, since all terms are nonnegative.
  have hzero : ∀ x, F x = 0 ↔ ∀ i, f i x = 0 := by
    intro x
    constructor
    · intro h0 i
      by_contra hne
      have hne' : (f i x : ℝ) ≠ 0 := fun h' => hne (Subtype.ext h')
      have hpos : 0 < c i * (f i x : ℝ) :=
        mul_pos (hc_pos i) (lt_of_le_of_ne (hb i x).1 (Ne.symm hne'))
      have hpos' : 0 < ∑' j, c j * (f j x : ℝ) :=
        Summable.tsum_pos (hsumm x) (fun j => hterm_nonneg j x) i hpos
      linarith
    · intro h0
      simp [hF, h0]
  refine ⟨fun x => ⟨F x, hF0 x, hF1 x⟩, Continuous.subtype_mk hFc _, ?_⟩
  ext x
  simp only [mem_iInter, mem_preimage, mem_singleton_iff, hA]
  constructor
  · intro hx
    apply Subtype.ext
    exact (hzero x).2 (fun i => hx i)
  · intro hx i
    have hFx : F x = 0 := congrArg Subtype.val hx
    exact (hzero x).1 hFx i

end Engelking
