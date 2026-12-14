/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CodedFans

/-!
# Countable tests for functions on coded fans

Work in a compact cube. We first require each positive superlevel set to be
covered by finitely many fans. Fixing the fan levels gives a closed condition
by compactness of a space of indicators.

A second family of tests excludes the endpoints of the interval. In each
cylinder, every value sufficiently close to an endpoint must have a distinct
large witness in the same cylinder, recorded in one of finitely many slots.
The witnesses come from taking the least available label on each fan.
Conversely each finite union of fans can be separated point by point by
these cylinders, so an actual endpoint could have no witness.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CodedFans

/-- The constant coordinate, followed by the centered coordinates. -/
abbrev Cube := Icc (-1 : ℝ) 1 × (Gamma → Icc (-1 : ℝ) 1)

/-- A countable choice of levels for a finite collection of fans. -/
abbrev Shape := Σ q : ℕ, Fin q → ℕ

/-- Finite tests of integer entries. -/
abbrev Test := Finset ((ℕ × ℕ) × ℕ)

private def cylinder (s : Test) : Set Gamma :=
  {x | ∀ t ∈ s, x t.1.1 t.1.2 = t.2}

private lemma isolate_fan {d : ℕ} {A : Set Gamma} (hA : IsFan d A) (x : Gamma) :
    ∃ s : Test, x ∈ cylinder s ∧ ∀ y ∈ A, y ∈ cylinder s → y = x := by
  by_cases h : ∃ y ∈ A, label d y = label d x ∧ y ≠ x
  · obtain ⟨y, hy, hly, hyx⟩ := h
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hyx
    obtain ⟨j, hj⟩ := Function.ne_iff.mp hi
    refine ⟨{((d, 0), x d 0), ((i, j), x i j)}, ?_, ?_⟩
    · simp [cylinder]
    · intro z hz hzc
      have he : label d z = label d x := hzc ((d, 0), x d 0) (by simp)
      have he' : z i j = x i j := hzc ((i, j), x i j) (by simp)
      have hzy : z = y := (hA z hz y hy).1 (he.trans hly.symm)
      exact (hj (hzy ▸ he')).elim
  · refine ⟨{((d, 0), x d 0)}, by simp [cylinder], ?_⟩
    intro y hy hyc
    by_contra hyx
    exact h ⟨y, hy, hyc ((d, 0), x d 0) (by simp), hyx⟩

private lemma isolate_small {S : Set Gamma} (h : InIdeal S) (x : Gamma) :
    ∃ s : Test, x ∈ cylinder s ∧ ∀ y ∈ S, y ∈ cylinder s → y = x := by
  obtain ⟨q, A, hA, hcov⟩ := h
  choose s hx hs using fun i => isolate_fan (hA i).choose_spec x
  refine ⟨Finset.univ.biUnion s, ?_, ?_⟩
  · intro t ht
    obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.mp ht
    exact hx i t hi
  · intro y hy hc
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hy)
    exact hs i y hi fun t ht => hc t (Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ _, ht⟩)

/-- The strictly positive thresholds used for testing smallness. -/
def large (w : Cube) (j : ℕ) : Set Gamma :=
  {x | 1 / ((j : ℝ) + 2) < |(w.2 x : ℝ)|}

private def cover (a : Shape) (j : ℕ) : Set Cube :=
  {w | ∃ A : Fin a.1 → Set Gamma, (∀ i, IsFan (a.2 i) (A i)) ∧ large w j ⊆ ⋃ i, A i}

private lemma cover_iff (w : Cube) (j : ℕ) :
    (∃ a, w ∈ cover a j) ↔ InIdeal (large w j) := by
  constructor
  · rintro ⟨⟨q, d⟩, A, hA, hs⟩
    exact ⟨q, A, fun i => ⟨d i, hA i⟩, hs⟩
  · rintro ⟨q, A, hA, hs⟩
    choose d hd using (show ∀ i, ∃ d, IsFan d (A i) from hA)
    exact ⟨⟨q, d⟩, A, hd, hs⟩

private lemma coord_cont (x : Gamma) : Continuous (fun w : Cube => |(w.2 x : ℝ)|) :=
  continuous_abs.comp (continuous_subtypeVal.comp ((continuous_apply x).comp continuous_snd))

private lemma closed_cover (a : Shape) (j : ℕ) : IsClosed (cover a j) := by
  classical
  let W := Cube × (Fin a.1 → Gamma → Bool)
  let F : Set W :=
    ⋂ i, ⋂ x, ⋂ y, ⋂ (_ : ¬ Compatible (a.2 i) x y),
      {w : W | w.2 i x = false} ∪ {w : W | w.2 i y = false}
  let G : Set W :=
    ⋂ x, {w : W | |(w.1.2 x : ℝ)| ≤ 1 / ((j : ℝ) + 2)} ∪
      ⋃ i, {w : W | w.2 i x = true}
  have hc (i : Fin a.1) (x : Gamma) (b : Bool) : IsClosed {w : W | w.2 i x = b} :=
    isClosed_eq ((continuous_apply x).comp ((continuous_apply i).comp continuous_snd))
      continuous_const
  have hf : IsClosed F := isClosed_iInter fun i => isClosed_iInter fun x =>
    isClosed_iInter fun y => isClosed_iInter fun _ => (hc i x _).union (hc i y _)
  have hg : IsClosed G := isClosed_iInter fun x =>
    (isClosed_le ((coord_cont x).comp continuous_fst) continuous_const).union
      (isClosed_iUnion_of_finite fun i => hc i x _)
  have he : cover a j = Prod.fst '' (F ∩ G) := by
    ext w
    constructor
    · rintro ⟨A, hA, hcov⟩
      let v : Fin a.1 → Gamma → Bool := fun i x => decide (x ∈ A i)
      refine ⟨(w, v), ⟨?_, ?_⟩, rfl⟩
      · simp only [F, mem_iInter, mem_union]
        intro i x y hxy
        change decide (x ∈ A i) = false ∨ decide (y ∈ A i) = false
        simp only [decide_eq_false_iff_not]
        exact or_iff_not_imp_left.mpr fun hx hy => hxy (hA i x (not_not.mp hx) y hy)
      · simp only [G, mem_iInter, mem_union, mem_iUnion]
        intro x
        change |(w.2 x : ℝ)| ≤ 1 / ((j : ℝ) + 2) ∨ ∃ i, decide (x ∈ A i) = true
        simp only [decide_eq_true_eq]
        exact or_iff_not_imp_left.mpr fun hx => mem_iUnion.mp (hcov (show x ∈ large w j
          from lt_of_not_ge hx))
    · rintro ⟨⟨z, v⟩, ⟨hf', hg'⟩, rfl⟩
      simp only [F, mem_iInter, mem_union] at hf'
      simp only [G, mem_iInter, mem_union, mem_iUnion] at hg'
      refine ⟨fun i => {x | v i x = true}, ?_, ?_⟩
      · intro i x hx y hy
        by_contra hxy
        rcases hf' i x y hxy with h | h
        · exact Bool.false_ne_true (h.symm.trans hx)
        · exact Bool.false_ne_true (h.symm.trans hy)
      · intro x hx
        rcases hg' x with h | h
        · exact False.elim ((not_le.mpr (show 1 / ((j : ℝ) + 2) < |(z.2 x : ℝ)| from hx)) h)
        obtain ⟨i, hi⟩ := h
        exact mem_iUnion.mpr ⟨i, hi⟩
  rw [he]
  exact ((hf.inter hg).isCompact.image continuous_fst).isClosed

private def bound (m : ℕ) : ℝ := (m : ℝ) / ((m : ℝ) + 1)

private lemma bound_lt (m : ℕ) : bound m < 1 := by
  rw [bound, div_lt_one (by positivity : (0 : ℝ) < (m : ℝ) + 1)]
  linarith

private lemma eventually_bound {t : ℝ} (ht : t < 1) :
    ∃ n : ℕ, ∀ m ≥ n, t ≤ bound m := by
  obtain ⟨n, hn⟩ := exists_nat_ge (t / (1 - t))
  refine ⟨n, fun m hm => ?_⟩
  have h : t / (1 - t) ≤ (m : ℝ) := hn.trans (Nat.cast_le.mpr hm)
  rw [div_le_iff₀ (by linarith : 0 < 1 - t)] at h
  rw [bound, le_div_iff₀ (by positivity : (0 : ℝ) < (m : ℝ) + 1)]
  linarith

private def witness (s : Test) (x y : Gamma) : Set Cube :=
  {w | y ≠ x ∧ y ∈ cylinder s ∧ 1 / 2 ≤ |(w.2 y : ℝ)|}

private def check (s : Test) (m : ℕ) : Set Cube :=
  ⋂ x ∈ cylinder s, {w : Cube | |(w.2 x : ℝ)| ≤ bound m} ∪
    ⋃ d : Fin m, ⋃ i : Fin m, witness s x (slot d.val i.val x)

private lemma closed_check (s : Test) (m : ℕ) : IsClosed (check s m) := by
  have hw (x y : Gamma) : IsClosed (witness s x y) := by
    by_cases h : y ≠ x ∧ y ∈ cylinder s
    · simpa only [witness, ne_eq, h.1, h.2, not_false_eq_true, true_and] using
        (isClosed_le (show Continuous (fun _ : Cube => (1 : ℝ) / 2) from continuous_const)
          (coord_cont y))
    · have he : witness s x y = ∅ := by
        ext w
        exact iff_of_false (fun hw => h ⟨hw.1, hw.2.1⟩) (notMem_empty _)
      rw [he]
      exact isClosed_empty
  exact isClosed_iInter fun x => isClosed_iInter fun _ =>
    (isClosed_le (coord_cont x) continuous_const).union
      (isClosed_iUnion_of_finite fun _ => isClosed_iUnion_of_finite fun _ => hw x _)

private lemma fan_bound (s : Test) (w : Cube) (hint : ∀ x, |(w.2 x : ℝ)| < 1)
    {d : ℕ} {A : Set Gamma} (hA : IsFan d A) :
    ∃ n : ℕ, ∀ m ≥ n, ∀ x ∈ A, x ∈ cylinder s → 1 / 2 ≤ |(w.2 x : ℝ)| →
      |(w.2 x : ℝ)| ≤ bound m ∨
        ∃ r i : Fin m, w ∈ witness s x (slot r.val i.val x) := by
  classical
  let P (i : ℕ) := ∃ y ∈ A, y ∈ cylinder s ∧ 1 / 2 ≤ |(w.2 y : ℝ)| ∧ label d y = i
  by_cases h : ∃ i, P i
  · obtain ⟨y, hy, hyc, hyw, hyl⟩ := Nat.find_spec h
    obtain ⟨b, hb⟩ := eventually_bound (hint y)
    refine ⟨max b (max (d + 1) (Nat.find h + 1)), ?_⟩
    intro m hm x hx hxc hxw
    have hle : label d y ≤ label d x := hyl.symm ▸ Nat.find_min' h ⟨x, hx, hxc, hxw, rfl⟩
    rcases hle.eq_or_lt with he | hl
    · obtain rfl := (hA y hy x hx).1 he
      exact Or.inl (hb m (by omega))
    · have h1 : d < m := by omega
      have h2 : label d y < m := by omega
      refine Or.inr ⟨⟨d, h1⟩, ⟨label d y, h2⟩, ?_⟩
      change w ∈ witness s x (slot d (label d y) x)
      rw [(hA y hy x hx).2 hl]
      exact ⟨fun he => hl.ne (congrArg (label d) he), hyc, hyw⟩
  · refine ⟨0, fun _ _ x hx hxc hxw => ?_⟩
    exact (h ⟨label d x, x, hx, hxc, hxw, rfl⟩).elim

private lemma check_of_interior (s : Test) (w : Cube) (hint : ∀ x, |(w.2 x : ℝ)| < 1)
    (hsmall : InIdeal (large w 1)) : ∃ m, w ∈ check s m := by
  obtain ⟨q, A, hA, hcov⟩ := hsmall
  choose b hb using fun i => fan_bound s w hint (hA i).choose_spec
  obtain ⟨c, hc⟩ := eventually_bound (show (1 : ℝ) / 2 < 1 by norm_num)
  let m := max c (Finset.univ.sup b)
  refine ⟨m, ?_⟩
  simp only [check, mem_iInter, mem_union, mem_iUnion]
  intro x hx
  rcases le_or_gt |(w.2 x : ℝ)| (1 / 2) with h | h
  · exact Or.inl (h.trans (hc m (le_max_left _ _)))
  · have hs : x ∈ large w 1 := by
      change 1 / ((1 : ℕ) + 2 : ℝ) < |(w.2 x : ℝ)|
      exact lt_trans (by norm_num : (1 : ℝ) / ((1 : ℕ) + 2 : ℝ) < 1 / 2) h
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hs)
    exact hb i m ((Finset.le_sup (f := b) (Finset.mem_univ i)).trans (le_max_right _ _))
      x hi hx h.le

