/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.Spaces.CompleteQBranchingTree.Basic
public import TopologyByExample.Spaces.CompleteQBranchingTree.Noncompact
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.NumberTheory.Real.Irrational

/-!
# TBE-OP-5456: locally connected, countable dispersion set, not `σ`-compact Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x105LocallyConnectedAndHasCountableDispersionSetAndNotHD1C4D4`
using `BranchingTree.Space` (from `Spaces/CompleteQBranchingTree`). It is already proved Polish
and non-`σ`-compact. We prove:
1. It has a countable dispersion set `D = {point w r | w : Word, r ∈ (ℚ + √2) ∩ [0, 1]}`: since
   all branch attachments occur at rational positions, no point of `Space` can branch at an
   irrational edge position `q + √2`, so `D` separates any two distinct points.
2. It is locally connected: for any skeleton point `p₀` and `ρ > 0`, every skeleton point in
   `Metric.ball p₀ ρ` is joined to `p₀` by finitely many edge segments inside `Metric.ball p₀ ρ`;
   since `skeleton` is dense, `Metric.ball p₀ ρ` is connected, giving a basis of connected open
   neighborhoods at every point of `Space`.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5456

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.BranchingTree
open Set Filter Topology Metric

/-! ### Helper lemmas on `BranchingTree.Space` -/

private theorem active_at_depth (x : Space) (j : Word) (hj : x.val j ≠ 0) (n : ℕ)
    (hn : n ≤ j.length) : ∃ w : Word, w.length = n ∧ x.val w ≠ 0 := by
  induction j with
  | nil => exact ⟨[], Nat.le_antisymm (Nat.zero_le _) hn, hj⟩
  | cons k u ih =>
    by_cases he : (k :: u).length = n
    · exact ⟨_, he, hj⟩
    have hu : x.val u ≠ 0 := (parent_eq x hj).trans_ne (mul_pos (scale_pos _) (attach_pos _)).ne'
    exact ih hu (by simp at hn he; omega)

private theorem root_active {x : Space} (h : x ≠ point [] 0) : x.val [] ≠ 0 := by
  have hact : ∃ j, x.val j ≠ 0 := by
    by_contra! hzero
    apply h; apply Subtype.ext; ext j
    change x.val j = edge [] 0 j
    rw [edge_zero]; exact hzero j
  obtain ⟨j, hj⟩ := hact
  obtain ⟨w, hw, hxw⟩ := active_at_depth x j hj 0 (Nat.zero_le _)
  simpa [List.length_eq_zero_iff.mp hw] using hxw

private noncomputable def posOn (w : Word) (x : Space) : unitInterval :=
  ⟨x.val w / scale w, div_nonneg (bounds x w).1 (scale_pos _).le,
    (div_le_one (scale_pos _)).2 (bounds x w).2⟩

