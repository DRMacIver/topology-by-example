/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileTables
public import TopologyByExample.Spaces.SharedPeak

/-!
# Crown, pseudocircle and finite powers of the Sierpiński space

The crown and the pseudocircle have the same two-level order. In
the Sierpiński cube the single-coordinate true assignments form an
antichain of three points. The three chains extend these in cyclic
order by adjoining a second true coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

namespace Examples

private theorem crown_iff (x y : FourPointCrown) :
    x ⤳ y ↔ x = y ∨ (y.top = false ∧ x.top = true) := by
  rw [specializes_iff_forall_open]
  constructor
  · intro h
    let U := {z : FourPointCrown | z = y ∨ (y.top = false ∧ z.top = true)}
    have ho : IsOpen U := by
      rintro z (rfl | ⟨_, hz⟩) h w hw
      · exact Or.inr ⟨h, hw⟩
      · exact (Bool.false_ne_true (h.symm.trans hz)).elim
    exact h U ho (Or.inl rfl)
  · rintro (rfl | ⟨hy, hx⟩) V hv h
    · exact h
    · exact hv y h hy x hx

private def crown : Table (Bool × Bool) FourPointCrown where
  point := ⟨fun i ↦ ⟨i.1, i.2⟩, fun x ↦ (x.top, x.side), fun _ ↦ rfl, fun _ ↦ rfl⟩
  rel i j := decide (i = j ∨ (j.1 = false ∧ i.1 = true))
  spec i j := by
    rw [crown_iff, decide_eq_true_eq]
    exact or_congr (by simp [FourPointCrown.mk.injEq, Prod.ext_iff]) Iff.rfl

theorem fourPointCrown : Profile FourPointCrown 4 4 2 2 2 2 := by
  have := FourPointCrown.t0Space
  exact crown.profile_t0 ![(true, false), (true, true)] ![(false, false), (false, true)]
    ![(true, false), (true, true)] (fun i ↦ if i.2 then 1 else 0) (by decide +kernel)

private def circle : Table Pseudocircle Pseudocircle where
  point := Equiv.refl _
  rel x y := decide (y ≤ x)
  spec _ _ := Topology.IsUpperSet.specializes_iff_le.trans decide_eq_true_iff.symm

theorem pseudocircle : Profile Pseudocircle 4 4 2 2 2 2 :=
  circle.profile_t0 ![.b₀, .b₁] ![.a₀, .a₁] ![.a₀, .a₁]
    (fun | .b₀ | .a₀ => 0 | .b₁ | .a₁ => 1) (by decide +kernel)

private def square : Table (Bool × Bool) (Prop × Prop) where
  point := Equiv.prodCongr Table.sierpinski.point Table.sierpinski.point
  rel i j := Table.sierpinski.rel i.1 j.1 && Table.sierpinski.rel i.2 j.2
  spec i j := specializes_prod.trans ((and_congr (Table.sierpinski.spec i.1 j.1)
    (Table.sierpinski.spec i.2 j.2)).trans (by simp [Bool.and_eq_true]))

theorem sierpinskiSquare : Profile (Prop × Prop) 4 4 1 1 2 1 :=
  square.profile_t0 ![(true, true)] ![(false, false)] ![(false, true), (true, false)]
    (fun i ↦ if i = (false, true) then 1 else 0) (by decide +kernel)

private def cube : Table (Fin 3 → Bool) SierpinskiCube where
  point := Equiv.arrowCongr (Equiv.refl _) Table.sierpinski.point
  rel x y := decide (∀ i, Table.sierpinski.rel (x i) (y i) = true)
  spec x y := by
    rw [specializes_pi, decide_eq_true_eq]
    exact forall_congr' fun i ↦ Table.sierpinski.spec (x i) (y i)

private def cubeChain (x : Fin 3 → Bool) : Fin 3 :=
  if x 2 then
    if x 1 then (if x 0 then 0 else 1) else 2
  else if x 1 && !x 0 then 1 else 0

theorem sierpinskiCube : Profile SierpinskiCube 8 8 1 1 3 1 :=
  cube.profile_t0 ![fun _ ↦ true] ![fun _ ↦ false]
    (fun i j ↦ decide (i = j)) cubeChain (by decide +kernel)

private def sharedPeakTable : Table (Fin 5) SharedPeak.Two where
  point :=
    { toFun
        | ⟨0, _⟩ => .base false
        | ⟨1, _⟩ => .base true
        | ⟨2, _⟩ => .leaf false
        | ⟨3, _⟩ => .leaf true
        | ⟨4, _⟩ => .peak
      invFun
        | .base false => 0
        | .base true => 1
        | .leaf false => 2
        | .leaf true => 3
        | .peak => 4
      left_inv := by intro i; fin_cases i <;> rfl
      right_inv := by intro x; rcases x with b | b | _ <;> first | (cases b <;> rfl) | rfl }
  rel i j := decide (i = j ∨ (j = 0 ∧ (i = 2 ∨ i = 4)) ∨ (j = 1 ∧ (i = 3 ∨ i = 4)))
  spec i j := by
    rw [Topology.IsUpperSet.specializes_iff_le]
    fin_cases i <;> fin_cases j <;> simp [LE.le, SharedPeak.below]

/-- The unfloored cardinal profile of the five-point shared-peak crown. -/
theorem sharedPeakTwo : Profile SharedPeak.Two 5 5 3 2 3 2 := by
  have : T0Space SharedPeak.Two := Topology.IsUpperSet.t0Space
  exact sharedPeakTable.profile_t0 ![2, 3, 4] ![0, 1] ![2, 3, 4] ![0, 1, 0, 1, 2]
    (by decide +kernel)

end Examples

end TopologyByExample.Cardinals.Unfloored
