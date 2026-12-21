/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Syntax
public import TopologyByExample.Forcing.Constructible.Condensation

/-!
# A first-order form of simultaneous splitting

The witnesses are families of ground-model traces. The statement places
no requirements on how the traces are generated, other than the prescribed
incidence, closure and splitting conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallSplitting

/-- A bit, or a value of a binary operation. -/
def Entry (p i n b : ZFSet.{u}) : Prop := ZFSet.pair (ZFSet.pair i n) b ∈ p

/-- The generic filter contains a witness to membership. -/
def Hit (F G x : ZFSet.{u}) : Prop :=
  ∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ p ∈ A, p ∈ G

/-- No witness for an element of the trace mentions row i. -/
def Clean (w F L i : ZFSet.{u}) : Prop :=
  ∀ x ∈ L, ∀ A ∈ ran F, ZFSet.pair x A ∈ F → ∀ p ∈ A,
    ∀ n ∈ w, ∀ b ∈ ran p, ¬Entry p i n b

/-- Capturing membership on L using only coordinates in L. -/
def Capture (w κ B G P L : ZFSet.{u}) : Prop :=
  ∃ F ∈ B, (∀ x ∈ L, x ∈ P ↔ Hit F G x) ∧ ∀ i ∈ κ, i ∉ L → Clean w F L i

/-- Membership in the image of a trace. -/
def ImageAt (G F L R n : ZFSet.{u}) : Prop :=
  ∃ x ∈ L, ZFSet.pair x n ∈ R ∧ Hit F G x

/-- The prescribed bit is assigned on this row. -/
def Paint (G i n e : ZFSet.{u}) : Prop := ∃ p ∈ G, Entry p i n e

/-- Every infinite trace sees both colours unboundedly often. -/
def Split (w e G F L R i : ZFSet.{u}) : Prop :=
  (∀ m ∈ w, ∃ n ∈ w, m ∈ n ∧ ImageAt G F L R n) → ∀ m ∈ w,
    (∃ n ∈ w, m ∈ n ∧ ImageAt G F L R n ∧ Paint G i n e) ∧
      (∃ n ∈ w, m ∈ n ∧ ImageAt G F L R n ∧ ¬Paint G i n e)

/-- Finite sets coded using an internal natural. -/
def FiniteAt (T : Set ZFSet.{u}) (w a : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, HasBijectionIn T n a

/-- The operation is defined on each finite subset and natural. -/
def Covers (T : Set ZFSet.{u}) (w κ E : ZFSet.{u}) : Prop :=
  ∀ f ∈ T, FiniteAt T w f → f ⊆ κ → ∀ n ∈ w, ZFSet.pair f n ∈ E

/-- Closed under all values of the operation on finite subsets. -/
def Closed (T : Set ZFSet.{u}) (w κ H L : ZFSet.{u}) : Prop :=
  ∀ f ∈ T, FiniteAt T w f → f ⊆ L → ∀ n ∈ w, ∀ i ∈ κ, Entry H f n i → i ∈ L

/-- Capturing two sets simultaneously with closure under a given operation. -/
def Select (T : Set ZFSet.{u}) (w κ E D B G : ZFSet.{u}) : Prop :=
  ∀ P ∈ T, ∀ Q ∈ T, P ⊆ κ → Q ⊆ κ → ∀ H ∈ T, ZFSet.IsFunc E κ H →
    ∃ L ∈ D, L ⊆ κ ∧ HasInjectionIn T L w ∧ Closed T w κ H L ∧
      Capture w κ B G P L ∧ Capture w κ B G Q L

/-- Simultaneous splitting for all the clean traces. -/
def Uniform (T : Set ZFSet.{u}) (w e κ D B G : ZFSet.{u}) : Prop :=
  ∀ R ∈ T, (∀ z ∈ R, ∃ x ∈ κ, ∃ n ∈ w, z = ZFSet.pair x n) →
    HasInjectionIn T R w → ∃ S ∈ T, HasInjectionIn T S w ∧
      ∀ L ∈ D, ∀ F ∈ B, ∀ i ∈ κ, i ∉ L → i ∉ S →
        Clean w F L i → Split w e G F L R i

/-- Joint selection and splitting on an index set of size continuum. -/
def Principle (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ e ∈ T, e = ∅ ∧
    ∃ V ∈ T, (∀ b ∈ T, b ∈ V ↔ b ⊆ w) ∧
      ∃ κ ∈ T, ∃ E ∈ T, ∃ D ∈ T, ∃ B ∈ T, ∃ G ∈ T,
        HasInjectionIn T κ V ∧ HasInjectionIn T V κ ∧ Covers T w κ E ∧
        Select T w κ E D B G ∧ Uniform T w e κ D B G

/-- Specialisation to the actual natural numbers. -/
theorem finiteAt_iff {T : Set ZFSet.{u}} {a : ZFSet.{u}} :
    FiniteAt T ZFSet.omega a ↔ IsFiniteIn T a := by
  constructor
  · rintro ⟨n, hn, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨m, h⟩
  · rintro ⟨m, h⟩
    exact ⟨_, zfNat_mem_omega m, h⟩

end TopologyByExample.Forcing.SmallSplitting
