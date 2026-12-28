/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ThinBranchStatement
public import TopologyByExample.Forcing.Cardinals.Injection

/-!
# Ground-model data for forcing sparseness

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.ThinBranch

variable (I D P L t R : ZFSet.{0})

/-- A preorder with weakest element, written with bounded quantifiers. -/
def Ordered : Prop :=
  t ∈ P ∧ (∀ z ∈ L, ∃ p ∈ P, ∃ q ∈ P, z = ZFSet.pair p q) ∧
  (∀ p ∈ P, ZFSet.pair p p ∈ L) ∧
  (∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, ZFSet.pair p q ∈ L → ZFSet.pair q r ∈ L →
    ZFSet.pair p r ∈ L) ∧ (∀ p ∈ P, ZFSet.pair p t ∈ L)

/-- A dense set. -/
def Dense (Q : ZFSet.{0}) : Prop := ∀ p ∈ P, ∃ q ∈ Q, ZFSet.pair q p ∈ L

/-- Assignments made on the basis of a condition. -/
def Assign (Z q b i : ZFSet.{0}) : Prop := ZFSet.pair q (ZFSet.pair b i) ∈ Z

/-- Some mark cannot be given any value. -/
def Missing (Z p : ZFSet.{0}) : Prop :=
  ∃ b ∈ D, ZFSet.pair p b ∈ R ∧
    ∀ q ∈ P, ZFSet.pair q p ∈ L → ∀ i ∈ I, ¬ Assign Z q b i

/-- Two distinct candidates get the same value. -/
def Repeated (Z p : ZFSet.{0}) : Prop :=
  ∃ b ∈ D, ∃ c ∈ D, b ≠ c ∧ ∃ i ∈ I, ∃ q ∈ P, ∃ r ∈ P,
    ZFSet.pair p q ∈ L ∧ ZFSet.pair p r ∈ L ∧ Assign Z q b i ∧ Assign Z r c i

/-- Strengthening preserves marks. -/
def Preserves : Prop :=
  ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair p q ∈ L → ∀ b ∈ D,
    ZFSet.pair q b ∈ R → ZFSet.pair p b ∈ R

/-- A descending sequence. -/
def Descends (w f : ZFSet.{0}) : Prop :=
  ∀ m ∈ w, ∀ n ∈ w, n = insert m m → ∀ x ∈ P, ∀ y ∈ P,
    ZFSet.pair m x ∈ f → ZFSet.pair n y ∈ f → ZFSet.pair y x ∈ L

/-- A simultaneous extension of the sequence. -/
def Bound (w f : ZFSet.{0}) : Prop :=
  ∃ q ∈ P, ∀ m ∈ w, ∀ x ∈ P, ZFSet.pair m x ∈ f → ZFSet.pair q x ∈ L

/-- Below a commitment only prescribed marks can lie entirely in the alphabet. -/
def Respects (S A q : ZFSet.{0}) : Prop :=
  ∀ r ∈ P, ZFSet.pair r q ∈ L → ∀ b ∈ D, ZFSet.pair r b ∈ R → b ⊆ S → b ∈ A

/-- Countable closure for sequences in the model. -/
def Closed (T : Set ZFSet.{0}) (w : ZFSet.{0}) : Prop :=
  ∀ f ∈ T, ZFSet.IsFunc w P f → Descends P L w f → Bound P L w f

/-- Every countable alphabet can be committed densely. -/
def Commits (T : Set ZFSet.{0}) (w : ZFSet.{0}) : Prop :=
  ∀ S ∈ T, S ⊆ I → HasInjectionIn T S w →
    ∃ Q ∈ T, Dense P L Q ∧ ∀ q ∈ Q, ∃ A ∈ T, HasInjectionIn T A w ∧ Respects D P L R S A q

/-- Every assignment fails densely. -/
def Obstructs (T : Set ZFSet.{0}) : Prop :=
  ∀ Z ∈ T, ∃ Q ∈ T, Dense P L Q ∧ ∀ p ∈ Q, Missing I D P L R Z p ∨ Repeated I D P L Z p

/-- All the required data together. -/
def Frame (T : Set ZFSet.{0}) (w : ZFSet.{0}) : Prop :=
  ∃ I ∈ T, ∃ D ∈ T, ∃ P ∈ T, ∃ L ∈ T, ∃ t ∈ T, ∃ R ∈ T,
    Candidates T w I D ∧ Ordered P L t ∧ Preserves D P L R ∧
    Closed P L T w ∧ Commits I D P L R T w ∧ Obstructs I D P L R T

end TopologyByExample.Forcing.ThinBranch
