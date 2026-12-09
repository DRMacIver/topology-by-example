/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2241.Data
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Rat.Encodable

/-!
# The counting and Baire category part of the Nikiel–Purisch–Treybig argument

Let `D : NptData X` and let `f : X → X` send each isolated point `x ∉ Y` to a point of `Y`
different from `γ x`, in such a way that for every infinite set `A` of isolated points the
closures of `A` and of `f '' A` meet. We show that no such `f` exists. Together with the
existence of such a "gap function" in every compact linearly ordered space (proved separately),
this shows that a space carrying these data is not orderable.

The argument follows Theorem 4.2 of J. Nikiel, S. Purisch, L. B. Treybig, *Separable
zero-dimensional spaces which are continuous images of ordered compacta*, Houston J. Math. 24
(1998), no. 1, 45–56, restructured as follows.

* For irrational `p ∈ (0, 1)`, the set `sepSet f p` of isolated points `x` for which the cut
  `K p` separates `γ x` from `f x` is finite (`NptData.finite_sepSet`): an isolated point lies
  in `K p` exactly when `γ x` does, so an infinite subset would give a point in the closure of a
  subset of the clopen set `K p` and in the closure of a subset of its complement.
* Let `Dset` be the countable set of first coordinates of the values of `f` on isolated points.
  The set `level f n` of irrational `p ∈ (0, 1)` outside `Dset` with `sepSet f p` of size `n` is
  nowhere dense (`NptData.isNowhereDense_level`): near a point `p0` of it, every irrational `p1`
  close to `p0` has `sepSet f p0 ⊆ sepSet f p1`, and choosing a rational `q1` near `p0` and `p1`
  strictly between `q1` and the first coordinate of `f` at the isolated point over `q1` adds a
  new point to `sepSet f p1`.
