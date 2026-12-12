/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinManifoldPanel

/-!
# Rudin’s manifold and accumulation of strips

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


open Panel Req

/-- Strips converge to the distinguished abscissa from below. Their horizontal
gaps have upper fibres at both ends. -/
structure Strips (a : I) where
  /-- Parametrisations on successive strips. -/
  p : ℕ → Panel
  /-- Left cuts. The first strip extends indefinitely to the left. -/
  l : ℕ → I
  /-- Right cuts. -/
  r : ℕ → I
  /-- Each panel is regular. -/
  good : ∀ n, Good (p n)
  /-- Strips may be single fibres. -/
  width : ∀ n, l n ≤ r n
  /-- Consecutive strips are separated. -/
  gap : ∀ n, r n < l (n + 1)
  /-- Each strip lies below the limit. -/
  lt : ∀ n, r n < a
  /-- Accumulation at the distinguished abscissa. -/
  lim : Tendsto r atTop (𝓝 a)
  /-- The left endpoint is an upper fibre. -/
  left : ∀ n, (p n (l n)).1 = false
  /-- The right endpoint is an upper fibre. -/
  right : ∀ n, (p n (r n)).1 = false
  /-- All heights on a strip obey a geometric upper bound. -/
  size : ∀ n, ∀ x ∈ Icc (l n) (r n), ∀ y, level (p n) x y < bound n

namespace Strips

variable {a : I} (s : Strips a)

/-- The first strips glued by interpolating on each gap. -/
def stage : ℕ → Panel
  | 0 => s.p 0
  | n + 1 => splice (stage n) (s.p (n + 1)) (s.r n) (s.l (n + 1))

/-- Every finite gluing ends with the last specified panel. -/
theorem stage_last (n : ℕ) {x : I} (hx : s.l n ≤ x) : s.stage n x = s.p n x := by
  cases n with
  | zero => rfl
  | succ n => exact splice_right (s.gap n) hx

/-- The last cut of a finite gluing lies in the upper square. -/
theorem stage_upper (n : ℕ) : (s.stage n (s.r n)).1 = false := by
  rw [s.stage_last n (s.width n)]
  exact s.right n

/-- Regularity holds at every finite stage. -/
theorem stage_good (n : ℕ) : Good (s.stage n) := by
  induction n with
  | zero => exact s.good 0
  | succ n ih =>
    exact ih.splice_good (s.good (n + 1)) (s.gap n) (s.stage_upper n) (s.left _)

/-- Every lower fibre has a neighbourhood inherited from a single panel. -/
theorem stage_lower (n : ℕ) {x : I} (h : x ∈ supp (s.stage n)) :
    ∃ i, x ∈ supp (s.p i) ∧ s.stage n =ᶠ[𝓝 x] s.p i := by
  induction n with
  | zero => exact ⟨0, h, EventuallyEq.rfl⟩
  | succ n ih =>
    rcases splice_lower (s.stage_upper n) (s.left (n + 1)) h with ⟨hl, hh⟩ | ⟨hr, hh⟩
    · obtain ⟨i, hi, he⟩ := ih hh
      refine ⟨i, hi, EventuallyEq.trans ?_ he⟩
      filter_upwards [gt_mem_nhds hl] with t ht
      exact splice_left (le_of_lt ht)
    · refine ⟨n + 1, hh, ?_⟩
      filter_upwards [lt_mem_nhds hr] with t ht
      exact splice_right (s.gap n) (le_of_lt ht)

/-- The right cuts are strictly increasing. -/
theorem inc : StrictMono s.r := strictMono_nat_of_lt_succ fun n ↦
  (s.gap n).trans_le (s.width _)

/-- Adding strips leaves the region up to the last cut unchanged. -/
theorem stable {x : I} {m n : ℕ} (h : m ≤ n) (hx : x ≤ s.r m) :
    s.stage n x = s.stage m x := by
  induction n, h using Nat.le_induction with
  | base => rfl
  | succ n h ih =>
    rw [stage, splice_left (hx.trans (s.inc.monotone h)), ih]

/-- Every point below the limit is eventually passed by the cuts. -/
theorem reaches {x : I} (hx : x < a) : ∃ n, x < s.r n :=
  (s.lim.eventually (lt_mem_nhds hx)).exists

/-- The resulting chart, extended by the default formula at and above the limit. -/
def assemble : Panel := fun x ↦
  if h : x < a then s.stage (s.reaches h).choose x else basic a x

/-- The limit fibre is mapped onto the entire lower fibre. -/
theorem anchor : s.assemble a = (true, id) := by simp [assemble, basic_at]

