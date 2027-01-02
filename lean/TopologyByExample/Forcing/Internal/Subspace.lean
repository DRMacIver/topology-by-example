/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Closure
public import TopologyByExample.Forcing.Internal.Traces
public import TopologyByExample.Forcing.Internal.Separation

/-!
# Internal subspaces

The opens are traces of ambient opens. For unions we take *all* ambient
opens whose traces belong to the family, avoiding any selection of
representatives. This also yields an internal witness to openness in the
ambient space when that is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal.Space.Part

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M} (Y : S.Part)
  {U V A x : ZFSet.{u}}

/-- The topology induced on a subset. -/
def traces : ZFSet.{u} := subspaceOpens M S.opens Y.val

theorem traces_mem : Y.traces ∈ M := subspaceOpens_mem S.opens_mem Y.mem

/-- An open set in the subspace is precisely the trace of an ambient open set. -/
theorem mem_traces : V ∈ Y.traces ↔ ∃ U ∈ S.opens, V = U ∩ Y.val :=
  mem_subspaceOpens S.opens_mem Y.mem

theorem trace_open (hu : U ∈ S.opens) : U ∩ Y.val ∈ Y.traces :=
  Y.mem_traces.mpr ⟨U, hu, rfl⟩

/-- All representatives of an internal family of traces. -/
def lifts (𝒰 : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun U ↦ U ∩ Y.val ∈ 𝒰) S.opens

theorem mem_lifts {𝒰 : ZFSet.{u}} :
    U ∈ Y.lifts 𝒰 ↔ U ∈ S.opens ∧ U ∩ Y.val ∈ 𝒰 := ZFSet.mem_sep

theorem lifts_mem {𝒰 : ZFSet.{u}} (h : 𝒰 ∈ M) :
    Y.lifts 𝒰 ∈ powersetIn M S.opens := by
  refine (mem_powersetIn S.opens_mem).mpr ⟨?_, ZFSet.sep_subset⟩
  unfold lifts
  in_model

theorem trace_sUnion {𝒰 : ZFSet.{u}} (h : 𝒰 ⊆ Y.traces) :
    ZFSet.sUnion 𝒰 = ZFSet.sUnion (Y.lifts 𝒰) ∩ Y.val := by
  ext x
  rw [ZFSet.mem_inter, ZFSet.mem_sUnion, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨V, hv, hx⟩
    obtain ⟨U, hu, rfl⟩ := Y.mem_traces.mp (h hv)
    obtain ⟨hxu, hxy⟩ := ZFSet.mem_inter.mp hx
    exact ⟨⟨U, Y.mem_lifts.mpr ⟨hu, hv⟩, hxu⟩, hxy⟩
  · rintro ⟨⟨U, hu, hx⟩, hy⟩
    exact ⟨_, (Y.mem_lifts.mp hu).2, ZFSet.mem_inter.mpr ⟨hx, hy⟩⟩

/-- The trace topology satisfies all four internal axioms. -/
theorem traces_topology : IsTopology M Y.val Y.traces := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro W hw
    obtain ⟨U, _, rfl⟩ := Y.mem_traces.mp hw
    exact fun _ hx ↦ (ZFSet.mem_inter.mp hx).2
  · exact Y.mem_traces.mpr ⟨_, S.topology.univ_open, ZFSet.ext fun _ ↦
      ⟨fun hx ↦ ZFSet.mem_inter.mpr ⟨Y.subset hx, hx⟩, fun hx ↦ (ZFSet.mem_inter.mp hx).2⟩⟩
  · intro U hu V hv
    obtain ⟨U, hoU, rfl⟩ := Y.mem_traces.mp hu
    obtain ⟨V, hoV, rfl⟩ := Y.mem_traces.mp hv
    refine Y.mem_traces.mpr ⟨_, S.topology.inter hoU hoV, ?_⟩
    ext
    simp only [ZFSet.mem_inter]
    tauto
  · intro 𝒰 h
    obtain ⟨hm, hs⟩ := (mem_powersetIn Y.traces_mem).mp h
    rw [Y.trace_sUnion hs]
    exact Y.trace_open (S.topology.sUnion (Y.lifts_mem hm))

/-- The subspace is a space of the very same model. -/
def subspace : Space M := ⟨Y.val, Y.traces, Y.mem, Y.traces_mem, Y.traces_topology⟩

/-- Adherence agrees with ambient adherence for a subset of a subspace. -/
theorem adherent_iff (ha : A ⊆ Y.val) (hx : x ∈ Y.val) :
    Adherent Y.traces A x ↔ Adherent S.opens A x := by
  constructor
  · intro h U hu hxu
    obtain ⟨y, hy, hyu⟩ := h _ (Y.trace_open hu) (ZFSet.mem_inter.mpr ⟨hxu, hx⟩)
    exact ⟨y, hy, (ZFSet.mem_inter.mp hyu).1⟩
  · intro h V hv hxv
    obtain ⟨U, hu, rfl⟩ := Y.mem_traces.mp hv
    obtain ⟨y, hy, hyu⟩ := h _ hu (ZFSet.mem_inter.mp hxv).1
    exact ⟨y, hy, ZFSet.mem_inter.mpr ⟨hyu, ha hy⟩⟩

/-- A sequence in a subspace converging there also converges in the ambient space. -/
theorem converges_of_subspace {f a : ZFSet.{u}} (hx : x ∈ Y.val)
    (h : ConvergesAlong Y.traces f a x) : ConvergesAlong S.opens f a x := by
  intro U hu hxu
  obtain ⟨k, hk, ht⟩ := h _ (Y.trace_open hu) (ZFSet.mem_inter.mpr ⟨hxu, hx⟩)
  exact ⟨k, hk, fun n hn hkn ↦ (ZFSet.mem_inter.mp (ht n hn hkn)).1⟩

/-- The closure of an internal countable set is internally separable. -/
theorem separable_closure (h : Y.Countable) :
    Separable M Y.closure.subspace.carrier Y.closure.subspace.opens :=
  ⟨Y.val, (mem_powersetIn Y.closure.mem).mpr ⟨Y.mem, Y.subset_closure⟩, h,
    fun _ hx ↦ (Y.closure.adherent_iff Y.subset_closure hx).mpr (Y.mem_closure_val.mp hx).2⟩

end TopologyByExample.Forcing.Internal.Space.Part
