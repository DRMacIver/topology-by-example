/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Topology.UnitInterval

/-!
# Coordinates of minimal neighborhoods for a pointwise function space

A finite collection of input constraints controls one output reading near a given center.
Removing a necessary constraint produces a violating input. Interpolating that input and
the center on finitely many points gives two test functions. A countable dense collection
of functions suffices for all these tests, since the constraints are strict.

Two tests and rational margins determine a closed relation between output points and
input points. Each output point has at most one corresponding input point in a fixed
relation. Every coordinate of a minimum control set occurs in one of the relations.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function TopologyByExample.OpenProblems
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.CpIntervalSquare
noncomputable section
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem continuous_eval (x : X) : Continuous (fun f : CpSpace X => f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

variable [SeparableSpace C(X, ℝ)]
/-- Two indices in a dense sequence and two rational thresholds for their readings. -/
abbrev Code := ℕ × ℕ × ℚ × ℚ
/-- A countable set of continuous input functions dense for finite tests. -/
def testFunction (i : ℕ) : CpSpace X :=
  ⟨denseSeq C(X, ℝ) i, (denseSeq C(X, ℝ) i).continuous⟩

/-- Interpolate the two input functions using a continuous parameter at each point. -/
def mix (u v : CpSpace X) (s : C(X, I)) : CpSpace X :=
  ⟨fun x => (1-(s x).val)*u.val x+(s x).val*v.val x,
    ((continuous_const.sub (continuous_subtypeVal.comp s.continuous)).mul u.prop).add
      ((continuous_subtypeVal.comp s.continuous).mul v.prop)⟩

/-- Every continuous interpolation near the first endpoint at the named input gives a
small output reading, and one near the second gives a large output reading. -/
def pivot (H : CpSpace X → CpSpace Y) (c : Code) (z : Y × X) : Prop :=
  let u := testFunction (X := X) c.1
  let v := testFunction (X := X) c.2.1
  let δ : ℝ := c.2.2.1
  let b : ℝ := c.2.2.2
  0 < δ ∧ 1 < b ∧ ∀ s : C(X, I),
    (dist ((mix u v s).val z.2) (u.val z.2) < δ → |(H (mix u v s)).val z.1| ≤ 1) ∧
    (dist ((mix u v s).val z.2) (v.val z.2) < δ → b ≤ |(H (mix u v s)).val z.1|)

/-- A failure has a single fixed interpolating function and persists nearby. -/
theorem closed_pivot (H : CpSpace X → CpSpace Y) (c : Code) : IsClosed {p | pivot H c p} := by
  let u := testFunction (X := X) c.1
  let v := testFunction (X := X) c.2.1
  let δ : ℝ := c.2.2.1
  let b : ℝ := c.2.2.2
  have e : {p | pivot H c p} = {p : Y × X | 0 < δ ∧ 1 < b} ∩
      ⋂ s : C(X, I), ({z : Y × X | δ ≤ dist ((mix u v s).val z.2) (u.val z.2)} ∪
        {z | |(H (mix u v s)).val z.1| ≤ 1}) ∩
      ({z : Y × X | δ ≤ dist ((mix u v s).val z.2) (v.val z.2)} ∪
        {z | b ≤ |(H (mix u v s)).val z.1|}) := by
    ext p
    simp only [pivot, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_union, ← not_lt,
      or_iff_not_imp_left, not_not, u, v, δ, b]
    tauto
  rw [e]
  refine isClosed_const.inter (isClosed_iInter fun s => ?_)
  exact ((isClosed_le continuous_const
    (((mix u v s).prop.comp continuous_snd).dist (u.prop.comp continuous_snd))).union
    (isClosed_le ((H (mix u v s)).prop.comp continuous_fst).abs continuous_const)).inter
    ((isClosed_le continuous_const
      (((mix u v s).prop.comp continuous_snd).dist (v.prop.comp continuous_snd))).union
      (isClosed_le continuous_const ((H (mix u v s)).prop.comp continuous_fst).abs))

/-- Interpolation with opposite endpoints at two distinct inputs excludes a second input. -/
theorem unique [T35Space X] (H : CpSpace X → CpSpace Y) (c : Code) {y : Y} {x x' : X}
    (hx : pivot H c (y, x)) (hx' : pivot H c (y, x')) : x = x' := by
  by_contra hn
  obtain ⟨t, ht, t0, t1⟩ := CompletelyRegularSpace.completely_regular_isOpen x ({x'} : Set X)ᶜ
    isClosed_singleton.isOpen_compl (by simpa using hn)
  let s : C(X, I) := ⟨t, ht⟩
  have ht₁ : t x' = 1 := t1 (by simp)
  have l := (hx.2.2 s).1 (by simpa [mix, s, t0] using hx.1)
  have r := (hx'.2.2 s).2 (by simpa [mix, s, ht₁] using hx'.1)
  exact (not_le_of_gt hx.2.1) (r.trans l)

omit [SeparableSpace C(X, ℝ)] in
/-- A pointwise neighborhood contains a finite product of open real intervals. -/
private theorem tube {f : CpSpace X} {U : Set (CpSpace X)} (hu : U ∈ 𝓝 f) :
    ∃ A : Finset X, ∃ d : ℝ, 0 < d ∧ ∀ g : CpSpace X,
      (∀ x ∈ A, dist (g.val x) (f.val x) < d) → g ∈ U := by
  have nh : 𝓝 f = Filter.comap (fun g : CpSpace X => g.val) (𝓝 f.val) :=
    nhds_subtype {g : X → ℝ | Continuous g} f
  rw [nh] at hu
  obtain ⟨V, hV, hVU⟩ := Filter.mem_comap.mp hu
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨A, t, ht, htV⟩ := hV
  classical
  choose r hr hr' using fun x => Metric.mem_nhds_iff.mp (ht x)
  let D := insert (1:ℝ) (A.image r)
  have ne : D.Nonempty := Finset.insert_nonempty ..
  let d := D.min' ne
  have pos : 0 < d := by
    rcases Finset.mem_insert.mp (D.min'_mem ne) with h|h
    · change 0 < D.min' ne; rw [h]; norm_num
    · obtain ⟨x, _, he⟩ := Finset.mem_image.mp h; change 0 < D.min' ne; rw [← he]; exact hr x
  refine ⟨A, d, pos, fun g hg => hVU (htV (fun x hx => ?_))⟩
  apply hr' x
  exact (hg x hx).trans_le (D.min'_le _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hx)))

/-- A finite open cylinder sends the selected output reading to the closed unit interval. -/
def controls (H : CpSpace X → CpSpace Y) (z : CpSpace X) (y : Y) (r : ℝ) (S : Finset X) : Prop :=
  ∀ f : CpSpace X, (∀ x ∈ S, dist (f.val x) (z.val x) < r) → |(H f).val y| ≤ 1

omit [SeparableSpace C(X, ℝ)] in
private theorem ball_mix {u v : CpSpace X} (s : C(X, I)) (x : X) {c d : ℝ}
    (hu : dist (u.val x) c < d) (hv : dist (v.val x) c < d) :
    dist ((mix u v s).val x) c < d :=
  convex_ball c d hu hv (sub_nonneg.mpr (s x).prop.2) (s x).prop.1 (sub_add_cancel 1 _)

private theorem approximate (f : CpSpace X) (S T : Finset X) (z w : CpSpace X) (r d : ℝ)
    (hs : ∀ t ∈ S, dist (f.val t) (z.val t) < r) (ht : ∀ t ∈ T, dist (f.val t) (w.val t) < d) :
    ∃ n, (∀ t ∈ S, dist ((testFunction n).val t) (z.val t) < r) ∧
      (∀ t ∈ T, dist ((testFunction n).val t) (w.val t) < d) := by
  let B (S : Finset X) (z : CpSpace X) (r : ℝ) : Set C(X, ℝ) :=
    ⋂ t : S, {g | dist (g t.val) (z.val t.val) < r}
  have hb (S z r) : IsOpen (B S z r) := isOpen_iInter_of_finite fun t =>
    isOpen_lt ((continuous_eval_const t.val).dist continuous_const) continuous_const
  have he (S z r g) : g ∈ B S z r ↔ ∀ t ∈ S, dist (g t) (z.val t) < r := by
    simp [B]
  let g : C(X, ℝ) := ⟨f.val, f.prop⟩
  obtain ⟨i, hi⟩ := (denseRange_denseSeq C(X, ℝ)).exists_mem_open ((hb S z r).inter (hb T w d))
    ⟨g, (he ..).mpr hs, (he ..).mpr ht⟩
  exact ⟨i, (he ..).mp hi.1, (he ..).mp hi.2⟩

/-- If removing one input constraint admits a violation, that input can be labelled. -/
private theorem label [DecidableEq X] [T35Space X] (H : CpSpace X → CpSpace Y) (hH : Continuous H)
    (z : CpSpace X) (y : Y) (r : ℝ)
    (hr : 0 < r) (S : Finset X) (good : controls H z y r S) (x : X) (hx : x ∈ S)
    (bad : ¬controls H z y r (S.erase x)) : ∃ c, pivot H c (y, x) := by
  classical
  unfold controls at bad
  push Not at bad
  obtain ⟨w, hw, hval⟩ := bad
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn hval
  have hc : Continuous (fun f : CpSpace X => |(H f).val y|) := ((continuous_eval y).comp hH).abs
  obtain ⟨T, d, hd, hT⟩ := tube (f := w)
    ((isOpen_lt (continuous_const (y := (b:ℝ))) hc).mem_nhds hb')
  let A := (S ∪ T).erase x
  have hno : x ∈ (A : Set X)ᶜ := by simp [A]
  obtain ⟨φ, hφ, hx₀, hφ₁⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen x _ A.finite_toSet.isClosed.isOpen_compl hno
  let l : CpSpace X := ⟨fun t => w.val t+(1-(φ t).val)*(z.val x-w.val x),
    w.prop.add ((continuous_const.sub (continuous_subtypeVal.comp hφ)).mul continuous_const)⟩
  have lx : l.val x = z.val x := by simp [l, hx₀]
  have la (t) (ht : t ∈ A) : l.val t = w.val t := by
    have hv := hφ₁ (show t ∈ ((A : Set X)ᶜ)ᶜ by simpa using ht)
    simp [l, hv]
  obtain ⟨i, hi, hT'⟩ := approximate l S (T.erase x) z w r d (by
    intro t ht
    by_cases he : t = x
    · subst t; simpa [lx] using hr
    · rw [la t (Finset.mem_erase.mpr ⟨he, Finset.mem_union_left T ht⟩)]
      exact hw t (Finset.mem_erase.mpr ⟨he, ht⟩)) (by
    intro t ht
    rw [la t (Finset.mem_erase.mpr ⟨(Finset.mem_erase.mp ht).1,
      Finset.mem_union_right S (Finset.mem_erase.mp ht).2⟩)]
    simpa using hd)
  obtain ⟨j, hj, hTw⟩ := approximate w (S.erase x) (insert x T) z w r d hw (by
    simpa using fun t (_ : t ∈ insert x T) => hd)
  have hu := hi x hx
  have hv := hTw x (Finset.mem_insert_self ..)
  obtain ⟨δ, hδ, hδ'⟩ := exists_rat_btwn (lt_min (sub_pos.mpr hu) (sub_pos.mpr hv))
  refine ⟨(i, j, δ, b), hδ, hb, fun s => ⟨?_, ?_⟩⟩
  · intro hm; apply good; intro t ht
    by_cases he : t = x
    · subst t
      exact (dist_triangle _ ((testFunction i).val x) _).trans_lt
        (by linarith [(lt_min_iff.mp hδ').1])
    · exact ball_mix s t (hi t ht) (hj t (Finset.mem_erase.mpr ⟨he, ht⟩))
  · intro hm
    apply le_of_lt
    apply hT
    intro t ht
    by_cases he : t = x
    · subst t
      exact (dist_triangle _ ((testFunction j).val x) _).trans_lt
        (by linarith [(lt_min_iff.mp hδ').2])
    · exact ball_mix s t (hT' t (Finset.mem_erase.mpr ⟨he, ht⟩))
        (hTw t (Finset.mem_insert_of_mem ht))

/-- Each coordinate of a minimum finite control set has a label drawn from a fixed
countable family of closed single-valued relations. -/
theorem forward [T35Space X] (H : CpSpace X → CpSpace Y) (hH : Continuous H) (z : CpSpace X)
    (hz : ∀ y, (H z).val y = 0) (y : Y) :
    ∃ k : ℕ, ∃ S : Finset X, controls H z y (1/((k:ℝ)+1)) S ∧ ∀ x ∈ S, ∃ c, pivot H c (y, x) := by
  classical
  have hc : Continuous (fun f : CpSpace X => |(H f).val y|) := ((continuous_eval y).comp hH).abs
  obtain ⟨T, d, hd, hT⟩ := tube (f := z) ((isOpen_lt hc (continuous_const (y := (1:ℝ)))).mem_nhds
    (show |(H z).val y| < 1 by simp [hz]))
  obtain ⟨k, hk⟩ := exists_nat_gt (1/d)
  let r := 1/((k:ℝ)+1)
  have hr : 0 < r := by dsimp [r]; positivity
  have hrd : r < d := by
    apply (div_lt_iff₀ (by positivity)).mpr
    nlinarith [(div_lt_iff₀ hd).mp hk]
  have ex : ∃ n, ∃ S : Finset X, S.card = n ∧ controls H z y r S :=
    ⟨T.card, T, rfl, fun f h => (hT f fun t ht => (h t ht).trans hrd).le⟩
  obtain ⟨S, hSc, good⟩ := Nat.find_spec ex
  refine ⟨k, S, good, fun x hx => label H hH z y r hr S good x hx ?_⟩
  intro hbad
  apply Nat.find_min ex (show (S.erase x).card < Nat.find ex from
    hSc ▸ Finset.card_erase_lt_of_mem hx)
  exact ⟨S.erase x, rfl, hbad⟩

end
end TopologyByExample.OpenProblems.Solutions.CpIntervalSquare
