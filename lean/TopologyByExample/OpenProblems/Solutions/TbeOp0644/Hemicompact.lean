/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0644.Dual

/-!
# A compact exhaustion of the dual of the first space

Approximate a continuous function by a constant plus a finite sum of singleton
indicators. On a compact family of dual elements, the evaluated sums stabilize
uniformly in the choice of support. Bounded coefficients then give a compact box
of parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0644

open Filter Set Topology OpenProblems OpenProblems.TkachukCpVol4

open Pt

private abbrev X := Pt Empty
private abbrev C := CpSpace X
private abbrev Lp := LpSpace X

private def approx (f : C) (F : Finset X) : C := by
  refine ⟨fun y => f.val tip + ∑ x ∈ F, (f.val x - f.val tip) * (spike x).val y, ?_⟩
  exact continuous_const.add
    (continuous_finsetSum F fun x _ => continuous_const.mul (spike x).property)

private theorem approx_tendsto (f : C) : Tendsto (approx f) atTop (𝓝 f) := by
  classical
  apply tendsto_subtype_rng.mpr
  apply tendsto_pi_nhds.mpr
  intro y
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [eventually_ge_atTop ({y} : Finset X)] with F hF
  have hy : y ∈ F := hF (by simp)
  unfold approx
  dsimp only
  rw [Finset.sum_eq_single_of_mem y hy (fun x _ h => by rw [spike_other h, mul_zero])]
  by_cases h : y = tip
  · simp [h]
  · rw [spike_self h]
    ring

private theorem approx_eval (f : C) (L : Lp) (F : Finset X) :
    ev L (approx f F) = f.val tip * ev L (const 1) +
      ∑ x ∈ F, (f.val x - f.val tip) * ev L (spike x) := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    have h : approx f ∅ = (⟨fun x => f.val tip * (const 1 : C).val x,
        continuous_const.mul (const 1).property⟩ : C) := by
      apply Subtype.ext
      funext x
      simp [approx, const]
    rw [h, Finset.sum_empty, add_zero]
    exact L.property.2 _ _
  | @insert x F hx ih =>
    have h : approx f (insert x F) = step (approx f F) (f.val x - f.val tip) (spike x) := by
      apply Subtype.ext
      funext y
      simp only [approx, step, Finset.sum_insert hx]
      ring
    rw [h, ev_step, ih, Finset.sum_insert hx]
    ring

private def formula (F : Finset X) (w : Option X → ℝ) (f : C) : ℝ :=
  f.val tip * w none + ∑ x ∈ F, (f.val x - f.val tip) * w (some x)

private def combo (F : Finset X) (w : Option X → ℝ) : Lp := by
  refine ⟨⟨formula F w, ?_⟩, ?_, ?_⟩
  · exact ((continuous_at_point tip).mul continuous_const).add
      (continuous_finsetSum F fun x _ =>
        ((continuous_at_point x).sub (continuous_at_point tip)).mul continuous_const)
  · intro f g
    simp only [formula]
    rw [add_mul, add_add_add_comm (f.val tip * w none) (g.val tip * w none)
      (∑ x ∈ F, (f.val x - f.val tip) * w (some x))
      (∑ x ∈ F, (g.val x - g.val tip) * w (some x)) |>.symm]
    rw [← Finset.sum_add_distrib]
    congr 1
    apply Finset.sum_congr rfl
    intro x _
    ring
  · intro r f
    simp only [formula, mul_add, Finset.mul_sum, mul_assoc]
    congr 1
    apply Finset.sum_congr rfl
    intro x _
    ring

private theorem combo_continuous (F : Finset X) : Continuous (combo F) := by
  apply continuous_into_dual
  intro f
  exact (continuous_const.mul (continuous_apply none)).add
    (continuous_finsetSum F fun x _ => continuous_const.mul (continuous_apply (some x)))

