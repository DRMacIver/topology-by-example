/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Lattice

/-!
# The six coordinate faces

The overlap graph of the six faces has a filled triangle for each
choice of three distinct coordinate directions and signs. We join
vertices and split all cocycles by coning away from a pair of poles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

/-- A coordinate direction with a sign. -/
abbrev SlabLabel := Axis × Bool

/-- The nerve of the faces of a three-dimensional box. -/
def octahedron : Nerve SlabLabel where
  edge i j := i.1 ≠ j.1 ∨ i = j
  refl _ := Or.inr rfl
  symm h := h.imp Ne.symm Eq.symm

namespace Octahedron

theorem edge {i j : SlabLabel} : octahedron.edge i j ↔ i.1 ≠ j.1 ∨ i = j :=
  Iff.rfl

theorem join : octahedron.Joined := by
  intro i j
  obtain ⟨k, hk, hk'⟩ :=
    (show ∀ x y : Axis, ∃ k : Axis, x ≠ k ∧ k ≠ y from by decide) i.1 j.1
  have e : octahedron.edge i (k, false) := edge.mpr (.inl hk)
  exact .tail (.single e) (edge.mpr (.inl hk'))

private def a : SlabLabel := (0, false)
private def b : SlabLabel := (0, true)
private def d : SlabLabel := (1, false)

private theorem to_a {i : SlabLabel} (h : i ≠ b) : octahedron.edge a i := by
  obtain ⟨i, e⟩ := i
  by_cases hi : i = 0
  · subst i
    cases e
    · exact octahedron.refl _
    · exact (h rfl).elim
  · exact edge.mpr (.inl (Ne.symm hi))

private theorem d_ne : octahedron.edge a d ∧ octahedron.edge b d := by
  rw [edge, edge]
  exact ⟨.inl (by decide), .inl (by decide)⟩

variable {c : SlabLabel → SlabLabel → Bit}

private theorem cone (hc : octahedron.Cycle c) {i : SlabLabel} (hi : i.1 ≠ 0)
    (hdi : octahedron.edge d i) :
    c a i + c b i = c a d + c b d := by
  rw [← hc d_ne.1 hdi (edge.mpr (.inl (Ne.symm hi))),
    ← hc d_ne.2 hdi (edge.mpr (.inl (Ne.symm hi))),
    add_add_add_comm, bit_double, add_zero]

private theorem belt (hc : octahedron.Cycle c) {i : SlabLabel} (hi : i.1 ≠ 0) :
    c a i + c b i = c a d + c b d := by
  by_cases h : i.1 = 1
  · let e : SlabLabel := (2, false)
    have h₀ : octahedron.edge i e := edge.mpr (.inl (show i.1 ≠ 2 by rw [h]; decide))
    have h₁ : e.1 ≠ 0 := by decide
    have h₂ : octahedron.edge d e := edge.mpr (.inl (by decide))
    rw [← cone hc h₁ h₂,
      ← hc (i := a) (j := i) (edge.mpr (.inl (Ne.symm hi))) h₀
        (edge.mpr (.inl (Ne.symm h₁))),
      ← hc (i := b) (j := i) (edge.mpr (.inl (Ne.symm hi))) h₀
        (edge.mpr (.inl (Ne.symm h₁))),
      add_add_add_comm, bit_double, add_zero]
  exact cone hc hi (edge.mpr (.inl (Ne.symm h)))

theorem split : octahedron.Splits := by
  intro c hc
  let p (i : SlabLabel) := if i = b then c a d + c b d else c a i
  have hb (i) (hi : i ≠ b) (he : octahedron.edge b i) : c b i = p b + p i := by
    have hi' : i.1 ≠ 0 := ((edge.mp he).resolve_right (Ne.symm hi)).symm
    simp only [p, ↓reduceIte, hi, ← belt hc hi', add_comm (c a i), add_assoc,
      bit_double, add_zero]
  refine ⟨p, fun i j h ↦ ?_⟩
  by_cases hi : i = b
  · subst i
    by_cases hj : j = b
    · rw [hj, hc.diag, bit_double]
    exact hb j hj h
  by_cases hj : j = b
  · subst j
    rw [hc.symm h, hb i hi (octahedron.symm h), add_comm]
  simp only [p, hi, hj, ↓reduceIte]
  rw [← hc (to_a hi) h (to_a hj), ← add_assoc, bit_double, zero_add]

end Octahedron

end TopologyByExample.FixedPointIndex.Cubical
