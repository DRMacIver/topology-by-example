/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsStatement
public import TopologyByExample.Forcing.Examples.ThinBranchFrame
public import TopologyByExample.Forcing.Cardinals.Injection

/-!
# The matrix forcing frame

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

variable (T : Set ZFSet.{0}) (w C U I D P L B K Z q R S : ZFSet.{0})

/-- Failure of any injection from the larger set. All candidates are marked. -/
def Blocks : Prop :=
  ∃ H ∈ T, (∀ p ∈ P, ∀ d ∈ D, ZFSet.pair p d ∈ H) ∧ Obstructs I D P L H T

/-- Positive entries persist. -/
def Increasing : Prop :=
  ∀ r ∈ P, ∀ p ∈ P, ZFSet.pair r p ∈ L →
    ∀ d ∈ D, ∀ i ∈ I, Assign B p d i → Assign B r d i

/-- The union of the partial functions will map the smaller set onto the larger. -/
def Collapse : Prop :=
  Increasing U C P L K ∧
    (∀ p ∈ P, ∀ j ∈ C, ∀ x ∈ U, ∀ y ∈ U, Assign K p j x → Assign K p j y → x = y) ∧
    (∀ j ∈ C, ∃ Q ∈ T, Dense P L Q ∧ ∀ p ∈ Q, ∃ x ∈ U, Assign K p j x) ∧
    ∀ x ∈ U, ∃ Q ∈ T, Dense P L Q ∧ ∀ p ∈ Q, ∃ j ∈ C, Assign K p j x

/-- Positive entries in each row are cofinal, with intersections bounded in advance. -/
def Unbounded : Prop :=
  Increasing I D P L B ∧
    (∀ d ∈ D, ∀ i ∈ I, ∃ Q ∈ T, Dense P L Q ∧
      ∀ p ∈ Q, ∃ j ∈ I, i ∈ j ∧ Assign B p d j) ∧
    ∀ d ∈ D, ∀ e ∈ D, d ≠ e → ∃ a ∈ I, ∀ p ∈ P, ∀ i ∈ I,
      Assign B p d i → Assign B p e i → i ∈ a

/-- Compatibility in the preorder. -/
def Compatible (p : ZFSet.{0}) : Prop :=
  ∃ r ∈ P, ZFSet.pair r q ∈ L ∧ ZFSet.pair r p ∈ L

/-- A forced relation cannot have a countable section at some label. -/
def Refutes : Prop :=
  ∃ d ∈ D, ∀ S ∈ T, S ⊆ I → HasInjectionIn T S w →
    ∃ Q ∈ T, Dense P L Q ∧ ∀ p ∈ Q, Compatible P L q p → ∃ i ∈ I, i ∉ S ∧ Assign Z p d i

/-- On the specified rows the assignment uses only the specified columns. -/
def Controlled : Prop :=
  ∀ r ∈ P, ZFSet.pair r q ∈ L → ∀ d ∈ R, ∀ i ∈ I, Assign Z r d i → i ∈ S

/-- All entries on the specified columns can be compared to cuts. -/
def Copies : Prop :=
  ∀ d ∈ D, ∃ Q ∈ T, Dense P L Q ∧ ∀ p ∈ Q, Compatible P L q p →
    ∃ e ∈ R, ∃ a ∈ I, ∀ r ∈ P, ZFSet.pair r p ∈ L → ∀ i ∈ S,
      Assign B r d i ↔ Assign B r e i ∧ i ∈ a

/-- Dense convergence of each assignment to a countable list of representatives. -/
def Capturing : Prop :=
  ∀ Z ∈ T, ∃ Q ∈ T, Dense P L Q ∧ ∀ q ∈ Q,
    Refutes T w I D P L Z q ∨
      ∃ R ∈ T, R ⊆ D ∧ HasInjectionIn T R w ∧ ∃ S ∈ T, S ⊆ I ∧ HasInjectionIn T S w ∧
        Controlled I P L Z q R S ∧ Copies T I D P L B q R S

/-- A countably closed forcing with a collapse map and a matrix of rows. -/
def Frame : Prop :=
  ∃ C ∈ T, ∃ U ∈ T, ∃ I ∈ T, ∃ D ∈ T, ∃ P ∈ T, ∃ L ∈ T, ∃ t ∈ T, ∃ B ∈ T, ∃ K ∈ T,
    Next T w C ∧ Below T U I ∧ Ordered P L t ∧ Closed P L T w ∧
    Blocks T C I P L ∧ Blocks T I D P L ∧ Collapse T C U P L K ∧
    Unbounded T I D P L B ∧ Capturing T w I D P L B

end TopologyByExample.Forcing.TaggedRows
