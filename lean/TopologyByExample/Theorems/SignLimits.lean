/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SignLimitsTower
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# Connected limit operations admitting sign separators

If no stage suffices to control a function, choose pairs of inputs
agreeing as far as each finite test requires. Their limits agree in all
tested coordinates. For a binary function this eliminates limit stages
of dependence, and the extension theorem eliminates successor stages.
For a real function apply the argument at each positive precision, then
bound the countably many resulting stages by one countable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Filter Topology unitInterval

namespace TopologyByExample.SignLimits

namespace Tower

private theorem pairs {s : Set OmegaOne} (hs : s.Nonempty) {R : Points → Points → Prop}
    (h : ∀ a ∈ s, ∃ x y, slot a x = slot a y ∧ R x y) :
    ∃ u v : Index → Points, (∀ i, R (u i) (v i)) ∧
      ∀ a ∈ s, slot a (op u) = slot a (op v) := by
  choose a ha hb using test_bound hs
  choose u v he hr using fun i ↦ h (a i) (ha i)
  refine ⟨u, v, hr, fun b hbs ↦ slot_op_eq ?_⟩
  exact (test b).mono fun i hi ↦ slot_eq_of_le (hb i b hi hbs) (he i)

private theorem equal_of_slots {x y : Points} (h : ∀ a, slot a x = slot a y) : x = y := by
  have hr := congrArg (fun p : Points × Code ↦ p.1.1) (h ⊥)
  have hc (a) := congrArg Prod.snd (h a)
  exact Prod.ext hr (funext hc)

private theorem equal_cut {a : OmegaOne} (ha : (Iio a).Nonempty) {x y : Points}
    (h : ∀ b ∈ Iio a, slot b x = slot b y) : cut a x = cut a y := by
  obtain ⟨b, hb⟩ := ha
  have hr := congrArg (fun p : Points × Code ↦ p.1.1) (h b hb)
  refine Prod.ext hr (funext fun c ↦ ?_)
  by_cases hc : c < a
  · have he : x.2 c = y.2 c := by
      have e := congrArg Prod.snd (h c hc)
      exact e
    simp [cut, hc, he]
  · simp [cut, hc]

private theorem distinct_limits {g : Points → Bool} (hg : Preserves D op g)
    {u v : Index → Points} (h : ∀ i, g (u i) ≠ g (v i)) : g (op u) ≠ g (op v) := by
  intro he
  have hx (w : Index → Points) : ∀ᶠ i in (D : Filter Index), g (w i) = g (op w) :=
    (hg w).eventually ((isOpen_discrete {g (op w)}).mem_nhds rfl)
  obtain ⟨i, hi, hj⟩ := ((hx u).and (hx v)).exists
  exact h i (hi.trans (he.trans hj.symm))

private theorem constant_of_root {g : Points → Bool} (hg : Preserves D op g)
    (h : ∀ x y : Points, x.1 = y.1 → g x = g y) (x y : Points) : g x = g y := by
  let j (t : I) : Points := (t, fun _ ↦ ∅)
  have hp : Preserves D (intervalLimit D) (g ∘ j) := by
    intro u
    have ht := hg (j ∘ u)
    rw [h _ (j (intervalLimit D u)) (root_op (j ∘ u))] at ht
    exact ht
  exact (h x (j x.1) rfl).trans
    ((constant_of_preserves_interval D tends_nat hp x.1 y.1).trans (h (j y.1) y rfl))

/-- A binary map preserving limits cannot distinguish any two points. -/
theorem connected (g : Points → Bool) (hg : Preserves D op g) (x y : Points) :
    g x = g y := by
  by_contra hxy
  have bad (a : OmegaOne) : ∃ z w, slot a z = slot a w ∧ g z ≠ g w := by
    refine wellFounded_lt.induction (C := fun b ↦ ∃ z w, slot b z = slot b w ∧ g z ≠ g w)
      a fun b ih ↦ ?_
    by_contra! h
    have hprev := drop_last hg h
    by_cases hb : (Iio b).Nonempty
    · obtain ⟨u, v, hd, he⟩ := pairs hb (R := fun z w ↦ g z ≠ g w) ih
      exact distinct_limits hg hd (hprev _ _ (equal_cut hb he))
    apply hxy
    refine constant_of_root hg (fun z w hzw ↦ hprev z w ?_) x y
    refine Prod.ext hzw (funext fun c ↦ ?_)
    have hn : ¬ c < b := fun e ↦ hb ⟨c, e⟩
    simp [cut, hn]
  obtain ⟨u, v, hd, he⟩ := pairs univ_nonempty
    (R := fun z w ↦ g z ≠ g w) (fun a _ ↦ bad a)
  exact distinct_limits hg hd (congrArg g (equal_of_slots fun a ↦ he a trivial))

private theorem small_oscillation {f : Points → ℝ} (hf : Preserves D op f)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ a, ∀ x y, slot a x = slot a y → dist (f x) (f y) < ε := by
  by_contra! h
  obtain ⟨u, v, hd, he⟩ := pairs univ_nonempty
    (R := fun x y ↦ ε ≤ dist (f x) (f y)) (fun a _ ↦ h a)
  have ht := (hf u).dist (hf v)
  rw [equal_of_slots (x := op u) (y := op v) (fun a ↦ he a trivial), dist_self] at ht
  obtain ⟨i, hi⟩ := (ht.eventually (gt_mem_nhds hε)).exists
  exact (hd i).not_gt hi

/-- A real function preserving limits is determined by some countable initial segment. -/
theorem bounded {f : Points → ℝ} (hf : Preserves D op f) :
    ∃ a, ∀ x y, cut a x = cut a y → f x = f y := by
  choose a ha using fun n : ℕ ↦ small_oscillation hf (ε := 1 / (n + 1 : ℝ)) (by positivity)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  obtain ⟨c, hc⟩ := exists_gt b
  refine ⟨c, fun x y he ↦ ?_⟩
  by_contra hn
  obtain ⟨n, h⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
  have hnc := (hb (mem_range_self n)).trans_lt hc
  exact h.not_ge (ha n x y (slot_eq_of_cut_eq hnc he)).le

/-- The root function preserves the limit operation. -/
theorem varied : ∃ f : Points → ℝ, Preserves D op f ∧ ∃ x y, f x ≠ f y := by
  refine ⟨fun x ↦ x.1.val, fun u ↦ ?_, (0, fun _ ↦ ∅), (1, fun _ ↦ ∅), zero_ne_one⟩
  dsimp only
  rw [root_op]
  exact (continuous_subtypeVal.tendsto _).comp (tendsto_intervalLimit D (Prod.fst ∘ u))

/-- The limit operation has connectedness, variation and sign separation simultaneously. -/
noncomputable def data : Data Index D Points where
  free := free
  lim := op
  connected := connected
  varied := varied
  signs f hf := by
    obtain ⟨a, ha⟩ := bounded hf
    exact signs_at hf ha

end Tower

/-- A free ultrafilter on at most aleph one indices admits a connected operation
on at most two to aleph one points with nonconstant real maps and sign separation. -/
theorem exists_data :
    ∃ (ι X : Type) (D : Ultrafilter ι),
      #ι ≤ ℵ₁ ∧ #X ≤ 2 ^ ℵ₁ ∧ Nonempty (Data ι D X) :=
  ⟨Tower.Index, Tower.Points, Tower.D, Tower.index_size, Tower.points_size, ⟨Tower.data⟩⟩

end TopologyByExample.SignLimits
