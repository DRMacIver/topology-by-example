/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Moves

/-!
# Stars of lattice sites

A small patch has a preferred site. Moving one coordinate to that
of the preferred site stays in the patch. We will contract closed
edge labellings by performing these three coordinate moves in turn.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mesh

variable {α : Type*} {m : Mesh α} {s : Steps α}

open Set

/-- An elementary square, with the two outgoing directions and
the matching pair of returning sides. -/
structure Square (m : Mesh α) (i j : Axis) (a b c d : α) : Prop where
  ne : i ≠ j
  ab : m.link i a b
  ac : m.link j a c
  bd : m.link j b d
  cd : m.link i c d

theorem Fits.sum {a b c d : α} {i j : Axis} (h : m.Fits s)
    (hq : m.Square i j a b c d) (f : VectorBits α) (k : Axis) (hk : k ≠ i) (hk' : k ≠ j)
    (he : s.curl f k a = 0) : f i a + f i c = f j a + f j b := by
  have hh : ∀ i j k : Axis, i ≠ j → k ≠ i → k ≠ j →
      (nextAxis k = i ∧ prevAxis k = j) ∨ (nextAxis k = j ∧ prevAxis k = i) := by decide
  unfold Steps.curl Steps.diff at he
  apply add_right_cancel (b := f j a + f j b)
  rw [bit_double]
  rcases hh i j k hq.ne hk hk' with h' | h'
  · rw [h'.1, h'.2, h hq.ab, h hq.ac, add_comm (f j a + _)] at he
    exact he
  · rw [h'.1, h'.2, h hq.ab, h hq.ac] at he
    exact he

/-- A clique of sites closed under moving any one coordinate
to match the root's coordinate. -/
structure Patch (m : Mesh α) (S : Set α) (o : α) : Prop where
  root : o ∈ S
  close : ∀ ⦃x y⦄, x ∈ S → y ∈ S → m.edge x y
  project : ∀ ⦃x⦄, x ∈ S → ∀ i, ∃ y ∈ S,
    m.pos y = Function.update (m.pos x) i (m.pos o i)

variable {S : Set α} {o x y : α} {i j : Axis}

namespace Patch

variable (h : m.Patch S o)

include h in
theorem unique (hx : x ∈ S) (hy : y ∈ S) (he : m.pos x = m.pos y) : x = y :=
  m.local_inj (m.refl x) (h.close hx hy) he

/-- The coordinate move, extended to the identity outside the patch. -/
def move (i : Axis) (x : α) : α := by
  classical
  exact if hx : x ∈ S then (h.project hx i).choose else x

theorem mem (i : Axis) (hx : x ∈ S) : h.move i x ∈ S := by
  simp only [move, hx, ↓reduceDIte]
  exact (h.project hx i).choose_spec.1

theorem position (i : Axis) (hx : x ∈ S) :
    m.pos (h.move i x) = Function.update (m.pos x) i (m.pos o i) := by
  simp only [move, hx, ↓reduceDIte]
  exact (h.project hx i).choose_spec.2

theorem constant (hx : x ∈ S) (hy : y ∈ S)
    (he : ∀ j, j ≠ i → m.pos x j = m.pos y j) : h.move i x = h.move i y := by
  apply h.unique (h.mem i hx) (h.mem i hy)
  rw [h.position i hx, h.position i hy]
  ext j
  by_cases hji : j = i
  · subst j
    rw [Function.update_self, Function.update_self]
  rw [Function.update_of_ne hji, Function.update_of_ne hji, he j hji]

theorem still (hx : x ∈ S) (he : m.pos x i = m.pos o i) : h.move i x = x := by
  apply h.unique (h.mem i hx) hx
  rw [h.position, ← he, Function.update_eq_self]
  exact hx

theorem along (hx : x ∈ S) (hy : y ∈ S) (he : m.link i x y) :
    h.move i x = h.move i y :=
  h.constant hx hy fun j hji ↦ by rw [he.2, Pi.add_apply, basis_other hji, add_zero]

theorem across (hx : x ∈ S) (hy : y ∈ S) (hij : i ≠ j) (he : m.link j x y) :
    m.link j (h.move i x) (h.move i y) := by
  refine ⟨h.close (h.mem i hx) (h.mem i hy), ?_⟩
  rw [h.position i hx, h.position i hy, he.2]
  ext k
  by_cases hki : k = i
  · subst k
    simp only [Function.update_self, Pi.add_apply, basis_other hij, add_zero]
  rw [Function.update_of_ne hki, Pi.add_apply, Pi.add_apply, Function.update_of_ne hki]

end Patch

end TopologyByExample.FixedPointIndex.Cubical.Mesh
