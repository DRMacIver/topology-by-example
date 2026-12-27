/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSquareEncode
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Convergence of the encoder and the decoder

Freeze enough input values at each step to keep all earlier approximations
exactly unchanged. The input corrections are uniformly summable, so the limit
is continuous and retains all frozen values. The error after decoding its
first n stages tends to zero. Joint continuity of the decoder follows from a
separate summable bound on every stage except the first.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CpSquare.Grid

variable {X : Type} [MetricSpace X] {F : Set X} {I : ℕ → Type}

private structure Record (d : Grid X F I) (L : ℝ → E) (u : F → E) (n : ℕ) where
  g : CpSpace X
  P : Set X
  lock : d.Lock n P
  fixed : ∀ f : CpSpace X, EqOn f.val g.val P → ∀ x,
    (∑ j ∈ Finset.range n, d.stage L j f x) = ∑ j ∈ Finset.range n, d.stage L j g x
  error : n ≠ 0 → ∀ x, ‖u x - ∑ j ∈ Finset.range n, d.stage L j g x‖ ≤ δ n

variable (d : Grid X F I) (hf : IsClosed F) (L : ℝ → E) (hc : Continuous L)
    (hb : ∀ t, ‖L t‖ ≤ 1) (hs : ∀ y : E, ‖y‖ ≤ 1 → ∃ t ∈ Icc (0 : ℝ) 1, L t = y)
    (u : F → E) (hu : Continuous u)

include hf hc hs hu in
private theorem improve (n : ℕ) (a : Record d L u n) :
    ∃ b : Record d L u (n + 1), a.P ⊆ b.P ∧ EqOn b.g.val a.g.val a.P ∧
      ∀ x, |b.g.val x - a.g.val x| ≤ 6 * δ n := by
  let r (x : F) := u x - ∑ j ∈ Finset.range n, d.stage L j a.g x
  have hr : Continuous r := hu.sub (continuous_finsetSum _ fun j _ ↦
    (d.stage_continuous L hc j).comp
      ((continuous_const (y := a.g)).prodMk continuous_id))
  obtain ⟨g, P, hP, hsub, he, hd, hnew⟩ := d.encode L hs hf n a.g a.P a.lock r hr a.error
  refine ⟨⟨g, P, hP, ?_, ?_⟩, hsub, he, hd⟩
  · intro f hfx x
    rw [Finset.sum_range_succ, Finset.sum_range_succ, (hnew f hfx x).2,
      a.fixed f ((hfx.mono hsub).trans he) x, a.fixed g he x]
  · intro _ x
    rw [Finset.sum_range_succ, a.fixed g he x, ← sub_sub]
    exact (hnew g (eqOn_refl _ _) x).1

include hf hc hs hu in
private theorem sequence :
    ∃ a : (n : ℕ) → Record d L u n, ∀ n, (a n).P ⊆ (a (n + 1)).P ∧
      EqOn (a (n + 1)).g.val (a n).g.val (a n).P ∧
      ∀ x, |(a (n + 1)).g.val x - (a n).g.val x| ≤ 6 * δ n := by
  let first : Record d L u 0 := ⟨⟨fun _ ↦ 0, continuous_const⟩, ∅,
    ⟨isClosed_empty, fun _ _ _ _ h ↦ h⟩, fun _ _ _ ↦ by simp only [Finset.range_zero,
      Finset.sum_empty], fun h ↦ (h rfl).elim⟩
  choose step hstep using d.improve hf L hc hs u hu
  let a : (n : ℕ) → Record d L u n := Nat.rec first step
  exact ⟨a, fun n ↦ hstep n (a n)⟩

