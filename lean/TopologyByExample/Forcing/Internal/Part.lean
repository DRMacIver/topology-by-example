/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.InModel
public import TopologyByExample.Forcing.Internal.BasicFormula

/-!
# Internal subsets of a space

A `Space.Part` carries the two facts needed to use a subset in an internal
proof. Its elements are points of the ambient space. Its `val` is the
underlying set, for passing to first-order formulas. Finite operations can
be performed directly. Arbitrary unions require a family in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal.Space

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] (S : Space M)

/-- A point of the space. -/
abbrev Point := ↥S.carrier

/-- A subset belonging to the model. -/
structure Part where
  /-- The actual set of points. -/
  val : ZFSet.{u}
  /-- This set belongs to the model. -/
  mem : val ∈ M
  /-- All its points belong to the carrier. -/
  subset : val ⊆ S.carrier

/-- Turn membership in the power set into a bundled subset. -/
def part {A : ZFSet.{u}} (h : A ∈ powersetIn M S.carrier) : S.Part :=
  ⟨A, (mem_powersetIn S.carrier_mem |>.mp h).1, (mem_powersetIn S.carrier_mem |>.mp h).2⟩

/-- An open set as a subset. -/
def openPart {U : ZFSet.{u}} (h : U ∈ S.opens) : S.Part :=
  ⟨U, trans S.opens_mem h, S.topology.subset h⟩

/-- An internal set containing an open neighbourhood of each of its points is open. -/
theorem open_of_nhds {U : ZFSet.{u}} (hu : U ∈ M)
    (h : ∀ x ∈ U, ∃ V ∈ S.opens, x ∈ V ∧ V ⊆ U) : U ∈ S.opens := by
  let 𝒰 := ZFSet.sep (fun V ↦ V ⊆ U) S.opens
  have hm : 𝒰 ∈ M := by in_model
  have he : ZFSet.sUnion 𝒰 = U := by
    ext x
    rw [ZFSet.mem_sUnion]
    constructor
    · exact fun ⟨_, hv, hx⟩ ↦ (ZFSet.mem_sep.mp hv).2 hx
    · intro hx
      obtain ⟨V, hv, hxv, hs⟩ := h _ hx
      exact ⟨V, ZFSet.mem_sep.mpr ⟨hv, hs⟩, hxv⟩
  rw [← he]
  exact S.topology.sUnion ((mem_powersetIn S.opens_mem).mpr ⟨hm, ZFSet.sep_subset⟩)

/-- The empty set is open. -/
theorem empty_open : ∅ ∈ S.opens :=
  S.open_of_nhds (empty_mem M) fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim

/-- Two opens have open union. -/
theorem union_open {U V : ZFSet.{u}} (hu : U ∈ S.opens) (hv : V ∈ S.opens) :
    U ∪ V ∈ S.opens := by
  apply S.open_of_nhds (union_mem (trans S.opens_mem hu) (trans S.opens_mem hv))
  intro _ hx
  rcases ZFSet.mem_union.mp hx with h | h
  · exact ⟨U, hu, h, fun _ hy ↦ ZFSet.mem_union.mpr (.inl hy)⟩
  · exact ⟨V, hv, h, fun _ hy ↦ ZFSet.mem_union.mpr (.inr hy)⟩

namespace Part

variable {S : Space M} (A B : S.Part) {x : S.Point}

instance : Membership S.Point S.Part := ⟨fun A x ↦ x.val ∈ A.val⟩
instance : HasSubset S.Part := ⟨fun A B ↦ A.val ⊆ B.val⟩
instance : EmptyCollection S.Part := ⟨⟨∅, empty_mem _, ZFSet.empty_subset _⟩⟩
instance : Inter S.Part :=
  ⟨fun A B ↦ ⟨_, inter_mem A.mem B.mem, fun _ h ↦ A.subset (ZFSet.mem_inter.mp h).1⟩⟩
instance : Union S.Part :=
  ⟨fun A B ↦ ⟨_, union_mem A.mem B.mem, fun _ h ↦
    (ZFSet.mem_union.mp h).elim (fun h ↦ A.subset h) (fun h ↦ B.subset h)⟩⟩
instance : Compl S.Part :=
  ⟨fun A ↦ ⟨_, sdiff_mem S.carrier_mem A.mem, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩⟩

/-- Membership in the internal power set. -/
theorem mem_power : A.val ∈ powersetIn M S.carrier :=
  (mem_powersetIn S.carrier_mem).mpr ⟨A.mem, A.subset⟩

/-- Pointwise inclusion. -/
theorem subset_iff : A ⊆ B ↔ ∀ x : S.Point, x ∈ A → x ∈ B :=
  ⟨fun h _ hx ↦ h hx, fun h x hx ↦ h ⟨x, A.subset hx⟩ hx⟩

@[ext] theorem ext {A B : S.Part} (h : ∀ x : S.Point, x ∈ A ↔ x ∈ B) : A = B := by
  have he : A.val = B.val := ZFSet.ext fun x ↦
    ⟨fun hx ↦ (h ⟨x, A.subset hx⟩).mp hx, fun hx ↦ (h ⟨x, B.subset hx⟩).mpr hx⟩
  cases A
  cases B
  cases he
  rfl

@[simp] theorem mem_inter : x ∈ A ∩ B ↔ x ∈ A ∧ x ∈ B := ZFSet.mem_inter
@[simp] theorem mem_union : x ∈ A ∪ B ↔ x ∈ A ∨ x ∈ B := ZFSet.mem_union
@[simp] theorem mem_compl : x ∈ Aᶜ ↔ x ∉ A :=
  ZFSet.mem_sdiff.trans (and_iff_right x.property)
@[simp] theorem notMem_empty : x ∉ (∅ : S.Part) := ZFSet.notMem_empty x.val

/-- A subset is open if its code belongs to the topology. -/
def IsOpen : Prop := A.val ∈ S.opens

/-- Closedness relative to the carrier. -/
def IsClosed : Prop := Aᶜ.IsOpen

/-- Countability uses the model's own injections. -/
def Countable : Prop := IsCountableIn M A.val

/-- Density can be tested against ambient neighbourhoods. -/
def Dense : Prop := ∀ x : S.Point, Adherent S.opens A.val x.val

theorem IsOpen.inter {A B : S.Part} (h : A.IsOpen) (k : B.IsOpen) : (A ∩ B).IsOpen :=
  S.topology.inter h k

theorem IsOpen.union {A B : S.Part} (h : A.IsOpen) (k : B.IsOpen) : (A ∪ B).IsOpen :=
  S.union_open h k

end Part

end TopologyByExample.Forcing.Internal.Space
