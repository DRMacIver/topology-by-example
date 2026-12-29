/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Face

/-!
# Connectivity using test functions

Two vertices are joined by allowed edges exactly when all bit-valued
functions constant along those edges take the same value there. We
use this test directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Set

namespace Steps

variable {α : Type*} {s : Steps α} {q : Marks α} {C D : Set (Seg s q)} {x y z : α}

/-- Functions on all vertices constant across the indicated edges. -/
def Respects (C : Set (Seg s q)) (p : α → Bit) : Prop :=
  ∀ e ∈ C, p (s.start q e).val = p (s.stop q e).val

/-- Equality of labels under all such tests. -/
def Agree (C : Set (Seg s q)) (x y : α) : Prop :=
  ∀ p, Respects C p → p x = p y

/-- All active vertices are connected by these edges. -/
def Spans (C : Set (Seg s q)) : Prop :=
  ∀ a b : Node s q, Agree C a.val b.val

theorem Agree.refl (C : Set (Seg s q)) (x) : Agree C x x := fun _ _ ↦ rfl

theorem Agree.symm (h : Agree C x y) : Agree C y x := fun p hp ↦ (h p hp).symm

theorem Agree.trans (h : Agree C x y) (h' : Agree C y z) : Agree C x z :=
  fun p hp ↦ (h p hp).trans (h' p hp)

theorem Agree.edge {e : Seg s q} (h : e ∈ C) : Agree C (s.start q e).val (s.stop q e).val :=
  fun _ hp ↦ hp _ h

theorem Agree.mono (h : Agree C x y) (hd : C ⊆ D) : Agree D x y :=
  fun p hp ↦ h p (fun _ he ↦ hp _ (hd he))

theorem Spans.mono (h : Spans C) (hd : C ⊆ D) : Spans D :=
  fun a b ↦ (h a b).mono hd

theorem FaceJoined.spans (hj : s.FaceJoined q) (hg : s.Genuine q) :
    Spans (univ : Set (Seg s q)) := by
  intro a b p hp
  have he : s.d₀ q (fun x ↦ p x.val) = 0 := by
    ext e
    change p (s.start q e).val + p (s.stop q e).val = 0
    rw [hp e (mem_univ _), bit_double]
  exact (hj.connected hg).common _ he a b

theorem bridge (hs : Spans (univ : Set (Seg s q))) {x y : Node s q}
    (hn : ¬Agree C x.val y.val) :
    ∃ e : Seg s q, (Agree C x.val (s.start q e).val ∧ ¬Agree C x.val (s.stop q e).val) ∨
      (Agree C x.val (s.stop q e).val ∧ ¬Agree C x.val (s.start q e).val) := by
  classical
  by_contra h
  let p (a) : Bit := if Agree C x.val a then 1 else 0
  have hp : Respects (univ : Set (Seg s q)) p := by
    intro e _
    have he : Agree C x.val (s.start q e).val ↔ Agree C x.val (s.stop q e).val :=
      ⟨fun hx ↦ by_contra fun hy ↦ h ⟨e, .inl ⟨hx, hy⟩⟩,
        fun hy ↦ by_contra fun hx ↦ h ⟨e, .inr ⟨hy, hx⟩⟩⟩
    simp only [p, he]
  have he := hs x y p hp
  simp only [p, hn, Agree.refl, ↓reduceIte] at he
  exact one_ne_zero he

end Steps

end TopologyByExample.FixedPointIndex.Cubical