* The interval `(0, 1)` is covered by the rationals, `Dset` and the sets `level f n`, which is
  impossible by the Baire category theorem (`NptData.not_isLots_of_gap`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.NikielPurischTreybig

open Set

/-- A countable set of reals is meagre. -/
theorem isMeagre_of_countable_real {s : Set ℝ} (hs : s.Countable) : IsMeagre s := by
  have : IsMeagre (⋃ x ∈ s, ({x} : Set ℝ)) :=
    isMeagre_biUnion hs fun x _ => IsNowhereDense.isMeagre (by simp [IsNowhereDense])
  simpa using this

namespace NptData

variable {X : Type*} [TopologicalSpace X] (D : NptData X)

/-- `γ` is injective on the isolated points. -/
theorem injOn_γ : Set.InjOn D.γ D.Yᶜ := by
  intro x hx y hy h
  apply D.injOn_proj hx hy
  rw [← D.proj_γ x hx, ← D.proj_γ y hy, h]

/-- The first coordinate of an isolated point is not irrational. -/
theorem proj_ne_of_irrational {x : X} (hx : x ∉ D.Y) {p : ℝ} (hp : Irrational p) :
    D.proj x ≠ p := by
  obtain ⟨q, hq⟩ := D.proj_compl_rat x hx
  rw [hq]
  exact (hp.ne_rat q).symm

/-- A point of `Y` not lying over `p` is in the cut at `p` exactly when it lies below `p`. -/
theorem mem_K_iff_of_mem {p : ℝ} (hp : Irrational p) (h0 : 0 < p) (h1 : p < 1) {y : X}
    (hy : y ∈ D.Y) (hne : D.proj y ≠ p) : y ∈ D.K p ↔ D.proj y < p := by
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨fun _ => h, fun _ => D.mem_K_of_lt p hp h0 h1 y hy h⟩
  · exact ⟨fun hk => absurd hk (D.not_mem_K_of_gt p hp h0 h1 y hy h),
      fun h' => absurd h' (not_lt.2 h.le)⟩

/-- An isolated point is in the cut at an irrational `p` exactly when `γ` of it is. -/
theorem γ_mem_K_iff {p : ℝ} (hp : Irrational p) (h0 : 0 < p) (h1 : p < 1) {x : X}
    (hx : x ∉ D.Y) : D.γ x ∈ D.K p ↔ x ∈ D.K p := by
  rw [D.mem_K_iff_of_mem hp h0 h1 (D.γ_mem x hx)
      (by rw [D.proj_γ x hx]; exact D.proj_ne_of_irrational hx hp),
    D.proj_γ x hx, D.mem_K_iff p hp h0 h1 x hx]

/-- The isolated points `x` such that the cut at `p` separates `γ x` from `f x`. -/
def sepSet (f : X → X) (p : ℝ) : Set X :=
  {x | x ∉ D.Y ∧ ¬ (D.γ x ∈ D.K p ↔ f x ∈ D.K p)}

/-- For irrational `p ∈ (0, 1)`, only finitely many isolated points are separated from their
`f`-value by the cut at `p`, provided `f` satisfies the closure condition of a gap function. -/
theorem finite_sepSet {f : X → X}
    (hA : ∀ A ⊆ D.Yᶜ, A.Infinite → (closure A ∩ closure (f '' A)).Nonempty)
    {p : ℝ} (hp : Irrational p) (h0 : 0 < p) (h1 : p < 1) : (D.sepSet f p).Finite := by
  have hK := D.isClopen_K p hp h0 h1
  have key : ∀ C : Set X, IsClosed C → IsClosed Cᶜ →
      {x | x ∉ D.Y ∧ x ∈ C ∧ f x ∉ C}.Finite := by
    intro C hC hC'
    by_contra hinf
    obtain ⟨z, hz1, hz2⟩ :=
      hA {x | x ∉ D.Y ∧ x ∈ C ∧ f x ∉ C} (fun x hx => hx.1) hinf
    have hcl1 : closure {x | x ∉ D.Y ∧ x ∈ C ∧ f x ∉ C} ⊆ C :=
      closure_minimal (fun x hx => hx.2.1) hC
    have hcl2 : closure (f '' {x | x ∉ D.Y ∧ x ∈ C ∧ f x ∉ C}) ⊆ Cᶜ :=
      closure_minimal (by rintro _ ⟨x, hx, rfl⟩; exact hx.2.2) hC'
    exact hcl2 hz2 (hcl1 hz1)
  refine ((key _ hK.isClosed hK.isOpen.isClosed_compl).union
    (key _ hK.isOpen.isClosed_compl (by rw [compl_compl]; exact hK.isClosed))).subset ?_
  rintro x ⟨hx, hne⟩
  rw [D.γ_mem_K_iff hp h0 h1 hx] at hne
  by_cases hxK : x ∈ D.K p
  · exact Or.inl ⟨hx, hxK, fun h => hne ⟨fun _ => h, fun _ => hxK⟩⟩
  · exact Or.inr ⟨hx, hxK, fun h => hne ⟨fun h' => absurd h' hxK, fun h' => absurd h' h⟩⟩

/-- The irrational `p ∈ (0, 1)`, not a first coordinate of a value of `f` at an isolated point,
for which exactly `n` isolated points are separated from their `f`-value by the cut at `p`. -/
def level (f : X → X) (n : ℕ) : Set ℝ :=
  {p | Irrational p ∧ 0 < p ∧ p < 1 ∧ p ∉ D.proj '' (f '' D.Yᶜ) ∧ (D.sepSet f p).ncard = n}

/-- Each `level f n` is nowhere dense in `ℝ`. -/
theorem isNowhereDense_level {f : X → X} (hf : ∀ x ∉ D.Y, f x ∈ D.Y ∧ f x ≠ D.γ x)
    (hA : ∀ A ⊆ D.Yᶜ, A.Infinite → (closure A ∩ closure (f '' A)).Nonempty) (n : ℕ) :
    IsNowhereDense (D.level f n) := by
  set P := D.level f n with hPdef
  rw [IsNowhereDense, Set.eq_empty_iff_forall_notMem]
  intro a ha
  -- a point `p0` of `P` in the interior of its closure
  obtain ⟨p0, hp0P, hp0U⟩ : (P ∩ interior (closure P)).Nonempty :=
    (closure_inter_open_nonempty_iff isOpen_interior).1 ⟨a, interior_subset ha, ha⟩
  obtain ⟨hp0irr, hp00, hp01, hp0D, hp0n⟩ := hp0P
  have hfin0 := D.finite_sepSet hA hp0irr hp00 hp01
  set S : Set ℝ := D.proj '' (D.γ '' D.sepSet f p0 ∪ f '' D.sepSet f p0) with hSdef
  have hSfin : S.Finite := ((hfin0.image _).union (hfin0.image _)).image _
  have hp0S : p0 ∉ S := by
    rintro ⟨y, ⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩, hyp⟩
    · rw [D.proj_γ x hx.1] at hyp
      exact D.proj_ne_of_irrational hx.1 hp0irr hyp
    · exact hp0D ⟨f x, ⟨x, hx.1, rfl⟩, hyp⟩
  have hWopen : IsOpen (interior (closure P) ∩ Ioo 0 1 ∩ Sᶜ) :=
    (isOpen_interior.inter isOpen_Ioo).inter hSfin.isClosed.isOpen_compl
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hWopen p0 ⟨⟨hp0U, hp00, hp01⟩, hp0S⟩
  rw [Real.ball_eq_Ioo] at hball
  -- the cut at `p0` and at a nearby irrational agree on points of `Y` over `S`
  have hcut : ∀ p1, Irrational p1 → p1 ∈ Ioo (p0 - δ) (p0 + δ) → ∀ y ∈ D.Y, D.proj y ∈ S →
      (y ∈ D.K p0 ↔ y ∈ D.K p1) := by
    intro p1 hp1 hp1b y hy hyS
    have hn : D.proj y ∉ Ioo (p0 - δ) (p0 + δ) := fun h => (hball h).2 hyS
    have h1' := (hball hp1b).1.2
    rw [D.mem_K_iff_of_mem hp0irr hp00 hp01 hy (fun h => hp0S (h ▸ hyS)),
      D.mem_K_iff_of_mem hp1 h1'.1 h1'.2 hy (fun h => hn (h ▸ hp1b))]
    obtain ⟨hb1, hb2⟩ := hp1b
    constructor
    · intro h
      by_contra h'
      exact hn ⟨by linarith [not_lt.1 h'], by linarith⟩
    · intro h
      by_contra h'
      exact hn ⟨by linarith [not_lt.1 h'], by linarith⟩
  have hmono : ∀ p1, Irrational p1 → p1 ∈ Ioo (p0 - δ) (p0 + δ) →
      D.sepSet f p0 ⊆ D.sepSet f p1 := by
    intro p1 hp1 hp1b x hx
    refine ⟨hx.1, ?_⟩
    rw [← hcut p1 hp1 hp1b _ (D.γ_mem x hx.1) ⟨D.γ x, Or.inl ⟨x, hx, rfl⟩, rfl⟩,
      ← hcut p1 hp1 hp1b _ (hf x hx.1).1 ⟨f x, Or.inr ⟨x, hx, rfl⟩, rfl⟩]
    exact hx.2
  -- a rational `q1` near `p0` and the isolated point `x1` over it
  obtain ⟨q1, hq1l, hq1r⟩ := exists_rat_btwn (show p0 - δ < p0 + δ by linarith)
  have hq1b : (q1 : ℝ) ∈ Ioo (p0 - δ) (p0 + δ) := ⟨hq1l, hq1r⟩
  obtain ⟨x1, hx1, hpx1⟩ := D.exists_compl q1 (hball hq1b).1.2.1 (hball hq1b).1.2.2
  obtain ⟨hfx1Y, hfx1γ⟩ := hf x1 hx1
  have ht : D.proj (f x1) ≠ q1 := fun h =>
    hfx1γ (D.eq_γ x1 hx1 (f x1) hfx1Y (h.trans hpx1.symm))
  have htD : D.proj (f x1) ∈ D.proj '' (f '' D.Yᶜ) := ⟨f x1, ⟨x1, hx1, rfl⟩, rfl⟩
  -- a point of `P` strictly between `q1` and `proj (f x1)`, near `p0`
  set V := Ioo (p0 - δ) (p0 + δ) ∩
    Ioo (min (q1 : ℝ) (D.proj (f x1))) (max (q1 : ℝ) (D.proj (f x1))) with hVdef
  have hVne : V.Nonempty := by
    rcases lt_or_gt_of_ne ht with h | h
    · obtain ⟨r, hr1, hr2⟩ := exists_between (max_lt h hq1l)
      rw [max_lt_iff] at hr1
      exact ⟨r, ⟨by linarith [hr1.2], by linarith⟩,
        min_lt_iff.2 (Or.inr hr1.1), lt_max_iff.2 (Or.inl hr2)⟩
    · obtain ⟨r, hr1, hr2⟩ := exists_between (lt_min h hq1r)
      rw [lt_min_iff] at hr2
      exact ⟨r, ⟨by linarith, hr2.2⟩,
        min_lt_iff.2 (Or.inl hr1), lt_max_iff.2 (Or.inr hr2.1)⟩
  have hVU : V ⊆ closure P := fun r hr => interior_subset (hball hr.1).1.1
  obtain ⟨p1, hp1P, hp1V⟩ : (P ∩ V).Nonempty :=
    (closure_inter_open_nonempty_iff (isOpen_Ioo.inter isOpen_Ioo)).1
      (hVne.mono fun r hr => ⟨hVU hr, hr⟩)
  obtain ⟨hp1irr, hp10, hp11, hp1D, hp1n⟩ := hp1P
  obtain ⟨hp1b, hmin, hmax⟩ := hp1V
  -- `x1` is a new point of `sepSet f p1`
  have hx1new : x1 ∈ D.sepSet f p1 := by
    refine ⟨hx1, ?_⟩
    rw [D.mem_K_iff_of_mem hp1irr hp10 hp11 (D.γ_mem x1 hx1)
        (by rw [D.proj_γ x1 hx1]; exact D.proj_ne_of_irrational hx1 hp1irr),
      D.mem_K_iff_of_mem hp1irr hp10 hp11 hfx1Y (fun h => hp1D (h ▸ htD)),
      D.proj_γ x1 hx1, hpx1]
    intro hiff
    rcases min_lt_iff.1 hmin with h | h <;> rcases lt_max_iff.1 hmax with h' | h'
    · linarith
    · linarith [hiff.1 h]
    · linarith [hiff.2 h]
    · linarith
  have hx1old : x1 ∉ D.sepSet f p0 := fun hx =>
    (hball hq1b).2 ⟨D.γ x1, Or.inl ⟨x1, hx, rfl⟩, by rw [D.proj_γ x1 hx1, hpx1]⟩
  have hsub : insert x1 (D.sepSet f p0) ⊆ D.sepSet f p1 :=
    insert_subset hx1new (hmono p1 hp1irr hp1b)
  have hle := Set.ncard_le_ncard hsub (D.finite_sepSet hA hp1irr hp10 hp11)
  rw [Set.ncard_insert_of_notMem hx1old hfin0, hp0n, hp1n] at hle
  omega

/-- There is no gap function for the data `D`: no `f` sending each isolated point `x` to a point
of `Y` other than `γ x` such that, for every infinite set `A` of isolated points, the closures of
`A` and of `f '' A` meet. -/
theorem not_isLots_of_gap (f : X → X) (hf : ∀ x ∉ D.Y, f x ∈ D.Y ∧ f x ≠ D.γ x)
    (hA : ∀ A ⊆ D.Yᶜ, A.Infinite → (closure A ∩ closure (f '' A)).Nonempty) : False := by
  have hD : (D.proj '' (f '' D.Yᶜ)).Countable := (D.countable_compl.image f).image D.proj
  have hcover : Ioo (0 : ℝ) 1 ⊆
      range ((↑) : ℚ → ℝ) ∪ D.proj '' (f '' D.Yᶜ) ∪ ⋃ n : ℕ, D.level f n := by
    intro p hp
    by_cases hq : p ∈ range ((↑) : ℚ → ℝ)
    · exact Or.inl (Or.inl hq)
    by_cases hpD : p ∈ D.proj '' (f '' D.Yᶜ)
    · exact Or.inl (Or.inr hpD)
    exact Or.inr (mem_iUnion.2 ⟨_, hq, hp.1, hp.2, hpD, rfl⟩)
  have hmeagre : IsMeagre
      (range ((↑) : ℚ → ℝ) ∪ D.proj '' (f '' D.Yᶜ) ∪ ⋃ n : ℕ, D.level f n) :=
    ((isMeagre_of_countable_real (countable_range _)).union
      (isMeagre_of_countable_real hD)).union
      (isMeagre_iUnion fun n => (D.isNowhereDense_level hf hA n).isMeagre)
  exact not_isMeagre_of_isOpen isOpen_Ioo (nonempty_Ioo.2 one_pos) (hmeagre.mono hcover)

end NptData

end TopologyByExample.NikielPurischTreybig
