import Engelking.Glossary.Ch2

open Set Topology Filter

namespace Engelking

universe u

/-- Auxiliary function `F(z, x) = 2zx / (z² + x²)` on `ℝ`. In Lean `0 / 0 = 0`, so `F` is
defined everywhere, and it is continuous in each variable separately while failing to be
jointly continuous at the origin. -/
private noncomputable def bumpF (z x : ℝ) : ℝ := 2 * z * x / (z ^ 2 + x ^ 2)

private lemma bumpF_zero_left (x : ℝ) : bumpF 0 x = 0 := by simp [bumpF]

private lemma bumpF_zero_right (z : ℝ) : bumpF z 0 = 0 := by simp [bumpF]

/-- Along the diagonal, `F` is identically `1` away from the origin. -/
private lemma bumpF_diag (t : ℝ) (ht : t ≠ 0) : bumpF t t = 1 := by
  have hne : t ^ 2 + t ^ 2 ≠ 0 := by positivity
  unfold bumpF
  rw [div_eq_one_iff_eq hne]
  ring

private lemma continuous_bumpF_left (x : ℝ) : Continuous fun z => bumpF z x := by
  by_cases hx : x = 0
  · subst hx
    simp only [bumpF_zero_right]
    exact continuous_const
  · have hpos : ∀ z : ℝ, z ^ 2 + x ^ 2 ≠ 0 := fun z => by positivity
    unfold bumpF
    exact Continuous.div ((continuous_const.mul continuous_id).mul continuous_const)
      ((continuous_id.pow 2).add continuous_const) hpos

private lemma continuous_bumpF_right (z : ℝ) : Continuous fun x => bumpF z x := by
  by_cases hz : z = 0
  · subst hz
    simp only [bumpF_zero_left]
    exact continuous_const
  · have hpos : ∀ x : ℝ, z ^ 2 + x ^ 2 ≠ 0 := fun x => by positivity
    unfold bumpF
    exact Continuous.div (continuous_const.mul continuous_id)
      ((continuous_const.pow 2).add (continuous_id.pow 2)) hpos

/-- Engelking 2.6.D.pointwise-not-admissible. The topology of pointwise convergence on the function
space `Y^X = C(X, Y)` is not admissible in general: there are spaces `X` and `Y` for which some
pointwise-continuous family `g : Z → Y^X` has a jointly discontinuous uncurrying `Λ⁻¹(g)`. -/
theorem not_isAdmissibleTopology_pointwiseTopology :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      ¬ IsAdmissibleTopology (pointwiseTopology X Y) := by
  refine ⟨ULift.{u} ℝ, ULift.{u} ℝ, inferInstance, inferInstance, ?_⟩
  intro hadm
  unfold IsAdmissibleTopology at hadm
  -- The family `z ↦ (x ↦ F(z, x))`, a map from `ULift ℝ` into `C(ULift ℝ, ULift ℝ)`.
  let G : ULift.{u} ℝ → C(ULift.{u} ℝ, ULift.{u} ℝ) := fun z =>
    ⟨fun x => ULift.up (bumpF z.down x.down),
      continuous_uliftUp.comp ((continuous_bumpF_right z.down).comp continuous_uliftDown)⟩
  -- Pointwise continuity: each evaluation at a point `x` is continuous in `z`.
  have hG : @Continuous (ULift.{u} ℝ) C(ULift.{u} ℝ, ULift.{u} ℝ) _
      (pointwiseTopology (ULift.{u} ℝ) (ULift.{u} ℝ)) G := by
    refine continuous_induced_rng.2 ?_
    refine continuous_pi fun x => ?_
    show Continuous fun z : ULift.{u} ℝ => ULift.up (bumpF z.down x.down)
    exact continuous_uliftUp.comp ((continuous_bumpF_left x.down).comp continuous_uliftDown)
  -- Admissibility would make the uncurrying continuous, hence so is `t ↦ F(t, t)`.
  have hc := hadm (ULift.{u} ℝ) G hG
  have hk : Continuous fun t : ULift.{u} ℝ => bumpF t.down t.down := by
    have h1 : Continuous fun t : ULift.{u} ℝ => ((t, t) : ULift.{u} ℝ × ULift.{u} ℝ) :=
      continuous_id.prodMk continuous_id
    exact continuous_uliftDown.comp (hc.comp h1)
  -- Along the sequence `1/(n+1) → 0` the values are all `1`, but the value at `0` is `0`.
  have hs : Tendsto (fun n : ℕ => ULift.up (1 / ((n : ℝ) + 1))) atTop (𝓝 0) :=
    (continuous_uliftUp.tendsto (0 : ℝ)).comp tendsto_one_div_add_atTop_nhds_zero_nat
  have h3 := (hk.tendsto 0).comp hs
  have h4 : ((fun t : ULift.{u} ℝ => bumpF t.down t.down) ∘
      (fun n : ℕ => ULift.up (1 / ((n : ℝ) + 1)))) = fun _ => (1 : ℝ) := by
    funext n
    exact bumpF_diag (1 / ((n : ℝ) + 1)) (by positivity)
  rw [h4] at h3
  have h6 := tendsto_nhds_unique h3 tendsto_const_nhds
  norm_num [bumpF] at h6

end Engelking
