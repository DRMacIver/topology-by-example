/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinScale

/-!
# Tables of prescribed pairs

A signed evaluation can be recorded as a match in either direction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- Finite matches required of the generator. -/
abbrev Table := Finset (V × V)

/-- Encode a directed edge as a table entry. -/
def edge : Bool → V → V → V × V
  | true, x, y => (x, y)
  | false, x, y => (y, x)

/-- Read one endpoint according to the direction. -/
def endpoint : Bool → V × V → V
  | true => Prod.fst
  | false => Prod.snd

/-- Evaluate a motion in the prescribed direction. -/
noncomputable def act : Bool → Motion → Motion
  | true, f => f
  | false, f => f⁻¹

/-- Realization of the finite matches. -/
def Fits (f : Motion) (T : Table) : Prop := ∀ p ∈ T, f p.1 = p.2

/-- Previously used vertices on a side of the table. -/
noncomputable def used (T : Table) (b : Bool) : Finset V := by
  classical
  exact T.image (endpoint b)

variable {f : Motion} {T : Table} {b : Bool} {x y : V}

@[simp] theorem act_true (f : Motion) : act true f = f := rfl
@[simp] theorem act_false (f : Motion) : act false f = f⁻¹ := rfl

theorem continuous_act (b : Bool) : Continuous (act b) := by
  cases b
  · exact continuous_inv
  · exact continuous_id

theorem used_iff : x ∈ used T b ↔ ∃ p ∈ T, endpoint b p = x :=
  Finset.mem_image

theorem Fits.eval (h : Fits f T) {p : V × V} (hp : p ∈ T) (b : Bool) :
    act b f (endpoint b p) = endpoint (!b) p := by
  cases b
  · change f⁻¹ p.2 = p.1
    rw [← h _ hp, Motion.inv_apply]
  · exact h _ hp

theorem eval_edge : f (edge b x y).1 = (edge b x y).2 ↔ act b f x = y := by
  cases b
  · exact ⟨fun h ↦ by
      change f y = x at h
      rw [← h, act_false, Motion.inv_apply], fun h ↦ by
      change f y = x
      rw [← h, act_false, Motion.apply_inv]⟩
  · rfl

open scoped Classical in
theorem fits_insert :
    Fits f (insert (edge b x y) T) ↔ act b f x = y ∧ Fits f T := by
  simp only [Fits, Finset.forall_mem_insert, eval_edge]

theorem Fits.used (h : Fits f T) (b : Bool) (x : V) :
    act b f x ∈ VerticalBernstein.used T (!b) ↔ x ∈ VerticalBernstein.used T b := by
  rw [used_iff, used_iff]
  constructor
  · rintro ⟨p, hp, he⟩
    exact ⟨p, hp, (act b f).injective ((h.eval hp b).trans he)⟩
  · rintro ⟨p, hp, rfl⟩
    exact ⟨p, hp, (h.eval hp b).symm⟩

open scoped Classical in
theorem used_insert {c : Bool} {v : V} :
    v ∈ used (insert (edge b x y) T) c ↔
      (if b = c then v = x else v = y) ∨ v ∈ used T c := by
  classical
  cases b <;> cases c <;> simp [used, endpoint, edge]

end TopologyByExample.VerticalBernstein
