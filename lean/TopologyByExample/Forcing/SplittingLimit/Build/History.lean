/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Circles
public import TopologyByExample.Forcing.SplittingLimit.Build.Terms
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# A countable recursion with finite histories

Enumerate the tasks by an injection into the natural numbers. Each choice can see the
finite set of earlier tasks together with their answers. Unused times may add dummy entries
to the history. This permits a single construction even when the set of tasks is empty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I X e i j k E f A : ZFSet.{u}}

/-- The answer recorded at a task. -/
def entry (e f i : ZFSet.{u}) := snd (apply f (apply e i))

theorem entry_mem (he : e ∈ V) (hf : f ∈ V) (hi : i ∈ V) : entry e f i ∈ V :=
  snd_mem (apply_mem hf (apply_mem he hi))

/-- A history is finite and consists of pairs with values in the specified range. -/
def History (I X A : ZFSet.{u}) : Prop :=
  {p | p ∈ A}.Finite ∧ A ⊆ ZFSet.prod (insert ∅ I) X

theorem History.val (h : History I X A) (hi : i ∈ A) : snd i ∈ X := by
  obtain ⟨_, _, x, hx, rfl⟩ := ZFSet.mem_prod.mp (h.2 hi)
  rwa [snd_pair]

private theorem history_of_isFunc (hk : k ∈ ZFSet.omega)
    (hf : ZFSet.IsFunc k (ZFSet.prod (insert ∅ I) X) f) : History I X (ran f) := by
  refine ⟨((omega_fin hk).image (apply f)).subset ?_, ?_⟩
  · intro y hy
    obtain ⟨i, hi⟩ := mem_ran.mp hy
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hf.1 hi)).1, apply_eq_of_mem (isFunction_of_isFunc hf) hi⟩
  intro y hy
  obtain ⟨_, hi⟩ := mem_ran.mp hy
  exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2

theorem choose_with_history (hI : I ∈ V) (hX : X ∈ V) (h0 : ∅ ∈ X)
    (he : e ∈ V) (hi : IsInjection I ZFSet.omega e)
    {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable3 V P)
    (h : ∀ i ∈ I, ∀ A, History I X A → ∃ E ∈ X, P i A E) :
    ∃ f ∈ V, ∀ i ∈ I, ∃ A, History I X A ∧ P i A (entry e f i) ∧
      ∀ j ∈ I, apply e j ∈ apply e i → ZFSet.pair j (entry e f j) ∈ A := by
  let Y := ZFSet.prod (insert ∅ I) X
  let Step := fun k r y ↦ ∀ i ∈ I, apply e i = k →
    y = ZFSet.pair i (snd y) ∧ P i (ran r) (snd y)
  have hm : Y ∈ V := prod_mem (insert_mem (empty_mem V) hI) hX
  have hy : ZFSet.pair ∅ ∅ ∈ Y := ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, h0⟩
  have hd' : Definable3 V Step := by unfold Step; zfdef [hd]
  have hs : ∀ k ∈ ZFSet.omega, ∀ r ∈ V, ZFSet.IsFunc k Y r →
      (∀ i ∈ k, Step i (restrict r i) (apply r i)) → ∃ y ∈ Y, Step k r y := by
    intro k hk r _ hr _
    by_cases hb : ∃ i ∈ I, apply e i = k
    · obtain ⟨i, hm, rfl⟩ := hb
      obtain ⟨E, hx, hp⟩ := h i hm _ (history_of_isFunc hk hr)
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem ∅ hm, hx⟩, fun j hj heq ↦ ?_⟩
      rw [index_inj hi hj hm heq, snd_pair]
      exact ⟨rfl, hp⟩
    exact ⟨_, hy, fun i hi he ↦ (hb ⟨i, hi, he⟩).elim⟩
  obtain ⟨f, hf, hs'⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega hm hy hd' hs
  obtain ⟨hf, hfunc⟩ := (mem_funsIn omega_mem hm).mp hf
  refine ⟨f, hf, fun i hh ↦ ?_⟩
  have hk := apply_mem_codomain hi.1 hh
  have hres : ZFSet.IsFunc (apply e i) Y (restrict f (apply e i)) :=
    isFunc_restrict_of_subset hfunc (isOrdinal_omega.subset_of_mem hk)
  refine ⟨_, history_of_isFunc hk hres, (hs' _ hk i hh rfl).2, fun j hj he ↦ ?_⟩
  have hj' := apply_mem_codomain hi.1 hj
  have heq : ZFSet.pair j (entry e f j) = apply f (apply e j) := (hs' _ hj' j hj rfl).1.symm
  rw [heq]
  exact mem_ran.mpr ⟨_, pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hfunc)
    ((dom_eq_of_isFunc hfunc).symm ▸ hj'), he⟩⟩

/-- The image of a countable set by a definable assignment. -/
theorem countable_image (hI : I ∈ V) (hc : IsCountableIn V I) {F : ZFSet.{u} → ZFSet.{u}}
    (hd : Definable2 V fun x y ↦ y = F x) (h : ∀ i ∈ I, F i ∈ V) :
    ∃ A ∈ V, IsCountableIn V A ∧ ∀ y, y ∈ A ↔ ∃ x ∈ I, y = F x := by
  obtain ⟨A, hA, hm⟩ := replacement_of_definable hd hI fun i hi ↦
    ⟨F i, ⟨h i hi, rfl⟩, fun _ h ↦ h.2⟩
  have hs (y) : y ∈ A ↔ ∃ x ∈ I, y = F x := by
    rw [hm]
    refine and_iff_right_of_imp ?_
    rintro ⟨x, hx, rfl⟩
    exact h x hx
  refine ⟨A, hA, ?_, hs⟩
  exact SouslinPair.countable_of_relation hA hI hc (R := fun y x ↦ y = F x)
    (hd.app (.var 1) (.var 0)) (fun y ↦ (hs y).mp)
      fun _ _ _ _ _ _ h₁ h₂ ↦ h₁.trans h₂.symm

end TopologyByExample.Forcing.SplittingLimit.Build
