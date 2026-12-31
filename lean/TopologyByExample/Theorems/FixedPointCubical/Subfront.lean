/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.SolidSplit

/-!
# Extending edge labels by zero on other components

If a collection of marked faces is closed under adjacency within a
larger collection, extending a closed edge label by zero still gives
a closed edge label. Thus exactness restricts to the subcollection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

variable {α : Type*} {s : Steps α} {q p : Marks α} {m : Mesh α} {r u : Figures α}

namespace Steps

theorem Simple.restrict (h : s.Simple q) (hs : ∀ i x, p i x → q i x)
    (he : ∀ e f, s.onEdge e f → q f.1 f.2 → s.edges p e.1 e.2 → p f.1 f.2) :
    s.Simple p := by
  classical
  intro c hc
  let b : VectorBits α := fun i x ↦ if s.edges p i x then c i x else 0
  have hb (i : Axis) (x : α) (hx : q i x) : s.curl b i x = 0 := by
    have hu (l : Axis) (y : α) (hy : s.onEdge (l, y) (i, x)) :
        b l y = if p i x then c l y else 0 := by
      have ht : s.edges p l y ↔ p i x :=
        ⟨he _ _ hy hx, fun h' ↦ (edge_iff (e := (l, y))).mpr ⟨⟨_, h'⟩, hy⟩⟩
      simp only [b, ht]
    rw [curl, diff, diff, hu _ _ (.inl rfl), hu _ _ (.inr (.inl rfl)),
      hu _ _ (.inr (.inr (.inl rfl))), hu _ _ (.inr (.inr (.inr rfl)))]
    by_cases hv : p i x
    · simpa only [curl, diff, hv, ↓reduceIte] using hc i x hv
    simp [hv]
  obtain ⟨u, hu⟩ := h b hb
  refine ⟨u, fun i x hx ↦ ?_⟩
  obtain ⟨f, hf⟩ := (edge_iff (e := (i, x))).mp hx
  have heq : s.edges q i x := (edge_iff (e := (i, x))).mpr
    ⟨⟨_, hs _ _ f.property⟩, hf⟩
  exact (ite_eq_left hx).symm.trans (hu i x heq)

end Steps

theorem Layout.restrict (h : Layout m s r) (k : Layout m s u)
    (he : ∀ x, u x center → u x = r x)
    (hs : s.Simple (Layout.marks r)) : s.Simple (Layout.marks u) := by
  apply hs.restrict
  · intro i x hx
    change r x (plane i)
    rw [← he _ (k.here hx)]
    exact hx
  intro e f hf h₁ h₂
  obtain ⟨d, hd⟩ := hf.left.exists
  rw [← hd.mem k, he _ (k.here (k.edge_iff.mp h₂))]
  exact (hd.mem h).mpr h₁

end TopologyByExample.FixedPointIndex.Cubical