private theorem exists_child {x : Space} {w : Word} (hw : x.val w ≠ 0)
    (h : x ≠ point w (posOn w x)) :
    ∃ k : Label, x.val (k :: w) ≠ 0 ∧ attach k = (posOn w x : ℝ) := by
  have hact : ∃ j : Word, w.length < j.length ∧ x.val j ≠ 0 := by
    by_contra! hn
    apply h; apply Subtype.ext; ext j
    by_cases hl : j.length ≤ w.length
    · exact low_match x hw hl
    · exact (hn j (by omega)).trans
        (edge_coord_zero _ (by omega) (by rintro rfl; simp at hl)).symm
  obtain ⟨j, hj, hxj⟩ := hact
  obtain ⟨v, hv, hxv⟩ := active_at_depth x j hxj (w.length + 1) hj
  cases v with
  | nil => simp at hv
  | cons k u =>
    have hl : u.length = w.length := by simpa using hv
    have heu : u = w := by
      by_contra hne
      have he := low_match (j := u) x hw hl.le
      rw [edge_coord_zero _ hl.ge hne, parent_eq x hxv] at he
      exact (mul_pos (scale_pos _) (attach_pos _)).ne' he
    subst u
    refine ⟨k, hxv, ?_⟩
    change attach k = x.val w / scale w
    rw [parent_eq x hxv, mul_div_cancel_left₀ _ (scale_pos _).ne']

/-! ### Part 1: Countable dispersion set -/

private theorem irrational_rat_add_sqrt_two (q : ℚ) : Irrational ((q : ℝ) + Real.sqrt 2) :=
  irrational_sqrt_two.ratCast_add q

private theorem branchTree_hasCountableDispersionSet : HasCountableDispersionSet Space := by
  let D : Set Space :=
    {z : Space | ∃ (w : Word) (q : ℚ) (h0 : 0 ≤ (q : ℝ) + Real.sqrt 2)
      (h1 : (q : ℝ) + Real.sqrt 2 ≤ 1), z = point w ⟨(q : ℝ) + Real.sqrt 2, h0, h1⟩}
  have hDc : D.Countable := by
    let f : Word × ℚ → Set Space := fun p ↦
      if h : 0 ≤ (p.2 : ℝ) + Real.sqrt 2 ∧ (p.2 : ℝ) + Real.sqrt 2 ≤ 1 then
        {point p.1 ⟨(p.2 : ℝ) + Real.sqrt 2, h.1, h.2⟩}
      else ∅
    have hsub : D ⊆ ⋃ p : Word × ℚ, f p := by
      rintro z ⟨w, q, h0, h1, rfl⟩
      refine mem_iUnion.2 ⟨(w, q), ?_⟩
      simp [f, h0, h1]
    have huc : (⋃ p : Word × ℚ, f p).Countable := by
      refine countable_iUnion fun p ↦ ?_
      dsimp only [f]
      split_ifs
      · exact countable_singleton _
      · exact countable_empty
    exact huc.mono hsub
  refine ⟨D, hDc, fun S hSD hSconn x hxS y hyS ↦ ?_⟩
  by_contra hxy
  have hdiff : ∃ j : Word, x.val j ≠ y.val j := by
    by_contra! hall
    exact hxy (Subtype.ext (by ext j; exact hall j))
  obtain ⟨w, hwne⟩ := hdiff
  wlog hlt : x.val w < y.val w generalizing x y
  · exact this y hyS x hxS (Ne.symm hxy) (Ne.symm hwne)
      (lt_of_le_of_ne (not_lt.1 hlt) hwne.symm)
  have hdiv_lt : x.val w / scale w < y.val w / scale w :=
    div_lt_div_of_pos_right hlt (scale_pos w)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (sub_lt_sub_right hdiv_lt (Real.sqrt 2))
  let r : ℝ := (q : ℝ) + Real.sqrt 2
  have hr1 : x.val w / scale w < r := by dsimp [r]; linarith
  have hr2 : r < y.val w / scale w := by dsimp [r]; linarith
  have hr0 : 0 < r := lt_of_le_of_lt (div_nonneg (bounds x w).1 (scale_pos w).le) hr1
  have hrle1 : r ≤ 1 := hr2.le.trans ((div_le_one (scale_pos w)).2 (bounds y w).2)
  let c : ℝ := scale w * r
  have hxc : x.val w < c := by
    have := (div_lt_iff₀ (scale_pos w)).1 hr1
    dsimp [c]; linarith
  have hcy : c < y.val w := by
    have := (lt_div_iff₀ (scale_pos w)).1 hr2
    dsimp [c]; linarith
  let U : Set Space := {z : Space | z.val w < c}
  let V : Set Space := {z : Space | c < z.val w}
  have hUo : IsOpen U := isOpen_lt ((coordinate_continuous w).comp continuous_subtypeVal)
    continuous_const
  have hVo : IsOpen V := isOpen_lt continuous_const
    ((coordinate_continuous w).comp continuous_subtypeVal)
  have hcov : S ⊆ U ∪ V := by
    intro z hzS
    rcases lt_trichotomy (z.val w) c with h1 | heq | h2
    · exact Or.inl h1
    · exfalso
      have hzw : z.val w ≠ 0 := by rw [heq]; exact (mul_pos (scale_pos w) hr0).ne'
      have hposOn : (posOn w z : ℝ) = r := by
        change z.val w / scale w = r
        rw [heq, mul_div_cancel_left₀ _ (scale_pos w).ne']
      have hz_eq : z = point w ⟨r, hr0.le, hrle1⟩ := by
        by_contra hz_ne
        have hz_ne' : z ≠ point w (posOn w z) := fun h ↦
          hz_ne (h.trans (congrArg (point w) (Subtype.ext hposOn)))
        obtain ⟨k, _, hk⟩ := exists_child hzw hz_ne'
        have hrat : ((k.1.val : ℚ) : ℝ) = r := by
          have : attach k = r := hk.trans hposOn
          exact this
        exact irrational_rat_add_sqrt_two q ⟨k.1.val, hrat⟩
      exact hSD hzS ⟨w, q, hr0.le, hrle1, hz_eq⟩
    · exact Or.inr h2
  obtain ⟨z, _, hzU, hzV⟩ := hSconn U V hUo hVo hcov ⟨x, hxS, hxc⟩ ⟨y, hyS, hcy⟩
  exact lt_asymm (show z.val w < c from hzU) (show c < z.val w from hzV)

/-! ### Part 2: Local connectedness -/

private theorem dist_lt_iff_forall {x y : Space} {ρ : ℝ} (hρ : 0 < ρ) :
    dist x y < ρ ↔ ∃ δ < ρ, ∀ j : Word, |x.val j - y.val j| ≤ δ := by
  constructor
  · intro h
    refine ⟨dist x y, h, fun j ↦ ?_⟩
    rw [Subtype.dist_eq, dist_eq_norm]
    exact lp.norm_apply_le_norm (p := ⊤) (by norm_num) (x.val - y.val) j
  · rintro ⟨δ, hδ, h⟩
    have hle : dist x y ≤ max δ 0 := by
      rw [Subtype.dist_eq, dist_eq_norm]
      exact lp.norm_le_of_forall_le (le_max_right _ _) fun j ↦ (h j).trans (le_max_left _ _)
    exact hle.trans_lt (max_lt hδ hρ)

private theorem edge_segment_in_ball_of_zero {p₀ : Space} {ρ : ℝ} {u : Word} {s : unitInterval}
    (hp : point u s ∈ Metric.ball p₀ ρ) (hz : p₀.val u = 0) (τ : unitInterval) (hτ : τ ≤ s) :
    point u τ ∈ Metric.ball p₀ ρ := by
  have hρ : 0 < ρ := lt_of_le_of_lt dist_nonneg (Metric.mem_ball.1 hp)
  obtain ⟨δ, hδ, hle⟩ := (dist_lt_iff_forall hρ).1 (Metric.mem_ball.1 hp)
  rw [Metric.mem_ball, dist_lt_iff_forall hρ]
  refine ⟨δ, hδ, fun j ↦ ?_⟩
  by_cases hju : j = u
  · subst j
    have h1 := hle u
    change |edge u τ u - p₀.val u| ≤ δ
    change |edge u s u - p₀.val u| ≤ δ at h1
    rw [edge_self, hz, sub_zero, abs_of_nonneg (mul_nonneg (scale_pos u).le τ.property.1)]
    rw [edge_self, hz, sub_zero, abs_of_nonneg (mul_nonneg (scale_pos u).le s.property.1)] at h1
    exact (mul_le_mul_of_nonneg_left (show (τ : ℝ) ≤ (s : ℝ) from hτ) (scale_pos u).le).trans h1
  · have h1 := hle j
    change |edge u τ j - p₀.val j| ≤ δ
    change |edge u s j - p₀.val j| ≤ δ at h1
    rwa [edge_other _ _ hju, ← edge_other u s hju]

private theorem edge_segment_in_ball_of_between {p₀ : Space} {ρ : ℝ} {u : Word}
    {s : unitInterval} (hp : point u s ∈ Metric.ball p₀ ρ)
    (τ : unitInterval) (hτ : |(τ : ℝ) - (posOn u p₀ : ℝ)| ≤ |(s : ℝ) - (posOn u p₀ : ℝ)|) :
    point u τ ∈ Metric.ball p₀ ρ := by
  have hρ : 0 < ρ := lt_of_le_of_lt dist_nonneg (Metric.mem_ball.1 hp)
  obtain ⟨δ, hδ, hle⟩ := (dist_lt_iff_forall hρ).1 (Metric.mem_ball.1 hp)
  rw [Metric.mem_ball, dist_lt_iff_forall hρ]
  refine ⟨δ, hδ, fun j ↦ ?_⟩
  by_cases hju : j = u
  · subst j
    have h1 := hle u
    change |edge u τ u - p₀.val u| ≤ δ
    change |edge u s u - p₀.val u| ≤ δ at h1
    have hp0u : p₀.val u = scale u * (posOn u p₀ : ℝ) := by
      change p₀.val u = scale u * (p₀.val u / scale u)
      rw [mul_div_cancel₀ _ (scale_pos u).ne']
    rw [edge_self, hp0u, ← mul_sub, abs_mul, abs_of_pos (scale_pos u)] at h1 ⊢
    exact (mul_le_mul_of_nonneg_left hτ (scale_pos u).le).trans h1
  · have h1 := hle j
    change |edge u τ j - p₀.val j| ≤ δ
    change |edge u s j - p₀.val j| ≤ δ at h1
    rwa [edge_other _ _ hju, ← edge_other u s hju]

private theorem joinedIn_edge_segment {U : Set Space} {u : Word} {a b : unitInterval}
    (hseg : ∀ τ : unitInterval, (a ≤ τ ∧ τ ≤ b) ∨ (b ≤ τ ∧ τ ≤ a) → point u τ ∈ U) :
    JoinedIn U (point u a) (point u b) := by
  let f : unitInterval → unitInterval := fun t ↦
    ⟨(1 - (t : ℝ)) * (a : ℝ) + (t : ℝ) * (b : ℝ), by
      nlinarith [t.property.1, t.property.2, a.property.1, b.property.1],
      by nlinarith [t.property.1, t.property.2, a.property.2, b.property.2]⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk ?_ _
    exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)
  refine ⟨{
    toFun := fun t ↦ point u (f t)
    continuous_toFun := (continuous_point u).comp hf
    source' := by congr 1; ext; simp [f]
    target' := by congr 1; ext; simp [f] }, fun t ↦ ?_⟩
  apply hseg (f t)
  by_cases hab : (a : ℝ) ≤ (b : ℝ)
  · left
    exact ⟨by change (a : ℝ) ≤ _; nlinarith [t.property.1, t.property.2],
           by change _ ≤ (b : ℝ); nlinarith [t.property.1, t.property.2]⟩
  · right
    push Not at hab
    exact ⟨by change (b : ℝ) ≤ _; nlinarith [t.property.1, t.property.2],
           by change _ ≤ (a : ℝ); nlinarith [t.property.1, t.property.2]⟩

private theorem joinedIn_ball_of_active_ancestor {w₀ : Word} {t₀ : unitInterval} {ρ : ℝ}
    (hρ : 0 < ρ) :
    ∀ n : ℕ, ∀ u : Word, w₀.length - u.length ≤ n → (point w₀ t₀).val u ≠ 0 →
      point u (posOn u (point w₀ t₀)) ∈ Metric.ball (point w₀ t₀) ρ →
      JoinedIn (Metric.ball (point w₀ t₀) ρ) (point u (posOn u (point w₀ t₀))) (point w₀ t₀) := by
  intro n
  induction n with
  | zero =>
    intro u hle hu hin
    by_cases heq : point u (posOn u (point w₀ t₀)) = point w₀ t₀
    · rw [heq]; exact JoinedIn.refl (Metric.mem_ball_self hρ)
    · obtain ⟨k, hk, _⟩ := exists_child hu (Ne.symm heq)
      have hlen : (k :: u).length ≤ w₀.length := by
        by_contra hgt
        push Not at hgt
        have hne : k :: u ≠ w₀ := fun h ↦ by subst h; omega
        exact hk (edge_coord_zero _ (by omega) hne)
      simp at hlen
      omega
  | succ m ih =>
    intro u hle hu hin
    by_cases heq : point u (posOn u (point w₀ t₀)) = point w₀ t₀
    · rw [heq]; exact JoinedIn.refl (Metric.mem_ball_self hρ)
    · obtain ⟨k, hk, hat⟩ := exists_child hu (Ne.symm heq)
      have hbase : point (k :: u) 0 = point u (posOn u (point w₀ t₀)) := by
        apply Subtype.ext
        change edge (k :: u) 0 = edge u (posOn u (point w₀ t₀))
        rw [edge_zero, base_cons, hat]
      have h0in : point (k :: u) 0 ∈ Metric.ball (point w₀ t₀) ρ := hbase.symm ▸ hin
      have hstep : JoinedIn (Metric.ball (point w₀ t₀) ρ)
          (point (k :: u) 0) (point (k :: u) (posOn (k :: u) (point w₀ t₀))) := by
        refine joinedIn_edge_segment fun τ hτ ↦
          edge_segment_in_ball_of_between h0in τ ?_
        have h0le : (0 : ℝ) ≤ (τ : ℝ) := τ.property.1
        have hposle : (τ : ℝ) ≤ (posOn (k :: u) (point w₀ t₀) : ℝ) := by
          rcases hτ with ⟨_, h2⟩ | ⟨_, h2⟩
          · exact h2
          · exact (show (τ : ℝ) ≤ 0 from h2).trans (posOn (k :: u) (point w₀ t₀)).property.1
        change |(τ : ℝ) - (posOn (k :: u) (point w₀ t₀) : ℝ)| ≤
          |(0 : ℝ) - (posOn (k :: u) (point w₀ t₀) : ℝ)|
        rw [abs_of_nonpos (sub_nonpos.2 hposle),
          abs_of_nonpos (sub_nonpos.2 (posOn (k :: u) (point w₀ t₀)).property.1)]
        linarith
      have hnext_in : point (k :: u) (posOn (k :: u) (point w₀ t₀)) ∈
          Metric.ball (point w₀ t₀) ρ := hstep.target_mem
      have hlen : (k :: u).length ≤ w₀.length := by
        by_contra hgt
        push Not at hgt
        have hne : k :: u ≠ w₀ := fun h ↦ by subst h; omega
        exact hk (edge_coord_zero _ (by omega) hne)
      have hdiff : w₀.length - (k :: u).length ≤ m := by simp at hlen ⊢; omega
      exact (hbase ▸ hstep).trans (ih (k :: u) hdiff hk hnext_in)

private theorem joinedIn_ball_of_skeleton {w₀ : Word} {t₀ : unitInterval} {ρ : ℝ} (hρ : 0 < ρ) :
    ∀ u : Word, ∀ s : unitInterval, point u s ∈ Metric.ball (point w₀ t₀) ρ →
      JoinedIn (Metric.ball (point w₀ t₀) ρ) (point u s) (point w₀ t₀) := by
  intro u
  induction u with
  | nil =>
    intro s hs
    by_cases hz : (point w₀ t₀).val [] = 0
    · have hp0 : point w₀ t₀ = point [] 0 := by
        by_contra hne
        exact root_active hne hz
      rw [hp0]
      refine joinedIn_edge_segment fun τ hτ ↦
        edge_segment_in_ball_of_zero (hp0 ▸ hs) (hp0 ▸ hz) τ ?_
      rcases hτ with ⟨h1, h2⟩ | ⟨_, h2⟩
      · exact h2.trans (show (0 : unitInterval) ≤ s from s.property.1)
      · exact h2
    · have hseg : JoinedIn (Metric.ball (point w₀ t₀) ρ)
          (point [] s) (point [] (posOn [] (point w₀ t₀))) := by
        refine joinedIn_edge_segment fun τ hτ ↦
          edge_segment_in_ball_of_between hs τ ?_
        rcases hτ with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · have h1' : (s : ℝ) ≤ (τ : ℝ) := h1
          have h2' : (τ : ℝ) ≤ (posOn [] (point w₀ t₀) : ℝ) := h2
          rw [abs_of_nonpos (sub_nonpos.2 h2'),
            abs_of_nonpos (sub_nonpos.2 (le_trans h1' h2'))]
          linarith
        · have h1' : (posOn [] (point w₀ t₀) : ℝ) ≤ (τ : ℝ) := h1
          have h2' : (τ : ℝ) ≤ (s : ℝ) := h2
          rw [abs_of_nonneg (sub_nonneg.2 h1'),
            abs_of_nonneg (sub_nonneg.2 (le_trans h1' h2'))]
          linarith
      exact hseg.trans
        (joinedIn_ball_of_active_ancestor hρ w₀.length [] (by omega) hz hseg.target_mem)
  | cons k v ih =>
    intro s hs
    by_cases hz : (point w₀ t₀).val (k :: v) = 0
    · have hseg : JoinedIn (Metric.ball (point w₀ t₀) ρ)
          (point (k :: v) s) (point (k :: v) 0) := by
        refine joinedIn_edge_segment fun τ hτ ↦
          edge_segment_in_ball_of_zero hs hz τ ?_
        rcases hτ with ⟨_, h2⟩ | ⟨_, h2⟩
        · exact h2.trans (show (0 : unitInterval) ≤ s from s.property.1)
        · exact h2
      have hbase : point (k :: v) 0 =
          point v ⟨attach k, (attach_pos k).le, (attach_lt_one k).le⟩ := by
        apply Subtype.ext
        change edge (k :: v) 0 = edge v (attach k)
        rw [edge_zero, base_cons]
      have hvin : point v ⟨attach k, (attach_pos k).le, (attach_lt_one k).le⟩ ∈
          Metric.ball (point w₀ t₀) ρ := hbase ▸ hseg.target_mem
      exact hseg.trans (hbase ▸ ih _ hvin)
    · have hseg : JoinedIn (Metric.ball (point w₀ t₀) ρ)
          (point (k :: v) s) (point (k :: v) (posOn (k :: v) (point w₀ t₀))) := by
        refine joinedIn_edge_segment fun τ hτ ↦
          edge_segment_in_ball_of_between hs τ ?_
        rcases hτ with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · have h1' : (s : ℝ) ≤ (τ : ℝ) := h1
          have h2' : (τ : ℝ) ≤ (posOn (k :: v) (point w₀ t₀) : ℝ) := h2
          rw [abs_of_nonpos (sub_nonpos.2 h2'),
            abs_of_nonpos (sub_nonpos.2 (le_trans h1' h2'))]
          linarith
        · have h1' : (posOn (k :: v) (point w₀ t₀) : ℝ) ≤ (τ : ℝ) := h1
          have h2' : (τ : ℝ) ≤ (s : ℝ) := h2
          rw [abs_of_nonneg (sub_nonneg.2 h1'),
            abs_of_nonneg (sub_nonneg.2 (le_trans h1' h2'))]
          linarith
      exact hseg.trans
        (joinedIn_ball_of_active_ancestor hρ w₀.length (k :: v) (by omega) hz hseg.target_mem)

private theorem isConnected_ball_of_skeleton (w₀ : Word) (t₀ : unitInterval) {ρ : ℝ} (hρ : 0 < ρ) :
    IsConnected (Metric.ball (point w₀ t₀) ρ) := by
  let p₀ := point w₀ t₀
  let B : Set Space := Metric.ball p₀ ρ
  let S : Set Space := {x : Space | x.val ∈ skeleton} ∩ B
  let C : Set Space := connectedComponentIn B p₀
  have hSC : S ⊆ C := by
    intro x hx
    rcases mem_iUnion.1 hx.1 with ⟨u, t, ht⟩
    have hx_eq : x = point u t := Subtype.ext ht.symm
    obtain ⟨γ, hγ⟩ := joinedIn_ball_of_skeleton hρ u t (hx_eq ▸ hx.2)
    have hpre : IsPreconnected (range γ) := isPreconnected_range γ.continuous
    have hsub : range γ ⊆ B := by rintro z ⟨s, rfl⟩; exact hγ s
    have hmem : range γ ⊆ C := hpre.subset_connectedComponentIn ⟨1, γ.target⟩ hsub
    exact hmem ⟨0, hx_eq ▸ γ.source⟩
  have hC_pre : IsPreconnected C := isPreconnected_connectedComponentIn
  have hBS : B ⊆ closure C := by
    intro y hyB
    rw [Metric.mem_closure_iff]
    intro ε hε
    let r' := min ε (ρ - dist y p₀)
    have hr' : 0 < r' := lt_min hε (sub_pos.2 (Metric.mem_ball.1 hyB))
    have hycl : y.val ∈ closure skeleton := y.property
    obtain ⟨e, he_skel, he_dist⟩ := Metric.mem_closure_iff.1 hycl r' hr'
    let z : Space := ⟨e, subset_closure he_skel⟩
    have hzy : dist y z < r' := he_dist
    have hzB : z ∈ B := by
      rw [Metric.mem_ball]
      have htri := dist_triangle z y p₀
      rw [dist_comm z y] at htri
      linarith [min_le_right ε (ρ - dist y p₀)]
    exact ⟨z, hSC ⟨he_skel, hzB⟩, hzy.trans_le (min_le_left _ _)⟩
  have hB_pre : IsPreconnected B := hC_pre.subset_closure (connectedComponentIn_subset B p₀) hBS
  exact ⟨⟨p₀, Metric.mem_ball_self hρ⟩, hB_pre⟩

private theorem branchTree_locallyConnected : LocallyConnectedSpace Space := by
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨U, ⟨hUo, hxU, _⟩, hUs⟩ ↦
    Filter.mem_of_superset (hUo.mem_nhds hxU) hUs⟩⟩⟩
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.1 hs
  obtain ⟨e, he_skel, he_dist⟩ := Metric.mem_closure_iff.1 x.property (r / 2) (half_pos hr)
  rcases mem_iUnion.1 he_skel with ⟨w₀, t₀, ht₀⟩
  let p₀ : Space := point w₀ t₀
  have hdist : dist x p₀ < r / 2 := by
    change dist x.val (edge w₀ t₀) < r / 2
    have hEq : edge w₀ t₀ = e := ht₀
    rwa [hEq]
  refine ⟨Metric.ball p₀ (r / 2), ⟨Metric.isOpen_ball, hdist,
    isConnected_ball_of_skeleton w₀ t₀ (half_pos hr)⟩, fun y hy ↦ hball ?_⟩
  change dist y p₀ < r / 2 at hy
  rw [Metric.mem_ball]
  have htri := dist_triangle y p₀ x
  rw [dist_comm p₀ x] at htri
  linarith

/-- TBE-OP-5456: `BranchingTree.Space` is a locally connected, non-`σ`-compact Polish space with a
countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x105LocallyConnectedAndHasCountableDispersionSetAndNotHD1C4D4 :=
  by
  exact ⟨Space, inferInstance, inferInstance, branchTree_hasCountableDispersionSet,
    branchTree_locallyConnected, inferInstance, not_sigmaCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5456