/-- Below a right cut the final parametrisation equals that finite gluing. -/
theorem assemble_stage {x : I} {n : ℕ} (hx : x ≤ s.r n) :
    s.assemble x = s.stage n x := by
  have h := hx.trans_lt (s.lt n)
  rw [assemble, dite_eq_left h]
  have h' := (s.reaches h).choose_spec
  rcases le_total n (s.reaches h).choose with hn | hn
  · exact s.stable hn hx
  · exact (s.stable hn h'.le).symm

/-- The parametrisation on each strip is the prescribed panel. -/
theorem assemble_strip {x : I} {n : ℕ} (hx : x ∈ Icc (s.l n) (s.r n)) :
    s.assemble x = s.p n x :=
  (s.assemble_stage hx.2).trans (s.stage_last n hx.1)

/-- Strictly below the limit only finitely many stages matter locally. -/
theorem assemble_below {x : I} (hx : x < a) :
    ∃ n, s.assemble =ᶠ[𝓝 x] s.stage n := by
  obtain ⟨n, hn⟩ := s.reaches hx
  refine ⟨n, ?_⟩
  filter_upwards [gt_mem_nhds hn] with t ht
  exact s.assemble_stage (le_of_lt ht)

/-- Above the limit the default formula holds locally. -/
theorem assemble_above {x : I} (hx : a < x) :
    s.assemble =ᶠ[𝓝 x] basic a := by
  filter_upwards [lt_mem_nhds hx] with t ht
  simp [assemble, (show a < t from ht).not_gt]

/-- Each noncentral lower fibre locally comes from one of the panels. -/
theorem lower {x : I} (hx : x ∈ supp s.assemble) (hne : x ≠ a) :
    ∃ n, x ∈ supp (s.p n) ∧ s.assemble =ᶠ[𝓝 x] s.p n := by
  rcases lt_or_gt_of_ne hne with h | h
  · obtain ⟨n, hn⟩ := s.assemble_below h
    change (s.assemble x).1 = true at hx
    rw [hn.eq_of_nhds] at hx
    obtain ⟨i, hi, he⟩ := s.stage_lower n hx
    exact ⟨i, hi, hn.trans he⟩
  · simp [supp, (s.assemble_above h).eq_of_nhds, basic, hne] at hx

private theorem stage_bound {ε : ℝ} {N : ℕ} (h : ∀ n ≥ N, bound n < ε)
    {x : I} (hx : s.r N < x) (n : ℕ) (hn : x ≤ s.r n) (y : I) :
    level (s.stage n) x y < ε := by
  induction n with
  | zero => exact (hx.not_ge (hn.trans (s.inc.monotone (Nat.zero_le _)))).elim
  | succ n ih =>
    have hi : N ≤ n := Nat.le_of_lt_succ (s.inc.lt_iff_lt.mp (hx.trans_le hn))
    rcases le_total x (s.r n) with hl | hl
    · simpa only [level, stage, splice_left hl] using ih hl
    rcases le_total (s.l (n + 1)) x with hr | hr
    · unfold level
      rw [s.stage_last _ hr]
      exact (s.size _ _ ⟨hr, hn⟩ y).trans (h _ (Nat.le.step hi))
    apply splice_bound (s.stage_upper n) (s.left (n + 1)) hl hr
    · unfold level
      rw [s.stage_last _ (s.width n)]
      exact (s.size _ _ ⟨s.width n, le_rfl⟩ y).trans (h _ hi)
    · exact (s.size _ _ ⟨le_rfl, s.width _⟩ y).trans (h _ (Nat.le.step hi))

/-- All collapsed heights tend uniformly to zero at the limit. -/
theorem small_near (ε : ℝ) (he : 0 < ε) :
    ∀ᶠ x in 𝓝 a, ∀ y, level s.assemble x y < ε := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (bound_zero.eventually (gt_mem_nhds he))
  filter_upwards [lt_mem_nhds (s.lt N), (basic_good a).thin a
    (show (basic a a).1 = true by rw [basic_at]) ε he] with x hx hb
  intro y
  by_cases h : x < a
  · obtain ⟨n, hn⟩ := s.reaches h
    unfold level
    rw [s.assemble_stage hn.le]
    exact s.stage_bound hN hx n hn.le y
  · simpa only [level, assemble, dite_eq_right h] using hb y

/-- The infinite gluing preserves regularity. -/
theorem assemble_good : Good s.assemble where
  mono x := by
    unfold assemble
    split
    · exact (s.stage_good _).mono x
    · exact (basic_good a).mono x
  small := by
    refine ((countable_iUnion fun n ↦ (s.good n).small).insert a).mono ?_
    intro x hx
    by_cases h : x = a
    · exact .inl h
    obtain ⟨n, hn, -⟩ := s.lower hx h
    exact .inr (mem_iUnion.mpr ⟨n, hn⟩)
  cont := by
    rw [continuous_iff_continuousAt]
    intro d
    by_cases h : d.1 = a
    · rw [ContinuousAt, show level s.assemble d.1 d.2 = 0 by simp [level, h, s.anchor]]
      refine tendsto_order.2 ⟨fun b hb ↦ Eventually.of_forall fun x ↦
        hb.trans_le (level_nonneg _ _ _), fun b hb ↦ ?_⟩
      have ht : Tendsto Prod.fst (𝓝 d) (𝓝 a) := h ▸ continuous_fst.continuousAt
      exact (ht.eventually (s.small_near b hb)).mono fun x hx ↦ hx x.2
    have hg : ∃ p, Good p ∧ s.assemble =ᶠ[𝓝 d.1] p := by
      rcases lt_or_gt_of_ne h with hl | hr
      · obtain ⟨n, hn⟩ := s.assemble_below hl
        exact ⟨_, s.stage_good n, hn⟩
      · exact ⟨_, basic_good a, s.assemble_above hr⟩
    obtain ⟨p, hp, he⟩ := hg
    apply hp.cont.continuousAt.congr
    filter_upwards [(continuous_fst.tendsto d).eventually he] with x hx
    simp only [level, hx]
  thin x hx ε he := by
    by_cases h : x = a
    · subst x
      exact s.small_near ε he
    obtain ⟨n, hn, hh⟩ := s.lower hx h
    filter_upwards [(s.good n).thin x hn ε he, hh] with t ht heq
    simpa only [level, heq] using ht

end Strips

end TopologyByExample.RudinManifold
