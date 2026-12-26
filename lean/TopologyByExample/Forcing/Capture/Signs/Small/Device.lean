/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Change

/-!
# Programs used in constructing a guide

The fixed parameters for evaluating numerical predicates are kept
in one token. The four programs act on arbitrary coded series and
bases supplied by each new model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Program

open Language TreePoset

/-- Any parameter-free uniform formula is available for separation. -/
theorem internal {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform P) : DefinablePred V (P V) := by
  obtain ⟨φ, hφ⟩ := h
  refine ⟨φ.reindex (fun i ↦ 2 * i), fun _ ↦ ∅, fun _ ↦ empty_mem V, fun ρ hρ ↦ ?_⟩
  rw [realize_reindex, ← hφ V ρ hρ]
  exact iff_of_eq (congrArg (Realize V φ) (funext fun i ↦ by simp))

/-- Three arguments are sufficient for every program. -/
abbrev Op := ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop

theorem Routine.defn {F : Op.{u}} (h : Routine F) : Definable3 V F := internal h

/-- Uniform predicates for the numerical tests at a stage. -/
structure Device where
  /-- The degree and weight bound. -/
  size : Op.{u}
  /-- A test for small coefficients. -/
  small : Op.{u}
  /-- A test for a small evaluation. -/
  close : Op.{u}
  /-- The joint test on a basis of signs. -/
  meets : Op.{u}
  /-- The first formula is uniform. -/
  first : Routine size
  /-- The second formula is uniform. -/
  second : Routine small
  /-- The third formula is uniform. -/
  third : Routine close
  /-- The fourth formula is uniform. -/
  fourth : Routine meets

namespace Device

variable (D : Device.{u})

/-- Check both the mass and degree of the series. -/
def bounded (k e t l n : ZFSet.{u}) :=
  D.size (unpack (unpack k).1).1 (input e (ZFSet.pair t l) ∅ ∅ ∅) n

/-- Check a coefficient threshold on the series. -/
def faint (k e t l n : ZFSet.{u}) :=
  D.small (unpack (unpack k).1).2 (input e (ZFSet.pair t l) ∅ ∅ ∅) n

/-- Check the evaluation at one row. -/
def pass (k e t v Z l n : ZFSet.{u}) :=
  D.close (unpack (unpack k).2).1 (input e (ZFSet.pair t l) v t Z) n

/-- Check the whole family of probes at one row. -/
def accepts (k e t v Z : ZFSet.{u}) :=
  D.meets (unpack (unpack k).2).2 (input e t v t Z) ∅

/-- One token gives accurate answers to all four queries. -/
structure Correct (k : ZFSet.{u}) : Prop where
  /-- Correspondence for degree and weight. -/
  bounded : ∀ e t l n, D.bounded k e t l (zfNat n) ↔
    Walsh.Weight (series e (ZFSet.pair t l)) n n
  /-- Correspondence for the coefficient bound. -/
  faint : ∀ e t l n, D.faint k e t l (zfNat n) ↔
    ∀ s, |series e (ZFSet.pair t l) s| ≤ threshold n
  /-- Correspondence for the evaluation bound. -/
  pass : ∀ e t v Z l n, D.pass k e t v Z l (zfNat n) ↔
    |Walsh.value (series e (ZFSet.pair t l)) (signs Z v t)| < threshold n
  /-- Correspondence for grading. -/
  accepts : ∀ e t v Z, D.accepts k e t v Z ↔ Grade e t v Z

/-- All tokens may be chosen at once, before the iteration. -/
theorem prepare (F : Frame V S X B) (hs : Stored V S B) :
    ∃ D : Device.{u}, ∃ k ∈ V, D.Correct k := by
  let m := language F
  let := numerical F hs
  obtain ⟨a, ha, ka, hka, ea⟩ := limited m hs
  obtain ⟨b, hb, kb, hkb, eb⟩ := light m hs
  obtain ⟨c, hc, kc, hkc, ec⟩ := passes m hs
  obtain ⟨d, hd, kd, hkd, ed⟩ := grade m hs
  refine ⟨⟨_, _, _, _, ha, hb, hc, hd⟩, _, pair_mem (pair_mem hka hkb) (pair_mem hkc hkd), ?_⟩
  constructor
  · intro e t l n
    simp only [bounded, unpack_pair]
    exact ea _ _ _ _ _ _
  · intro e t l n
    simp only [faint, unpack_pair]
    exact eb _ _ _ _ _ _
  · intro e t v Z l n
    simp only [pass, unpack_pair]
    exact ec _ _ _ _ _ _
  intro e t v Z
  simp only [accepts, unpack_pair]
  exact ed _ _ _ _

end Device

end Program

end TopologyByExample.Forcing.CaptureSmall
