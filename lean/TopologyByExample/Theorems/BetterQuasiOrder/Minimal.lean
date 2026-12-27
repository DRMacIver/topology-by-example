/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetterQuasiOrder.Reduction
import Mathlib.Order.WellFounded

/-!
# The minimal bad array lemma

Fuse weak reductions retaining progressively more integers. Along the fused
cone the values stabilize by well-foundedness, so the limit is still an array.
A strict reduction on a subcone would force strict progress at its index
at every stage. This contradicts stabilization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BetterQuasiOrder

open Ellentuck

variable {Q : Type*} {r s : Q → Q → Prop}

namespace Bad

private theorem fusion (a : Bad r) (hd : Descent r s) :
    ∃ (b : ℕ → Bad r) (M : Ellentuck), b 0 = a ∧
      (∀ i j, i ≤ j → (b j).Refines s (b i)) ∧ (∀ n, M ≤ (b n).root) ∧
      ∀ n c, Reduces s c (b (n + 1)) → s ((b (n + 1)).lab c.root) ((b n).lab c.root) := by
  let Stage := {q : Bad r × Finset ℕ // (q.2 : Set ℕ) ⊆ val q.1.root}
  have next (k : ℕ) (p : Stage) : ∃ q : Stage,
      p.val.2 ⊆ q.val.2 ∧ (∃ i ∈ q.val.2, k < i) ∧ q.val.1.Refines s p.val.1 ∧
      ∀ c, Reduces s c q.val.1 → s (q.val.1.lab c.root) (p.val.1.lab c.root) := by
    obtain ⟨d, hd', hf, hs⟩ := p.val.1.improve p.val.2.finite_toSet p.property hd
    obtain ⟨i, hi, hki⟩ := (infinite_val d.root).exists_gt k
    have h : (↑(insert i p.val.2) : Set ℕ) ⊆ val d.root := by
      simpa only [Finset.coe_insert, insert_subset_iff] using And.intro hi hf
    exact ⟨⟨(d, insert i p.val.2), h⟩, Finset.subset_insert _ _,
      ⟨i, Finset.mem_insert_self _ _, hki⟩, hd', hs⟩
  choose advance ha using next
  let p : ℕ → Stage := Nat.rec ⟨(a, ∅), by simp⟩ advance
  let F (n) : Set ℕ := (p n).val.2
  let b (n) := (p n).val.1
  have hf : Monotone F :=
    monotone_nat_of_le_succ fun n ↦ Finset.coe_subset.mpr (ha n (p n)).1
  have hmono (i j : ℕ) (hij : i ≤ j) : (b j).Refines s (b i) := by
    induction j, hij using Nat.le_induction with
    | base => exact self_refines _
    | succ j _ ih => exact ((ha j (p j)).2.2.1).trans ih hd
  have hi : (⋃ n, F n).Infinite := by
    refine Set.infinite_iff_exists_gt.mpr fun k ↦ ?_
    obtain ⟨i, h, hki⟩ := (ha k (p k)).2.1
    exact ⟨i, mem_iUnion.mpr ⟨k + 1, h⟩, hki⟩
  refine ⟨b, ⟨_, hi⟩, rfl, hmono, ?_, fun n ↦ (ha n (p n)).2.2.2⟩
  intro i
  apply le_iff.mpr
  refine iUnion_subset fun j ↦ ?_
  rcases le_total j i with h | h
  · exact (hf h).trans (p i).property
  · exact (p j).property.trans (le_iff.mp (hmono i j h).1)

private theorem stabilize (b : ℕ → Bad r) {M : Ellentuck}
    (hmono : ∀ i j, i ≤ j → (b j).Refines s (b i)) (hm : ∀ n, M ≤ (b n).root)
    (hd : Descent r s) :
    ∃ f : Ellentuck → Q, BorelArray f ∧
      ∀ X ≤ M, ∃ i, ∀ j ≥ i, (b j).lab X = f X := by
  classical
  let g (n : ℕ) (X : Ellentuck) := if X ≤ M then (b n).lab X else (b 0).lab X
  have hg (n) : BorelArray (g n) := (b 0).arr.replace (b n).arr M
  have step (X : Ellentuck) : ∃ v, ∃ i, ∀ j ≥ i, g j X = v := by
    by_cases hx : X ≤ M
    · obtain ⟨_, ⟨i, rfl⟩, hmin⟩ := hd.wf.has_min (range fun n ↦ (b n).lab X)
        (range_nonempty _)
      refine ⟨(b i).lab X, i, fun j hij ↦ ?_⟩
      rw [show g j X = _ from ite_eq_left hx]
      exact ((hmono i j hij).2 X (hx.trans (hm j))).resolve_right (hmin _ (mem_range_self j))
    · exact ⟨(b 0).lab X, 0, fun _ _ ↦ ite_eq_right hx⟩
  choose f h using step
  refine ⟨f, BorelArray.stable hg h, fun X hx ↦ ?_⟩
  simpa only [g, ite_eq_left hx] using h X

/-- The minimal bad array lemma for Borel arrays. -/
theorem minimal (a : Bad r) (hd : Descent r s) :
    ∃ b : Bad r, b.Refines s a ∧ ∀ c : Bad r, ¬ c.Reduces s b := by
  obtain ⟨b, M, h₀, hmono, hm, hstep⟩ := a.fusion hd
  obtain ⟨f, hf, he⟩ := stabilize b hmono hm hd
  have hbad (X : Ellentuck) (hx : X ≤ M) : ¬ r (f X) (f (shift X)) := by
    obtain ⟨i, hi⟩ := he X hx
    obtain ⟨j, hj⟩ := he _ ((shift_le X).trans hx)
    rw [← hi _ (le_max_left i j), ← hj _ (le_max_right i j)]
    exact (b _).bad X (hx.trans (hm _))
  let d : Bad r := ⟨M, f, hf, hbad⟩
  have href (n) : d.Refines s (b n) := by
    refine ⟨hm n, fun X hx ↦ ?_⟩
    obtain ⟨i, hi⟩ := he X hx
    change Weak s (f X) _
    rw [← hi _ (le_max_left i n)]
    exact (hmono _ _ (le_max_right i n)).2 _ (hx.trans (hm _))
  refine ⟨d, h₀ ▸ href 0, ?_⟩
  intro c hc
  obtain ⟨n, hn⟩ := he c.root hc.1
  have h : c.Reduces s (b (n + 1)) :=
    ⟨hc.1.trans (hm _), fun X hx ↦ hd.strict_weak (hc.2 _ hx) ((href _).2 _ (hx.trans hc.1))⟩
  have h' := hstep n c h
  rw [hn _ (Nat.le_succ _), hn _ le_rfl] at h'
  exact hd.wf.irrefl.irrefl _ h'

/-- Strictly smaller labels than those of a minimal bad array have the relative
better quasi order property, restricted to the same cone. -/
theorem minimal_good (a : Bad r) (hd : Descent r s) :
    ∃ b : Bad r, b.Refines s a ∧ Good r (fun X ↦ {q | X ≤ b.root ∧ s q (b.lab X)}) := by
  obtain ⟨b, hb, hmin⟩ := a.minimal hd
  exact ⟨b, hb, good_iff.mpr fun c hc ↦
    hmin c ⟨(hc _ le_rfl).1, fun X hx ↦ (hc X hx).2⟩⟩

end Bad

end TopologyByExample.BetterQuasiOrder
