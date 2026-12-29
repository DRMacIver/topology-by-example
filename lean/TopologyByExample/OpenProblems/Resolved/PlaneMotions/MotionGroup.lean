/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# The group of direct Euclidean motions of the plane

We use coordinates consisting of a complex translation and a circle element.
Projection onto the rotation exhibits the group as an abelian extension of an
abelian group. Conjugation by the rotations is transitive on each sphere of
translations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PlaneMotions

open Opit2Ch38To55

/-- The motion sending a complex number w to v + qw. -/
@[ext] structure Motion where
  /-- Translation vector. -/
  v : ℂ
  /-- Rotation factor. -/
  q : Circle

/-- The coordinate pair determines the topology. -/
def coord (x : Motion) : ℂ × Circle := (x.v, x.q)

instance : TopologicalSpace Motion := TopologicalSpace.induced coord inferInstance

theorem emb : IsEmbedding coord := ⟨⟨rfl⟩, fun _ _ h ↦
    Motion.ext (congrArg Prod.fst h) (congrArg Prod.snd h)⟩

instance : T2Space Motion := emb.t2Space

theorem cont_v : Continuous Motion.v := continuous_fst.comp emb.continuous
theorem cont_q : Continuous Motion.q := continuous_snd.comp emb.continuous

instance : One Motion := ⟨⟨0, 1⟩⟩
instance : Mul Motion := ⟨fun a b ↦ ⟨a.v + (a.q : ℂ) * b.v, a.q * b.q⟩⟩
instance : Inv Motion := ⟨fun a ↦ ⟨-((a.q⁻¹ : Circle) : ℂ) * a.v, a.q⁻¹⟩⟩

@[simp] theorem v_mul (a b : Motion) : (a * b).v = a.v + (a.q : ℂ) * b.v := rfl
@[simp] theorem q_mul (a b : Motion) : (a * b).q = a.q * b.q := rfl
@[simp] theorem v_one : (1 : Motion).v = 0 := rfl
@[simp] theorem q_one : (1 : Motion).q = 1 := rfl
@[simp] theorem q_inv (a : Motion) : a⁻¹.q = a.q⁻¹ := rfl
@[simp] theorem v_inv (a : Motion) : a⁻¹.v = -((a.q⁻¹ : Circle) : ℂ) * a.v := rfl

instance : Group Motion where
  one_mul a := by apply Motion.ext <;> simp
  mul_one a := by apply Motion.ext <;> simp
  mul_assoc a b c := by apply Motion.ext <;> simp [mul_assoc, mul_add, add_assoc]
  inv_mul_cancel a := by apply Motion.ext <;> simp

theorem continuous_motion {X : Type} [TopologicalSpace X] {f : X → Motion}
    (hv : Continuous fun x ↦ (f x).v) (hq : Continuous fun x ↦ (f x).q) : Continuous f :=
  emb.continuous_iff.mpr (hv.prodMk hq)

instance : IsTopologicalGroup Motion where
  continuous_mul := by
    refine continuous_motion ?_ ((cont_q.comp continuous_fst).mul (cont_q.comp continuous_snd))
    exact (cont_v.comp continuous_fst).add
      ((continuous_subtypeVal.comp (cont_q.comp continuous_fst)).mul (cont_v.comp continuous_snd))
  continuous_inv := continuous_motion
    ((continuous_subtypeVal.comp cont_q.inv).neg.mul cont_v) cont_q.inv

/-- Translation through the vector z. -/
def shift (z : ℂ) : Motion := ⟨z, 1⟩

/-- Rotation through a unit complex number. -/
def turn (u : Circle) : Motion := ⟨0, u⟩

@[simp] theorem shift_zero : shift 0 = 1 := rfl
@[simp] theorem turn_one : turn 1 = 1 := rfl
@[simp] theorem v_shift (z : ℂ) : (shift z).v = z := rfl
@[simp] theorem q_shift (z : ℂ) : (shift z).q = 1 := rfl
@[simp] theorem v_turn (u : Circle) : (turn u).v = 0 := rfl
@[simp] theorem q_turn (u : Circle) : (turn u).q = u := rfl

theorem cont_shift : Continuous shift := continuous_motion continuous_id continuous_const
theorem cont_turn : Continuous turn := continuous_motion continuous_const continuous_id

@[simp] theorem shift_mul (z w : ℂ) : shift z * shift w = shift (z + w) := by
  apply Motion.ext <;> simp

theorem decomp (x : Motion) : shift x.v * turn x.q = x := by
  apply Motion.ext <;> simp

theorem conjugate (u : Circle) (z : ℂ) :
    turn u * shift z * (turn u)⁻¹ = shift ((u : ℂ) * z) := by
  apply Motion.ext <;> simp

theorem move (u : Circle) (z : ℂ) :
    turn u * shift z * (turn u)⁻¹ * (shift z)⁻¹ = shift (((u : ℂ) - 1) * z) := by
  rw [conjugate]
  apply Motion.ext <;> simp [sub_eq_add_neg, add_mul]

theorem solvable : IsSolvableGroup Motion := by
  let π : Motion →* Circle := ⟨⟨Motion.q, rfl⟩, fun _ _ ↦ rfl⟩
  refine ⟨2, (fun n ↦ match n with | 0 => ⊤ | 1 => π.ker | _ + 2 => ⊥),
    fun _ ↦ trivial, fun _ h ↦ h, ?_⟩
  rintro (_ | _ | n)
  · refine ⟨le_top, fun x _ y _ ↦ ?_⟩
    change π _ = 1
    simp only [map_mul, map_inv]
    rw [mul_right_comm, mul_inv_cancel_right, mul_inv_cancel]
  · refine ⟨bot_le, fun x hx y hy ↦ ?_⟩
    change x.q = 1 at hx
    change y.q = 1 at hy
    change x * y * x⁻¹ * y⁻¹ = 1
    have hc : x * y = y * x := by apply Motion.ext <;> simp [hx, hy, add_comm]
    rw [hc, mul_inv_cancel_right, mul_inv_cancel]
  · exact ⟨le_rfl, fun x hx y hy ↦ by
      change x = 1 at hx
      change y = 1 at hy
      rw [hx, hy]
      simp⟩

end TopologyByExample.OpenProblems.Resolved.PlaneMotions
