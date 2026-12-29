/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.LocalPotential

/-!
# Agreement of local potentials

Restricting a rooted patch to coordinate slices leaves a rooted
patch whenever the result is nonempty. Hence two local potentials
differ by a constant on a box-shaped overlap.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mesh

variable {α : Type*} {m : Mesh α} {s : Steps α}

open Set

variable {S : Set α} {o x y : α} {i j : Axis}

namespace Patch

variable (h : m.Patch S o)

include h in
theorem adjust (hx : x ∈ S) (I : Finset Axis) :
    ∃ y ∈ S, ∀ i, m.pos y i = if i ∈ I then m.pos o i else m.pos x i := by
  induction I using Finset.induction_on with
  | empty => exact ⟨x, hx, by simp⟩
  | @insert i I _ ih =>
    obtain ⟨y, hy, hp⟩ := ih
    refine ⟨h.move i y, h.mem i hy, fun j ↦ ?_⟩
    rw [h.position i hy]
    by_cases hji : j = i
    · subst j
      simp only [Function.update_self, Finset.mem_insert_self, ↓reduceIte]
    simp only [Function.update_of_ne hji, hp, Finset.mem_insert, hji, false_or]

/-- In the rectangle spanned by two lattice points, with each
coordinate equal to one of the corresponding two values. -/
def between (m : Mesh α) (x y z : α) : Prop :=
  ∀ i, m.pos z i = m.pos x i ∨ m.pos z i = m.pos y i

include h in
theorem restrict (hx : x ∈ S) (hy : y ∈ S) :
    ∃ r, m.Patch (S ∩ {z | between m x y z}) r := by
  let I := Finset.univ.filter (fun i ↦ m.pos x i ≠ m.pos y i)
  obtain ⟨r, hr, he⟩ := h.adjust hx I
  have hb : between m x y r := by
    intro i
    rw [he i]
    split
    · rename_i hi
      have := (Finset.mem_filter.mp hi).2
      have := m.close (h.close hx hy) i
      have := m.close (h.close hx h.root) i
      have := m.close (h.close hy h.root) i
      omega
    exact .inl rfl
  refine ⟨r, ⟨hr, hb⟩, fun _ _ hz hw ↦ h.close hz.1 hw.1, ?_⟩
  intro z hz i
  by_cases hi : i ∈ I
  · refine ⟨h.move i z, ⟨h.mem i hz.1, ?_⟩, ?_⟩
    · intro j
      rw [h.position i hz.1]
      by_cases e : j = i
      · subst j
        have ht := hb i
        rw [he i, ite_eq_left hi] at ht
        rw [Function.update_self]
        exact ht
      rw [Function.update_of_ne e]
      exact hz.2 j
    · rw [h.position _ hz.1, he i, ite_eq_left hi]
  · refine ⟨z, hz, ?_⟩
    have hi' : m.pos x i = m.pos y i := by simpa [I] using hi
    have e : m.pos z i = m.pos r i := by
      rw [he i, ite_eq_right hi]
      exact (hz.2 i).elim id (fun hz' ↦ hz'.trans hi'.symm)
    rw [← e, Function.update_eq_self]

end Patch

private theorem four (a b c d : Bit) (h : a + b = c + d) : a + c = b + d := by
  apply add_right_cancel (b := b + c)
  calc
    _ = (a + b) + (c + c) := by ac_rfl
    _ = c + d := by rw [bit_double, add_zero, h]
    _ = (b + b) + (c + d) := by rw [bit_double, zero_add]
    _ = _ := by ac_rfl

theorem Potential.agree {T : Set α} {p q : α → Bit} {f : VectorBits α}
    (hp : m.Potential S f p) (hq : m.Potential T f q)
    (hs : m.Patch S o) (hx : x ∈ S) (hy : y ∈ S)
    (h : ∀ z ∈ S, Patch.between m x y z → z ∈ T) :
    p x + p y = q x + q y := by
  obtain ⟨_, hr⟩ := hs.restrict hx hy
  have e : p x + q x = p y + q y := by
    refine hr.constant_on (fun z ↦ p z + q z) ?_ ⟨hx, fun _ ↦ Or.inl rfl⟩
      ⟨hy, fun _ ↦ Or.inr rfl⟩
    intro i z w hz hw he
    have ht := (hp hz.1 hw.1 he).symm.trans (hq (h _ hz.1 hz.2) (h _ hw.1 hw.2) he)
    exact four _ _ _ _ ht
  exact four _ _ _ _ e

end TopologyByExample.FixedPointIndex.Cubical.Mesh
