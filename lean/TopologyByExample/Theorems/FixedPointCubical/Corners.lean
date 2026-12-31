/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Overlap

/-!
# Corners of unit cubes

Three pairwise touching cubes have a common vertex. A vertex of a
square has only two possible positions in a containing cube once
the directions of the square are fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mesh

variable {α : Type*} {m : Mesh α} {s : Steps α}

open Set

variable {S : Set α} {o x y : α} {i j : Axis}

theorem corner.coord (h : m.corner x y) (i : Axis) :
    m.pos x i ≤ m.pos y i ∧ m.pos y i ≤ m.pos x i + 1 :=
  ⟨h.2 i, (m.close h.1 i).2⟩

theorem corner.edge {z : α} (h : m.corner x y) (k : m.corner x z) : m.edge y z := by
  apply m.local_edge h.1 k.1
  intro i
  have := h.coord i
  have := k.coord i
  omega

theorem corner.common {z : α} (h : m.corner x z) (k : m.corner y z) : m.edge x y :=
  ((m.rev_corner ..).mpr h).edge ((m.rev_corner ..).mpr k)

theorem corner.between {z w : α} (h : m.corner w x) (k : m.corner w y)
    (e : m.edge x z) (hb : Patch.between m x y z) : m.corner w z := by
  have ha (i) : m.pos w i ≤ m.pos z i ∧ m.pos z i ≤ m.pos w i + 1 := by
    have := h.coord i
    have := k.coord i
    have := hb i
    omega
  exact ⟨m.local_edge (m.symm h.1) e (fun i ↦ by have := ha i; omega), fun i ↦ (ha i).1⟩

theorem Room.patch (h : m.Room x) : m.Patch {y | m.corner x y} x := by
  refine ⟨m.corner_self _, fun _ _ hy hz ↦ corner.edge hy hz, ?_⟩
  intro y hy i
  let p := Function.update (m.pos y) i (m.pos x i)
  have hp (j) : m.pos x j ≤ p j ∧ p j ≤ m.pos x j + 1 := by
    by_cases hj : j = i
    · subst j
      simp only [p, Function.update_self]
      omega
    unfold p
    rw [Function.update_of_ne hj]
    exact corner.coord hy j
  obtain ⟨z, hz, hpos⟩ := h p (fun j ↦ by have := hp j; omega)
  refine ⟨z, ⟨hz, ?_⟩, hpos⟩
  rw [hpos]
  exact fun j ↦ (hp j).1

theorem Room.triple {z : α} (hx : m.Room x) (hy : m.edge x y) (hz : m.edge x z)
    (he : m.edge y z) : ∃ v, m.corner x v ∧ m.corner y v ∧ m.corner z v := by
  let a := fun i ↦ max (m.pos x i) (max (m.pos y i) (m.pos z i))
  have ha (i : Axis) :
      (m.pos x i ≤ a i ∧ a i ≤ m.pos x i + 1) ∧
      (m.pos y i ≤ a i ∧ a i ≤ m.pos y i + 1) ∧
      (m.pos z i ≤ a i ∧ a i ≤ m.pos z i + 1) := by
    have := m.close hy i
    have := m.close hz i
    have := m.close he i
    unfold a
    omega
  obtain ⟨v, hv, hp⟩ := hx a (fun i ↦ by have := ha i; omega)
  refine ⟨v, ⟨hv, ?_⟩, ⟨m.local_edge hy hv ?_, ?_⟩, ⟨m.local_edge hz hv ?_, ?_⟩⟩ <;>
    rw [hp]
  · exact fun i ↦ (ha i).1.1
  · exact fun i ↦ by have := (ha i).2.1; omega
  · exact fun i ↦ (ha i).2.1.1
  · exact fun i ↦ by have := (ha i).2.2; omega
  · exact fun i ↦ (ha i).2.2.1

theorem square_axes (i j : Axis) (hne : i ≠ j) :
    ∃ k, k ≠ i ∧ k ≠ j ∧ ∀ l, l = i ∨ l = j ∨ l = k :=
  (show ∀ i j : Axis, i ≠ j → ∃ k, k ≠ i ∧ k ≠ j ∧ ∀ l, l = i ∨ l = j ∨ l = k
    from by decide) i j hne

theorem corner.lower {z : α} (h : m.corner x y) (k : m.corner x z) (he : m.link i y z) :
    m.pos y i = m.pos x i := by
  have := h.coord i
  have hv := (k.coord i).2
  rw [he.2, Pi.add_apply, basis_self] at hv
  omega

theorem corner.square {a b c d : α} (h : m.Fits s) (ha : m.corner x a) (hb : m.corner x b)
    (hc : m.corner x c) (hq : m.Square i j a b c d) {k : Axis}
    (hk : ∀ l, l = i ∨ l = j ∨ l = k) : a = x ∨ s⁻¹ k a = x := by
  have he (l : Axis) (hl : l ≠ k) : m.pos a l = m.pos x l := by
    rcases hk l with rfl | rfl | e
    · exact ha.lower hb hq.ab
    · exact ha.lower hc hq.ac
    exact (hl e).elim
  by_cases ht : m.pos a k = m.pos x k
  · exact Or.inl (m.local_inj ha.1 (m.refl x) (funext fun l ↦ by
      by_cases h' : l = k
      · rwa [h']
      exact he l h'))
  have hv : m.link k x a := by
    refine ⟨ha.1, ?_⟩
    ext l
    rw [Pi.add_apply]
    by_cases h' : l = k
    · subst l
      rw [basis_self]
      have := ha.coord k
      omega
    rw [basis_other h', add_zero, he _ h']
  exact Or.inr (by rw [← h hv, Steps.back_forward])

end TopologyByExample.FixedPointIndex.Cubical.Mesh
