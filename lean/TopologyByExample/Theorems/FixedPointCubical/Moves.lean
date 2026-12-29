/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Sites
public import TopologyByExample.Theorems.FixedPointCubical.Boundary

/-!
# Lattice moves in a local sheet

Extend each partial step to a permutation. Every unit cube with
room for all its corners has commuting steps in distinct directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mesh

variable {α : Type*} {m : Mesh α} {s : Steps α} {x y z : α} {i : Axis}

theorem link.right (h : m.link i x y) (k : m.link i x z) : y = z :=
  m.local_inj h.1 k.1 (h.2.trans k.2.symm)

theorem link.left (h : m.link i y x) (k : m.link i z x) : y = z :=
  ((m.rev_link i _ _).mpr h).right ((m.rev_link i _ _).mpr k)

private theorem extend [Finite α] (m : Mesh α) (i : Axis) :
    ∃ g : Equiv.Perm α, ∀ ⦃x y⦄, m.link i x y → g x = y := by
  classical
  let A (x : α) := ∃ y, m.link i x y
  let B (y : α) := ∃ x, m.link i x y
  let f : {x // A x} ≃ {y // B y} :=
    { toFun := fun x ↦ ⟨x.property.choose, x.val, x.property.choose_spec⟩
      invFun := fun y ↦ ⟨y.property.choose, y.val, y.property.choose_spec⟩
      left_inv := fun x ↦ Subtype.ext (link.left
        (show B x.property.choose from ⟨x.val, x.property.choose_spec⟩).choose_spec
        x.property.choose_spec)
      right_inv := fun y ↦ Subtype.ext (link.right
        (show A y.property.choose from ⟨y.val, y.property.choose_spec⟩).choose_spec
        y.property.choose_spec) }
  refine ⟨f.extendSubtype, fun x y h ↦ ?_⟩
  rw [f.extendSubtype_apply_of_mem x ⟨y, h⟩]
  exact (show A x from ⟨y, h⟩).choose_spec.right h

theorem exists_fits [Finite α] (m : Mesh α) : ∃ s, m.Fits s :=
  ⟨fun i ↦ (m.extend i).choose, fun i _ _ h ↦ (m.extend i).choose_spec h⟩

theorem Fits.rev (h : m.Fits s) : m.rev.Fits s⁻¹ := by
  intro i x y he
  have h' := h ((m.rev_link _ _ _).mp he)
  rw [← h', Steps.back_forward]

theorem Fits.forward (h : m.Fits s) (hx : m.Room x) (i : Axis) :
    m.link i x (s i x) := by
  obtain ⟨y, hy, hp⟩ := hx _ (step_near (m.pos x) i)
  have e : m.link i x y := ⟨hy, hp⟩
  rwa [h e]

theorem Fits.back (h : m.Fits s) (hx : m.Room x) (i : Axis) :
    m.link i (s⁻¹ i x) x :=
  (m.rev_link ..).mp (h.rev.forward hx.rev i)

theorem link.corner (h : m.link i x y) : m.corner x y := by
  refine ⟨h.1, fun j ↦ ?_⟩
  change m.pos x j ≤ m.pos y j
  rw [h.2, Pi.add_apply, basis]
  split <;> omega

theorem two_near (p : Site) {i j : Axis} (hne : i ≠ j) : Near p (p + basis i + basis j) := by
  intro k
  simp only [Pi.add_apply, basis]
  split_ifs <;> grind

theorem Fits.pair (h : m.Fits s) (hx : m.Room x) {i j : Axis} (hne : i ≠ j) :
    m.link j (s i x) (s j (s i x)) ∧ m.link i (s j x) (s i (s j x)) ∧
      s i (s j x) = s j (s i x) := by
  obtain ⟨z, hz, hp⟩ := hx _ (two_near (m.pos x) hne)
  have hi := h.forward hx i
  have hj := h.forward hx j
  have a : m.link j (s i x) z := by
    have e : m.pos z = m.pos (s i x) + basis j := by rw [hi.2, hp]
    exact ⟨m.local_edge hi.1 hz (e.symm ▸ step_near _ _), e⟩
  have b : m.link i (s j x) z := by
    have e : m.pos z = m.pos (s j x) + basis i := by rw [hj.2, hp, add_right_comm]
    exact ⟨m.local_edge hj.1 hz (e.symm ▸ step_near _ _), e⟩
  rw [h a, h b]
  exact ⟨a, b, rfl⟩

theorem Fits.commute (h : m.Fits s) (hx : m.Room x) (i j : Axis) : s i (s j x) = s j (s i x) := by
  by_cases hne : i = j
  · rw [hne]
  exact (h.pair hx hne).2.2

end TopologyByExample.FixedPointIndex.Cubical.Mesh
