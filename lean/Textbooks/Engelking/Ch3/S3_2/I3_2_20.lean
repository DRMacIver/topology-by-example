import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_2.I3_2_19
open Set Topology
namespace Engelking

/-- Evaluating a real polynomial at a member of `P` stays in `P`: constants lie in `P`, and `P` is
closed under sums and products. -/
private lemma poly_eval_mem {X : Type*} [TopologicalSpace X] {P : Set (X → ℝ)}
    (hP : IsRingOfFunctions P) (hconst : ∀ c : ℝ, (fun _ : X => c) ∈ P)
    {G : X → ℝ} (hG : G ∈ P) (p : Polynomial ℝ) :
    (fun x => p.eval (G x)) ∈ P := by
  induction p using Polynomial.induction_on with
  | C a => simpa using hconst a
  | add p q hp hq =>
    have e : (fun x => (p + q).eval (G x)) = (fun x => p.eval (G x)) + (fun x => q.eval (G x)) := by
      funext x
      simp
    rw [e]
    exact hP.add_mem hp hq
  | monomial n a ih =>
    have e : (fun x => (Polynomial.C a * Polynomial.X ^ (n + 1)).eval (G x)) =
        (fun x => (Polynomial.C a * Polynomial.X ^ n).eval (G x)) * G := by
      funext x
      simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X,
        Pi.mul_apply]
      ring
    rw [e]
    exact hP.mul_mem ih hG

/-- If `g ∈ P` takes values in `[-1, 1]`, then `|g| ∈ P`. This uses the polynomial approximations
of the square root on the unit interval, applied to `g · g`. -/
private lemma abs_mem_of_abs_le_one {X : Type*} [TopologicalSpace X] {P : Set (X → ℝ)}
    (hP : IsRingOfFunctions P) (hconst : ∀ c : ℝ, (fun _ : X => c) ∈ P)
    (hclosed : ∀ (fi : ℕ → X → ℝ) (h : X → ℝ), (∀ i, fi i ∈ P) → IsUniformLimit fi h → h ∈ P)
    {g : X → ℝ} (hg : g ∈ P) (hb : ∀ x, |g x| ≤ 1) :
    (fun x => |g x|) ∈ P := by
  obtain ⟨w, hw⟩ := exists_polynomial_seq_isUniformLimit_sqrt_on_unitInterval
  have hG : (fun x => g x * g x) ∈ P := hP.mul_mem hg hg
  have hsq : ∀ x, 0 ≤ g x * g x ∧ g x * g x ≤ 1 := fun x =>
    ⟨mul_self_nonneg _, by nlinarith [abs_nonneg (g x), hb x, abs_mul_abs_self (g x)]⟩
  have hlim : IsUniformLimit (fun i x => (w i).eval (g x * g x)) (fun x => |g x|) := by
    intro ε hε
    obtain ⟨k, hk⟩ := hw ε hε
    refine ⟨k, fun x i hi => ?_⟩
    have h := hk ⟨g x * g x, (hsq x).1, (hsq x).2⟩ i hi
    simp only [Real.sqrt_mul_self_eq_abs] at h
    exact h
  exact hclosed (fun i x => (w i).eval (g x * g x)) (fun x => |g x|)
    (fun i => poly_eval_mem hP hconst hG (w i)) hlim

