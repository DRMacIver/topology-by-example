/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.NormalForm.Cond
public import Mathlib.Order.Filter.Germ.Basic
public import Mathlib.LinearAlgebra.Quotient.Basic
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

/-!
# Passing to the ultrapower: hats of sequences

Fix an ultrafilter `u` on `ℕ`. The ultrapower of a vector space `E` is the space of germs
`Filter.Germ u E`, which contains `E` as the germs of constant functions (`constL`); write `Q` for
the quotient `Filter.Germ u E ⧸ range constL` (`UQuot`).

The *hat* of an `(m+1)`-ary sequence `w` is the `m`-ary sequence in the ultrapower sending `t` to
the germ of `β ↦ w (snoc t β)`; its image in `Q` is `hatQ w`. The hat of a system is the system
in `Q` formed by the hats of its members of positive arity (`hatSet`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

variable (K : Type*) [Field K] {E : Type*} [AddCommGroup E] [Module K E] (u : Ultrafilter ℕ)

/-- The germ of a function, as a linear map into the ultrapower. -/
def germL : (ℕ → E) →ₗ[K] Germ (u : Filter ℕ) E where
  toFun f := (f : Germ (u : Filter ℕ) E)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The germs of constant functions: `E` inside its ultrapower. -/
def constL : E →ₗ[K] Germ (u : Filter ℕ) E where
  toFun e := ((fun _ => e : ℕ → E) : Germ (u : Filter ℕ) E)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

variable (E) in
/-- The quotient of the ultrapower by the constants. -/
abbrev UQuot : Type _ := Germ (u : Filter ℕ) E ⧸ LinearMap.range (constL (E := E) K u)

variable {K}

/-- The hat of an `(m+1)`-ary sequence: the germ of `β ↦ w (snoc t β)`. -/
def hat {m : ℕ} (w : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) : Germ (u : Filter ℕ) E :=
  ((fun β => w (Fin.snoc t β)) : ℕ → E)

variable (K) in
/-- The hat of a sequence, in the quotient by the constants. -/
def hatQ {m : ℕ} (w : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) : UQuot K E u :=
  Submodule.mkQ _ (hat u w t)

variable (K) in
/-- The hat of a system: the hats of its members of positive arity. -/
def hatSet (W : Set (Seq E)) : Set (Seq (UQuot K E u)) :=
  {s | ∃ (m : ℕ) (w : (Fin (m + 1) → ℕ) → E), (⟨m + 1, w⟩ : Seq E) ∈ W ∧ s = ⟨m, hatQ K u w⟩}

variable (K) in
/-- Distinct members of positive arity have distinct hats. -/
def HatInj (W : Set (Seq E)) : Prop :=
  ∀ (m : ℕ) (w w' : (Fin (m + 1) → ℕ) → E), (⟨m + 1, w⟩ : Seq E) ∈ W →
    (⟨m + 1, w'⟩ : Seq E) ∈ W → hatQ K u w = hatQ K u w' → w = w'

/-- The vectors given by the `0`-ary members of a system. -/
def zeroVecs (W : Set (Seq E)) : Set E := {e | (⟨0, fun _ => e⟩ : Seq E) ∈ W}

/-- `hat` is additive. -/
theorem hat_add {m : ℕ} (w w' : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) :
    hat u (w + w') t = hat u w t + hat u w' t := rfl

/-- `hat` commutes with scalars. -/
theorem hat_smul {m : ℕ} (c : K) (w : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) :
    hat u (c • w) t = c • hat u w t := rfl

/-- `hatQ` is additive. -/
theorem hatQ_add {m : ℕ} (w w' : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) :
    hatQ K u (w + w') t = hatQ K u w t + hatQ K u w' t := by
  simp [hatQ, hat_add]

/-- `hatQ` commutes with scalars. -/
theorem hatQ_smul {m : ℕ} (c : K) (w : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) :
    hatQ K u (c • w) t = c • hatQ K u w t := by
  simp [hatQ, hat_smul]

/-- The hat of the zero sequence is zero. -/
theorem hatQ_zero {m : ℕ} (t : Fin m → ℕ) : hatQ K u (0 : (Fin (m + 1) → ℕ) → E) t = 0 := by
  simpa using hatQ_smul (K := K) u (0 : K) (0 : (Fin (m + 1) → ℕ) → E) t

/-- Two sequences have the same hat in `Q` at `t` iff their difference at `snoc t β` is
eventually a constant. -/
theorem hatQ_eq_iff {m : ℕ} (w w' : (Fin (m + 1) → ℕ) → E) (t : Fin m → ℕ) :
    hatQ K u w t = hatQ K u w' t ↔
      ∃ z : E, ∀ᶠ β in (u : Filter ℕ), w (Fin.snoc t β) - w' (Fin.snoc t β) = z := by
  rw [hatQ, hatQ, ← sub_eq_zero, ← map_sub, Submodule.mkQ_apply,
    Submodule.Quotient.mk_eq_zero, LinearMap.mem_range]
  refine exists_congr fun z => ?_
  rw [eq_comm, hat, hat]
  exact Germ.coe_eq

end TopologyByExample.Bohr.NormalForm
