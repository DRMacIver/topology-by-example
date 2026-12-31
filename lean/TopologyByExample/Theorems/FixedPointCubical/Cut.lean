/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Characteristic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Propagating two colours across a wall

Prescribe local vertex labels on every face so that their differences
agree on common edges. Exactness supplies face colours that turn those
local labels into a single potential. We use this for a cut crossing
vertices where the two sides must receive different colours.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} {s : Steps α} {q : Marks α}

/-- Gradients of the face labels agree on common sides. -/
def Compatible (s : Steps α) (q : Marks α) (u : Chosen q → α → Bit) : Prop :=
  ∀ ⦃a b : Chosen q⦄ ⦃e : Entry α⦄, s.onEdge e a.val → s.onEdge e b.val →
    s.grad (u a) e.1 e.2 = s.grad (u b) e.1 e.2

variable {u : Chosen q → α → Bit}

theorem Compatible.common (h : s.Compatible q u) :
    ∃ f : VectorBits α, ∀ a : Chosen q, ∀ e, s.onEdge e a.val →
      f e.1 e.2 = s.grad (u a) e.1 e.2 := by
  have hex (i : Axis) (x : α) : ∃ y : Bit, ∀ a : Chosen q, s.onEdge (i, x) a.val →
      y = s.grad (u a) i x := by
    by_cases he : s.edges q i x
    · obtain ⟨a, ha⟩ := (edge_iff (e := (i, x))).mp he
      exact ⟨_, fun _ hb ↦ h ha hb⟩
    exact ⟨0, fun _ hb ↦ (he ((edge_iff (e := (i, x))).mpr ⟨_, hb⟩)).elim⟩
  choose f hf using hex
  exact ⟨f, fun a e ↦ hf _ _ a⟩

theorem Compatible.exact (h : s.Compatible q u) (hg : s.Genuine q) (hs : s.Simple q) :
    ∃ p : α → Bit, ∀ a : Chosen q, ∀ e, s.onEdge e a.val →
      s.grad (u a) e.1 e.2 = s.grad p e.1 e.2 := by
  obtain ⟨f, hf⟩ := h.common
  have hc (i x) (hix : q i x) : s.curl f i x = 0 := by
    let a : Chosen q := ⟨(i, x), hix⟩
    rw [curl_local (g := s.grad (u a)) (fun j y he ↦ hf a (j, y) he)]
    change s.diff (nextAxis i) (s.diff (prevAxis i) (u a)) x +
      s.diff (prevAxis i) (s.diff (nextAxis i) (u a)) x = 0
    rw [s.diff_comm (hg.turn hix), bit_double]
  obtain ⟨p, hp⟩ := hs f hc
  exact ⟨p, fun a e he ↦ (hf _ _ he).symm.trans (hp _ _ (edge_iff.mpr ⟨a, he⟩))⟩

theorem cut_colours (hg : s.Genuine q) (hs : s.Simple q) (hu : s.Compatible q u) :
    ∃ (p : α → Bit) (c : Chosen q → Bit), ∀ a : Chosen q, ∀ x,
      s.onFace x a.val → c a = u a x + p x := by
  obtain ⟨p, hp⟩ := hu.exact hg hs
  refine ⟨p, fun a ↦ u a a.val.2 + p a.val.2, fun a x hx ↦ ?_⟩
  apply square_constant (p := fun y ↦ u a y + p y) _ hx
  intro e he
  apply bit_eq_of_add
  rw [add_add_add_comm]
  change s.grad (u a) e.1 e.2 + s.grad p e.1 e.2 = 0
  rw [hp _ _ he, bit_double]

assert_standard_axioms cut_colours

end TopologyByExample.FixedPointIndex.Cubical.Steps