private theorem limit (a : (n : ℕ) → Record d L u n)
    (ha : ∀ n, (a n).P ⊆ (a (n + 1)).P ∧ EqOn (a (n + 1)).g.val (a n).g.val (a n).P ∧
      ∀ x, |(a (n + 1)).g.val x - (a n).g.val x| ≤ 6 * δ n) :
    ∃ g : CpSpace X, ∀ n, EqOn g.val (a n).g.val (a n).P := by
  let w (n : ℕ) (x : X) := (a (n + 1)).g.val x - (a n).g.val x
  have hw (n : ℕ) : Continuous (w n) := (a (n + 1)).g.property.sub (a n).g.property
  have hs' : Summable (fun n ↦ 6 * δ n) := summable_geometric_two.mul_left _
  have hw' (n : ℕ) (x : X) : ‖w n x‖ ≤ 6 * δ n := by
    rw [Real.norm_eq_abs]
    exact (ha n).2.2 x
  let g (x : X) := (∑' n, w n x) + (a 0).g.val x
  have hg : Continuous g := (continuous_tsum hw hs' hw').add (a 0).g.property
  refine ⟨⟨g, hg⟩, fun n x hx ↦ ?_⟩
  have hlim : Tendsto (fun m ↦ (a m).g.val x) atTop (𝓝 (g x)) := by
    have ht := (hs'.of_norm_bounded (fun m ↦ hw' m x)).hasSum.tendsto_sum_nat
    refine (ht.add_const ((a 0).g.val x)).congr fun m ↦ ?_
    rw [show (∑ j ∈ Finset.range m, w j x) = (a m).g.val x - (a 0).g.val x from
      Finset.sum_range_sub (fun j ↦ (a j).g.val x) m, sub_add_cancel]
  have he (m : ℕ) (hm : n ≤ m) : x ∈ (a m).P ∧ (a n).g.val x = (a m).g.val x := by
    induction m, hm using Nat.le_induction with
    | base => exact ⟨hx, rfl⟩
    | succ m _ ih => exact ⟨(ha m).1 ih.1, ih.2.trans ((ha m).2.1 ih.1).symm⟩
  exact tendsto_nhds_unique hlim
    (tendsto_const_nhds.congr' ((eventually_ge_atTop n).mono fun m hm ↦ (he m hm).2))

include d hf hc hb hs in
/-- Encode any continuous pair on the closed set by a scalar function on X.
The decoding map is jointly continuous with the pointwise input topology. -/
public theorem solve :
    ∃ H : CpSpace X → F → E, Continuous (fun p : CpSpace X × F ↦ H p.1 p.2) ∧
      ∀ u : F → E, Continuous u → ∃ g, H g = u := by
  have hs' : Summable (fun n : ℕ ↦ δ (n + 1)) :=
    (summable_nat_add_iff 1).mpr summable_geometric_two
  have hsum (g : CpSpace X) (x : F) : Summable (fun n ↦ d.stage L n g x) :=
    (summable_nat_add_iff 1).mp (hs'.of_norm_bounded fun n ↦ d.stage_bound L hb n g x)
  refine ⟨fun g x ↦ ∑' n, d.stage L n g x, ?_, ?_⟩
  · have htail : Continuous (fun p : CpSpace X × F ↦ ∑' n, d.stage L (n + 1) p.1 p.2) :=
      continuous_tsum (fun n ↦ d.stage_continuous L hc (n + 1)) hs'
        (fun n p ↦ d.stage_bound L hb n p.1 p.2)
    exact ((d.stage_continuous L hc 0).add htail).congr
      (fun p ↦ (hsum p.1 p.2).tsum_eq_zero_add.symm)
  · intro v hv
    obtain ⟨a, ha⟩ := d.sequence hf L hc hs v hv
    obtain ⟨g, hg⟩ := d.limit L v a ha
    refine ⟨g, funext fun x ↦ ?_⟩
    have he : ‖v x - ∑' n, d.stage L n g x‖ ≤ 0 := by
      apply le_of_tendsto_of_tendsto
        (tendsto_const_nhds.sub (hsum g x).hasSum.tendsto_sum_nat).norm
        (show Tendsto δ atTop (𝓝 0) from summable_geometric_two.tendsto_atTop_zero)
      filter_upwards [eventually_gt_atTop 0] with n hn
      rw [(a n).fixed g (hg n) x]
      exact (a n).error hn.ne' x
    exact (sub_eq_zero.mp (norm_le_zero_iff.mp he)).symm

end TopologyByExample.OpenProblems.Resolved.CpSquare.Grid
