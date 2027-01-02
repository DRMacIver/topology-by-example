/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basis
public import TopologyByExample.Forcing.Model.Image
public import TopologyByExample.Forcing.Model.Expressions
import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Indexed bases in a model

A code determines a basic open by a definable membership test. Codes
may repeat opens. To code an arbitrary open use all basic opens contained
in it, which avoids selecting a preferred subfamily.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- A basis described by its pointwise membership relation. -/
structure IndexedBasis (M : Set ZFSet.{u}) where
  carrier : ZFSet.{u}
  index : ZFSet.{u}
  carrier_mem : carrier ∈ M
  index_mem : index ∈ M
  holds : ZFSet.{u} → ZFSet.{u} → Prop
  definable : Definable2 M holds
  cover : ∀ x ∈ carrier, ∃ i ∈ index, holds i x
  refine : ∀ x ∈ carrier, ∀ i ∈ index, holds i x → ∀ j ∈ index, holds j x →
    ∃ k ∈ index, holds k x ∧ ∀ y ∈ carrier, holds k y → holds i y ∧ holds j y

namespace IndexedBasis

variable {M : Set ZFSet.{u}} [TransitiveZF M] (B : IndexedBasis M)
  {x i U V : ZFSet.{u}}

def basic (i : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (B.holds i) B.carrier

omit [TransitiveZF M] in
theorem mem_basic : x ∈ B.basic i ↔ x ∈ B.carrier ∧ B.holds i x := ZFSet.mem_sep

theorem basic_mem (hi : i ∈ B.index) : B.basic i ∈ M := by
  have hx := B.carrier_mem
  have hm := trans B.index_mem hi
  unfold basic
  apply DefTerm.const_mem
  zfdef [B.definable]

theorem basic_def : Definable2 M (fun i U ↦ U = B.basic i) := by
  have hx := B.carrier_mem
  unfold basic
  zfdef [B.definable]

def basis : Basis M where
  carrier := B.carrier
  basic := imageOf B.index B.basic
  carrier_mem := B.carrier_mem
  basic_mem := by
    have hx := B.carrier_mem
    have hi := B.index_mem
    unfold basic
    apply DefTerm.const_mem
    zfdef [B.definable]
  cover x hx := by
    obtain ⟨i, hi, h⟩ := B.cover _ hx
    exact ⟨_, mem_imageOf.mpr ⟨_, hi, rfl⟩, B.mem_basic.mpr ⟨hx, h⟩⟩
  refine x hx U hU hu V hV hv := by
    obtain ⟨i, hi, rfl⟩ := mem_imageOf.mp hU
    obtain ⟨j, hj, rfl⟩ := mem_imageOf.mp hV
    obtain ⟨k, hk, h, hs⟩ := B.refine _ hx _ hi (B.mem_basic.mp hu).2 _ hj (B.mem_basic.mp hv).2
    refine ⟨_, mem_imageOf.mpr ⟨_, hk, rfl⟩, B.mem_basic.mpr ⟨hx, h⟩, fun y hy hky ↦ ?_⟩
    obtain ⟨hi, hj⟩ := hs y hy (B.mem_basic.mp hky).2
    exact ZFSet.mem_inter.mpr ⟨B.mem_basic.mpr ⟨hy, hi⟩, B.mem_basic.mpr ⟨hy, hj⟩⟩

abbrev space := B.basis.space

theorem basic_open (hi : i ∈ B.index) : B.basic i ∈ B.space.opens :=
  B.basis.basic_open (mem_imageOf.mpr ⟨i, hi, rfl⟩) ZFSet.sep_subset

theorem neighbourhood (hu : U ∈ B.space.opens) (hx : x ∈ U) :
    ∃ i ∈ B.index, x ∈ B.basic i ∧ B.basic i ⊆ U := by
  obtain ⟨V, hv, hxv, h⟩ := B.basis.neighbourhood hu hx
  obtain ⟨i, hi, rfl⟩ := mem_imageOf.mp hv
  exact ⟨i, hi, hxv, fun _ hy ↦ h _ (B.mem_basic.mp hy).1 hy⟩

theorem isOpen_iff : U ∈ B.space.opens ↔ U ∈ M ∧
    ∀ x ∈ U, ∃ i ∈ B.index, x ∈ B.basic i ∧ B.basic i ⊆ U := by
  refine ⟨fun h ↦ ⟨trans B.space.opens_mem h, fun _ hx ↦ B.neighbourhood h hx⟩, ?_⟩
  rintro ⟨hm, h⟩
  refine B.space.open_of_nhds hm fun x hx ↦ ?_
  obtain ⟨i, hi, hs⟩ := h x hx
  exact ⟨_, B.basic_open hi, hs⟩

def code (U : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun i ↦ B.basic i ⊆ U) B.index

omit [TransitiveZF M] in
theorem mem_code : i ∈ B.code U ↔ i ∈ B.index ∧ B.basic i ⊆ U := ZFSet.mem_sep

theorem code_subset (hu : U ∈ B.space.opens) (h : B.code U ⊆ B.code V) : U ⊆ V := by
  intro x hx
  obtain ⟨i, hi, hxi, hs⟩ := B.neighbourhood hu hx
  exact (B.mem_code.mp (h (B.mem_code.mpr ⟨hi, hs⟩))).2 hxi

theorem opens_inject : HasInjectionIn M B.space.opens (powersetIn M B.index) := by
  have hx := B.carrier_mem
  have hi := B.index_mem
  refine hasInjectionIn_of_unique (P := fun U A ↦ A = B.code U) B.space.opens_mem
    (powersetIn_mem hi) (by unfold code basic; zfdef [B.definable]) (fun U hu ↦ ?_)
    (fun _ _ _ _ _ _ h k ↦ h.trans k.symm) ?_
  · have hm := trans B.space.opens_mem hu
    refine ⟨_, (mem_powersetIn hi).mpr ⟨?_, ZFSet.sep_subset⟩, rfl⟩
    unfold basic
    apply DefTerm.const_mem
    zfdef [B.definable]
  · intro U hu V hv _ _ h k
    have he := h.symm.trans k
    exact ZFSet.ext fun _ ↦ ⟨fun h ↦ B.code_subset hu (fun _ hi ↦ he ▸ hi) h,
      fun h ↦ B.code_subset hv (fun _ hi ↦ he.symm ▸ hi) h⟩

/-- In particular the topology of a second-countable space has a real code for each open. -/
theorem small_opens (hc : IsCountableIn M B.index) :
    HasInjectionIn M B.space.opens (powersetIn M ZFSet.omega) :=
  hasInjectionIn_trans B.space.opens_mem (powersetIn_mem B.index_mem) (powersetIn_mem omega_mem)
    B.opens_inject (hasInjectionIn_powersetIn_of_hasInjectionIn B.index_mem omega_mem hc)

end IndexedBasis

end TopologyByExample.Forcing.Internal
