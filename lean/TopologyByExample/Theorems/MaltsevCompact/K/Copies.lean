/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Projectors

/-!
# Finite direct sums of equivariant projectors

Bundles in one ambient representation can be added using finitely many
coordinates. Splitting this block projector into its separate slots
computes the class as the sum of the input classes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open ContinuousLinearMap

variable {G : Type} [Group G] {X Y Z : Base G}

/-- A finite indexed sum of copies of a representation. -/
abbrev Rep.copies (V : Rep G) (ι : Type) [Fintype ι] : Rep G where
  carrier := ι → V
  act g := ContinuousLinearMap.piMap (fun _ ↦ V.act g)
  unit v := funext fun i ↦ V.unit (v i)
  mul g h v := funext fun i ↦ V.mul g h (v i)

namespace Projector

variable {V : Rep G} {ι : Type} [Fintype ι]

/-- Block sum on a family with common ambient representation. -/
def block (P : ι → Projector X V) : Projector X (V.copies ι) where
  p x := ContinuousLinearMap.piMap fun i ↦ (P i).p x
  cont := continuous_clm_apply.mpr fun _ ↦ continuous_pi fun i ↦
    (P i).cont.clm_apply continuous_const
  idem x v := funext fun i ↦ (P i).idem x (v i)
  equiv g x v := funext fun i ↦ (P i).equiv g x (v i)

theorem block_apply (P : ι → Projector X V) (x : X) (v : ι → V) (i : ι) :
    (block P).p x v i = (P i).p x (v i) := rfl

variable [DecidableEq ι]

/-- A projector supported in one coordinate. -/
def slot (i : ι) (P : Projector X V) : Projector X (V.copies ι) :=
  block (fun j ↦ if j = i then P else zero X V)

theorem slot_apply (i : ι) (P : Projector X V) (x : X) (v : ι → V) (j : ι) :
    (slot i P).p x v j = if j = i then P.p x (v j) else 0 := by
  rw [slot, block_apply]
  by_cases h : j = i <;> simp [h, zero]

theorem slot_iso (i : ι) (P : Projector X V) : (slot i P).bundle.Iso P.bundle := by
  let f : (slot i P).bundle.Arrow P.bundle := {
    a _ := proj i
    cont := continuous_const
    maps x v h := by
      have e : (slot i P).p x v i = v i := congrFun h i
      rw [slot_apply, ite_eq_left rfl] at e
      exact e
    equiv _ _ _ _ := rfl }
  let r : P.bundle.Arrow (slot i P).bundle := {
    a _ := single ℂ (fun _ ↦ V) i
    cont := continuous_const
    maps x v h := by
      change P.p x v = v at h
      funext j
      change (slot i P).p x (Pi.single i v) j = (Pi.single i v : ι → V) j
      rw [slot_apply]
      by_cases hj : j = i <;> simp [hj, h]
    equiv g x v _ := by
      funext j
      change (Pi.single i (V.act g v) : ι → V) j = V.act g ((Pi.single i v : ι → V) j)
      by_cases hj : j = i <;> simp [hj] }
  refine ⟨f,r,?_,?_⟩
  case refine_2 =>
    intro x v _
    change (Pi.single i v : ι → V) i = v
    simp
  intro x v h
  funext j
  change (Pi.single i (v i) : ι → V) j = v j
  have e : (slot i P).p x v j = v j := congrFun h j
  by_cases hj : j = i
  · simp [hj]
  · rw [slot_apply, ite_eq_right hj] at e
    simpa [hj] using e

theorem slots_apart {i j : ι} (h : i ≠ j) (P Q : Projector X V) :
    (slot i P).Apart (slot j Q) := by
  intro x v
  constructor <;> funext k
  · rw [slot_apply,slot_apply]
    split
    · subst k
      rw [ite_eq_right h,map_zero]
      rfl
    · rfl
  · rw [slot_apply,slot_apply]
    split
    · subst k
      rw [ite_eq_right h.symm,map_zero]
      rfl
    · rfl

omit [DecidableEq ι] in
theorem block_k (P : ι → Projector X V) : k (block P).bundle = ∑ i, k (P i).bundle := by
  classical
  refine ((block P).k_eq_sum (fun i ↦ slot i (P i)) Finset.univ
    (fun _ _ _ _ h ↦ slots_apart h _ _) ?_).trans
      (Finset.sum_congr rfl fun i _ ↦ (slot_iso i (P i)).eq)
  intro x v
  funext i
  rw [block_apply,Finset.sum_apply, Finset.sum_eq_single i]
  · rw [slot_apply, ite_eq_left rfl]
  · intro j _ h
    rw [slot_apply, ite_eq_right (Ne.symm h)]
  · simp

end Projector

end TopologyByExample.MaltsevCompact.K
