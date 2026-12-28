/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Arithmetic
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Expressions
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Static

/-!
# Addresses of the finite witnesses

The number of columns is computed from the place. Its code therefore
does not have to be supplied as an additional parameter of a witness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

open CreatureQSet

variable {L : ZFSet.{u}} {t : ℕ}

/-- Reading one entry of the fixed finite table. -/
def Checkable (m : Language.{u}) (L : ZFSet.{u}) (t : ℕ) :=
  m.Arith fun _ _ (p : (ℕ × ℕ) × ℕ × Finset ℕ × Finset ℕ) ↦
    Static L t p.1.1 p.1.2 p.2.1 p.2.2.1 p.2.2.2

theorem Fn.columns [Numerical m] {j : ZFSet.{u} → Oracle.{u} → α → ℕ} (hj : m.Fn j) :
    m.Fn fun t f a ↦ Num.P (j t f a) := by
  have hp : Primrec₂ fun i (_ : ℕ) ↦ Num.P i :=
    (Primrec.nat_iff.mpr Num.primrec_P).comp .fst
  exact Fn.primitive (f := fun i (_ : ℕ) ↦ Num.P i) hp hj (Fn.const 0)

theorem checkable (F : Frame V S X B) (hs : Stored V S B) (hl : Letters V L) (t : ℕ) :
    (language F).Checkable L t := by
  let := numerical F hs
  have hg : (language F).Arith fun _ _
      (p : (ℕ × ℕ) × (ℕ × ℕ) × Finset ℕ × Finset ℕ) ↦
        Gate V (core F) L t (ZFSet.pair (zfNat p.1.1) (zfNat p.1.2)) (zfNat p.2.1.1)
          (zfNat p.2.1.2) (pack zfNat p.2.2.1) (pack zfNat p.2.2.2) := by
    refine Arith.start (packed_gate F hs hl t) ?_
    rintro _ _ ⟨⟨q, d⟩, ⟨j, N⟩, E, W⟩
    simp only [PackedGate, write_pair, unpack_pair]
    rfl
  have hu : (language F).Fn fun _ _ (p : (ℕ × ℕ) × ℕ × Finset ℕ × Finset ℕ) ↦
      (p.1, (p.2.1, Num.P p.2.1), p.2.2) := by aform [Fn.columns]
  exact (hg.comp hu).of_iff fun _ _ _ _ _ ↦ gate_iff (Core.domain F) hl

theorem Checkable.apply (h : m.Checkable L t)
    {q d j : ZFSet.{u} → Oracle.{u} → α → ℕ}
    {E W : ZFSet.{u} → Oracle.{u} → α → Finset ℕ}
    (hq : m.Fn q) (hd : m.Fn d) (hj : m.Fn j) (he : m.Fn E) (hw : m.Fn W) :
    m.Arith fun s f a ↦ Static L t (q s f a) (d s f a) (j s f a) (E s f a) (W s f a) :=
  Arith.comp h ((hq.pair hd).pair (hj.pair (he.pair hw)))

end Language

end TopologyByExample.Forcing.CaptureSmall
