import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_6.I2_6_11

open Set Topology

namespace Engelking

/-- The balls `U_i(f)` of the uniform topology are open. A ball is closed under uniform limits:
a uniform limit of functions outside the ball lies outside the ball too. -/
private lemma isOpen_uniformBall_admissible {X : Type} [TopologicalSpace X] (f : C(X, ℝ))
    (i : ℕ+) : IsOpen[uniformTopology X] (uniformBall f i) := by
  let : TopologicalSpace C(X, ℝ) := uniformTopology X
  rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
  intro g hg
  rw [closure_uniformTopology] at hg
  obtain ⟨fi, hfi, hlim⟩ := hg
  intro hgU
  obtain ⟨a, ha, hga⟩ := hgU
  have hpos : 0 < (1 / ((i : ℕ) : ℝ) - a) / 2 := by linarith
  obtain ⟨k, hk⟩ := hlim _ hpos
  apply hfi k
  refine ⟨a + (1 / ((i : ℕ) : ℝ) - a) / 2, by linarith, fun x => ?_⟩
  have h1 : |f x - g x| < a := hga x
  have h2 : |g x - fi k x| < (1 / ((i : ℕ) : ℝ) - a) / 2 := hk x k le_rfl
  have h3 := abs_sub_le (f x) (g x) (fi k x)
  linarith

/-- Every function lies in its own ball, since the radius `1/(2i)` is positive. -/
private lemma mem_uniformBall_admissible {X : Type} [TopologicalSpace X] (f : C(X, ℝ))
    (i : ℕ+) : f ∈ uniformBall f i := by
  have hi : (0 : ℝ) < ((i : ℕ) : ℝ) := by exact_mod_cast i.pos
  have hpos : (0 : ℝ) < 1 / ((i : ℕ) : ℝ) := one_div_pos.2 hi
  exact ⟨1 / ((i : ℕ) : ℝ) / 2, half_lt_self hpos, fun x => by
    rw [sub_self, abs_zero]
    exact half_pos hpos⟩

/-- Engelking 2.6.D.uniform-admissible. The topology of uniform convergence on `ℝ^X = C(X, ℝ)` is
admissible in the sense of the glossary's `IsAdmissibleTopology`. The book derives this from
Proposition 2.6.11 (the characterisation of admissible topologies by continuity of evaluation).

The space `X` lives in `Type` (universe 0) because the target `ℝ` does and `IsAdmissibleTopology`
uses one universe for both `X` and `Y`. -/
theorem uniformTopology_isAdmissibleTopology (X : Type) [TopologicalSpace X] :
    IsAdmissibleTopology (uniformTopology X) := by
  let : TopologicalSpace C(X, ℝ) := uniformTopology X
  refine (isAdmissibleTopology_iff_continuous_evaluationMap (uniformTopology X)).2 ?_
  -- Continuity of evaluation: near `(f, x)`, use a uniform ball around `f` and a small
  -- neighbourhood of `x` on which `f` barely changes.
  refine continuous_def.2 fun V hV => ?_
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨f, x⟩ hfx
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV (f x) hfx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  set i : ℕ+ := n.succPNat with hi_def
  have hi : 1 / ((i : ℕ) : ℝ) < ε / 2 := by
    rw [hi_def]
    simpa [Nat.succPNat_coe] using hn
  have hipos : (0 : ℝ) < ((i : ℕ) : ℝ) := by exact_mod_cast i.pos
  have hopen : IsOpen (uniformBall f i ×ˢ (f ⁻¹' Metric.ball (f x) (ε / 2))) :=
    (isOpen_uniformBall_admissible f i).prod (f.continuous.isOpen_preimage _ Metric.isOpen_ball)
  refine ⟨uniformBall f i ×ˢ (f ⁻¹' Metric.ball (f x) (ε / 2)), ?_, hopen, ?_⟩
  · rintro ⟨g, y⟩ ⟨hg, hy⟩
    have hg' : ∃ a : ℝ, a < 1 / ((i : ℕ) : ℝ) ∧ ∀ z, |f z - g z| < a := hg
    have hy' : dist (f y) (f x) < ε / 2 := hy
    obtain ⟨a, ha, hga⟩ := hg'
    have h1 : |f y - g y| < a := hga y
    have h4 : |g y - f y| < a := by rw [abs_sub_comm]; exact h1
    have h5 : a < ε / 2 := lt_trans ha hi
    rw [Real.dist_eq] at hy'
    have h3 := abs_sub_le (g y) (f y) (f x)
    show g y ∈ V
    refine hball ?_
    rw [Metric.mem_ball, Real.dist_eq]
    linarith
  · refine ⟨mem_uniformBall_admissible f i, ?_⟩
    show f x ∈ Metric.ball (f x) (ε / 2)
    exact Metric.mem_ball_self (half_pos hε)

end Engelking
