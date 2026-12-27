/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Nonvanishing
public import TopologyByExample.Theorems.HyperspaceDimension.Weights
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Removing the triple overlap from three open sets

Over a closed set covered by three opens, record the differences of
three subordinate weights as a single complex number. Its zero-free
extension determines which of the sets to retain at each point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X]

/-- Assemble two real coordinates into a continuous complex function. -/
def combine (a b : C(X, ℝ)) : C(X, ℂ) :=
  ⟨fun x ↦ ⟨a x, b x⟩, Complex.equivRealProdCLM.symm.continuous.comp
    (a.continuous.prodMk b.continuous)⟩

/-- Restrict three members of a cover on `F` by open sets with empty
triple intersection, using subordinate weights. -/
theorem AvoidsZero.masks {F A B C : Set X} (he : AvoidsZero X) (hf : IsClosed F)
    (ha : IsOpen A) (hb : IsOpen B) (hc : IsOpen C)
    (a b c : C(X, ℝ)) (ha' : ∀ x ∉ A, a x = 0) (hb' : ∀ x ∉ B, b x = 0)
    (hc' : ∀ x ∉ C, c x = 0) (hp : ∀ x, 0 ≤ a x ∧ 0 ≤ b x ∧ 0 ≤ c x)
    (ht : ∀ x ∈ F, 0 < a x ∨ 0 < b x ∨ 0 < c x) :
    ∃ P Q R : Set X, IsOpen P ∧ IsOpen Q ∧ IsOpen R ∧
      F ⊆ (A ∩ P) ∪ (B ∩ Q) ∪ (C ∩ R) ∧ P ∩ Q ∩ R = ∅ := by
  let D := F \ (A ∩ B ∩ C)
  let d := combine (a - c) (b - c)
  have hd (x) (hx : x ∈ D) : d x ≠ 0 := by
    intro h
    have h₁ : a x - c x = 0 := congrArg Complex.re h
    have h₂ : b x - c x = 0 := congrArg Complex.im h
    have hu : 0 < c x := by rcases ht x hx.1 with h | h | h <;> linarith
    exact hx.2 ⟨⟨by_contra fun h ↦ by linarith [ha' x h],
      by_contra fun h ↦ by linarith [hb' x h]⟩, by_contra fun h ↦ by linarith [hc' x h]⟩
  obtain ⟨g, hg, heq⟩ := he D d (hf.sdiff ((ha.inter hb).inter hc)) hd
  let u := fun x ↦ (g x).re
  let v := fun x ↦ (g x).im
  have hu : Continuous u := Complex.continuous_re.comp g.continuous
  have hv : Continuous v := Complex.continuous_im.comp g.continuous
  let P := {x | 0 < u x ∨ v x < u x}
  let Q := {x | 0 < v x ∨ u x < v x}
  let R := {x | u x < 0 ∨ v x < 0}
  refine ⟨P, Q, R, (isOpen_lt continuous_const hu).union (isOpen_lt hv hu),
    (isOpen_lt continuous_const hv).union (isOpen_lt hu hv),
    (isOpen_lt hu continuous_const).union (isOpen_lt hv continuous_const), ?_, ?_⟩
  · intro x hx
    have h₁ (hn : x ∉ A ∩ B ∩ C) : u x = a x - c x := congrArg Complex.re (heq ⟨hx, hn⟩)
    have h₂ (hn : x ∉ A ∩ B ∩ C) : v x = b x - c x := congrArg Complex.im (heq ⟨hx, hn⟩)
    obtain ⟨pa, pb, pc⟩ := hp x
    have hcov : x ∈ P ∨ x ∈ Q ∨ x ∈ R := by
      by_contra! h
      have np : ¬(0 < u x ∨ v x < u x) := h.1
      have nq : ¬(0 < v x ∨ u x < v x) := h.2.1
      have nr : ¬(u x < 0 ∨ v x < 0) := h.2.2
      push Not at np nq nr
      exact hg x (Complex.ext (le_antisymm np.1 nr.1) (le_antisymm nq.1 nr.2))
    rcases hcov with h | h | h
    · refine .inl (.inl ⟨?_, h⟩)
      by_contra hn
      have n : x ∉ A ∩ B ∩ C := fun e ↦ hn e.1.1
      rcases h with h | h <;> linarith [h₁ n, h₂ n, ha' x hn]
    · refine .inl (.inr ⟨?_, h⟩)
      by_contra hn
      have n : x ∉ A ∩ B ∩ C := fun e ↦ hn e.1.2
      rcases h with h | h <;> linarith [h₁ n, h₂ n, hb' x hn]
    · refine .inr ⟨?_, h⟩
      by_contra hn
      have n : x ∉ A ∩ B ∩ C := fun e ↦ hn e.2
      rcases h with h | h <;> linarith [h₁ n, h₂ n, hc' x hn]
  · apply eq_empty_iff_forall_notMem.mpr
    rintro x ⟨⟨(h | h), (k | k)⟩, (l | l)⟩ <;> linarith

end TopologyByExample.HyperspaceDimension
