/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxSupport

/-!
# Moving an atomic support

Renaming atoms is defined even for external maps. Only the graph of the map on
the support of a code is needed to rename that code inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Syntax

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B x : ZFSet.{u}}

variable {g f : ZFSet.{u} → ZFSet.{u}} {y t : ZFSet.{u}}

open Classical in
/-- Rename an atom directly and otherwise collect the images of all members. -/
def moveStep (A : ZFSet.{u}) (g : ZFSet.{u} → ZFSet.{u}) (x r : ZFSet.{u}) :=
  if x ∈ A then g x else ran r

/-- Extend a renaming to codes by recursion over sets. -/
def move (A : ZFSet.{u}) (g : ZFSet.{u} → ZFSet.{u}) := wfRec (moveStep A g)

theorem move_atom (hx : x ∈ A) : move A g x = g x := by
  rw [move, wfRec_eq, moveStep, ite_eq_left hx]

theorem mem_move (hx : x ∉ A) :
    t ∈ move A g x ↔ ∃ z ∈ x, t = move A g z := by
  unfold move
  rw [wfRec_eq, moveStep, ite_eq_right hx, ran_graph]

theorem move_congr (h : ∀ z ∈ support A x, f z = g z) : move A f x = move A g x := by
  induction x using ZFSet.inductionOn with | _ x ih
  by_cases hx : x ∈ A
  · rw [move_atom hx, move_atom hx]
    exact h x (by rw [support_atom hx]; simp)
  ext y
  rw [mem_move hx, mem_move hx]
  exact exists_congr fun z ↦ and_congr_right fun hz ↦ by
    rw [ih z hz (fun _ ha ↦ h _ (support_down hx hz ha))]

theorem move_fixed (h : ∀ z ∈ support A x, g z = z) : move A g x = x := by
  induction x using ZFSet.inductionOn with | _ x ih
  by_cases hx : x ∈ A
  · rw [move_atom hx]
    exact h x (by rw [support_atom hx]; simp)
  ext y
  rw [mem_move hx]
  have e : ∀ z ∈ x, move A g z = z := fun z hz ↦ ih z hz fun _ ha ↦ h _ (support_down hx hz ha)
  exact ⟨fun ⟨z, hz, he⟩ ↦ (he.trans (e z hz)).symm ▸ hz, fun hy ↦ ⟨y, hy, (e y hy).symm⟩⟩

variable {r : ZFSet.{u}}

private theorem step_def (ha : A ∈ V) (hr : r ∈ V) :
    Definable3 V fun x u y ↦ y = moveStep A (apply r) x u := by
  have e : (fun x u y ↦ y = moveStep A (apply r) x u) =
      (fun x u y ↦ (x ∈ A ∧ y = apply r x) ∨ (x ∉ A ∧ y = ran u)) := by
    funext x u y
    by_cases h : x ∈ A <;> simp [moveStep, h]
  rw [e]
  zfdef

private theorem step_mem (A : ZFSet.{u}) (hr : r ∈ V) (x : ZFSet.{u}) (hx : x ∈ V)
    (s : ZFSet.{u}) (hs : s ∈ V) : moveStep A (apply r) x s ∈ V := by
  unfold moveStep
  split
  · exact apply_mem hr hx
  · exact ran_mem hs

theorem def_move (ha : A ∈ V) (hr : r ∈ V) :
    Definable2 V fun x y ↦ y = move A (apply r) x :=
  wfRec_definable (step_mem A hr) (step_def ha hr)

theorem move_mem (ha : A ∈ V) (hr : r ∈ V) (hx : x ∈ V) :
    move A (apply r) x ∈ V := wfRec_mem (step_mem A hr) (step_def ha hr) hx


/-- A map for which each internal countable restriction belongs to the ground model. -/
def Local (V : Set ZFSet.{u}) (A : ZFSet.{u}) (g : ZFSet.{u} → ZFSet.{u}) : Prop :=
  ∀ s ∈ V, s ⊆ A → IsCountableIn V s → ∃ r ∈ V, ∀ x ∈ s, apply r x = g x

theorem Local.agree (hg : Local V A g) (ha : A ∈ V) (hx : x ∈ W V A) :
    ∃ r ∈ V, ∀ z ∈ support A x, apply r z = g z :=
  hg _ (support_mem ha (trans (W_mem ha) hx)) (support_sub _ _) (support_countable ha hx)

theorem Local.mem (hg : Local V A g) (ha : A ∈ V) (hx : x ∈ W V A) :
    move A g x ∈ V := by
  obtain ⟨_, hr, he⟩ := hg.agree ha hx
  rw [← move_congr he]
  exact move_mem ha hr (trans (W_mem ha) hx)

theorem Local.node (hg : Local V A g) (ha : A ∈ V) (hx : x ∈ W V A) (hn : x ∉ A) :
    IsCountableIn V (move A g x) := by
  obtain ⟨_, hr, he⟩ := hg.agree ha hx
  have hv := trans (W_mem ha) hx
  have hm := wfRecGraph_mem (step_mem A hr) (step_def ha hr) hv
  rw [← move_congr he, move, wfRec_eq, moveStep, ite_eq_right hn]
  exact countable_ran_graph hm hv (countable_of_not_atom ha hx hn)