/-- If `g ∈ P` is bounded, then `|g| ∈ P`. We rescale `g` into `[-1, 1]` using a constant. -/
private lemma abs_mem_of_bdd {X : Type*} [TopologicalSpace X] {P : Set (X → ℝ)}
    (hP : IsRingOfFunctions P) (hconst : ∀ c : ℝ, (fun _ : X => c) ∈ P)
    (hclosed : ∀ (fi : ℕ → X → ℝ) (h : X → ℝ), (∀ i, fi i ∈ P) → IsUniformLimit fi h → h ∈ P)
    {g : X → ℝ} (hg : g ∈ P) (hbdd : IsBoundedFunction g) :
    (fun x => |g x|) ∈ P := by
  obtain ⟨c, hcpos, hc⟩ : ∃ c : ℝ, 0 < c ∧ ∀ x, |g x| < c := by
    obtain ⟨hA, hB⟩ := isBoundedFunction_iff.1 hbdd
    obtain ⟨a, ha⟩ := hA
    obtain ⟨b, hb⟩ := hB
    refine ⟨|a| + |b| + 1, by positivity, fun x => ?_⟩
    have h1 : b ≤ g x := hb ⟨x, rfl⟩
    have h2 : g x ≤ a := ha ⟨x, rfl⟩
    rw [abs_lt]
    constructor
    · linarith [neg_abs_le b, abs_nonneg a]
    · linarith [le_abs_self a, abs_nonneg b]
  have hh : (fun x => c⁻¹ * g x) ∈ P := hP.mul_mem (hconst c⁻¹) hg
  have hb1 : ∀ x, |c⁻¹ * g x| ≤ 1 := fun x => by
    rw [abs_mul, abs_of_pos (inv_pos.2 hcpos), inv_mul_le_iff₀ hcpos]
    linarith [hc x]
  have hA1 := abs_mem_of_abs_le_one hP hconst hclosed hh hb1
  have e : (fun x => |g x|) = (fun _ : X => c) * (fun x => |c⁻¹ * g x|) := by
    funext x
    simp only [Pi.mul_apply, abs_mul, abs_of_pos (inv_pos.2 hcpos)]
    rw [← mul_assoc, mul_inv_cancel₀ hcpos.ne', one_mul]
  rw [e]
  exact hP.mul_mem (hconst c) hA1

/-- Engelking 3.2.20 (maximum). Let `P` be a ring of continuous bounded real-valued functions on a
space `X`, containing all constant functions and closed under uniform limits of sequences from `P`.
Then for `f, g ∈ P` the pointwise maximum of `f` and `g` lies in `P`. -/
theorem max_mem_of_isRingOfFunctions_bounded_const_closed {X : Type*} [TopologicalSpace X]
    {P : Set (X → ℝ)} (hP : IsRingOfFunctions P) (hbdd : ∀ φ ∈ P, IsBoundedFunction φ)
    (hconst : ∀ c : ℝ, (fun _ : X => c) ∈ P)
    (hclosed : ∀ (fi : ℕ → X → ℝ) (h : X → ℝ), (∀ i, fi i ∈ P) → IsUniformLimit fi h → h ∈ P)
    {f g : X → ℝ} (hf : f ∈ P) (hg : g ∈ P) :
    (fun x => max (f x) (g x)) ∈ P := by
  have habs : (fun x => |(f - g) x|) ∈ P :=
    abs_mem_of_bdd hP hconst hclosed (hP.sub_mem hf hg) (hbdd _ (hP.sub_mem hf hg))
  have hsum : (fun x => f x + g x + |(f - g) x|) ∈ P :=
    hP.add_mem (hP.add_mem hf hg) habs
  have key := hP.mul_mem (hconst (1 / 2)) hsum
  have e : (fun x => max (f x) (g x)) =
      (fun _ : X => (1 / 2 : ℝ)) * (fun x => f x + g x + |(f - g) x|) := by
    funext x
    simp only [Pi.mul_apply, Pi.sub_apply]
    rcases le_total (f x) (g x) with h | h
    · rw [abs_of_nonpos (sub_nonpos.2 h), max_eq_right h]
      ring
    · rw [abs_of_nonneg (sub_nonneg.2 h), max_eq_left h]
      ring
  rw [e]
  exact key

/-- Engelking 3.2.20 (minimum). Under the same hypotheses as the maximum statement, the pointwise
minimum of two members `f, g ∈ P` lies in `P`. -/
theorem min_mem_of_isRingOfFunctions_bounded_const_closed {X : Type*} [TopologicalSpace X]
    {P : Set (X → ℝ)} (hP : IsRingOfFunctions P) (hbdd : ∀ φ ∈ P, IsBoundedFunction φ)
    (hconst : ∀ c : ℝ, (fun _ : X => c) ∈ P)
    (hclosed : ∀ (fi : ℕ → X → ℝ) (h : X → ℝ), (∀ i, fi i ∈ P) → IsUniformLimit fi h → h ∈ P)
    {f g : X → ℝ} (hf : f ∈ P) (hg : g ∈ P) :
    (fun x => min (f x) (g x)) ∈ P := by
  have habs : (fun x => |(f - g) x|) ∈ P :=
    abs_mem_of_bdd hP hconst hclosed (hP.sub_mem hf hg) (hbdd _ (hP.sub_mem hf hg))
  have hdiff : (fun x => f x + g x - |(f - g) x|) ∈ P :=
    hP.sub_mem (hP.add_mem hf hg) habs
  have key := hP.mul_mem (hconst (1 / 2)) hdiff
  have e : (fun x => min (f x) (g x)) =
      (fun _ : X => (1 / 2 : ℝ)) * (fun x => f x + g x - |(f - g) x|) := by
    funext x
    simp only [Pi.mul_apply, Pi.sub_apply]
    rcases le_total (f x) (g x) with h | h
    · rw [abs_of_nonpos (sub_nonpos.2 h), min_eq_left h]
      ring
    · rw [abs_of_nonneg (sub_nonneg.2 h), min_eq_right h]
      ring
  rw [e]
  exact key

end Engelking
