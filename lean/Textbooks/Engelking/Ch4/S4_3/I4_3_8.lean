import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_2
import Engelking.Ch4.S4_1.I4_1_3
open Set Topology
namespace Engelking

universe u

/-- If `min(1, t) ≤ δ` with `δ < 1`, then `t ≤ δ`. -/
private theorem le_of_minOne_le' {t δ : ℝ} (hδ : δ < 1) (h : min 1 t ≤ δ) : t ≤ δ := by
  rcases min_cases 1 t with ⟨h1, _⟩ | ⟨h1, _⟩ <;> linarith

/-- If `min(1, t) < δ` with `δ ≤ 1`, then `t < δ`. -/
private theorem lt_of_minOne_lt' {t δ : ℝ} (hδ : δ ≤ 1) (h : min 1 t < δ) : t < δ := by
  rcases min_cases 1 t with ⟨h1, _⟩ | ⟨h1, _⟩ <;> linarith

/-- Convergence of a real sequence to `0` is unchanged by truncation at `1`, for nonnegative terms. -/
private theorem tendsto_zero_minOne_iff' {f : ℕ → ℝ} (hf : ∀ i, 0 ≤ f i) :
    Filter.Tendsto (fun i => min 1 (f i)) Filter.atTop (nhds 0) ↔
      Filter.Tendsto f Filter.atTop (nhds 0) := by
  constructor
  · intro hg
    rw [tendsto_order] at hg ⊢
    refine ⟨fun a ha => Filter.Eventually.of_forall fun i => lt_of_lt_of_le ha (hf i),
      fun a ha => ?_⟩
    have hm : 0 < min a 1 := lt_min ha one_pos
    filter_upwards [hg.2 _ hm] with i hi
    exact lt_of_lt_of_le (lt_of_minOne_lt' (min_le_right a 1) hi) (min_le_left a 1)
  · intro hf'
    have h := Filter.Tendsto.min (tendsto_const_nhds (x := (1 : ℝ))) hf'
    rw [min_eq_right zero_le_one] at h
    exact h

/-- Truncation at `1` leaves the Cauchy sequences of a metric unchanged. -/
private theorem isCauchySeqMetric_minOne_iff {X : Type u} (ρ : X → X → ℝ) (s : ℕ → X) :
    IsCauchySeqMetric (fun x y => min 1 (ρ x y)) s ↔ IsCauchySeqMetric ρ s := by
  constructor
  · intro h ε hε
    obtain ⟨k, hk⟩ := h (min ε (1 / 2)) (lt_min hε (by norm_num))
    refine ⟨k, fun i hi => ?_⟩
    have hδ : min ε (1 / 2) < (1 : ℝ) := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
    have h3 : min 1 (ρ (s i) (s k)) ≤ min ε (1 / 2) := hk i hi
    exact le_trans (le_of_minOne_le' hδ h3) (min_le_left _ _)
  · intro h ε hε
    obtain ⟨k, hk⟩ := h ε hε
    refine ⟨k, fun i hi => ?_⟩
    exact le_trans (min_le_right 1 _) (hk i hi)

/-- The truncated metric `min(1, ρ)` has the same convergent sequences as `ρ`. -/
private theorem convergesTo_minOne_iff {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (s : ℕ → X) (p : X) :
    ConvergesTo (fun x y => min 1 (ρ x y)) s p ↔ ConvergesTo ρ s p := by
  obtain ⟨⟨_, h2, _, _⟩, _⟩ := hρ
  unfold ConvergesTo
  exact tendsto_zero_minOne_iff' (fun i => h2 p (s i))

/-- Engelking 4.3.8. Every complete metric on a set admits an equivalent complete metric bounded by `1`
(the metric is truncated at `1`). The bound is stated as `≤ 1`, which is the book's reading of "bounded by 1"
in §4.2; the strict reading `δ(X) < 1` would make the claim false (for `ℝ`, the truncated metric has diameter `1`). -/
theorem exists_isMetric_isCompleteMetric_equivalent_le_one (X : Type u) (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (hc : IsCompleteMetric ρ) :
    ∃ ρ₁ : X → X → ℝ, IsMetric ρ₁ ∧ IsCompleteMetric ρ₁ ∧ EquivalentMetrics ρ ρ₁ ∧
      ∀ x y : X, ρ₁ x y ≤ 1 := by
  refine ⟨fun x y => min 1 (ρ x y), isMetric_minOneMetric hρ, ?_, ?_, fun x y => min_le_left _ _⟩
  · intro s hs
    obtain ⟨p, hp⟩ := hc s ((isCauchySeqMetric_minOne_iff ρ s).1 hs)
    exact ⟨p, (convergesTo_minOne_iff hρ s p).2 hp⟩
  · exact (equivalentMetrics_iff_same_convergence hρ (isMetric_minOneMetric hρ)).2
      (fun x s => (convergesTo_minOne_iff hρ s x).symm)

end Engelking
