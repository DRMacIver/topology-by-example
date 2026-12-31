/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Slide

/-!
# Local exactness in a star of the grid

Undo coordinate contractions one at a time, updating a potential by
the label along the new edge. A patch also admits no nonconstant
locally constant labelling with respect to cardinal steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mesh

variable {α : Type*} {m : Mesh α} {s : Steps α}

open Set

variable {S : Set α} {o x y : α} {i j : Axis}

/-- Agreement with an edge function on all steps in a set. -/
def Potential (m : Mesh α) (S : Set α) (f : VectorBits α) (p : α → Bit) : Prop :=
  ∀ ⦃i x y⦄, x ∈ S → y ∈ S → m.link i x y → f i x = p x + p y

namespace Patch

variable (h : m.Patch S o)

include h in
theorem constant_on {β : Type*} (p : α → β)
    (he : ∀ ⦃i x y⦄, x ∈ S → y ∈ S → m.link i x y → p x = p y)
    (hx : x ∈ S) (hy : y ∈ S) : p x = p y := by
  have hm (i : Axis) (z) (hz : z ∈ S) : p (h.move i z) = p z := by
    rcases lt_trichotomy (m.pos z i) (m.pos o i) with hl | hl | hl
    · exact (he hz (h.mem i hz) (h.forward hz hl)).symm
    · rw [h.still hz hl]
    exact he (h.mem i hz) hz (h.backward hz hl)
  have hp (z) (hz : z ∈ S) : p o = p z := by
    have e : h.move 2 (h.move 1 (h.move 0 z)) = o := by
      apply h.unique (h.mem _ (h.mem _ (h.mem _ hz))) h.root
      rw [h.position _ (h.mem _ (h.mem _ hz)), h.position _ (h.mem _ hz), h.position _ hz]
      ext i
      fin_cases i <;> rfl
    exact (congrArg p e.symm).trans ((hm _ _ (h.mem _ (h.mem _ hz))).trans
      ((hm _ _ (h.mem _ hz)).trans (hm _ _ hz)))
  exact (hp _ hx).symm.trans (hp _ hy)

/-- Subpatch with only the indicated coordinates free. -/
def stage (m : Mesh α) (S : Set α) (o : α) (I : Finset Axis) : Set α :=
  {x | x ∈ S ∧ ∀ i ∉ I, m.pos x i = m.pos o i}

theorem earlier {I : Finset Axis} (hx : x ∈ stage m S o (insert i I)) :
    h.move i x ∈ stage m S o I := by
  refine ⟨h.mem _ hx.1, fun j hj ↦ ?_⟩
  rw [h.position _ hx.1]
  by_cases hji : j = i
  · subst j
    exact Function.update_self ..
  rw [Function.update_of_ne hji, hx.2 j (by simp only [Finset.mem_insert, not_or]; exact ⟨hji, hj⟩)]

include h in
theorem potential {f : VectorBits α} (hf : m.ClosedOn S f) : ∃ p, m.Potential S f p := by
  suffices ∀ I, ∃ p, m.Potential (stage m S o I) f p by
    obtain ⟨p, hp⟩ := this Finset.univ
    exact ⟨p, fun _ _ _ hx hy ↦ hp ⟨hx, by simp⟩ ⟨hy, by simp⟩⟩
  intro I
  induction I using Finset.induction_on with
  | empty =>
    refine ⟨0, fun i x y hx hy he ↦ ?_⟩
    have hz : m.pos y i = m.pos x i + 1 := by rw [he.2, Pi.add_apply, basis_self]
    rw [hx.2 i (by simp), hy.2 i (by simp)] at hz
    omega
  | @insert i I _ ih =>
    obtain ⟨p, hp⟩ := ih
    refine ⟨fun x ↦ h.cost f i x + p (h.move i x), fun j x y hx hy he ↦ ?_⟩
    rw [add_add_add_comm]
    by_cases hij : i = j
    · subst j
      rw [h.cost_along f hx.1 hy.1 he, h.along hx.1 hy.1 he, bit_double, add_zero]
    rw [h.cost_across hf hx.1 hy.1 hij he,
      ← hp (h.earlier hx) (h.earlier hy) (h.across hx.1 hy.1 hij he),
      add_assoc, bit_double, add_zero]

end Patch

end TopologyByExample.FixedPointIndex.Cubical.Mesh
