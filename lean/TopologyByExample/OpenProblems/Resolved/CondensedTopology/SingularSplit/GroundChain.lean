/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.GroundExtend

/-!
# From countable partial permutations to permutations of a sort

An increasing sequence of partial permutations covering each internal countable set
in both directions induces a permutation whose restrictions to these sets still
belong to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}

variable {X f s : ZFSet.{u}} {F : ℕ → ZFSet.{u}}

/-- An external chain of internal partial permutations of a sort. -/
structure Chain (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (F : ℕ → ZFSet.{u}) : Prop where
  /-- Each term is a countable partial permutation. -/
  good : ∀ n, Match V X (F n)
  /-- The graphs are increasing. -/
  incl : ∀ {m n : ℕ}, m ≤ n → F m ⊆ F n
  /-- Every internal countable set is covered by some domain. -/
  forth : ∀ {s}, s ∈ cntSubsetsIn V X → ∃ n, s ⊆ dom (F n)
  /-- Every internal countable set is covered by some range. -/
  back : ∀ {s}, s ∈ cntSubsetsIn V X → ∃ n, s ⊆ ran (F n)

/-- On every countable set in the model there is an internal graph. -/
def Local (V : Set ZFSet.{u}) (X : ZFSet.{u}) (e : ZFSet.{u} → ZFSet.{u}) : Prop :=
  ∀ {s}, s ∈ V → s ⊆ X → IsCountableIn V s →
    ∃ g ∈ V, ZFSet.IsFunc s X g ∧ ∀ x ∈ s, apply g x = e x

theorem Match.graph (hf : Match V X f) (hs : s ∈ V) (hd : s ⊆ dom f)
    {e : ZFSet.{u} → ZFSet.{u}} (he : ∀ {x y}, ZFSet.pair x y ∈ f → e x = y) :
    ∃ g ∈ V, ZFSet.IsFunc s X g ∧ ∀ x ∈ s, apply g x = e x := by
  have hf' := isFunc_mono hf.func.isFunc_dom_ran hf.ran_sub
  refine ⟨_, restrict_mem hf.mem hs, isFunc_restrict_of_subset hf' hd, fun x hx ↦ ?_⟩
  rw [apply_restrict hf.func (hd hx) hx]
  exact (he (pair_apply_mem hf.func (hd hx))).symm

namespace Chain

/-- Extend the increasing union by the identity outside the sort. -/
def Rel (X : ZFSet.{u}) (F : ℕ → ZFSet.{u}) (x y : ZFSet.{u}) : Prop :=
  (∃ n, ZFSet.pair x y ∈ F n) ∨ (x ∉ X ∧ y = x)

variable {x y a b : ZFSet.{u}}

theorem rel_eq (h : Chain V X F) (hp : Rel X F x y) (hq : Rel X F a b) :
    x = a ↔ y = b := by
  rcases hp with ⟨m, hp⟩ | ⟨hn, rfl⟩ <;> rcases hq with ⟨n, hq⟩ | ⟨hn', rfl⟩
  · exact (h.good (max m n)).eq (h.incl (le_max_left _ _) hp) (h.incl (le_max_right _ _) hq)
  · have hb := (h.good m).bounds hp
    exact iff_of_false (fun e ↦ hn' (e ▸ hb.1)) (fun e ↦ hn' (e ▸ hb.2))
  · have hb := (h.good n).bounds hq
    exact iff_of_false (fun e ↦ hn (e.symm ▸ hb.1)) (fun e ↦ hn (e.symm ▸ hb.2))
  · exact Iff.rfl

theorem perm (h : Chain V X F) (hX : X ∈ V) :
    ∃ e : Equiv.Perm ZFSet.{u}, (∀ x, e x ∈ X ↔ x ∈ X) ∧
      (∀ {n x y}, ZFSet.pair x y ∈ F n → e x = y) ∧ Local V X e ∧ Local V X e.symm := by
  have hg {z} (hz : z ∈ X) : {z} ∈ cntSubsetsIn V X := (mem_cntSubsetsIn hX).mpr
    ⟨singleton_mem (trans hX hz), fun _ hu ↦ ZFSet.mem_singleton.mp hu ▸ hz,
      isCountableIn_singleton (trans hX hz)⟩
  have hfor : ∀ x, ∃ y, Rel X F x y := by
    intro x
    by_cases hx : x ∈ X
    · obtain ⟨n, hn⟩ := h.forth (hg hx)
      obtain ⟨y, hy⟩ := mem_dom.mp (hn (ZFSet.mem_singleton.mpr rfl))
      exact ⟨y, .inl ⟨n, hy⟩⟩
    · exact ⟨x, .inr ⟨hx, rfl⟩⟩
  have hback : ∀ y, ∃ x, Rel X F x y := by
    intro y
    by_cases hy : y ∈ X
    · obtain ⟨n, hn⟩ := h.back (hg hy)
      obtain ⟨x, hx⟩ := mem_ran.mp (hn (ZFSet.mem_singleton.mpr rfl))
      exact ⟨x, .inl ⟨n, hx⟩⟩
    · exact ⟨y, .inr ⟨hy, rfl⟩⟩
  choose f hf using hfor
  choose g hg' using hback
  let e : Equiv.Perm ZFSet.{u} := ⟨f, g, fun x ↦
    (h.rel_eq (hg' (f x)) (hf x)).mpr rfl, fun y ↦ (h.rel_eq (hf (g y)) (hg' y)).mp rfl⟩
  have he {n x y} (hp : ZFSet.pair x y ∈ F n) : e x = y :=
    (h.rel_eq (hf x) (.inl ⟨n, hp⟩)).mp rfl
  refine ⟨e, fun x ↦ ?_, fun hp ↦ he hp, ?_, ?_⟩
  · change f x ∈ X ↔ x ∈ X
    rcases hf x with ⟨n, hn⟩ | ⟨-, hfx⟩
    · exact iff_of_true ((h.good n).bounds hn).2 ((h.good n).bounds hn).1
    · rw [hfx]
  · intro s hs hi hc
    obtain ⟨n, hn⟩ := h.forth ((mem_cntSubsetsIn hX).mpr ⟨hs, hi, hc⟩)
    exact (h.good n).graph hs hn fun hp ↦ he hp
  · intro s hs hi hc
    obtain ⟨n, hn⟩ := h.back ((mem_cntSubsetsIn hX).mpr ⟨hs, hi, hc⟩)
    have hd : s ⊆ dom (rev X (F n)) := by
      intro z hz
      obtain ⟨x, hx⟩ := mem_ran.mp (hn hz)
      exact mem_dom.mpr ⟨x, (h.good n).rev_pair.mpr hx⟩
    exact ((h.good n).reverse hX).graph hs hd fun hp ↦
      e.symm_apply_eq.mpr (he ((h.good n).rev_pair.mp hp)).symm

end Chain

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory
