/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SignLimitsExtension
public import TopologyByExample.Theorems.SignLimitsIndex

/-!
# Iterating the sign extension through all countable ordinals

Use a fixed carrier with unused coordinates set to the empty code.
Each new coordinate applies the extension rule to the earlier coordinates.
The projection law relates this single limit operation to every individual
extension, and lets us discard a final coordinate of a binary function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology unitInterval

namespace TopologyByExample.SignLimits.Tower

/-- Retain the root and just the coordinates strictly preceding a stage. -/
@[expose] def cut (a : OmegaOne) (x : Points) : Points :=
  (x.1, fun b ↦ if b < a then x.2 b else ∅)

/-- The base and extra coordinate at one step. -/
@[expose] def slot (a : OmegaOne) (x : Points) : Points × Code := (cut a x, x.2 a)

private def put (a : OmegaOne) (p : Points × Code) : Points :=
  (p.1.1, fun b ↦ if b = a then p.2 else p.1.2 b)

theorem cut_cut {a b : OmegaOne} (h : b ≤ a) (x : Points) : cut b (cut a x) = cut b x := by
  refine Prod.ext ?_ ?_
  · rfl
  funext i
  by_cases hi : i < b
  · simp [cut, hi, hi.trans_le h]
  · simp [cut, hi]

private theorem slot_cut {a b : OmegaOne} (h : b < a) (x : Points) :
    slot b (cut a x) = slot b x := by
  refine Prod.ext (cut_cut h.le x) ?_
  simp [slot, cut, h]

private theorem slot_put (a : OmegaOne) (p : Points × Code) :
    slot a (put a p) = (cut a p.1, p.2) := by
  refine Prod.ext (Prod.ext ?_ ?_) ?_
  · rfl
  · funext b
    by_cases h : b < a
    · simp [slot, cut, put, h, h.ne]
    · simp [slot, cut, put, h]
  · simp [slot, put]

theorem slot_eq_of_cut_eq {a b : OmegaOne} (h : b < a)
    {x y : Points} (he : cut a x = cut a y) : slot b x = slot b y := by
  rw [← slot_cut h x, ← slot_cut h y, he]

theorem slot_eq_of_le {a b : OmegaOne} (h : b ≤ a)
    {x y : Points} (he : slot a x = slot a y) : slot b x = slot b y := by
  rcases h.eq_or_lt with rfl | h
  · exact he
  exact slot_eq_of_cut_eq h (congrArg Prod.fst he)

private abbrev Rule := (Index → Points × Code) → Code

private def earlier (a : OmegaOne) (v : ∀ b, b < a → Rule) (u : Index → Points) : Points :=
  (intervalLimit D (Prod.fst ∘ u), fun b ↦ if h : b < a then v b h (slot b ∘ u) else ∅)

private def step (a : OmegaOne) (v : ∀ b, b < a → Rule) : Rule :=
  (exists_extension (D := D) tends_nat index_size points_size code_size (earlier a v)).choose

private def rule : OmegaOne → Rule := wellFounded_lt.fix step

/-- Take limits in every coordinate using the earlier stages. -/
def op (u : Index → Points) : Points :=
  (intervalLimit D (Prod.fst ∘ u), fun a ↦ rule a (slot a ∘ u))

theorem root_op (u : Index → Points) : (op u).1 = intervalLimit D (Prod.fst ∘ u) := by
  rw [op]

/-- Take limits and discard the coordinates from the indicated stage onwards. -/
@[expose] def previous (a : OmegaOne) (u : Index → Points) : Points := cut a (op u)

private theorem correct (a : OmegaOne) : Extension D (previous a) (rule a) := by
  have he : previous a = earlier a (fun b _ ↦ rule b) := by
    funext u
    refine Prod.ext ?_ ?_
    · rfl
    funext b
    by_cases hb : b < a <;> simp [previous, cut, earlier, op, hb]
  have hr : rule a = step a (fun b _ ↦ rule b) := wellFounded_lt.fix_eq step a
  rw [he, hr]
  exact (exists_extension (D := D) tends_nat index_size points_size code_size _).choose_spec

private theorem previous_eq {a : OmegaOne} {u v : Index → Points}
    (he : ∀ i, cut a (u i) = cut a (v i)) : previous a u = previous a v := by
  refine Prod.ext ?_ ?_
  · have hr (i) := congrArg Prod.fst (he i)
    exact congrArg (intervalLimit D) (funext hr)
  funext b
  by_cases hb : b < a
  · have hs : slot b ∘ u = slot b ∘ v := funext fun i ↦ slot_eq_of_cut_eq hb (he i)
    simp [previous, cut, op, hb, hs]
  · simp [previous, cut, hb]

