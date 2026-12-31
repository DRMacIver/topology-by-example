/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Growth
public import TopologyByExample.Theorems.FixedPointCubical.Leaf
import Mathlib.Order.Preorder.Finite

/-!
# From two clear anchors to a clear graph

An operation on a bridge and an operation across a square with one
unclear side suffice to clear all the edges of the mesh.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Set

namespace Steps

variable {α : Type*} {s : Steps α} {q : Marks α} {C D : Set (Seg s q)} {x y z : α}

/-- Maximize the clear component of an anchor, then maximize the clear edge set. -/
theorem clear_all [Finite α] (hg : s.Genuine q) (hp : s.Paired q) (hs : s.Simple q)
    (hj : s.FaceJoined q) (P : Set (Seg s q) → Prop) (u v : Node s q)
    (h₀ : ∃ C, P C ∧ Agree C u.val v.val)
    (he : ∀ C, P C → Agree C u.val v.val → ∀ e, Bridge C u.val e →
      P (insert e (core C u.val)))
    (hf : ∀ C, P C → ∀ (f : Chosen q) (e : Seg s q), e ∉ C →
      s.onEdge e.val f.val → (∀ d : Seg s q, s.onEdge d.val f.val → d ≠ e → d ∈ C) →
      P (insert e C)) :
    P univ := by
  have h₁ := grow (hj.spans hg) P u v h₀ he
  let M := {C | P C ∧ Spans C}
  obtain ⟨C, ⟨hc, ht⟩, hmax⟩ := Set.Finite.exists_maximal (toFinite M) h₁
  suffices h : C = univ by rw [← h]; exact hc
  by_contra h
  obtain ⟨f, e, hn, hi, hu⟩ := ht.leaf hg hs hp h
  have hm : insert e C ∈ M :=
    ⟨hf C hc f e hn hi hu, ht.mono (subset_insert _ _)⟩
  exact hn (hmax hm (subset_insert _ _) (mem_insert _ _))

end Steps

end TopologyByExample.FixedPointIndex.Cubical
