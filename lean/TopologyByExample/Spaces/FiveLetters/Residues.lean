/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Bundle
public import TopologyByExample.Spaces.FiveLetters.Weights
public import Mathlib.Data.ZMod.Basic

/-!
# Residues of annular crossings on the five letters

Each annulus has a letter. Count its crossings modulo two, then
sum over all factors with the same letter. This homomorphism on
the product of the surface groups is equivariant for monodromy,
so the split extension acts by affine permutations of the residues.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Equiv

namespace TopologyByExample.FiveLetters

open CWOctagon SemidirectProduct

/-- Weights for counting crossings with the given letter. -/
def weight (s : Triple) (a : Letter) (i : Fin 3) : ℤ := if label s i = a then 1 else 0

theorem weight_shuffle (s : Triple) (a : Letter) (g : Perm Letter) :
    weight (blocks g s) (g a) ∘ shuffle g s = weight s a := by
  funext i
  simp [weight, label_shuffle]

/-- The mod-two contribution from one surface. -/
def contribution (s : Triple) (n : SurfaceGroup) (a : Letter) : ZMod 2 :=
  (crossings (weight s a) (period n) : ℤ)

theorem contribution_one (s : Triple) (a : Letter) : contribution s 1 a = 0 := by
  rw [contribution, period_one, map_zero, Int.cast_zero]

theorem contribution_mul (s : Triple) (n m : SurfaceGroup) (a : Letter) :
    contribution s (n * m) a = contribution s n a + contribution s m a := by
  simp only [contribution, period_mul, map_add, Int.cast_add]

theorem contribution_change (s : Triple) (n : SurfaceGroup) (a : Letter) (g : Perm Letter) :
    contribution (blocks g s) (groupAction (shuffle g s) n) (g a) =
      contribution s n a := by
  rw [contribution, period_action, crossings_change, weight_shuffle]
  rfl

/-- The sum of mod-two contributions from the ten factors. -/
def total (n : Kernel) (a : Letter) : ZMod 2 := ∑ s : Triple, contribution s (n s) a

theorem total_one : total 1 = 0 := by
  funext a
  simp [total, contribution_one]

theorem total_mul (n m : Kernel) (a : Letter) :
    total (n * m) a = total n a + total m a := by
  simp only [total, Pi.mul_apply, contribution_mul, Finset.sum_add_distrib]

theorem total_single (s : Triple) (n : SurfaceGroup) (a : Letter) :
    total (Pi.mulSingle s n) a = contribution s n a := by
  unfold total
  rw [Finset.sum_eq_single s, Pi.mulSingle_eq_same]
  · intro t _ ht
    rw [Pi.mulSingle_eq_of_ne ht, contribution_one]
  · simp

theorem total_conjugation (g : BaseGroup) (n : Kernel) (a : Letter) :
    total (conjugation g n) (action g a) = total n a := by
  unfold total
  rw [← Equiv.sum_comp (blocks (action g))]
  simp only [conjugation_apply, contribution_change]

theorem total_conjugation' (g : BaseGroup) (n : Kernel) (a : Letter) :
    total (conjugation g n) a = total n ((action g).symm a) := by
  rw [← total_conjugation g n, Equiv.apply_symm_apply]

/-- Linear part of the affine action on the residues. -/
def permutation : Deck →* Perm Letter := action.comp rightHom

theorem permutation_inl (n : Kernel) : permutation (inl n) = 1 := map_one action

/-- Translation part of the affine action on the residues. -/
def residues (g : Deck) : Letter → ZMod 2 := total g.left

theorem residues_one : residues 1 = 0 := total_one

theorem residues_mul (g h : Deck) :
    residues (g * h) = residues g + residues h ∘ (permutation g).symm := by
  funext a
  change total (g.left * conjugation g.right h.left) a = _
  rw [total_mul, total_conjugation']
  rfl

end TopologyByExample.FiveLetters
