/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Order
public import TopologyByExample.Forcing.ContinuumPartition.WeakCompact

/-!
# Ground model witnesses for the partition alternatives

The predicate on a condition and two indices says that the condition forces
the edge. Below a good condition either no edge is possible on a cofinal
set, or a family of rows has two density properties. Arbitrarily late rows
can be added, and one column can be prepared for any countable set of rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U A D β : ZFSet.{u}}
  {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Some extension of r forces the edge from i to j. -/
def Possible (hk : κ ∈ M) (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (r i j : ZFSet.{u}) : Prop :=
  ∃ q ∈ (poset hk).P, (poset hk).Le q r ∧ F q i j

/-- Some row intersection above β is already extended by q. -/
def Late (hk : κ ∈ M) (U A β q : ZFSet.{u}) : Prop :=
  ∃ i ∈ U, β ∈ i ∧ (poset hk).Le q (apply A i)

/-- A single column works for each row in D whose intersection enters the filter. -/
def Prepared (hk : κ ∈ M) (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (U A D q : ZFSet.{u}) : Prop :=
  ∃ j ∈ U, ∀ i ∈ D, i ∈ j ∧
    ∀ t ∈ (poset hk).P, (poset hk).Le t q → (poset hk).Le t (apply A i) → F t i j

/-- Arbitrarily late rows are available below r. -/
def RowsDense (hk : κ ∈ M) (r U A : ZFSet.{u}) : Prop :=
  ∀ β ∈ κ, ∀ p ∈ (poset hk).P, (poset hk).Le p r →
    ∃ q ∈ (poset hk).P, (poset hk).Le q p ∧ Late hk U A β q

/-- A column can be prepared for any given countable subfamily. -/
def ColumnsDense (hk : κ ∈ M) (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (U A : ZFSet.{u}) : Prop :=
  ∀ D ∈ M, D ⊆ U → IsCountableIn M D → ∀ p ∈ (poset hk).P,
    ∃ q ∈ (poset hk).P, (poset hk).Le q p ∧ Prepared hk F U A D q

/-- The two alternatives for a condition r. -/
def Good (hk : κ ∈ M) (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (r : ZFSet.{u}) : Prop :=
  ∃ U ∈ M, StrictlyCofinalIn κ U ∧
    ((∀ i ∈ U, ∀ j ∈ U, i ∈ j → ¬ Possible hk F r i j) ∨
      ∃ A ∈ M, RowsDense hk r U A ∧ ColumnsDense hk F U A)

theorem possible_definable (hk : κ ∈ M) (h : Definable3 M F) :
    Definable3 M (Possible hk F) := by
  have hp := (poset hk).P_mem
  have hl := (poset hk).le_mem
  unfold Possible ForcingPoset.Le
  zfdef [h]

theorem late_definable (hk : κ ∈ M) (hu : U ∈ M) (ha : A ∈ M) (hb : β ∈ M) :
    Definable1 M (Late hk U A β) := by
  have hl := (poset hk).le_mem
  unfold Late ForcingPoset.Le
  zfdef

theorem prepared_definable (hk : κ ∈ M) (h : Definable3 M F) (hu : U ∈ M) (ha : A ∈ M)
    (hd : D ∈ M) : Definable1 M (Prepared hk F U A D) := by
  have hp := (poset hk).P_mem
  have hl := (poset hk).le_mem
  unfold Prepared ForcingPoset.Le
  zfdef [h]

theorem rowsDense_definable (hk : κ ∈ M) : Definable3 M (RowsDense hk) := by
  have hp := (poset hk).P_mem
  have hl := (poset hk).le_mem
  unfold RowsDense Late ForcingPoset.Le
  zfdef

theorem columnsDense_definable (hk : κ ∈ M) (h : Definable3 M F) :
    Definable2 M (ColumnsDense hk F) := by
  have hp := (poset hk).P_mem
  have hl := (poset hk).le_mem
  unfold ColumnsDense Prepared IsCountableIn ForcingPoset.Le
  zfdef [h, definable_hasInjectionIn (V := M)]

theorem good_definable (hk : κ ∈ M) (h : Definable3 M F) : Definable1 M (Good hk F) := by
  unfold Good StrictlyCofinalIn
  zfdef [possible_definable hk h, rowsDense_definable hk, columnsDense_definable hk h]

end TopologyByExample.Forcing.CohenPseudoProduct