private def coeff (L : Lp) : Option X → ℝ
  | none => ev L (const 1)
  | some x => ev L (spike x)

private theorem representation (L : Lp) (F : Finset X)
    (h : ∀ x ∉ F, ev L (spike x) = 0) : combo F (coeff L) = L := by
  classical
  apply dual_ext
  intro f
  have ht : Tendsto (fun G => ev L (approx f G)) atTop (𝓝 (ev L f)) :=
    (L.val.property.tendsto _).comp (approx_tendsto f)
  refine tendsto_nhds_unique (tendsto_nhds_of_eventually_eq ?_) ht
  filter_upwards [eventually_ge_atTop F] with G hG
  rw [approx_eval]
  change _ = f.val tip * ev L (const 1) + ∑ x ∈ F, (f.val x - f.val tip) * ev L (spike x)
  exact congrArg (_ + ·) (Finset.sum_subset hG (fun x _ hx => by rw [h x hx, mul_zero])).symm

private def first (n : ℕ) : Finset X := by
  classical
  exact (Finset.range n).biUnion fun k => Finset.univ.image (cell k)

private theorem first_mono {m n : ℕ} (h : m ≤ n) : first m ⊆ first n := by
  classical
  exact Finset.biUnion_subset_biUnion_of_subset_left _ (Finset.range_mono h)

private theorem support {H : Set Lp} (hH : IsCompact H) :
    ∃ n, ∀ L ∈ H, ∀ x ∉ first n, ev L (spike x) = 0 := by
  classical
  obtain ⟨n, hn⟩ := eventually_atTop.1 (block_vanishes hH)
  refine ⟨n, fun L hL x hx => ?_⟩
  cases x with
  | extra b => exact b.elim
  | tip =>
    rw [spike_tip]
    have h : (const (X := X) 0) = (⟨fun x => 0 * (const 1 : C).val x,
        continuous_const.mul (const 1).property⟩ : C) := by
      apply Subtype.ext
      funext
      simp [const]
    exact (congrArg (ev L) h).trans ((L.property.2 0 _).trans (zero_mul _))
  | cell k q =>
    apply hn k _ q L hL
    by_contra! hk
    apply hx
    exact Finset.mem_biUnion.mpr ⟨k, Finset.mem_range.mpr hk,
      Finset.mem_image.mpr ⟨q, Finset.mem_univ _, rfl⟩⟩

private def box (n : ℕ) : Set (Option X → ℝ) :=
  Icc (fun _ => -(n : ℝ)) (fun _ => (n : ℝ))

/-- A countable family of compact subsets cofinal among all compact subsets. -/
theorem first_hemicompact : IsHemicompact (LpSpace (Pt Empty)) := by
  classical
  refine ⟨fun n => combo (first n) '' box n, fun n =>
    isCompact_Icc.image (combo_continuous _), ?_⟩
  intro H hH
  obtain ⟨m, hm⟩ := support hH
  have hsub : ∀ᶠ n : ℕ in atTop, ∀ x ∈ first m, ∀ L ∈ H, |ev L (spike x)| ≤ (n : ℝ) :=
    (first m).eventually_all.mpr fun x _ => eventually_bounded hH (spike x)
  obtain ⟨n, hn, hc, hx⟩ :=
    ((eventually_ge_atTop m).and ((eventually_bounded hH (const 1)).and hsub)).exists
  refine ⟨n, fun L hL => ⟨coeff L, ?_, representation L _
    (fun x h => hm L hL x fun hx => h (first_mono hn hx))⟩⟩
  have hb (y : Option X) : |coeff L y| ≤ (n : ℝ) := by
    cases y with
    | none => exact hc L hL
    | some x =>
      by_cases h : x ∈ first m
      · exact hx x h L hL
      · simp [coeff, hm L hL x h]
  exact ⟨fun y => (abs_le.mp (hb y)).1, fun y => (abs_le.mp (hb y)).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0644
