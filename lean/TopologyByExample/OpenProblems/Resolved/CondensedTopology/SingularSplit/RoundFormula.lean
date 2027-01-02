/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeOrder
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Rows
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Block
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ArrayNames
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Rows
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.Elements
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# The generic formula for one colored product

The only parameter left to choose from the generic filter is the coloring.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Rounds

open Forcing Forcing.TransitiveModel Atoms

open Forcing.FormulaMeta TraceFamily
open Forcing.TreePoset (Uniform)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C a X T L d g W R : ZFSet.{u}}

/-- The promises determined by the color assignment at a label. -/
def row (V : Set ZFSet.{u}) [TransitiveModel V] (C a : ZFSet.{u}) : ZFSet.{u} :=
  family V (cantorRealsIn V) (allowed V (cantorRealsIn V) C a)

theorem row_mem (hc : C ∈ V) (ha : a ∈ V) : row V C a ∈ V :=
  family_mem cantorRealsIn_mem (allowed_mem cantorRealsIn_mem hc ha)

theorem small_row (hc : C ∈ V) (ha : a ∈ V) : Decode.Small V (row V C a) := by
  intro K hk
  obtain ⟨⟨_, hs⟩, ht, _⟩ := (family_iff cantorRealsIn_mem hc ha).1 hk
  exact ⟨hs, ht⟩

/-- Equality to one value of the table. -/
def IsRow (V : Set ZFSet.{u}) [TransitiveModel V] (C a X : ZFSet.{u}) : Prop :=
  X = row V C a

theorem uniform_row : Uniform.{u} fun V _ ρ ↦ IsRow V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∃ Y ∈ V, EqAllowed V (cantorRealsIn V) (ρ 0) (ρ 1) Y ∧
      EqFamily V (cantorRealsIn V) Y (ρ 2) := by
    uform_auto [uniform_allowed, uniform_family, Factor.term_reals]
  refine h.of_iff fun _ _ _ hρ ↦ ?_
  exact ⟨fun ⟨_, _, h, h'⟩ ↦ by unfold EqAllowed at h; subst_vars; exact h',
    fun h ↦ ⟨_, allowed_mem cantorRealsIn_mem (hρ 0) (hρ 1), rfl, h⟩⟩

/-- The table of actual promises. -/
def Table (V : Set ZFSet.{u}) [TransitiveModel V] (L C T : ZFSet.{u}) : Prop :=
  IsFunction T ∧ dom T = L ∧ ∀ a ∈ L, IsRow V C a (apply T a)

theorem uniform_table : Uniform.{u} fun V _ ρ ↦ Table V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Table
  uform_auto [uniform_row]

theorem Table.func (h : Table V L C T) : ZFSet.IsFunc L (ran T) T :=
  h.2.1 ▸ h.1.isFunc_dom_ran

theorem Table.value (h : Table V L C T) (ha : a ∈ L) : apply T a = row V C a :=
  h.2.2 a ha

theorem Table.small (h : Table V L C T) (hl : L ∈ V) (hc : C ∈ V) :
    ∀ i ∈ L, Decode.Small V (apply T i) := by
  intro i hi
  rw [h.value hi]
  exact small_row hc (trans hl hi)

theorem exists_table (hl : L ∈ V) (hc : C ∈ V) : ∃ T ∈ V, Table V L C T := by
  have hd : Definable3 V (IsRow V) := uniform_toDefinablePred uniform_row V
  have h : Definable2 V fun a z ↦ z = row V C a := (hd.spec hc).of_iff fun _ _ ↦ Iff.rfl
  exact mkFuncIn_mem hl (fun _ ha ↦ row_mem hc (trans hl ha)) h

/-- Formula for the order on all product codes. -/
def Product (V : Set ZFSet.{u}) [TransitiveModel V] (C d L g W R : ZFSet.{u}) : Prop :=
  ∃ T ∈ V, Table V L C T ∧ Decode.Pull V d L g T W R

theorem uniform_product :
    Uniform.{u} fun V _ ρ ↦ Product V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  unfold Product
  uform_auto [uniform_table, Decode.uniform_pull]

theorem exists_product (hc : C ∈ V) (hd : d ∈ V) (ho : ZFSet.IsOrdinal d) (hl : L ∈ V)
    (hg : g ∈ V) (hw : W ∈ V) :
    ∃ R ∈ V, R ⊆ ZFSet.prod W W ∧ Product V C d L g W R := by
  obtain ⟨T, ht, h⟩ := exists_table hl hc
  obtain ⟨R, hr, hs, hu⟩ := Decode.exists_pull hd ho hl hg ht h.func hw
  exact ⟨R, hr, hs, T, ht, h, hu⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Rounds
