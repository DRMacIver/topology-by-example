/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Support

/-!
# Acting on configurations by a transposition

On vertices act by transposition. On every finite configuration apply the
map to all its members. This commutes with evaluation of expressions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

universe v

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S a b y d z w x : ZFSet.{u}}

/-- Exchange two labels, leaving the others fixed. -/
def exchange (y d x : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if x = y then d else if x = d then y else x

/-- Exchanging two elements of a set preserves membership in the set. -/
theorem exchange_mem (hy : y ∈ S) (hd : d ∈ S) (hx : x ∈ S) : exchange y d x ∈ S := by
  unfold exchange
  split
  · exact hd
  split <;> assumption

/-- Act on all vertices of a configuration. -/
def move (X y d : ZFSet.{u}) : ZFSet.{u} → ZFSet.{u} := by
  classical
  exact ZFSet.mem_wf.fix fun z recs ↦
    if z ∈ X then exchange y d z else ZFSet.range fun w : z ↦ recs w.val w.property

/-- Vertex action. -/
theorem move_atom (hx : x ∈ X) : move X y d x = exchange y d x := by
  classical
  rw [move, WellFounded.fix_eq, ite_eq_left hx]

/-- Membership after action on a nonvertex. -/
theorem mem_move (hz : z ∉ X) :
    w ∈ move X y d z ↔ ∃ x ∈ z, move X y d x = w := by
  classical
  unfold move
  rw [WellFounded.fix_eq, ite_eq_right hz, ZFSet.mem_range]
  exact ⟨fun ⟨x, h⟩ ↦ ⟨_, x.property, h⟩, fun ⟨x, hx, h⟩ ↦ ⟨⟨_, hx⟩, h⟩⟩

namespace Base

variable (h : Base V X S)
include h

/-- A finite configuration is transformed pointwise. -/
theorem image (y d : ZFSet.{u}) (hz : Small S z) :
    {w | w ∈ move X y d z} = move X y d '' {w | w ∈ z} :=
  Set.ext fun _ ↦ mem_move fun he ↦ h.infinite he hz.1

/-- Action commutes with evaluation at vertices. -/
theorem move_eval {α : Type v} (e : Form α) (y d : ZFSet.{u})
    {g : α → ZFSet.{u}} (hg : ∀ i, g i ∈ X) :
    move X y d (e.eval g) = e.eval (fun i ↦ exchange y d (g i)) := by
  induction e with
  | label i => exact move_atom (hg i)
  | node n f ih =>
    have hs := Form.small_eval (f := f) (g := g) fun i ↦
      (f i).mem h.domain fun _ _ ↦ h.vertex (hg _)
    ext w
    rw [mem_move (fun he ↦ h.infinite he hs.1), Form.mem_eval]
    constructor
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨i, rfl⟩ := Form.mem_eval.mp hx
      exact ⟨i, (ih i).symm⟩
    rintro ⟨i, rfl⟩
    exact ⟨_, Form.mem_eval.mpr ⟨i, rfl⟩, ih i⟩

/-- The action stays in the domain even if one of the specified sets
is a finite configuration. -/
theorem moved (hy : y ∈ S) (hd : d ∈ S) (hz : z ∈ S) : move X y d z ∈ S := by
  obtain ⟨e, rfl⟩ := h.present hz
  rw [h.move_eval e _ _ (fun i ↦ i.property)]
  exact e.mem h.domain fun i _ ↦ exchange_mem hy hd (h.vertex i.property)

/-- A transposition missing the support has no effect. -/
theorem fixed (hz : z ∈ S) (hy : y ∉ supp X z) (hd : d ∉ supp X z) :
    move X y d z = z := by
  obtain ⟨e, rfl⟩ := h.present hz
  rw [h.move_eval e _ _ (fun i ↦ i.property)]
  rw [h.supp_eval e (fun i ↦ i.property)] at hy hd
  refine e.congr fun i hi ↦ ?_
  have h₁ : i.val ≠ y := fun he ↦ hy ⟨_, hi, he⟩
  have h₂ : i.val ≠ d := fun he ↦ hd ⟨_, hi, he⟩
  simp only [exchange, ite_eq_right h₁, ite_eq_right h₂]

/-- Swapping a vertex with a fresh one deletes the first vertex. -/
theorem replace (hy : y ∈ X) (hd : d ∈ X) (hz : z ∈ S) (hf : d ∉ supp X z) :
    supp X (move X y d z) ⊆ insert d (supp X z \ {y}) := by
  obtain ⟨e, rfl⟩ := h.present hz
  rw [h.supp_eval e (fun i ↦ i.property)] at hf
  rw [h.move_eval e _ _ (fun i ↦ i.property),
    h.supp_eval e (fun i ↦ exchange_mem hy hd i.property), h.supp_eval e (fun i ↦ i.property)]
  rintro x ⟨i, hi, rfl⟩
  have h₂ : i.val ≠ d := fun he ↦ hf ⟨_, hi, he⟩
  by_cases h₁ : i.val = y
  · simp only [exchange, ite_eq_left h₁, Set.mem_insert_iff, true_or]
  simp only [exchange, ite_eq_right h₁, ite_eq_right h₂]
  exact .inr ⟨⟨_, hi, rfl⟩, h₁⟩

/-- Transposition acts in both entries of an ordered pair. -/
theorem move_pair (y d : ZFSet.{u}) (ha : a ∈ S) (hb : b ∈ S) :
    move X y d (ZFSet.pair a b) = ZFSet.pair (move X y d a) (move X y d b) := by
  obtain ⟨e, rfl⟩ := h.present ha
  obtain ⟨f, rfl⟩ := h.present hb
  rw [← Form.eval_pair, h.move_eval (e.pair f) _ _ (fun i ↦ i.property),
    h.move_eval e _ _ (fun i ↦ i.property), h.move_eval f _ _ (fun i ↦ i.property), Form.eval_pair]

end Base

end TopologyByExample.Forcing.CaptureFrame
