/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Incident

/-!
# A connected wall has only constant potentials

Propagate constants across one square and then across the graph
of faces meeting along a common edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} {s : Steps α} {q : Marks α}

/-- Two faces anywhere on the wall can be joined by crossing edges. -/
def FaceJoined (s : Steps α) (q : Marks α) : Prop :=
  ∀ p : Chosen q → Bit,
    (∀ ⦃a b : Chosen q⦄ (e : Entry α), s.onEdge e a.val → s.onEdge e b.val → p a = p b) →
      ∀ a b, p a = p b

/-- A corner of a marked square. -/
def onFace (s : Steps α) (x : α) (f : Entry α) : Prop :=
  x = f.2 ∨ x = s (nextAxis f.1) f.2 ∨ x = s (prevAxis f.1) f.2 ∨
    x = s (nextAxis f.1) (s (prevAxis f.1) f.2)

theorem onEdge.left {e f : Entry α} (h : s.onEdge e f) : s.onFace e.2 f := by
  rcases h with rfl | rfl | rfl | rfl
  · exact .inl rfl
  · exact .inr (.inl rfl)
  · exact .inl rfl
  · exact .inr (.inr (.inl rfl))

theorem onEdge.right {e : Entry α} {f : Chosen q} (h : s.onEdge e f.val)
    (hg : s.Genuine q) : s.onFace (s e.1 e.2) f.val := by
  rcases h with rfl | rfl | rfl | rfl
  · exact .inr (.inr (.inl rfl))
  · exact .inr (.inr (.inr (hg.turn f.property).symm))
  · exact .inr (.inl rfl)
  · exact .inr (.inr (.inr rfl))

theorem node_face (hg : s.Genuine q) (x : Node s q) : ∃ f : Chosen q, s.onFace x.val f.val := by
  obtain ⟨i, hi | hi⟩ := x.property
  · obtain ⟨f, hf⟩ := (edge_iff (e := (i, x.val))).mp hi
    exact ⟨f, hf.left⟩
  obtain ⟨f, hf⟩ := (edge_iff (e := (i, s⁻¹ i x.val))).mp hi
  have he : s.onFace (s i (s⁻¹ i x.val)) f.val := hf.right hg
  rw [forward_back] at he
  exact ⟨f, he⟩

theorem square_constant {p : α → Bit} {f : Entry α}
    (h : ∀ e, s.onEdge e f → p e.2 = p (s e.1 e.2)) {x : α} (hx : s.onFace x f) :
    p f.2 = p x := by
  rcases hx with rfl | rfl | rfl | rfl
  · rfl
  · exact h _ (.inr (.inr (.inl rfl)))
  · exact h _ (.inl rfl)
  exact (h _ (.inl rfl)).trans (h _ (.inr (.inr (.inr rfl))))

theorem bit_eq_of_add {a b : Bit} (h : a + b = 0) : a = b := by
  apply add_right_cancel (b := b)
  rw [h, bit_double]

theorem FaceJoined.connected (hj : s.FaceJoined q) (hg : s.Genuine q) :
    Squares.Connected (s.d₀ q) := by
  refine ⟨funext fun _ ↦ bit_double _, fun p hp x y ↦ ?_⟩
  let P := s.extend q p
  have he (f : Chosen q) (e) (h : s.onEdge e f.val) : P e.2 = P (s e.1 e.2) := by
    let t : Seg s q := ⟨e, edge_iff.mpr ⟨f, h⟩⟩
    change s.extend q p (s.start q t).val = s.extend q p (s.stop q t).val
    rw [extend_here, extend_here]
    exact bit_eq_of_add (congrFun hp t)
  obtain ⟨a, ha⟩ := node_face hg x
  obtain ⟨b, hb⟩ := node_face hg y
  have hP := hj (fun f ↦ P f.val.2)
    (fun f g _ hf hg ↦ (square_constant (he f) hf.left).trans
      (square_constant (he g) hg.left).symm) a b
  rw [← extend_here p x, ← extend_here p y]
  exact (square_constant (he a) ha).symm.trans (hP.trans (square_constant (he b) hb))

end TopologyByExample.FixedPointIndex.Cubical.Steps
