/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Simple
public import TopologyByExample.Forcing.Cichon.Families.Cells
public import TopologyByExample.Forcing.Cichon.Families.Family
public import TopologyByExample.Forcing.Cichon.Localization.Choose
public import TopologyByExample.Forcing.Cichon.Localization.ReadReal

/-!
# Normalizing arbitrary Boolean graphs into real names

Each visible code produces an actual name at every index. A row with
several possible values uses the first true one, and an empty row
uses zero. Neither convention affects readings of genuine functions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open Preparation Filter Point

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- External interpretation of an arbitrary code, with defaults. -/
def readout (w : Point B) (A i : ZFSet.{u}) (n : ℕ) : ℕ :=
  first fun k => w (cell B A (entry i n k))

theorem readable_readout (A i : ZFSet.{u}) (n : ℕ) :
    Readable (fun w : Point B => readout w A i n) :=
  readable_chooseIndex (p := fun w k => w (cell B A (entry i n k))) fun _ =>
    ⟨_, Eventually.of_forall fun _ => Iff.rfl⟩

/-- A real name defined by the Boolean membership tests of the code A. -/
def decode (B : Type u) [CompleteBooleanAlgebra B] (A i : ZFSet.{u}) : RealName B :=
  (real_name (f := fun w : Point B => readout w A i) (readable_readout A i)).choose

theorem decode_eval (A i : ZFSet.{u}) :
    ∀ᶠ w in evaluations B, real w (decode B A i) = readout w A i :=
  (real_name (f := fun w : Point B => readout w A i) (readable_readout A i)).choose_spec

theorem readout_eq (w : Point B) {A i : ZFSet.{u}} {x : ℕ → ℕ}
    (h : ∀ n k, w (cell B A (entry i n k)) ↔ x n = k) :
    readout w A i = x := by
  funext n
  exact ((h n _).mp (chooseIndex_spec (p := fun k => w (cell B A (entry i n k)))
    ⟨x n, (h n _).mpr rfl⟩)).symm

variable [Nontrivial B]

theorem eventually_decode :
    ∀ᶠ t in frames B, ∀ A ∈ t.s.carrier, ∀ i ∈ t.s.carrier,
      t.visible (decode B A i) ∧ real t.w (decode B A i) = readout t.w A i := by
  filter_upwards [eventually_frame (eventually_closed fun A i => nameCode B (decode B A i)),
    eventually_point pairCode (fun a w => real w (decode B a.1 a.2) = readout w a.1 a.2)
      (fun a => decode_eval a.1 a.2)] with t hc he A hA i hi
  exact ⟨hc A hA i hi, he (A, i) (t.s.pair_mem hA hi)⟩

end TopologyByExample.Forcing.Reflection
