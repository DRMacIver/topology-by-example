/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0498.Fold
public import TopologyByExample.OpenProblems.Solutions.TbeOp0498.Extension
public import TopologyByExample.OpenProblems.Solutions.TbeOp0498.Square

/-!
# The pseudo-arc is not pseudo-contractible

TBE-OP-0498, a consequence of Sobolewski’s characterization of pseudo-contractible
chainable continua. This proof adapts the obstruction of Illanes, *Pseudo-homotopies
of the pseudo-arc*, Theorem 3. A folded interval coordinate produces a diamond on
the square. A pseudo-contraction would supply a nonvanishing extension of its
boundary data, contradicting the two-dimensional Brouwer obstruction.

The two end regions of the interval chart are left unscaled. This can introduce
an error of twice their width at each fold. The choice of chart allows that error.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0498

open TopologyByExample.PseudoArcConstruction

open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

private def Arm (a t z : ℝ) : Prop :=
  (z = t ∧ t ≤ 1 - a) ∨ z = 2 - 2 * a - t ∨ (z = 2 - 4 * a + t ∧ a ≤ t)

private theorem first_arm {a t z : ℝ} (ha : 0 < a) (ht : t ∈ Icc (0 : ℝ) 1)
    (h : Arm a t z) (hz : |z - (1 - a)| ≤ 1 - 2 * a) :
    |t - (1 - a - |z - (1 - a)|)| ≤ 2 * a := by
  have h1 := ht.2
  have h2 := (abs_le.mp hz).2
  rw [abs_le]
  rcases h with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;>
    rcases le_total 0 (z - (1 - a)) with he | he
  all_goals
    first | rw [abs_of_nonneg he] | rw [abs_of_nonpos he]
    constructor <;> linarith

private theorem second_arm {a t z : ℝ} (ha : 0 < a) (ht : t ∈ Icc (0 : ℝ) 1)
    (h : Arm a t z) (hz : |z - (2 - 3 * a)| ≤ 1 - 2 * a) :
    |t - (a + |z - (2 - 3 * a)|)| ≤ 2 * a := by
  have h1 := ht.1
  have h2 := (abs_le.mp hz).1
  rw [abs_le]
  rcases h with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;>
    rcases le_total 0 (z - (2 - 3 * a)) with he | he
  all_goals
    first | rw [abs_of_nonneg he] | rw [abs_of_nonpos he]
    constructor <;> linarith

private theorem diamond {a : ℝ} {u v : Space → ℝ} (ha : 0 < a)
    (hu : ∀ x, u x ∈ Icc (0 : ℝ) 1) (hv : ∀ x, Arm a (u x) (v x)) (x y : Space)
    (h : |v x - (1 - a)| + |v y - (2 - 3 * a)| = 1 - 2 * a) :
    |u x - u y| ≤ 4 * a := by
  have hx := abs_le.mp (first_arm ha (hu x) (hv x)
    (by linarith [abs_nonneg (v y - (2 - 3 * a))]))
  have hy := abs_le.mp (second_arm ha (hu y) (hv y)
    (by linarith [abs_nonneg (v x - (1 - a))]))
  rw [abs_le]
  constructor <;> linarith

private theorem center {a : ℝ} {u v : Space → ℝ} (ha : a < 1 - a)
    (hv : ∀ x, Arm a (u x) (v x)) {x y : Space} (hx : v x = 1 - a)
    (hy : v y = 2 - 3 * a) : u x = 1 - a ∧ u y = a := by
  constructor
  · rcases hv x with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;> linarith
  · rcases hv y with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;> linarith

private abbrev Box := Fin 2 → Space
private abbrev Plane := Fin 2 → ℝ

