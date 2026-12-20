/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyProfiniteDiagram

/-!
# The regular action on compact networks for profinite groups

Left translations act on the ordinary vertices and fix the additional
ones. They do not change the label of an arrow or its square coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact.Profinite

variable (G : Type) (n : ℕ) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [T2Space G] [TotallyDisconnectedSpace G] [SecondCountableTopology G]

/-- A left translation on the group extended by the identity on extra vertices. -/
def slide (a : G) : Base G n ≃ₜ Base G n :=
  (Homeomorph.mulLeft a).sumCongr (Homeomorph.refl _)

section

omit [CompactSpace G] [T2Space G] [TotallyDisconnectedSpace G] [SecondCountableTopology G]

theorem slide_inl (a x : G) :
    slide G n a (.inl x) = .inl (a * x) := rfl

theorem slide_inr (a : G) (x : Fin n) :
    slide G n a (.inr x) = .inr x := rfl

theorem slide_label (a : G) (x y : Base G n) :
    label G n (slide G n a x) (slide G n a y) = label G n x y := by
  cases x <;> cases y <;> simp [label, tag, mask, value, slide_inl, slide_inr, mul_assoc]

end

/-- The same translation acts at both ends of every arrow. -/
def symmetry (a : G) : (diagram G n).Symmetry where
  nodes := slide G n a
  edges := (slide G n a).prodCongr ((slide G n a).prodCongr (Homeomorph.refl _))
  inc i _ := by cases i <;> rfl
  label e := congrArg (fun t ↦ height (encode G n t, e.2.2)) (slide_label G n a e.1 e.2.1)

/-- The induced homeomorphism of the network. -/
def shift (a : G) := (symmetry G n a).act

theorem shift_vertex (a : G) (i : Bool) (b : Base G n) :
    shift G n a ((diagram G n).vertex i b) =
      (diagram G n).vertex i (slide G n a b) := rfl

theorem shift_put (a : G) (b c : Base G n) (s : Bits) (x : RigidSquare) :
    shift G n a ((diagram G n).put (b, c, s) x) =
      (diagram G n).put (slide G n a b, slide G n a c, s) x :=
  (symmetry G n a).act_put (b, c, s) x

theorem shift_injective : Injective (shift G n) := by
  intro a b he
  have hh := DFunLike.congr_fun he ((diagram G n).vertex false (.inl 1))
  have ht : a * 1 = b * 1 := Sum.inl.inj ((diagram G n).vertex_injective _ hh)
  rwa [mul_one, mul_one] at ht

theorem shift_mul (a b : G) : shift G n (a * b) = (shift G n b).trans (shift G n a) := by
  have hm (x : Base G n) : slide G n (a * b) x = slide G n a (slide G n b x) := by
    cases x <;> simp [slide_inl, slide_inr, mul_assoc]
  apply Homeomorph.ext
  intro z
  obtain ⟨⟨⟨x, y, j⟩, t⟩, rfl⟩ := (diagram G n).surj z
  rw [Diagram.pack, Homeomorph.trans_apply, shift_put, shift_put, shift_put, hm, hm]

theorem shift_one : shift G n 1 = Homeomorph.refl _ := by
  have ho (x : Base G n) : slide G n 1 x = x := by
    cases x <;> simp [slide_inl, slide_inr]
  apply Homeomorph.ext
  intro z
  obtain ⟨⟨⟨x, y, j⟩, t⟩, rfl⟩ := (diagram G n).surj z
  rw [Diagram.pack, shift_put, ho, ho]
  rfl

theorem shift_pow (g : G) (k : ℕ) (x : Space G n) :
    shift G n (g ^ k) x = (shift G n g : Space G n → Space G n)^[k] x := by
  induction k with
  | zero => rw [pow_zero, shift_one, iterate_zero_apply]; rfl
  | succ k ih => rw [pow_succ', shift_mul, Homeomorph.trans_apply, ih, iterate_succ_apply']

end TopologyByExample.Cayley.Compact.Profinite
