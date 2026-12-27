/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Grid
public import TopologyByExample.Forcing.Capture.Signs.Small.Records
public import TopologyByExample.Forcing.Capture.Signs.Small.TableCheck

/-!
# Uniform selection of the probe arrays

All quantities in the two kinds of certificate are read by the arithmetic
calculus. Hence whenever a parameter admits the requested certificate,
one common trace test for each kind of entry supplies one.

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

variable {κ : Type*} [Codec m κ] [DecidableEq κ]
  {P : ZFSet.{u} → Finset κ → ℕ → Prop} {L : ZFSet.{u}} {b t : ℕ}
  {A : ZFSet.{u} → Oracle.{u} → ℕ × ℕ × Finset κ → ℝ}
  {N : ZFSet.{u} → Oracle.{u} → ℕ × ℕ → ℕ}
  {E : ZFSet.{u} → Oracle.{u} → ℕ × ℕ → Finset ℕ}

/-- The finite tests on a varying parameter are trace-readable. -/
def Readable (m : Language.{u}) {κ : Type*} [Codec m κ]
    (P : ZFSet.{u} → Finset κ → ℕ → Prop) :=
  m.Arith fun t _ (p : Finset κ × ℕ) ↦ P t p.1 p.2

omit [DecidableEq κ] in
theorem Readable.apply (hp : m.Readable P)
    {U : ZFSet.{u} → Oracle.{u} → α → Finset κ} {l : ZFSet.{u} → Oracle.{u} → α → ℕ}
    (hu : m.Fn U) (hl : m.Fn l) :
    m.Arith fun t f a ↦ P t (U t f a) (l t f a) :=
  Arith.comp hp (hu.pair hl)

variable [Numerical m]

theorem Fn.w {j : ZFSet.{u} → Oracle.{u} → α → ℕ} (d : ℕ) (hj : m.Fn j) :
    m.Fn fun t f a ↦ CaptureSmall.w d (j t f a) :=
  Fn.primitive (f := CaptureSmall.w) w_primrec (Fn.const d) hj

theorem Fn.thin (he : m.Fn E) :
    m.Arith fun t f (_ : α) ↦ Thin (E t f) := by
  unfold Thin
  aform [he, Fn.w 3, Fn.columns]

theorem arith_line (hp : m.Readable P) (ha : m.Scalar A) (hn : m.Fn N) :
    m.Arith fun s f (_ : ℕ) ↦ Line b (P s) (A s f) (N s f) := by
  apply Arith.and (ha.isProbe (Fn.const _))
  apply Arith.all
  apply Arith.all
  apply Arith.imp
  · exact ha.high b (Fn.const 0) Simple.id.fst.snd.fn Simple.id.snd.fn
  exact hp.apply Simple.id.snd.fn (hn.comp ((Fn.const 0).pair Simple.id.fst.snd.fn))

theorem arith_grid (hl : m.Checkable L t) (hp : m.Readable P)
    (ha : m.Scalar A) (hn : m.Fn N) (he : m.Fn E) :
    m.Arith fun s f (_ : ℕ) ↦ Grid L b t (P s) (A s f) (N s f) (E s f) := by
  apply Arith.and (Arith.all (ha.isProbe Simple.id.snd.fn))
  apply Arith.and he.thin
  apply Arith.and
  · aform [hn]
  apply Arith.and
  · aform [hn]
  apply Arith.all
  apply Arith.all
  apply Arith.all
  apply Arith.imp
  · exact ha.high b (Fn.const 0) Simple.id.fst.fst.snd.fn Simple.id.snd.fn
  apply Arith.imp
  · exact ha.high b (Simple.id.fst.fst.snd.fn.add (Fn.const 1))
      Simple.id.fst.snd.fn Simple.id.snd.fn
  apply Arith.ex
  apply Arith.and
  · apply hl.apply <;> aform [hn, he]
  apply Arith.all
  apply Arith.imp
  · exact Arith.mem Simple.id.snd.fn Simple.id.fst.snd.fn
  exact hp.apply Simple.id.fst.fst.snd.fn Simple.id.snd.fn

theorem choose_grid (hm : m.Complete) (hl : m.Checkable L t) (hp : m.Readable P)
    (b : ℕ) :
    ∃ (A : ZFSet.{u} → ℕ × ℕ × Finset κ → ℝ) (E : ZFSet.{u} → ℕ × ℕ → Finset ℕ),
      m.Scalar (fun s _ ↦ A s) ∧ m.Fn (fun s _ ↦ E s) ∧
        ∀ s ∈ m.space, (∃ A N E, Grid L b t (P s) A N E) →
          ∃ N, Grid L b t (P s) (A s) N (E s) := by
  obtain ⟨A, N, E, ha, _, he, hg⟩ := choose_data (R := fun s ↦ Grid L b t (P s)) hm
    (fun _ _ _ ↦ arith_grid hl hp)
  exact ⟨_, _, ha, he, fun s hs h ↦ ⟨N s, hg _ hs h⟩⟩

theorem choose_line (hm : m.Complete) (hp : m.Readable P) (b : ℕ) :
    ∃ A : ZFSet.{u} → ℕ × ℕ × Finset κ → ℝ, m.Scalar (fun s _ ↦ A s) ∧
      ∀ s ∈ m.space, (∃ A N, Line b (P s) A N) → ∃ N, Line b (P s) (A s) N := by
  obtain ⟨A, N, _, ha, _, _, hg⟩ := choose_data
    (R := fun s A N (_ : ℕ → Finset ℕ) ↦ Line b (P s) A N) hm
    (fun _ _ _ ha hn _ ↦ arith_line hp ha hn)
  exact ⟨_, ha, fun s hs ⟨a, n, h⟩ ↦ ⟨N s, hg s hs ⟨a, n, fun _ ↦ ∅, h⟩⟩⟩

end Language

end TopologyByExample.Forcing.CaptureSmall