/-- The pseudo-arc of the catalogue admits no pseudo-contraction. -/
theorem proved : KuperbergPseudoArcNotPseudoContractible := by
  rintro ⟨C, _, b, c, z, H, ⟨⟨_, hK, hC, _⟩, _⟩, hH, hb, hc⟩
  obtain ⟨δ, hδ, hscale⟩ := uniform_scale H hH
  obtain ⟨u, a, hu, hup, huq, ha, ha', huI, hnear, hfar⟩ := fine hδ
  obtain ⟨v, hv, hvp, hvq, harms⟩ := fold u hu hup huq a ha ha'
  let d : Plane := ![1 - a, 2 - 3 * a]
  let r := 1 - 2 * a
  have hr : 0 < r := by unfold r; linarith
  have hd (i : Fin 2) : r < d i ∧ d i + r < 3 - 4 * a := by
    fin_cases i <;> simp [r, d] <;> constructor <;> linarith
  let E := fun (w : Box × C) (i : Fin 2) => v (H (w.1 i, w.2)) - d i
  have he : Continuous E := continuous_pi fun i => by unfold E; fun_prop
  let V := fun (x : Box) => E (x, b)
  have hV : Continuous V := he.comp (continuous_id.prodMk continuous_const)
  have hval (x : Box) (i : Fin 2) : V x i = v (x i) - d i := by simp [V, E, hb]
  let ρ := fun (x : Box) => |V x 0| + |V x 1|
  have hρ : Continuous ρ := by unfold ρ; fun_prop
  have hle (x : Box) (i : Fin 2) : |V x i| ≤ ρ x := by
    rw [show ρ x = |V x 0| + |V x 1| from rfl]
    fin_cases i
    · exact le_add_of_nonneg_right (abs_nonneg _)
    · exact le_add_of_nonneg_left (abs_nonneg _)
  let S := {x : Box | ρ x = r}
  have hS : IsClosed S := isClosed_eq hρ continuous_const
  have hne (x : Box) (hx : x ∈ S) (t : C) : E (x, t) ≠ 0 := by
    intro h
    have h0 : v (H (x 0, t)) = 1 - a := sub_eq_zero.mp (congrFun h 0)
    have h1 : v (H (x 1, t)) = 2 - 3 * a := sub_eq_zero.mp (congrFun h 1)
    obtain ⟨h0', h1'⟩ := center (u := u) ha' harms h0 h1
    have hxy : |u (x 0) - u (x 1)| ≤ 4 * a := by
      apply diamond ha huI (v := v) harms
      change |V x 0| + |V x 1| = r at hx
      rw [hval, hval] at hx
      exact hx
    exact (hscale _ _ (hnear _ _ hxy) t).not_ge (hfar _ _ h0' h1')
  have hend : ExtendsAway S (fun x => E (x, c)) := by
    refine ⟨_, he.comp (continuous_id.prodMk continuous_const), ?_, fun _ _ => rfl⟩
    intro x h
    have h0 : v (H (x 0, c)) = 1 - a := sub_eq_zero.mp (congrFun h 0)
    have h1 : v (H (x 1, c)) = 2 - 3 * a := sub_eq_zero.mp (congrFun h 1)
    rw [hc] at h0 h1
    linarith
  obtain ⟨W, hw, hn, heq⟩ := extension hS E he hne b c hend
  let F := fun x => if ρ x ≤ r then W x else V x
  have hF : Continuous F := hw.if_le hV hρ continuous_const fun _ h => heq h
  have hnonzero (x) : F x ≠ 0 := by
    unfold F
    split
    · exact hn x
    · rename_i h
      intro hzero
      have : ρ x = 0 := by simp [ρ, hzero]
      exact h (this.trans_le hr.le)
  refine square F hF hnonzero ?_ ?_
  · intro x i hi
    have H : V x i = 0 - d i := by rw [hval, hi, hvp]
    have hout : ¬ ρ x ≤ r := by linarith [hle x i, (hd i).1, neg_le_abs (V x i)]
    simp only [F, ite_eq_right hout, H]
    linarith [(hd i).1]
  · intro x i hi
    have H : V x i = 3 - 4 * a - d i := by rw [hval, hi, hvq]
    have hout : ¬ ρ x ≤ r := by linarith [hle x i, (hd i).2, le_abs_self (V x i)]
    simp only [F, ite_eq_right hout, H]
    linarith [(hd i).2]

end TopologyByExample.OpenProblems.Solutions.TbeOp0498
