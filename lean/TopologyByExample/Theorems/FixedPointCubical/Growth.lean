/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Reach
import Mathlib.Order.Preorder.Finite

/-!
# Enlarge the component of a fixed vertex

For the next step it suffices to retain the clear edges that are
already reachable. All the vertices they reached remain connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Set

namespace Steps

variable {α : Type*} {s : Steps α} {q : Marks α} {C D : Set (Seg s q)} {x y z : α}

/-- Edges in the component of a specified vertex. -/
def core (C : Set (Seg s q)) (x : α) : Set (Seg s q) :=
  {e ∈ C | Agree C x (s.start q e).val}

theorem core_stop {e : Seg s q} (h : e ∈ core C x) : Agree C x (s.stop q e).val :=
  h.2.trans (.edge h.1)

theorem Agree.core (h : Agree C x y) : Agree (Steps.core C x) x y := by
  classical
  intro p hp
  let r (z) : Bit := if Agree C x z then p z else 0
  have hr : Respects C r := by
    intro e he
    by_cases ha : Agree C x (s.start q e).val
    · have hb := ha.trans (Agree.edge he)
      simp only [r, ha, hb, ↓reduceIte]
      exact hp _ ⟨he, ha⟩
    have hb : ¬Agree C x (s.stop q e).val := fun hb ↦ ha (hb.trans (Agree.edge he).symm)
    simp only [r, ha, hb, ↓reduceIte]
  simpa only [r, h, Agree.refl, ↓reduceIte] using h r hr

/-- A bridge from reachable to unreachable vertices. -/
def Bridge (C : Set (Seg s q)) (x : α) (e : Seg s q) : Prop :=
  (Agree C x (s.start q e).val ∧ ¬Agree C x (s.stop q e).val) ∨
    (Agree C x (s.stop q e).val ∧ ¬Agree C x (s.start q e).val)

theorem grow [Finite α] (hs : Spans (univ : Set (Seg s q))) (P : Set (Seg s q) → Prop)
    (u v : Node s q) (h₀ : ∃ C, P C ∧ Agree C u.val v.val)
    (he : ∀ C, P C → Agree C u.val v.val → ∀ e, Bridge C u.val e →
      P (insert e (core C u.val))) :
    ∃ C, P C ∧ Spans C := by
  let R (C : Set (Seg s q)) := {x : Node s q | Agree C u.val x.val}
  let M := {C | P C ∧ Agree C u.val v.val}
  obtain ⟨C, ⟨hc, hv⟩, hmax⟩ := Set.Finite.exists_maximalFor R M (toFinite _) h₀
  have hall (x : Node s q) : Agree C u.val x.val := by
    by_contra hn
    obtain ⟨e, hb⟩ := bridge hs hn
    let D := insert e (core C u.val)
    have hd (a : Node s q) (ha : Agree C u.val a.val) : Agree D u.val a.val :=
      ha.core.mono (subset_insert _ _)
    have h' : R D ⊆ R C := hmax (show D ∈ M from ⟨he C hc hv e hb, hd _ hv⟩)
      (show R C ⊆ R D from fun a ha ↦ hd a ha)
    have hm := Agree.edge (show e ∈ D from mem_insert _ _)
    rcases hb with ⟨ha, hn⟩ | ⟨ha, hn⟩
    · exact hn (@h' (s.stop q e) ((hd _ ha).trans hm))
    · exact hn (@h' (s.start q e) ((hd _ ha).trans hm.symm))
  exact ⟨C, hc, fun a b ↦ (hall a).symm.trans (hall b)⟩

end Steps

end TopologyByExample.FixedPointIndex.Cubical
