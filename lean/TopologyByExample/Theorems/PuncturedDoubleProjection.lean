/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PuncturedDouble
public import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Topology.Sequences

/-!
# The projection tested on locally connected spaces

The projection of the punctured double need not be continuous, since a
sequence of distinct tips always tends to the distinguished point. A map
from a first countable locally connected space nonetheless has continuous
projection. First exclude the unwanted values on the first copy by a
convergent sequence argument. Local connectedness then excludes the
unwanted tips, since each would be isolated in a connected image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.PuncturedDouble

variable {X : Type*} [TopologicalSpace X] {p : X}

private theorem tip_open [T1Space X] {b : X} {U : Set X} (hu : IsOpen U) (hb : b ∈ U) :
    IsOpen (core '' (U \ {p}) ∪ tip '' {b} : Set (PuncturedDouble p)) := by
  refine isOpen_union (hu.sdiff isClosed_singleton) ?_ (fun h ↦ (h.2 rfl).elim)
  rintro x rfl
  have h : {p}ᶜ ∈ 𝓝[≠] x := by
    by_cases he : x = p
    · rw [he]
      exact self_mem_nhdsWithin
    exact mem_nhdsWithin_of_mem_nhds (isClosed_singleton.isOpen_compl.mem_nhds he)
  exact inter_mem (mem_nhdsWithin_of_mem_nhds (hu.mem_nhds hb)) h

/-- The projection is continuous at all points except possibly the distinguished point. -/
theorem continuousAt_coord [T1Space X] {x : PuncturedDouble p} (h : x ≠ core p) :
    ContinuousAt coord x := by
  refine tendsto_nhds.mpr fun U hu hx ↦ ?_
  refine mem_of_superset ((tip_open (p := p) hu hx).mem_nhds ?_) ?_
  · cases x with
    | core y => exact Or.inl ⟨y, ⟨hx, fun e ↦ h (congrArg core e)⟩, rfl⟩
    | tip y => exact Or.inr ⟨y, rfl, rfl⟩
  · rintro _ (⟨y, hy, rfl⟩ | ⟨y, hy, rfl⟩)
    · exact hy.1
    · exact (show y = coord x from hy).symm ▸ hx

variable [T2Space X]

private theorem open_avoid_sequence {u : ℕ → X} {x : X} (h : Tendsto u atTop (𝓝 x)) :
    IsOpen (core '' (insert x (range u))ᶜ ∪ tip '' {x}ᶜ : Set (PuncturedDouble p)) := by
  refine isOpen_union h.isCompact_insert_range.isClosed.isOpen_compl ?_
    (fun _ ↦ (finite_singleton _).compl_mem_cofinite)
  intro b hb
  classical
  let v (n : ℕ) := if u n = b then x else u n
  have hv : Tendsto v atTop (𝓝 x) := by
    intro S hs
    change ∀ᶠ n in atTop, v n ∈ S
    filter_upwards [h.eventually hs] with n hn
    dsimp only [v]
    split
    · exact mem_of_mem_nhds hs
    exact hn
  have hne : b ∉ insert x (range v) := by
    rintro (e | ⟨n, e⟩)
    · exact hb e
    unfold v at e
    split at e
    · exact hb e.symm
    contradiction
  have ho := hv.isCompact_insert_range.isClosed.isOpen_compl.mem_nhds hne
  filter_upwards [mem_nhdsWithin_of_mem_nhds ho, self_mem_nhdsWithin] with z hz hzb
  rintro (e | ⟨n, rfl⟩)
  · exact hz (Or.inl e)
  exact hz (Or.inr ⟨n, ite_eq_right hzb⟩)

variable [CompactSpace X] [FirstCountableTopology X]
  {D : Type*} [TopologicalSpace D] [FirstCountableTopology D] {f : D → PuncturedDouble p}

/-- First countability alone controls nearby values on the first copy. -/
theorem eventually_core (hf : Continuous f) {d : D} (hd : f d = core p)
    {W : Set X} (hw : W ∈ 𝓝 p) :
    ∀ᶠ z in 𝓝 d, ∀ y, f z = core y → y ∈ W := by
  by_contra hn
  have hb : ∃ᶠ z in 𝓝 d, ∃ y, f z = core y ∧ y ∉ W := by
    simpa only [Filter.Frequently, not_exists, not_and, not_not] using hn
  obtain ⟨z, hz, he⟩ := exists_seq_forall_of_frequently hb
  choose y hy hno using he
  obtain ⟨x, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq y
  have hx : p ≠ x := by
    rintro rfl
    obtain ⟨n, nh⟩ := (hlim.eventually hw).exists
    exact hno _ nh
  have hp : p ∉ insert x (range (y ∘ φ)) := by
    rintro (h | ⟨n, h⟩)
    · exact hx h
    exact hno _ (h.symm ▸ mem_of_mem_nhds hw)
  have ht := hf.continuousAt.tendsto.comp (hz.comp hφ.tendsto_atTop)
  rw [hd] at ht
  have hu := (open_avoid_sequence (p := p) hlim).mem_nhds
    (show core p ∈ _ from Or.inl ⟨_, hp, rfl⟩)
  obtain ⟨n, h⟩ := (ht.eventually hu).exists
  simp only [Function.comp_apply] at h
  rw [hy] at h
  rcases h with ⟨t, ht, h⟩ | ⟨t, ht, h⟩
  · exact ht (Or.inr ⟨n, (core.inj h).symm⟩)
  cases h

/-- The projection is continuous after precomposition by any continuous map
from a first countable locally connected domain. -/
theorem continuous_coord_comp [LocallyConnectedSpace D] (hf : Continuous f) :
    Continuous (coord ∘ f) := by
  rw [continuous_iff_continuousAt]
  intro d
  by_cases hd : f d = core p
  case neg => exact (continuousAt_coord hd).comp hf.continuousAt
  intro U hu
  rw [Function.comp_apply, hd] at hu
  obtain ⟨W, ⟨hw, hc⟩, hs⟩ := (closed_nhds_basis p).mem_iff.mp hu
  obtain ⟨S, ⟨ho, hm, hconn⟩, he⟩ :=
    (LocallyConnectedSpace.open_connected_basis d).mem_iff.mp (eventually_core hf hd hw)
  change ∀ᶠ z in 𝓝 d, coord (f z) ∈ U
  filter_upwards [ho.mem_nhds hm] with z hz
  cases hy : f z with
  | core y => exact hs (he hz y hy)
  | tip y =>
    apply hs
    change y ∈ W
    by_contra hn
    have hi := hconn.2.image f hf.continuousOn
    obtain ⟨q, ⟨t, ht, rfl⟩, hq, hv⟩ := hi _ _ isClosed_singleton.isOpen_compl
      (tip_open (p := p) hc.isOpen_compl hn)
      (fun w _ ↦ by
        by_cases e : w = tip y
        · exact Or.inr (Or.inr ⟨_, rfl, e.symm⟩)
        exact Or.inl e)
      ⟨core p, ⟨d, hm, hd⟩, by simp⟩ ⟨tip y, ⟨z, hz, hy⟩, Or.inr ⟨_, rfl, rfl⟩⟩
    rcases hv with ⟨w, hw, hwt⟩ | ⟨w, hw, hwt⟩
    · exact hw.1 (he ht w hwt.symm)
    exact hq (hwt.symm.trans (congrArg tip hw))

end TopologyByExample.PuncturedDouble