theorem Local.maps (hg : Local V A g) (ha : A ∈ V) (hb : B ∈ V)
    (hs : ∀ a ∈ A, g a ∈ B) (hx : x ∈ W V A) : move A g x ∈ W V B := by
  induction x using ZFSet.inductionOn with | _ x ih
  by_cases hn : x ∈ A
  · rw [move_atom hn]
    exact atom_mem hb (hs _ hn)
  apply of_countable hb (hg.mem ha hx) (hg.node ha hx hn)
  intro t ht
  obtain ⟨z, hz, rfl⟩ := (mem_move hn).mp ht
  exact ih z hz (subset_of_not_atom ha hx hn hz)

/-- Internal countable restrictions of the action on the closure. -/
theorem Local.graph (hg : Local V A g) (ha : A ∈ V) (hl : Large V A)
    {s Y : ZFSet.{u}} (hs : s ∈ V) (hw : s ⊆ W V A) (hc : IsCountableIn V s)
    (hy : ∀ z ∈ s, move A g z ∈ Y) :
    ∃ f ∈ V, ZFSet.IsFunc s Y f ∧ ∀ z ∈ s, apply f z = move A g z := by
  obtain ⟨r, hr, he⟩ := hg.agree ha (of_countable ha hs hc hw)
  have ht : s ∉ A := fun h ↦ hl _ h hc
  have hm := wfRecGraph_mem (step_mem A hr) (step_def ha hr) hs
  obtain ⟨hf, hd, ha'⟩ := wfRecGraph_props (moveStep A (apply r)) s
  have hp : ∀ z ∈ s, apply (wfRecGraph (moveStep A (apply r)) s) z = move A g z :=
    fun z hz ↦ (ha' z hz).trans (move_congr (fun _ hh ↦ he _ (support_down ht hz hh)))
  exact ⟨_, hm, isFunc_of_apply_mem hf hd fun z hz ↦ (hp z hz).symm ▸ hy z hz, hp⟩


theorem Local.support_image (hg : Local V A g) (ha : A ∈ V) (hl : Large V B)
    (hs : ∀ a ∈ A, g a ∈ B) (hx : x ∈ W V A) :
    t ∈ support B (move A g x) ↔ ∃ a ∈ support A x, t = g a := by
  induction x using ZFSet.inductionOn with | _ x ih
  by_cases hn : x ∈ A
  · rw [move_atom hn, support_atom (hs _ hn), support_atom hn]
    simp
  have ht : move A g x ∉ B := fun h ↦ hl _ h (hg.node ha hx hn)
  rw [mem_support ht]
  constructor
  · rintro ⟨z, hz, h⟩
    obtain ⟨y, hy, rfl⟩ := (mem_move hn).mp hz
    obtain ⟨a, ha', rfl⟩ := (ih y hy (subset_of_not_atom ha hx hn hy)).mp h
    exact ⟨_, support_down hn hy ha', rfl⟩
  · rintro ⟨a, ha', rfl⟩
    obtain ⟨y, hy, hm⟩ := (mem_support hn).mp ha'
    exact ⟨_, (mem_move hn).mpr ⟨y, hy, rfl⟩, (ih y hy (subset_of_not_atom ha hx hn hy)).mpr
      ⟨a, hm, rfl⟩⟩

theorem Local.inv (hg : Local V A g) (ha : A ∈ V) (hl : Large V B)
    (hs : ∀ a ∈ A, g a ∈ B) (hf : ∀ a ∈ A, f (g a) = a) (hx : x ∈ W V A) :
    move B f (move A g x) = x := by
  induction x using ZFSet.inductionOn with | _ x ih
  by_cases hn : x ∈ A
  · rw [move_atom hn, move_atom (hs _ hn), hf _ hn]
  have ht : move A g x ∉ B := fun h ↦ hl _ h (hg.node ha hx hn)
  ext t
  rw [mem_move ht]
  have e := fun y hy ↦ ih y hy (subset_of_not_atom ha hx hn hy)
  constructor
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨y, hy, rfl⟩ := (mem_move hn).mp hz
    rwa [e y hy]
  · exact fun h ↦ ⟨_, (mem_move hn).mpr ⟨t, h, rfl⟩, (e t h).symm⟩


theorem support_term (ha : A ∈ V) {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) :
    DefTerm V fun ρ ↦ support A (t ρ) :=
  ⟨fun _ h ↦ support_mem ha (ht.mem _ h), (def_support ha).app ht.shift (by zfdef)⟩

theorem restriction_mem {D : ZFSet.{u}} (ha : A ∈ V) (hb : B ∈ V) (hd : D ∈ V) :
    ZFSet.sep (fun x ↦ support A x ⊆ B) D ∈ V := by
  exact sep_mem_of_definable (by zfdef; exact support_term ha (by zfdef)) hd

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Syntax
