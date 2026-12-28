/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.SolenoidFiber
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# The solenoid with reflections

Adjoining a reflection makes every nonzero rotation detectable by a
commutator in the rotation group. The compact group obtained in this
way will be used independently in each coordinate.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Solenoid

open scoped commutatorElement

/-- Negate the second argument exactly when the bit is set. -/
def signed {E : Type} [Neg E] (b : Bool) (e : E) : E := if b then -e else e

/-- The semidirect product of the solenoid by inversion. -/
structure W where
  /-- Rotation. -/
  a : A
  /-- Reflection bit. -/
  s : Bool

instance : Mul W := ⟨fun x y ↦ ⟨x.a + signed x.s y.a, x.s ^^ y.s⟩⟩
instance : One W := ⟨⟨0, false⟩⟩
instance : Inv W := ⟨fun x ↦ ⟨-signed x.s x.a, x.s⟩⟩

theorem mul_mk (x y : W) : x * y = ⟨x.a + signed x.s y.a, x.s ^^ y.s⟩ := rfl
theorem one_mk : (1 : W) = ⟨0, false⟩ := rfl
theorem inv_mk (x : W) : x⁻¹ = ⟨-signed x.s x.a, x.s⟩ := rfl

instance : Group W where
  mul_assoc x y z := by
    rcases x with ⟨a, _ | _⟩ <;> rcases y with ⟨b, _ | _⟩ <;>
      rcases z with ⟨c, _ | _⟩ <;> simp [mul_mk, signed, add_assoc, add_comm, add_left_comm]
  one_mul x := by cases x; simp [mul_mk, one_mk, signed]
  mul_one x := by rcases x with ⟨a, _ | _⟩ <;> simp [mul_mk, one_mk, signed]
  inv_mul_cancel x := by simp [mul_mk, one_mk, inv_mk]

/-- Product coordinates on the compact group. -/
def coord (w : W) := (w.a, w.s)

instance : TopologicalSpace W := .induced coord inferInstance

theorem emb : IsEmbedding coord := by
  refine ⟨⟨rfl⟩, ?_⟩
  rintro ⟨a, b⟩ ⟨c, d⟩ h
  exact W.mk.injEq .. |>.mpr (Prod.mk.inj h)

instance : T2Space W := emb.t2Space

theorem cont_a : Continuous W.a := continuous_fst.comp emb.continuous
theorem cont_s : Continuous W.s := continuous_snd.comp emb.continuous

theorem cont_mk {X : Type} [TopologicalSpace X] {a : X → A} {b : X → Bool}
    (ha : Continuous a) (hb : Continuous b) : Continuous fun x ↦ W.mk (a x) (b x) :=
  emb.continuous_iff.mpr (ha.prodMk hb)

instance : CompactSpace W := by
  have h : Surjective (fun p : A × Bool ↦ W.mk p.1 p.2) := fun w ↦ ⟨coord w, rfl⟩
  exact h.compactSpace (cont_mk continuous_fst continuous_snd)

private theorem cont_signed {X : Type} [TopologicalSpace X] {b : X → Bool} {a : X → A}
    (hb : Continuous b) (ha : Continuous a) : Continuous fun x ↦ signed (b x) (a x) := by
  have h : Continuous (fun p : Bool × A ↦ signed p.1 p.2) := by
    apply continuous_prod_of_discrete_left.mpr
    rintro (_ | _)
    · exact continuous_id
    · exact continuous_id.neg
  exact h.comp (hb.prodMk ha)

instance : IsTopologicalGroup W where
  continuous_mul := by
    simp only [mul_mk]
    have h : Continuous (fun p : Bool × Bool ↦ p.1 ^^ p.2) := continuous_of_discreteTopology
    exact cont_mk ((cont_a.comp continuous_fst).add (cont_signed
      (cont_s.comp continuous_fst) (cont_a.comp continuous_snd))) (h.comp
        ((cont_s.comp continuous_fst).prodMk (cont_s.comp continuous_snd)))
  continuous_inv := by
    simp only [inv_mk]
    exact cont_mk (cont_signed cont_s cont_a).neg cont_s

/-- Pure rotations. -/
def rot : A → W := fun a ↦ ⟨a, false⟩

/-- The standard reflection. -/
def reflW : W := ⟨0, true⟩

theorem rot_zero : rot 0 = 1 := rfl
theorem rot_add (a b : A) : rot (a + b) = rot a * rot b := rfl
theorem rot_neg (a : A) : rot (-a) = (rot a)⁻¹ := rfl
theorem rot_cont : Continuous rot := cont_mk continuous_id continuous_const
theorem rot_ne {a : A} (ha : a ≠ 0) : rot a ≠ 1 := fun e ↦ ha (congrArg W.a e)

theorem comm_refl (w : W) : ⁅w, reflW⁆ = rot (2 • w.a) := by
  rcases w with ⟨a, _ | _⟩ <;>
    simp [commutatorElement_def, rot, reflW, mul_mk, inv_mk, signed, two_smul]

theorem comm_rot (w : W) (h : w.s = true) (a : A) : ⁅w, rot a⁆ = rot (-(2 • a)) := by
  simp [commutatorElement_def, rot, mul_mk, inv_mk, signed, two_smul, h]

end TopologyByExample.OpenProblems.Resolved.Solenoid