private lemma interior_of_check (w : Cube) (h : ∀ s, ∃ m, w ∈ check s m)
    (hsmall : InIdeal (large w 1)) (x : Gamma) : |(w.2 x : ℝ)| < 1 := by
  obtain ⟨s, hx, hs⟩ := isolate_small hsmall x
  obtain ⟨m, hm⟩ := h s
  simp only [check, mem_iInter, mem_union, mem_iUnion] at hm
  rcases hm x hx with hle | ⟨r, i, hne, hy, hhalf⟩
  · exact hle.trans_lt (bound_lt m)
  · apply False.elim
    apply hne
    refine hs _ ?_ hy
    exact lt_of_lt_of_le (by norm_num : (1 : ℝ) / ((1 : ℕ) + 2 : ℝ) < 1 / 2) hhalf

/-- The desired range of the embedding into the compact cube. -/
def Good : Set Cube :=
  {w | |(w.1 : ℝ)| < 1 ∧ (∀ x, |(w.2 x : ℝ)| < 1) ∧ ∀ j, InIdeal (large w j)}

/-- Membership is given by countably many countable unions of compact sets. -/
theorem good_presentation :
    ∃ E : ℕ → ℕ → Set Cube, (∀ n m, IsCompact (E n m)) ∧ Good = ⋂ n, ⋃ m, E n m := by
  classical
  obtain ⟨p, hp⟩ := exists_surjective_nat (ℕ × Test)
  obtain ⟨r, hr⟩ := exists_surjective_nat (Shape × ℕ × ℕ)
  let E (n m : ℕ) :=
    cover (r m).1 (p n).1 ∩ check (p n).2 (r m).2.1 ∩
      {w : Cube | |(w.1 : ℝ)| ≤ bound (r m).2.2}
  refine ⟨E, fun n m => ?_, ?_⟩
  · have hc : Continuous (fun w : Cube => |(w.1 : ℝ)|) :=
      continuous_abs.comp (continuous_subtypeVal.comp continuous_fst)
    exact (((closed_cover _ _).inter (closed_check _ _)).inter
      (isClosed_le hc continuous_const)).isCompact
  · ext w
    simp only [Good, mem_iInter, mem_iUnion]
    constructor
    · rintro ⟨h₀, h₁, h₂⟩ n
      obtain ⟨a, ha⟩ := (cover_iff w (p n).1).mpr (h₂ _)
      obtain ⟨k, hk⟩ := check_of_interior (p n).2 w h₁ (h₂ 1)
      obtain ⟨b, hb⟩ := eventually_bound h₀
      obtain ⟨m, hm⟩ := hr (a, k, b)
      refine ⟨m, ?_⟩
      unfold E
      rw [hm]
      exact ⟨⟨ha, hk⟩, hb b le_rfl⟩
    · intro h
      have small (j : ℕ) : InIdeal (large w j) := by
        obtain ⟨n, hn⟩ := hp (j, ∅)
        obtain ⟨m, hm⟩ := h n
        have hc : w ∈ cover (r m).1 (p n).1 := hm.1.1
        rw [hn] at hc
        exact (cover_iff w j).mp ⟨_, hc⟩
      obtain ⟨m, hm⟩ := h 0
      have hb : |(w.1 : ℝ)| ≤ bound (r m).2.2 := hm.2
      refine ⟨hb.trans_lt (bound_lt _), interior_of_check w ?_ (small 1), small⟩
      intro s
      obtain ⟨n, hn⟩ := hp (0, s)
      obtain ⟨k, hk⟩ := h n
      have hc : w ∈ check (p n).2 (r k).2.1 := hk.1.2
      rw [hn] at hc
      exact ⟨_, hc⟩

end TopologyByExample.OpenProblems.Solutions.CodedFans