theorem op_congr {u v : Index → Points} (h : u =ᶠ[(D : Filter Index)] v) : op u = op v := by
  refine Prod.ext ?_ ?_
  · exact intervalLimit_congr D (h.mono fun _ hi ↦ congrArg Prod.fst hi)
  funext a
  exact (correct a).stable (slot a ∘ u) (slot a ∘ v) (h.mono fun _ hi ↦ by
    simp only [Function.comp_apply, hi, and_self])

private theorem slot_op (a : OmegaOne) (u : Index → Points) :
    slot a (op u) = advance (previous a) (rule a) (slot a ∘ u) := by
  refine Prod.ext ?_ ?_
  · exact previous_eq (a := a) (u := u) (v := cut a ∘ u)
      (fun i ↦ (cut_cut le_rfl (u i)).symm)
  · rfl

theorem slot_op_eq {a : OmegaOne} {u v : Index → Points}
    (h : (slot a ∘ u) =ᶠ[(D : Filter Index)] (slot a ∘ v)) :
    slot a (op u) = slot a (op v) := by
  rw [slot_op, slot_op]
  refine Prod.ext ?_ ?_
  · exact congrArg (cut a) (op_congr (u := Prod.fst ∘ slot a ∘ u)
      (v := Prod.fst ∘ slot a ∘ v) (h.mono fun _ hi ↦ congrArg Prod.fst hi))
  · exact (correct a).stable _ _ (h.mono fun _ hi ↦ by rw [hi]; exact ⟨rfl, rfl⟩)

private theorem slot_op_put (a : OmegaOne) (u : Index → Points × Code) :
    slot a (op (put a ∘ u)) = slot a (put a (advance (previous a) (rule a) u)) := by
  rw [slot_op, slot_put]
  have he : ∀ i, cut a ((slot a (put a (u i))).1) = cut a (u i).1 := by
    intro i
    rw [slot_put]
    exact cut_cut le_rfl _
  refine Prod.ext ?_ ?_
  · change previous a (Prod.fst ∘ slot a ∘ put a ∘ u) = cut a (previous a (Prod.fst ∘ u))
    rw [show cut a (previous a (Prod.fst ∘ u)) = previous a (Prod.fst ∘ u) from
      cut_cut le_rfl _]
    exact previous_eq he
  · apply (correct a).stable
    refine Eventually.of_forall fun i ↦ ⟨?_, previous_eq fun _ ↦ he i⟩
    have hs := congrArg Prod.snd (slot_put a (u i))
    exact hs

/-- If a binary function is determined through a stage, it does not need
the coordinate at that stage. -/
theorem drop_last {a : OmegaOne} {g : Points → Bool} (hg : Preserves D op g)
    (h : ∀ x y, slot a x = slot a y → g x = g y)
    (x y : Points) (he : cut a x = cut a y) : g x = g y := by
  have hp : Preserves D (advance (previous a) (rule a)) (g ∘ put a) := by
    intro u
    have ht := hg (put a ∘ u)
    rw [h _ _ (slot_op_put a u)] at ht
    exact ht
  refine (h x (put a (x, x.2 a)) ?_).trans
    (((correct a).fibres _ hp x (x.2 a) (y.2 a)).trans (h _ y ?_))
  · rw [slot_put]
    rfl
  · rw [slot_put]
    exact Prod.ext he rfl

/-- A real function determined strictly before a stage has a sign separator
using that stage. -/
theorem signs_at {a : OmegaOne} {f : Points → ℝ} (hf : Preserves D op f)
    (h : ∀ x y, cut a x = cut a y → f x = f y) :
    ∃ g : Points → ℝ, Preserves D op g ∧ (∀ x, 0 < f x → g x = 1) ∧
      (∀ x, f x < 0 → g x = -1) := by
  have hc (x : Points) : f (cut a x) = f x := h _ _ (cut_cut le_rfl x)
  have hp : Preserves D (previous a) f := by
    intro u
    rw [previous, hc]
    exact hf u
  obtain ⟨g, hg, hpos, hneg⟩ := (correct a).signs f hp
  refine ⟨g ∘ slot a, fun u ↦ ?_, fun x hx ↦ hpos _ ?_, fun x hx ↦ hneg _ ?_⟩
  · rw [Function.comp_apply, slot_op]
    exact hg _
  · exact (hc x).symm ▸ hx
  · exact (hc x).symm ▸ hx

end TopologyByExample.SignLimits.Tower
