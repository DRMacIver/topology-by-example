/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareMVSum
public import TopologyByExample.Spaces.CWSquareProduct

/-!
# Identifying the two coordinate axes in homology

In the first double cylinder the two axes generate the second homology
of the product independently. The other attaching map folds the two copies
onto one sphere, so its inclusion becomes an isomorphism in degree two.
Above degree two the homology of the product survives unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWSquare

open FinitePoset.DoubleCylinder Function CylinderMV CategoryTheory

variable (R : Type) [CommRing R] [Coeff R]

private theorem axes_copies (x y : SingularHomology R B 2) :
    projections R (singularHomologyMap R (continuousMap f) 2 (copies R 2 (x, y))) = (x, y) := by
  rw [copies_apply, map_add, push, push,
    show (continuousMap f).comp in₁ = axisMap₁ from rfl,
    show (continuousMap f).comp in₂ = axisMap₂ from rfl,
    map_add, projections_axis₁, projections_axis₂]
  exact Prod.ext (add_zero x) (zero_add y)

/-- The two coordinate classes give all of second homology, without relations. -/
theorem f_second : Bijective (singularHomologyMap R (continuousMap f) 2) := by
  have eq : ⇑(singularHomologyMap R (continuousMap f) 2) =
      ⇑((copies R 2).symm.trans (projections R).symm) := by
    funext z
    obtain ⟨⟨x, y⟩, rfl⟩ := (copies R 2).surjective z
    apply (projections R).injective
    rw [axes_copies, LinearEquiv.trans_apply, LinearEquiv.symm_apply_apply,
      LinearEquiv.apply_symm_apply]
  rw [eq]
  exact LinearEquiv.bijective _

private theorem vanish_copies (n : ℕ) (hn : 1 ≤ n) (hne : n ≠ 2) :
    Subsingleton (SingularHomology R E n) := by
  have := vanish R n hn hne
  exact (copies R n).symm.toEquiv.subsingleton

theorem f_injective (n : ℕ) (hn : 1 ≤ n) :
    Injective (singularHomologyMap R (continuousMap f) n) := by
  by_cases h : n = 2
  · subst n
    exact (f_second R).1
  · exact fun _ _ _ ↦ (vanish_copies R n hn h).elim _ _

/-- Second homology is carried by the copy of the double at the right end. -/
theorem right_second : Bijective (singularHomologyMap R (atRight f g) 2) :=
  right_iso R f g 1 (f_injective R 1 le_rfl) (f_second R)

/-- Above degree two all homology is carried by the product at the left end. -/
theorem left_higher (n : ℕ) (hn : 2 ≤ n) :
    Bijective (singularHomologyMap R (atLeft f g) (n + 1)) := by
  have := vanish_copies R (n + 1) (by omega) (by omega)
  have := vanish R (n + 1) (by omega) (by omega)
  exact left_iso R f g n (f_injective R n (by omega))

omit [Coeff R] in
theorem axis₁_right (x : SingularHomology R B 2) :
    singularHomologyMap R (atLeft f g) 2 (singularHomologyMap R (continuousMap axis₁) 2 x) =
    singularHomologyMap R (atRight f g) 2 x := by
  have h := CylinderMV.commute R f g 2 (singularHomologyMap R in₁ 2 x)
  rw [push R (continuousMap f), push R (continuousMap g),
    show (continuousMap g).comp in₁ = ContinuousMap.id B from rfl,
    singularHomologyMap_id, ConcreteCategory.id_apply] at h
  exact h

omit [Coeff R] in
theorem axis₂_right (x : SingularHomology R B 2) :
    singularHomologyMap R (atLeft f g) 2 (singularHomologyMap R (continuousMap axis₂) 2 x) =
    singularHomologyMap R (atRight f g) 2 x := by
  have h := CylinderMV.commute R f g 2 (singularHomologyMap R in₂ 2 x)
  rw [push R (continuousMap f), push R (continuousMap g),
    show (continuousMap g).comp in₂ = ContinuousMap.id B from rfl,
    singularHomologyMap_id, ConcreteCategory.id_apply] at h
  exact h

end TopologyByExample.CWSquare
