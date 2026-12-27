/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Fourier
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar

/-!
# An auxiliary finite cyclic action

A standard character of the multiplicative copy of a finite cyclic
group gives all weights on the second factor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

/-- A cyclic group of order m written multiplicatively. -/
abbrev Cyc (m : ℕ) := Multiplicative (ZMod m)

namespace Cyc

variable {m : ℕ} [NeZero m]

/-- The distinguished generator. -/
def gen (m : ℕ) : Cyc m := Multiplicative.ofAdd 1

/-- The standard character. -/
def phase (m : ℕ) [NeZero m] : Cyc m →* Circle := ZMod.toCircle.toMonoidHom

theorem injective : Injective (phase m) := fun _ _ h ↦
  Multiplicative.toAdd.injective (ZMod.injective_toCircle h)

theorem power (d : Cyc m) : phase m d ^ m = 1 := by
  change ZMod.toCircle d.toAdd ^ m = 1
  rw [← AddChar.map_nsmul_eq_pow]
  simp

theorem distinguishes {i j : ℕ} (hi : i < m) (hj : j < m)
    (h : phase m (gen m) ^ i = phase m (gen m) ^ j) : i = j := by
  change ZMod.toCircle (1 : ZMod m) ^ i = ZMod.toCircle (1 : ZMod m) ^ j at h
  rw [← AddChar.map_nsmul_eq_pow, ← AddChar.map_nsmul_eq_pow] at h
  have he : (i : ZMod m) = (j : ZMod m) := by simpa using ZMod.injective_toCircle h
  simpa only [ZMod.val_natCast_of_lt hi, ZMod.val_natCast_of_lt hj] using congrArg ZMod.val he

/-- Scalar by the auxiliary character on the second factor. -/
def aux (G : Type) [Group G] (m : ℕ) [NeZero m] : G × Cyc m →* Circle :=
  (phase m).comp (MonoidHom.snd G (Cyc m))

theorem aux_left : (aux G m).comp (MonoidHom.inl G (Cyc m)) = 1 :=
  MonoidHom.ext fun _ ↦ map_one (phase m)

theorem aux_pow : (aux G m) ^ m = 1 := MonoidHom.ext fun p ↦ power p.2

theorem spectrum : FibreAction.Spectrum (MonoidHom.inr G (Cyc m))
    (MonoidHom.inl G (Cyc m)) (aux G m) m where
  retained _ := map_one (phase m)
  faithful _ h := injective (h.trans (map_one _).symm)
  period d := power d
  card := by simp [Cyc, ZMod.card]
  separates _ hi _ hj h := ⟨gen m, fun e ↦ h (distinguishes hi hj e)⟩

theorem fibre (X : Base G) (m : ℕ) :
    FibreAction (X.change (MonoidHom.fst G (Cyc m))) (MonoidHom.inr G (Cyc m))
      (MonoidHom.inl G (Cyc m)) where
  fixed _ x := X.unit x
  comm _ _ := Prod.ext ((one_mul _).trans (mul_one _).symm)
    ((mul_one _).trans (one_mul _).symm)

end Cyc

end TopologyByExample.MaltsevCompact.K
