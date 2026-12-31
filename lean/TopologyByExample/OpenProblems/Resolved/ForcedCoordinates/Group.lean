/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic

/-!
# An abstract permutation group with countable observations

The observation at i records both the sum of all coefficients of a word
and its restriction through i. In each of the resulting countable sets
we put a three-point fiber over every observation. We allow translations
of the observations together with arbitrary permutations between the fibers.
An independent product of three-point permutation groups supplies the tests
for real factorization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ForcedCoordinates

/-- Finitely supported integer words. -/
abbrev V := OmegaOne →₀ ℤ
/-- The countable group of observations at i. -/
abbrev D (i : OmegaOne) := ℤ × (↥(Iic i) →₀ ℤ)
/-- The set acted upon at i. -/
abbrev Z (i : OmegaOne) := D i × Fin 3
/-- A three-point permutation group. -/
abbrev S := Equiv.Perm (Fin 3)

theorem countable_D (i : OmegaOne) : Countable (D i) := by
  have : Countable (Iic i) := (OmegaOne.countable_Iic i).to_subtype
  infer_instance

/-- Total coefficient of a word. -/
def total : V →+ ℤ := Finsupp.liftAddHom fun _ ↦ AddMonoidHom.id ℤ

/-- A countable quotient retaining an initial segment and the total. -/
def readAt (i : OmegaOne) : V →+ D i :=
  total.prod (Finsupp.comapDomain.addMonoidHom (Subtype.val_injective (p := (· ∈ Iic i))))

theorem readAt_apply (i : OmegaOne) (v : V) (j : Iic i) :
    (readAt i v).2 j = v j.val := rfl

/-- Permutations shifting the first coordinates according to one common word. -/
def shifts : Subgroup (∀ i, Equiv.Perm (Z i)) where
  carrier := {g | ∃ v : V, ∀ i (z : Z i), (g i z).1 = readAt i v + z.1}
  one_mem' := ⟨0, by simp⟩
  mul_mem' := by
    rintro g h ⟨v, hv⟩ ⟨w, hw⟩
    refine ⟨v + w, fun i z ↦ ?_⟩
    rw [Pi.mul_apply, Equiv.Perm.mul_apply, hv, hw, map_add, add_assoc]
  inv_mem' := by
    rintro g ⟨v, hv⟩
    refine ⟨-v, fun i z ↦ ?_⟩
    rw [map_neg, eq_neg_add_iff_add_eq, ← hv]
    simp

/-- The group in the counterexample. -/
abbrev G := ↥shifts × (OmegaOne → S)

/-- The word acting on the first coordinates. -/
def word (g : G) : V := Classical.choose g.1.property

theorem acts (g : G) (i : OmegaOne) (z : Z i) :
    (g.1.val i z).1 = readAt i (word g) + z.1 :=
  Classical.choose_spec g.1.property i z

theorem word_at (g : G) (i : OmegaOne) :
    readAt i (word g) = (g.1.val i (0, 0)).1 := by rw [acts, add_zero]

theorem word_mul (g h : G) (i : OmegaOne) :
    readAt i (word (g * h)) = readAt i (word g) + readAt i (word h) := by
  rw [word_at]
  change (g.1.val i (h.1.val i (0, 0))).1 = _
  rw [acts, acts, add_zero]

/-- Shift the first coordinates and leave all labels unchanged. -/
def translate (v : V) : G :=
  (⟨fun i ↦ (Equiv.addLeft (readAt i v)).prodCongr (Equiv.refl _), v, fun _ _ ↦ rfl⟩, 1)

theorem word_translate (v : V) : word (translate v) = v := by
  ext i
  have h : readAt i (word (translate v)) = readAt i v := by
    rw [word_at]
    exact add_zero _
  exact congrArg (fun z : D i ↦ z.2 ⟨i, mem_Iic.mpr (le_refl i)⟩) h

end TopologyByExample.OpenProblems.Resolved.ForcedCoordinates
