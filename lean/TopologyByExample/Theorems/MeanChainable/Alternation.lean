/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Fold
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Tactic.Linarith

/-!
# Extremal alternating configurations

Select a configuration of prescribed length maximizing the sum of the
excursions. The ordering constraints are closed even when the finer
reading has nontrivial fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

variable {X : Type*} {n : ℕ} {Q : Levels X} {s : X → ℝ} {f : Fin n → X × X}

/-- Each pair consists of a high and a low point. In the finer reading
they are ordered high-low-high-low throughout. -/
def Alternating (Q : Levels X) (s : X → ℝ) (f : Fin n → X × X) : Prop :=
  ∀ i, Q.hi ≤ Q.q (f i).1 ∧ Q.q (f i).2 ≤ Q.lo ∧ s (f i).1 ≤ s (f i).2 ∧
    ∀ j, i < j → s (f i).2 ≤ s (f j).1

/-- Total fall over the selected excursions. -/
def variation (Q : Levels X) (f : Fin n → X × X) : ℝ :=
  ∑ i, (Q.q (f i).1 - Q.q (f i).2)

/-- An alternating configuration achieving maximal total fall. -/
def Optimal (Q : Levels X) (s : X → ℝ) (f : Fin n → X × X) : Prop :=
  Alternating Q s f ∧ ∀ g : Fin n → X × X, Alternating Q s g → variation Q g ≤ variation Q f

theorem closed_alternating [TopologicalSpace X] (hq : Continuous Q.q) (hs : Continuous s) :
    IsClosed {g : Fin n → X × X | Alternating Q s g} := by
  have h₁ (i : Fin n) : Continuous (fun g : Fin n → X × X ↦ (g i).1) :=
    (continuous_apply i).fst
  have h₂ (i : Fin n) : Continuous (fun g : Fin n → X × X ↦ (g i).2) :=
    (continuous_apply i).snd
  simp only [Alternating, ofPred_forall, ofPred_and]
  refine isClosed_iInter fun i ↦ (isClosed_le continuous_const (hq.comp (h₁ i))).inter
    ((isClosed_le (hq.comp (h₂ i)) continuous_const).inter
      ((isClosed_le (hs.comp (h₁ i)) (hs.comp (h₂ i))).inter ?_))
  exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_le (hs.comp (h₂ i)) (hs.comp (h₁ j))

theorem Alternating.exists_optimal [TopologicalSpace X] [CompactSpace X]
    (h : Alternating Q s f) (hq : Continuous Q.q) (hs : Continuous s) :
    ∃ g : Fin n → X × X, Optimal Q s g := by
  have hc : Continuous (variation (n := n) Q) :=
    continuous_finsetSum _ fun i _ ↦
      (hq.comp (continuous_apply i).fst).sub (hq.comp (continuous_apply i).snd)
  obtain ⟨g, hg, hm⟩ := (closed_alternating hq hs).isCompact.exists_isMaxOn
    ⟨f, h⟩ hc.continuousOn
  exact ⟨g, hg, fun _ h' ↦ hm h'⟩

theorem Optimal.no_improvement (h : Optimal Q s f) {i : Fin n} {x : X × X}
    (hu : Alternating Q s (update f i x)) :
    Q.q x.1 - Q.q x.2 ≤ Q.q (f i).1 - Q.q (f i).2 := by
  by_contra! ht
  apply (h.2 _ hu).not_gt
  unfold variation
  apply Finset.sum_lt_sum
  · intro j _
    by_cases he : j = i
    · subst j
      rw [update_self]
      exact ht.le
    · rw [update_of_ne he]
  · exact ⟨i, Finset.mem_univ _, by simpa only [update_self] using ht⟩

/-- A high point cannot be raised without spoiling the order. -/
theorem Optimal.peak (h : Optimal Q s f) (i : Fin n) (x : X)
    (hl : ∀ j < i, s (f j).2 ≤ s x) (hr : s x ≤ s (f i).2) :
    Q.q x ≤ Q.q (f i).1 := by
  by_contra! ht
  have hu : Alternating Q s (update f i (x, (f i).2)) := by
    intro j
    by_cases he : j = i
    · subst j
      rw [update_self]
      refine ⟨(h.1 i).1.trans ht.le, (h.1 i).2.1, hr, fun k hk ↦ ?_⟩
      rw [update_of_ne hk.ne']
      exact (h.1 i).2.2.2 _ hk
    · rw [update_of_ne he]
      refine ⟨(h.1 j).1, (h.1 j).2.1, (h.1 j).2.2.1, fun k hk ↦ ?_⟩
      by_cases hi : k = i
      · subst k
        rw [update_self]
        exact hl _ hk
      · rw [update_of_ne hi]
        exact (h.1 j).2.2.2 _ hk
  have he : Q.q x - Q.q (f i).2 ≤ Q.q (f i).1 - Q.q (f i).2 := h.no_improvement hu
  linarith

/-- A low point cannot be lowered without spoiling the order. -/
theorem Optimal.trough (h : Optimal Q s f) (i : Fin n) (x : X)
    (hl : s (f i).1 ≤ s x) (hr : ∀ j, i < j → s x ≤ s (f j).1) :
    Q.q (f i).2 ≤ Q.q x := by
  by_contra! ht
  have hu : Alternating Q s (update f i ((f i).1, x)) := by
    intro j
    by_cases he : j = i
    · subst j
      rw [update_self]
      refine ⟨(h.1 i).1, ht.le.trans (h.1 i).2.1, hl, fun k hk ↦ ?_⟩
      rw [update_of_ne hk.ne']
      exact hr _ hk
    · rw [update_of_ne he]
      refine ⟨(h.1 j).1, (h.1 j).2.1, (h.1 j).2.2.1, fun k hk ↦ ?_⟩
      by_cases hi : k = i
      · subst k
        rw [update_self]
        exact (h.1 j).2.2.2 _ hk
      · rw [update_of_ne hi]
        exact (h.1 j).2.2.2 _ hk
  have he : Q.q (f i).1 - Q.q x ≤ Q.q (f i).1 - Q.q (f i).2 := h.no_improvement hu
  linarith

end TopologyByExample.MeanChainable
