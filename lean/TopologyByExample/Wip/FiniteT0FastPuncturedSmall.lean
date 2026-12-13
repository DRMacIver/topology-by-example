/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastPunctured
import TopologyByExample.Slices.FiniteT0.DismantleCode
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The reduced double cylinder of the two axes

With the Higman factors removed, the two attaching maps just project
onto the remaining circle coordinates. The resulting fifteen-point
space dismantles to a point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder.Punctured

/-- Project the axes to the first coordinate. -/
@[expose] def fst : W →o Circle := ⟨fun x ↦ x.val.1, fun _ _ h ↦ h.1⟩
/-- Project the axes to the second coordinate. -/
@[expose] def snd : W →o Circle := ⟨fun x ↦ x.val.2, fun _ _ h ↦ h.2⟩

/-- The double cylinder of the two projections. -/
abbrev Small := DoubleCylinder snd fst

private def code : Code :=
  ⟨[1, 2, 7, 11, 16, 32, 112, 176, 273, 545, 1905, 2993, 4114, 12567, 20763],
    by decide +kernel⟩

private theorem dismantles : ContractibleSpace code.Space := by
  let ups := [28429, 28686, 8196, 16392, 32208, 3808, 1088, 2176, 27904, 3584, 1024,
    2048, 28672, 8192, 16384]
  let steps := [(2, 13), (3, 14), (1, 12), (6, 10), (7, 11), (5, 9), (9, 0), (0, 8),
    (8, 4), (10, 4), (11, 4), (4, 12), (13, 12), (12, 14)]
  let q : code.Space := ⟨14, by decide⟩
  have h := Code.dismantles_univ (c := code) (ups := ups) (l := steps) (t := 2 ^ q.val)
    (by decide +kernel) (by decide +kernel)
  rw [Code.maskSet_two_pow] at h
  exact contractibleSpace_of_dismantles h

private instance : Fintype W := by
  unfold W PerfectWedge.axes
  exact Subtype.fintype _

private def idx (a : W) : ℕ :=
  if a.val.2 = o then 8 + a.val.1.val else 11 + a.val.2.val

private def number : Small → code.Space
  | left x => ⟨x.val, Nat.lt_trans x.lt (by decide : Pi1Cert.Examples.circle4Code.n < code.n)⟩
  | right x => ⟨4 + x.val, (show ∀ j : Circle, 4 + j.val < code.n by decide +kernel) x⟩
  | mid w => ⟨idx w, (show ∀ j, idx j < code.n by decide +kernel) w⟩

private theorem reflects (x y : Small) : number x ≤ number y ↔ x ≤ y := by
  cases x <;> cases y <;>
    simp only [show ∀ a b : Small, a ≤ b ↔ rel a b from fun _ _ ↦ Iff.rfl, rel] <;>
    decide +revert +kernel

private def order : Small ≃o code.Space := by
  have surj : Function.Surjective number := by
    intro i
    have h : ∀ j : code.Space, (∃ x, number (left x) = j) ∨
        (∃ x, number (right x) = j) ∨ ∃ a, number (mid a) = j := by decide +kernel
    rcases h i with ⟨x, hx⟩ | ⟨x, hx⟩ | ⟨a, ha⟩
    · exact ⟨_, hx⟩
    · exact ⟨_, hx⟩
    · exact ⟨_, ha⟩
  have inj : Function.Injective number := fun x y e ↦
    le_antisymm ((reflects x y).mp e.le) ((reflects y x).mp e.ge)
  exact ⟨Equiv.ofBijective number ⟨inj, surj⟩, reflects _ _⟩

theorem small_contractible : ContractibleSpace Small :=
  (Homeomorph.contractibleSpace_iff (homeomorphOfOrderIso order)).mpr dismantles

assert_standard_axioms small_contractible

end TopologyByExample.FinitePoset.DoubleCylinder.Punctured
