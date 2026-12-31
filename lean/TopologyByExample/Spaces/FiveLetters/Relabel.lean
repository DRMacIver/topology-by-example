/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Surface

/-!
# Permutations of the three annuli

A permutation of the three graph edges carries each cuff to another
cuff. On the two semicircles it acts by the induced permutation of
the two remaining edges. In particular it fixes the zero angle and
so permutes the radial seams of the surface.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters

open CWOctagon CWOctagon.Bridge CWOctagon.Parallel

variable (g h : Perm (Fin 3))

/-- Position of a semicircle in the image cuff. -/
def bit (i : Fin 3) (b : Bool) : Bool :=
  decide (g (next i b) = next (g i) true)

theorem next_bit (i : Fin 3) (b : Bool) :
    next (g i) (bit g i b) = g (next i b) := by
  have ha : ∀ i j : Fin 3, j ≠ i → next i (decide (j = next i true)) = j := by decide
  have hb : ∀ (i : Fin 3) (b : Bool), next i b ≠ i := by decide
  exact ha _ _ (g.injective.ne (hb i b))

theorem bit_mul (i : Fin 3) (b : Bool) :
    bit (g * h) i b = bit g (h i) (bit h i b) := by
  apply next_injective ((g * h) i)
  rw [next_bit, Perm.mul_apply, Perm.mul_apply, next_bit, next_bit]

theorem bit_one (i : Fin 3) (b : Bool) : bit 1 i b = b :=
  next_injective i (next_bit 1 i b)

/-- Relabel one angular coordinate. -/
def changeAngle (i : Fin 3) : C(Turn, Turn) :=
  angle.toContinuousMap.comp ((relabel (bit g i)).comp angle.symm.toContinuousMap)

theorem changeAngle_edge (i : Fin 3) (b : Bool) (t : I) :
    changeAngle g i (angle (edge Bool b t)) = angle (edge Bool (bit g i b) t) := by
  change angle (relabel _ (angle.symm (angle _))) = _
  rw [Homeomorph.symm_apply_apply, relabel_edge]

theorem changeAngle_zero (i : Fin 3) : changeAngle g i 0 = 0 := by
  rw [← angle_first]
  change angle (relabel _ (angle.symm (angle _))) = _
  rw [Homeomorph.symm_apply_apply]
  rfl

theorem changeAngle_mul (i : Fin 3) (x : Turn) :
    changeAngle (g * h) i x = changeAngle g (h i) (changeAngle h i x) := by
  obtain ⟨y, rfl⟩ := angle.surjective x
  obtain ⟨b, t, rfl⟩ := cases_edge _ y
  rw [changeAngle_edge, changeAngle_edge, changeAngle_edge, bit_mul]

theorem changeAngle_one (i : Fin 3) (x : Turn) : changeAngle 1 i x = x := by
  obtain ⟨y, rfl⟩ := angle.surjective x
  obtain ⟨b, t, rfl⟩ := cases_edge _ y
  rw [changeAngle_edge, bit_one]

/-- Relabel the annuli and their angular coordinates. -/
def changeCuffs : C(Cuffs, Cuffs) :=
  collect fun i ↦ (summand (fun _ : Fin 3 ↦ Turn) (g i)).comp (changeAngle g i)

theorem changeCuffs_apply (i : Fin 3) (x : Turn) :
    changeCuffs g ⟨i, x⟩ = ⟨g i, changeAngle g i x⟩ := rfl

theorem changeCuffs_mul (a : Cuffs) :
    changeCuffs (g * h) a = changeCuffs g (changeCuffs h a) := by
  obtain ⟨i, x⟩ := a
  rw [changeCuffs_apply, changeCuffs_apply, changeCuffs_apply, changeAngle_mul, Perm.mul_apply]

theorem changeCuffs_one (a : Cuffs) : changeCuffs 1 a = a := by
  obtain ⟨i, x⟩ := a
  rw [changeCuffs_apply, changeAngle_one, Perm.one_apply]

theorem changeCuffs_attach (a : Cuffs) :
    relabel g (attach a) = attach (changeCuffs g a) := by
  obtain ⟨i, x⟩ := a
  obtain ⟨y, rfl⟩ := angle.surjective x
  obtain ⟨b, t, rfl⟩ := cases_edge _ y
  rw [changeCuffs_apply, attach, collect_apply, collect_apply, changeAngle_edge,
    gamma_angle, gamma_angle, cuff, cuff, relabel_edge, relabel_edge, relabel_edge,
    next_bit]

theorem changeCuffs_degree (a : Cuffs) : cuffLevel (changeCuffs g a) = cuffLevel a := by
  rw [← attach_level, ← changeCuffs_attach, relabel_dim, attach_level]

end TopologyByExample.FiveLetters
