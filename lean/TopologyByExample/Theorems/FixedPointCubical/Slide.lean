/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Patches

/-!
# Transporting labels under one coordinate move

For an edge parallel to the move, both endpoints reach the same
site. In the transverse case either neither endpoint moves, or the
old edge and the new edge form two sides of a unit square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mesh

variable {α : Type*} {m : Mesh α} {s : Steps α}

open Set

variable {S : Set α} {o x y : α} {i j : Axis}

/-- Local vanishing of curl. -/
def ClosedOn (m : Mesh α) (S : Set α) (f : VectorBits α) : Prop :=
  ∀ ⦃a b c d i j⦄, a ∈ S → b ∈ S → c ∈ S → d ∈ S →
    m.Square i j a b c d → f i a + f i c = f j a + f j b

namespace Patch

variable (h : m.Patch S o)

theorem forward (hx : x ∈ S) (he : m.pos x i < m.pos o i) :
    m.link i x (h.move i x) := by
  refine ⟨h.close hx (h.mem _ hx), ?_⟩
  rw [h.position _ hx]
  ext j
  by_cases hji : j = i
  · subst j
    rw [Function.update_self, Pi.add_apply, basis_self]
    have := m.close (h.close hx h.root) i
    omega
  rw [Function.update_of_ne hji, Pi.add_apply, basis_other hji, add_zero]

theorem backward (hx : x ∈ S) (he : m.pos o i < m.pos x i) :
    m.link i (h.move i x) x := by
  refine ⟨h.close (h.mem _ hx) hx, ?_⟩
  rw [h.position _ hx]
  ext j
  by_cases hji : j = i
  · subst j
    rw [Pi.add_apply, Function.update_self, basis_self]
    have := m.close (h.close hx h.root) i
    omega
  rw [Pi.add_apply, Function.update_of_ne hji, basis_other hji, add_zero]

/-- Label accumulated in moving to the root's coordinate. -/
def cost (f : VectorBits α) (i : Axis) (x : α) : Bit :=
  if m.pos x i < m.pos o i then f i x else
    if m.pos o i < m.pos x i then f i (h.move i x) else 0

theorem cost_along (f : VectorBits α) (hx : x ∈ S) (hy : y ∈ S) (he : m.link i x y) :
    h.cost f i x + h.cost f i y = f i x := by
  have ha := m.close (h.close hx h.root) i
  have hb := m.close (h.close hy h.root) i
  have hxy : m.pos y i = m.pos x i + 1 := by rw [he.2, Pi.add_apply, basis_self]
  by_cases hlt : m.pos x i < m.pos o i
  · have hz : m.pos y i = m.pos o i := by omega
    simp only [cost, hlt, hz, lt_self_iff_false, ↓reduceIte, add_zero]
  have hz : m.pos x i = m.pos o i := by omega
  have hy' : m.pos o i < m.pos y i := by omega
  rw [cost, cost, ← h.along hx hy he, h.still hx hz]
  simp only [hz, hy', not_lt.mpr hy'.le, lt_self_iff_false, ↓reduceIte, zero_add]

theorem cost_across {f : VectorBits α} (hf : m.ClosedOn S f) (hx : x ∈ S) (hy : y ∈ S)
    (hij : i ≠ j) (he : m.link j x y) :
    h.cost f i x + h.cost f i y = f j x + f j (h.move i x) := by
  have hp : m.pos y i = m.pos x i := by rw [he.2, Pi.add_apply, basis_other hij, add_zero]
  have hv := h.across hx hy hij he
  have hm := h.mem i hx
  have hn := h.mem i hy
  rcases lt_trichotomy (m.pos x i) (m.pos o i) with hl | hl | hl
  · simp only [cost, hp, hl, ↓reduceIte]
    exact hf hx hm hy hn ⟨hij, h.forward hx hl, he, hv, h.forward hy (hp.symm ▸ hl)⟩
  · simp only [cost, hp, hl, lt_self_iff_false, ↓reduceIte, h.still hx hl, bit_double]
  · simp only [cost, hp, hl, not_lt.mpr hl.le, ↓reduceIte]
    rw [add_comm (f j x)]
    exact hf hm hx hn hy ⟨hij, h.backward hx hl, hv, he, h.backward hy (hp.symm ▸ hl)⟩

end Patch

end TopologyByExample.FixedPointIndex.Cubical.Mesh
