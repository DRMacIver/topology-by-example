/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import all TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# A symmetrizable contractible space that is not a W-space

Attach a line to each point of the real line and give the union the weak topology: a set is open if
its traces on the axis and on all attached lines are open. The space is contractible, since the
attached lines can be shrunk to their base points and then the axis to a point, and segments of
length `1 / (n + 1)` about the points form a symmetric weak base.

The neighbourhood player has no winning strategy in Gruenhage's game at the origin. The opponent
answers with points on the attached lines, outside the axis, so that only finitely many points lie
on each line. Then the complement of all these points is a neighbourhood of the origin.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.WeakComb

private structure Comb : Type where
  fst : ℝ
  snd : ℝ

/-- The points at a distance less than `1 / (n + 1)` on the axis or on an attached line. -/
private def ball (n : ℕ) (p : Comb) : Set Comb :=
  {q | (p.snd = 0 ∧ q.snd = 0 ∧ |q.fst - p.fst| < 1 / (n + 1)) ∨
    (q.fst = p.fst ∧ |q.snd - p.snd| < 1 / (n + 1))}

private theorem ball_anti (p : Comb) : Antitone fun n ↦ ball n p := by
  intro m n h q hq
  have : (1 : ℝ) / (n + 1) ≤ 1 / (m + 1) := one_div_le_one_div_of_le (by positivity) (by gcongr)
  exact hq.imp (fun h ↦ ⟨h.1, h.2.1, h.2.2.trans_le this⟩) fun h ↦ ⟨h.1, h.2.trans_le this⟩

private theorem mem_ball (n : ℕ) (p : Comb) : p ∈ ball n p :=
  Or.inr ⟨rfl, by rw [sub_self, abs_zero]; positivity⟩

