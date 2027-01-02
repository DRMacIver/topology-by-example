/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.MengerChoice
public import TopologyByExample.Forcing.Internal.Subspace
import TopologyByExample.Forcing.Cardinals.CountableGeneration
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Levels of a product basis and traces of indexed bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- A pair is below a bound exactly when both components are. -/
def Levels.prod {I J : ZFSet.{u}} (L : Levels M I) (K : Levels M J) (hi : I ∈ M) (hj : J ∈ M) :
    Levels M (ZFSet.prod I J) where
  count := isCountableIn_prod hi hj L.count K.count
  fits z k := L.fits (pairLeft z) k ∧ K.fits (pairRight z) k
  definable := by zfdef [L.definable, K.definable]
  finite k hk := by
    refine ((L.finite k hk).image2 ZFSet.pair (K.finite k hk)).subset ?_
    rintro z ⟨hz, h⟩
    obtain ⟨i, hi', j, hj', rfl⟩ := ZFSet.mem_prod.mp hz
    simp only [pairLeft_pair, pairRight_pair] at h
    exact ⟨i, ⟨hi', h.1⟩, j, ⟨hj', h.2⟩, rfl⟩
  mono z hz k hk l hl hs := by
    obtain ⟨i, hi', j, hj', rfl⟩ := ZFSet.mem_prod.mp hz
    simp only [pairLeft_pair, pairRight_pair]
    exact fun h ↦ ⟨L.mono _ hi' _ hk _ hl hs h.1, K.mono _ hj' _ hk _ hl hs h.2⟩
  exhaust z hz := by
    obtain ⟨i, hi', j, hj', rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨k, hk, h⟩ := L.exhaust _ hi'
    obtain ⟨l, hl, h'⟩ := K.exhaust _ hj'
    have hkl := union_mem_omega hk hl
    simp only [pairLeft_pair, pairRight_pair]
    exact ⟨_, hkl, L.mono _ hi' _ hk _ hkl (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) h,
      K.mono _ hj' _ hl _ hkl (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) h'⟩

namespace IndexedBasis

variable (B : IndexedBasis M) (Y : B.space.Part)

/-- Reuse the codes and membership test on a subspace. -/
def trace : IndexedBasis M where
  carrier := Y.val
  index := B.index
  carrier_mem := Y.mem
  index_mem := B.index_mem
  holds := B.holds
  definable := B.definable
  cover x hx := B.cover x (Y.subset hx)
  refine _ hx _ hi hix _ hj hjx := by
    obtain ⟨k, hk, h, hs⟩ := B.refine _ (Y.subset hx) _ hi hix _ hj hjx
    exact ⟨k, hk, h, fun y hy ↦ hs y (Y.subset hy)⟩

theorem trace_basic (i : ZFSet.{u}) : (B.trace Y).basic i = B.basic i ∩ Y.val := by
  ext x
  rw [mem_basic, ZFSet.mem_inter, mem_basic]
  exact ⟨fun ⟨h, k⟩ ↦ ⟨⟨Y.subset h, k⟩, h⟩, fun ⟨⟨_, k⟩, h⟩ ↦ ⟨h, k⟩⟩

theorem trace_space : (B.trace Y).space = Y.subspace := by
  refine Space.ext rfl ?_
  ext U
  constructor
  · intro hu
    obtain ⟨hm, h⟩ := (B.trace Y).isOpen_iff.mp hu
    refine Y.subspace.open_of_nhds hm fun x hx ↦ ?_
    obtain ⟨i, hi, hxi, hs⟩ := h x hx
    rw [trace_basic] at hxi hs
    exact ⟨_, Y.trace_open (B.basic_open hi), hxi, hs⟩
  · intro hu
    refine (B.trace Y).isOpen_iff.mpr ⟨trans Y.traces_mem hu, ?_⟩
    obtain ⟨V, hv, rfl⟩ := Y.mem_traces.mp hu
    intro x hx
    obtain ⟨hx, hy⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨i, hi, hxi, hs⟩ := B.neighbourhood hv hx
    refine ⟨i, hi, ?_⟩
    rw [trace_basic]
    exact ⟨ZFSet.mem_inter.mpr ⟨hxi, hy⟩, fun _ h ↦ ZFSet.mem_inter.mpr
      ⟨hs (ZFSet.mem_inter.mp h).1, (ZFSet.mem_inter.mp h).2⟩⟩

end IndexedBasis

end TopologyByExample.Forcing.Internal
