/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Residues
public import TopologyByExample.Spaces.FiveLetters.Universal
public import TopologyByExample.Theorems.SwappedPair.Detector
public import TopologyByExample.Theorems.SignedLattice.Signs
import Mathlib.Algebra.Group.Pi.Lemmas

/-!
# A swapped pair of surface loops

Lift the difference of two seams to the surface group of the triple
containing 4, 0 and 2. A double transposition exchanges its factor
with a different one. The two crossing vectors have supports of
size two meeting in a singleton. The sign cocycle detects the pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.FiveLetters

open CWOctagon CWOctagon.Bridge SemidirectProduct SignedLattice

theorem conjugation_twice {g : BaseGroup} (hg : action g = flip) (n : Kernel) :
    conjugation g (conjugation g n) = n := by
  change ((tupleAut groupAction (action g) * tupleAut groupAction (action g)) n) = n
  rw [← map_mul, hg, flip_twice, map_one]
  rfl

theorem lift_kernel (g : BaseGroup) (n : Kernel) :
    (inr g * inl n : Deck) = inl (conjugation g n) * inr g := by
  rw [inl_aut, map_inv, inv_mul_cancel_right]

private def marked (a : Letter) : ZMod 2 :=
  (((if (4 : Letter) = a then 1 else 0 : ℤ) - (if (0 : Letter) = a then 1 else 0 : ℤ) : ℤ) :
    ZMod 2)

private theorem distinguishes :
    pairs marked (marked ∘ flip.symm) ≠ pairs (marked ∘ flip.symm) marked := by
  decide +kernel

private theorem marked_loop : ∃ n : SurfaceGroup, total (Pi.mulSingle chosen n) = marked := by
  obtain ⟨i, j, hi, hj⟩ := chosen_labels
  obtain ⟨n, hn⟩ := period_onto (left (left ()) : Surface) (Surface.beta i - Surface.beta j)
  refine ⟨n, funext fun a ↦ ?_⟩
  rw [total_single, contribution, hn, crossings_pair, weight, weight, hi, hj]
  rfl

theorem swapped : Nonempty (SwappedPair Deck) := by
  obtain ⟨n, hn⟩ := marked_loop
  obtain ⟨g, hg⟩ := action_rich.2
  let m : Kernel := Pi.mulSingle chosen n
  have hc : Commute m (conjugation g m) := by
    unfold m
    rw [conjugation_single, hg]
    exact Pi.mulSingle_commute chosen_moved.symm _ _
  have hm : residues (inl m) = marked := hn
  have hk : residues (inl (conjugation g m)) = marked ∘ flip.symm := by
    funext a
    change total (conjugation g m) a = _
    rw [total_conjugation', hg]
    exact congrFun hn _
  refine ⟨{
    x := inl m
    y := inl (conjugation g m)
    t := inr g
    commute := (hc.map SemidirectProduct.inl).eq
    swapLeft := lift_kernel g m
    swapRight := by rw [lift_kernel, conjugation_twice hg]
    c := sign permutation residues
    unit := sign_one_right _ _ residues_one
    cocycle := sign_cocycle _ _ residues_mul
    detect := ?_ }⟩
  rw [sign_of_trivial _ _ (permutation_inl _), sign_of_trivial _ _ (permutation_inl _), hm, hk]
  exact distinguishes

attribute [local instance] path_connected aspherical

theorem second_torsion : ∃ z : SingularHomology ℤ Space 2, z ≠ 0 ∧ 2 • z = 0 := by
  obtain ⟨d⟩ := swapped
  exact d.homology_torsion point fundamental

theorem not_torsionFree : ¬TorsionFreeHomologySpace Space := by
  obtain ⟨d⟩ := swapped
  exact d.not_torsionFreeHomology point fundamental

end TopologyByExample.FiveLetters
