/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Tactic.Linarith

/-!
# Two possible folds over a binary sequence

The two sets of eventually constant binary sequences are disjoint and dense.
A fold around a prescribed height has positive length only on the corresponding
set. Its allowed radii form a closed relation in the arm index and the radius.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ShoreSets

/-- An arm index in Cantor space. -/
abbrev Index := ℕ → Bool

/-- The two marked heights on each arm. -/
def level (b : Bool) : ℝ := if b then 3 else 1

/-- Both marked heights are away from the ends of the parameter interval. -/
theorem level_bounds (b : Bool) : 1 ≤ level b ∧ level b ≤ 3 := by
  cases b <;> norm_num [level]

/-- The scale of a fold available after a prescribed finite prefix. -/
def scale (n : ℕ) : ℝ := 1 / ((n : ℝ) + 2)

/-- The scale is strictly positive. -/
theorem scale_pos (n : ℕ) : 0 < scale n := by unfold scale; positivity

/-- The scales do not exceed one half. -/
theorem scale_le (n : ℕ) : scale n ≤ 1 / 2 :=
  one_div_le_one_div_of_le (by norm_num) (by linarith [(Nat.cast_nonneg (α := ℝ) n)])

/-- The available scales tend to zero. -/
theorem tendsto_scale : Tendsto scale atTop (𝓝 0) :=
  tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)

/-- The admissible distance from a mark is limited by every coordinate which
disagrees with the desired bit. -/
def Allowed (s : Index) (b : Bool) (d : ℝ) : Prop :=
  d ≤ 1 / 2 ∧ ∀ n, s n = b ∨ d ≤ scale n

/-- The admissibility relation is closed in every continuous family. -/
theorem isClosed_allowed {Y : Type*} [TopologicalSpace Y] {s : Y → Index} {d : Y → ℝ}
    (hs : Continuous s) (hd : Continuous d) (b : Bool) :
    IsClosed {y | Allowed (s y) b (d y)} := by
  simp only [Allowed, ofPred_and, ofPred_forall, ofPred_or]
  exact (isClosed_le hd continuous_const).inter (isClosed_iInter fun n ↦
    (isClosed_eq ((continuous_apply n).comp hs) continuous_const).union
      (isClosed_le hd continuous_const))

/-- All smaller radii are admissible. -/
theorem Allowed.mono {s : Index} {b : Bool} {d e : ℝ}
    (h : Allowed s b d) (hle : e ≤ d) : Allowed s b e :=
  ⟨hle.trans h.1, fun n ↦ (h.2 n).imp_right hle.trans⟩

/-- Every arm has a largest nonnegative admissible radius at each level. -/
theorem exists_radius (s : Index) (b : Bool) :
    ∃ r : ℝ, 0 ≤ r ∧ r ≤ 1 / 2 ∧ ∀ d, 0 ≤ d → (Allowed s b d ↔ d ≤ r) := by
  let A := Icc (0 : ℝ) (1 / 2) ∩ {d | Allowed s b d}
  have hc : IsCompact A :=
    isCompact_Icc.inter_right (isClosed_allowed continuous_const continuous_id b)
  have h₀ : 0 ∈ A := ⟨⟨le_rfl, by norm_num⟩, by norm_num, fun n ↦ Or.inr (scale_pos n).le⟩
  obtain ⟨r, hr, hmax⟩ := hc.exists_isMaxOn ⟨0, h₀⟩ continuousOn_id
  exact ⟨r, hr.1.1, hr.1.2, fun d hd ↦
    ⟨fun h ↦ hmax (show d ∈ A from ⟨⟨hd, h.1⟩, h⟩), hr.2.mono⟩⟩

/-- An arm has at most one mark with any positive admissible radius. -/
theorem exists_unfolded (s : Index) :
    ∃ b, ∀ d, Allowed s b d → d ≤ 0 := by
  by_contra! h
  obtain ⟨r, hr, hr₀⟩ := h false
  obtain ⟨t, ht, ht₀⟩ := h true
  obtain ⟨n, hn⟩ := (tendsto_scale.eventually (gt_mem_nhds (lt_min hr₀ ht₀))).exists
  have hf := (hr.2 n).resolve_right (not_le_of_gt (lt_min_iff.mp hn).1)
  have hg := (ht.2 n).resolve_right (not_le_of_gt (lt_min_iff.mp hn).2)
  exact Bool.false_ne_true (hf.symm.trans hg)

/-- Replace the tail after a finite prefix by a constant to enable a chosen fold. -/
def tail (s : Index) (b : Bool) (n : ℕ) : Index := fun i ↦ if i < n then s i else b

/-- The modified arm has the required fold. -/
theorem allowed_tail (s : Index) (b : Bool) (n : ℕ) :
    Allowed (tail s b n) b (scale n) := by
  refine ⟨scale_le n, fun i ↦ ?_⟩
  by_cases hi : i < n
  · right
    exact one_div_le_one_div_of_le (by positivity)
      (add_le_add_left (by exact_mod_cast hi.le) _)
  · exact Or.inl (ite_eq_right hi)

/-- The specified tails approximate every index. -/
theorem tendsto_tail (s : Index) (b : Bool) : Tendsto (tail s b) atTop (𝓝 s) := by
  rw [tendsto_pi_nhds]
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop i] with n hn
  exact (ite_eq_left hn).symm

/-- The two parameter values on opposite sides of a fold are identified. -/
def Reflected (s : Index) (t u : ℝ) : Prop :=
  ∃ b, t + u = 2 * level b ∧ Allowed s b |t - level b|

/-- The fold pairs are symmetric. -/
theorem Reflected.symm {s : Index} {t u : ℝ} (h : Reflected s t u) :
    Reflected s u t := by
  obtain ⟨b, he, hd⟩ := h
  refine ⟨b, by linarith, ?_⟩
  rw [show u - level b = -(t - level b) by linarith, abs_neg]
  exact hd

/-- Every arm uses a single fold at a single level. The radius may be zero. -/
theorem exists_fold (s : Index) :
    ∃ (c r : ℝ), 1 ≤ c ∧ c ≤ 3 ∧ 0 ≤ r ∧ r ≤ 1 / 2 ∧
      ∀ t u, (t = u ∨ Reflected s t u) ↔
        t = u ∨ t + u = 2 * c ∧ |t - c| ≤ r := by
  obtain ⟨b, hb⟩ := exists_unfolded s
  obtain ⟨r, hr, hr', he⟩ := exists_radius s (!b)
  refine ⟨level (!b), r, (level_bounds _).1, (level_bounds _).2, hr, hr', fun t u ↦ ?_⟩
  constructor
  · rintro (htu | ⟨a, ha, hd⟩)
    · exact Or.inl htu
    by_cases h : a = b
    · subst a
      have h₀ := (abs_le.mp (hb _ hd))
      exact Or.inl (by linarith)
    · have h' : a = (!b) := by cases a <;> cases b <;> simp_all
      subst a
      exact Or.inr ⟨ha, (he _ (abs_nonneg _)).mp hd⟩
  · exact Or.imp_right fun h ↦ ⟨!b, h.1, (he _ (abs_nonneg _)).mpr h.2⟩

end TopologyByExample.ShoreSets