private instance : TopologicalSpace Comb where
  IsOpen U := ∀ p ∈ U, ∃ n, ball n p ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV := fun p hp ↦ by
    obtain ⟨n, hn⟩ := hU p hp.1
    obtain ⟨m, hm⟩ := hV p hp.2
    exact ⟨max n m, subset_inter ((ball_anti p (le_max_left _ _)).trans hn)
      ((ball_anti p (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hS := fun p ⟨U, hU, hp⟩ ↦ by
    obtain ⟨n, hn⟩ := hS U hU p hp
    exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_iff {U : Set Comb} : IsOpen U ↔ ∀ p ∈ U, ∃ n, ball n p ⊆ U := Iff.rfl

private theorem eq_of_abs {a b : ℝ} (h : ∀ n : ℕ, |a - b| < 1 / (n + 1)) : a = b := by
  by_contra hne
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 (sub_ne_zero.2 hne))
  exact (h n).not_gt hn

private instance : Develop.Symmetrizable Comb := by
  refine ⟨ball, mem_ball, fun n x y h ↦ ?_, ball_anti, fun x y h ↦ ?_, fun _ ↦ isOpen_iff⟩
  · rcases h with ⟨h₁, h₂, h₃⟩ | ⟨h₁, h₂⟩
    · exact Or.inl ⟨h₂, h₁, abs_sub_comm x.fst y.fst ▸ h₃⟩
    · exact Or.inr ⟨h₁.symm, abs_sub_comm x.snd y.snd ▸ h₂⟩
  · have h₁ : y.fst = x.fst := eq_of_abs fun n ↦ by
      rcases h n with ⟨-, -, h⟩ | ⟨h, -⟩
      · exact h
      · rw [h, sub_self, abs_zero]
        positivity
    have h₂ : y.snd = x.snd := eq_of_abs fun n ↦ by
      rcases h n with ⟨h, h', -⟩ | ⟨-, h⟩
      · rw [h, h', sub_self, abs_zero]
        positivity
      · exact h
    obtain ⟨a, b⟩ := x
    obtain ⟨c, d⟩ := y
    exact congrArg₂ Comb.mk h₁.symm h₂.symm

/-! ### The lines -/

private theorem isOpen_of_lines {U : Set Comb} (h₁ : IsOpen {a | (⟨a, 0⟩ : Comb) ∈ U})
    (h₂ : ∀ a, IsOpen {b | (⟨a, b⟩ : Comb) ∈ U}) : IsOpen U := by
  refine isOpen_iff.2 fun p hp ↦ ?_
  obtain ⟨δ, hδ, h'⟩ := Metric.isOpen_iff.1 (h₂ p.fst) p.snd hp
  obtain ⟨ε, hε, h⟩ : ∃ ε > 0, p.snd = 0 → Metric.ball p.fst ε ⊆ {a | (⟨a, 0⟩ : Comb) ∈ U} := by
    by_cases h0 : p.snd = 0
    · obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.1 h₁ p.fst (h0 ▸ hp : (⟨p.fst, 0⟩ : Comb) ∈ U)
      exact ⟨ε, hε, fun _ ↦ h⟩
    · exact ⟨1, one_pos, fun h ↦ (h0 h).elim⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min hε hδ)
  refine ⟨n, ?_⟩
  rintro ⟨a, b⟩ (⟨h0, hb, ha⟩ | ⟨ha, hb⟩)
  · obtain rfl : b = 0 := hb
    exact h h0 (show a ∈ Metric.ball _ _ from (ha.trans hn).trans_le (min_le_left _ _))
  · obtain rfl : a = p.fst := ha
    exact h' (show b ∈ Metric.ball _ _ from (hb.trans hn).trans_le (min_le_right _ _))

private theorem continuous_axis : Continuous fun a ↦ (⟨a, 0⟩ : Comb) := by
  refine continuous_def.2 fun U hU ↦ Metric.isOpen_iff.2 fun a ha ↦ ?_
  obtain ⟨n, hn⟩ := isOpen_iff.1 hU _ ha
  exact ⟨1 / (n + 1), by positivity, fun x hx ↦ hn (Or.inl ⟨rfl, rfl, hx⟩)⟩

private theorem continuous_line (a : ℝ) : Continuous fun b ↦ (⟨a, b⟩ : Comb) := by
  refine continuous_def.2 fun U hU ↦ Metric.isOpen_iff.2 fun b hb ↦ ?_
  obtain ⟨n, hn⟩ := isOpen_iff.1 hU _ hb
  exact ⟨1 / (n + 1), by positivity, fun x hx ↦ hn (Or.inr ⟨rfl, hx⟩)⟩

private theorem continuous_of_lines {Y : Type*} [TopologicalSpace Y] {f : Comb → Y}
    (h₁ : Continuous fun a ↦ f ⟨a, 0⟩) (h₂ : ∀ a, Continuous fun b ↦ f ⟨a, b⟩) : Continuous f :=
  continuous_def.2 fun _ hU ↦ isOpen_of_lines (hU.preimage h₁) fun a ↦ hU.preimage (h₂ a)

/-! ### The contraction -/

/-- Shrink the attached lines and then the axis. -/
private noncomputable def shrink (p : Comb) (u : unitInterval) : Comb :=
  if (u : ℝ) ≤ 1 / 2 then ⟨p.fst, (1 - 2 * u) * p.snd⟩ else ⟨(2 - 2 * u) * p.fst, 0⟩

private theorem continuous_shrink_line (a : ℝ) :
    Continuous fun x : ℝ × unitInterval ↦ shrink ⟨a, x.1⟩ x.2 := by
  refine Continuous.if_le ((continuous_line a).comp (by fun_prop))
    (continuous_axis.comp (by fun_prop)) (by fun_prop) continuous_const fun x hx ↦ ?_
  dsimp only at hx ⊢
  rw [hx]
  norm_num

private theorem continuous_shrink_axis :
    Continuous fun x : ℝ × unitInterval ↦ shrink ⟨x.1, 0⟩ x.2 := by
  have : (fun x : ℝ × unitInterval ↦ shrink ⟨x.1, 0⟩ x.2) = fun x : ℝ × unitInterval ↦
      if (x.2 : ℝ) ≤ 1 / 2 then ⟨x.1, 0⟩ else ⟨(2 - 2 * x.2) * x.1, 0⟩ := by
    funext x
    simp only [shrink, mul_zero]
  rw [this]
  refine Continuous.if_le (continuous_axis.comp (by fun_prop))
    (continuous_axis.comp (by fun_prop)) (by fun_prop) continuous_const fun x hx ↦ ?_
  rw [hx]
  norm_num

private theorem continuous_shrink (p : Comb) : Continuous (shrink p) :=
  (continuous_shrink_line p.fst).comp (Continuous.prodMk_right p.snd)

private theorem continuous_curry : Continuous fun p ↦ (⟨shrink p, continuous_shrink p⟩ :
    C(unitInterval, Comb)) :=
  continuous_of_lines (ContinuousMap.curry ⟨_, continuous_shrink_axis⟩).continuous
    fun a ↦ (ContinuousMap.curry ⟨_, continuous_shrink_line a⟩).continuous

private instance : ContractibleSpace Comb := by
  refine (contractible_iff_id_nullhomotopic _).2 ⟨⟨0, 0⟩, ⟨⟨⟨fun x ↦ shrink x.2 x.1, ?_⟩, ?_, ?_⟩⟩⟩
  · exact (ContinuousMap.continuous_uncurry_of_continuous ⟨_, continuous_curry⟩).comp
      continuous_swap
  · rintro ⟨a, b⟩
    simp [shrink]
  · rintro ⟨a, b⟩
    norm_num [shrink]

private theorem weakLocalSimple : LocalHomotopy.WeakLocalSimple Comb := fun _ ↦
  ⟨univ, univ_mem, by
    have := (Homeomorph.Set.univ Comb).contractibleSpace
    infer_instance⟩

/-! ### The game -/

private theorem exists_answer {V : Set Comb} (hV : V ∈ 𝓝 (⟨0, 0⟩ : Comb)) (n : ℕ) :
    ∃ p ∈ V, p.snd ≠ 0 ∧ ∃ m ≥ n, p.fst = 1 / ((m : ℝ) + 1) := by
  obtain ⟨U, hUV, hU, h0⟩ := mem_nhds_iff.1 hV
  obtain ⟨m, hm, hmU⟩ := (((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually
    ((hU.preimage continuous_axis).mem_nhds h0)).and (eventually_ge_atTop n)).exists
  have h₁ : {b : ℝ | (⟨1 / ((m : ℝ) + 1), b⟩ : Comb) ∈ U} ∈ 𝓝 0 :=
    (hU.preimage (continuous_line _)).mem_nhds hm
  obtain ⟨b, hb, hb0⟩ := ((infinite_of_mem_nhds 0 h₁).sdiff (finite_singleton 0)).nonempty
  exact ⟨⟨_, b⟩, hUV hb, hb0, m, hmU, rfl⟩

private theorem not_wSpace : ¬ WSpace Comb := by
  intro h
  obtain ⟨U, hU, hwin⟩ := h.out ⟨0, 0⟩
  choose f hf hf₀ m hm hfm using fun n (h : Fin n → Comb) ↦ exists_answer (hU n h) n
  let s : ℕ → Comb := (wellFounded_lt (α := ℕ)).fix fun n prev ↦ f n fun i ↦ prev i i.isLt
  have hs (n : ℕ) : s n = f n fun i ↦ s i :=
    (wellFounded_lt (α := ℕ)).fix_eq (fun n prev ↦ f n fun i ↦ prev i i.isLt) n
  have hlim := hwin s fun n ↦ by
    have := hf n fun i ↦ s i
    rwa [← hs] at this
  have hW : IsOpen (range s)ᶜ := by
    refine isOpen_of_lines ?_ fun a ↦ ?_
    · rw [eq_univ_of_forall (s := {a | (⟨a, 0⟩ : Comb) ∈ (range s)ᶜ}) fun a ↦ ?_]
      · exact isOpen_univ
      rintro ⟨n, hn⟩
      refine hf₀ n (fun i ↦ s i) ?_
      rw [← hs, hn]
    · refine (Finite.isClosed (s := {b | (⟨a, b⟩ : Comb) ∈ range s}) ?_).isOpen_compl
      by_cases ha : ∃ k : ℕ, a = 1 / ((k : ℝ) + 1)
      · obtain ⟨k, rfl⟩ := ha
        refine ((finite_Iic k).image fun n ↦ (s n).snd).subset ?_
        rintro b ⟨n, hn⟩
        refine ⟨n, ?_, by simp [hn]⟩
        have h₁ := hfm n fun i ↦ s i
        rw [← hs, hn] at h₁
        have h₂ : (k : ℝ) + 1 = m n (fun i ↦ s i) + 1 := by
          simpa using h₁
        have h₃ : k = m n fun i ↦ s i := by exact_mod_cast add_right_cancel h₂
        exact h₃ ▸ hm n _
      · refine finite_empty.subset ?_
        rintro b ⟨n, hn⟩
        refine ha ⟨m n fun i ↦ s i, ?_⟩
        rw [← hfm, ← hs, hn]
  obtain ⟨n, hn⟩ := (hlim.eventually (hW.mem_nhds (by
    rintro ⟨n, hn⟩
    refine hf₀ n (fun i ↦ s i) ?_
    rw [← hs, hn]))).exists
  exact hn ⟨n, rfl⟩

open FrontierMined in
/-- A symmetrizable space in which every point has a simply connected neighbourhood need not be a
W-space. -/
theorem op11435 : RankedTriple0728 :=
  ⟨Comb, inferInstance, inferInstance, not_wSpace, weakLocalSimple⟩

end TopologyByExample.OpenProblems.Resolved.WeakComb
