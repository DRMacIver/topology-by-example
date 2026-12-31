/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitSelection.Uniform
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Boolean.Reading.NameReading

/-!
# Listing the possible readings in the ground model

Use one ordinal list of all tables of conditions on pairs of countable
ordinals. Every subset of the square in an orbit extension appears on this
list when read with the orbit filter. Thus if a suitable order belongs to
that extension, the first suitable reading gives one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitSelection

open TransitiveModel OrbitChoice

/-- The raw tables. A table need not have antichain rows or use only
conditions in the relevant prefix. -/
@[expose] def tables (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  funsIn V (ZFSet.prod (aleph1In V) (aleph1In V))
    (powersetIn V (fsDomain V (aleph2In V)))

/-- An ordinal enumeration covering all tables. -/
structure Listing (V : Set ZFSet.{u}) [TransitiveModel V] (L : ZFSet.{u}) : Prop where
  mem : L ∈ V
  ordinal : ZFSet.IsOrdinal (dom L)
  covers : ∀ T ∈ tables V, ∃ i ∈ dom L, apply L i = T

theorem exists_list (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ L, Listing V L := by
  have ht : tables V ∈ V := funsIn_mem (prod_mem aleph1In_mem aleph1In_mem)
    (powersetIn_mem (fsDomain_mem aleph2In_mem))
  obtain ⟨α, -, ho, L, hl, hf, hs⟩ := TransitiveModel.choice ht
  refine ⟨L, hl, (dom_eq_of_isFunc hf).symm ▸ ho, fun T hT ↦ ?_⟩
  obtain ⟨i, -, hi⟩ := hs T hT
  exact ⟨i, mem_dom.mpr ⟨_, hi⟩, apply_eq_of_mem (isFunction_of_isFunc hf) hi⟩

namespace Listing

open Boolean.Reading

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {V : Set ZFSet.{u}} [TransitiveModel V] {L k x R : ZFSet.{u}}

/-- Read a subset of the square from an entry on the list. -/
theorem exists_index (hL : Listing M.carrier L)
    (hQ : Q.P ⊆ fsDomain M.carrier (aleph2In M.carrier))
    (hg : IsGeneric Q G) (ho : aleph1In V = aleph1In M.carrier)
    (hr : R ∈ (M.extend _ hg).carrier) (hs : R ⊆ ZFSet.prod (aleph1In V) (aleph1In V)) :
    ∃ i ∈ dom L, fsEvalRel V (apply L i) (genericSet Q G) = R := by
  rw [ho] at hs
  have hw := aleph1In_mem (M := M.carrier)
  have hd := fsDomain_mem (aleph2In_mem (M := M.carrier))
  obtain ⟨T, ht, hr'⟩ := exists_nice_subset_code hg (prod_mem hw hw) hr hs
  obtain ⟨hm, hf⟩ := (mem_funsIn (prod_mem hw hw) (antichainsIn_mem Q)).mp ht
  have ht' : T ∈ tables M.carrier := by
    refine (mem_funsIn (prod_mem hw hw) (powersetIn_mem hd)).mpr
      ⟨hm, isFunc_mono hf fun p hp ↦ ?_⟩
    obtain ⟨hm, ha⟩ := (mem_antichainsIn Q).mp hp
    exact (mem_powersetIn hd).mpr ⟨hm, fun _ hz ↦ hQ (ha.1 hz)⟩
  obtain ⟨i, hi, hi'⟩ := hL.covers T ht'
  refine ⟨i, hi, ?_⟩
  rw [hi', hr']
  ext z
  rw [fsEvalRel, ZFSet.mem_sep, ho, mem_readCoded]
  exact and_congr_right fun _ ↦ exists_congr fun _ ↦
    by rw [mem_genericSet hg.subset, and_comm]

/-- If an order from the orbit extension has the desired presentation in the full
model, then so does the order selected using the orbit filter. -/
theorem kind (hL : Listing M.carrier L) (hQ : Q.P ⊆ fsDomain M.carrier (aleph2In M.carrier))
    (hg : IsGeneric Q G) (ho : aleph1In V = aleph1In M.carrier)
    (hr : R ∈ (M.extend _ hg).carrier) (h : Kind V k x R) :
    Kind V k x (select V L k x (genericSet Q G)) := by
  obtain ⟨i, hi, he⟩ := hL.exists_index hQ hg ho hr h.2.1
  exact kind_of_candidate hL.ordinal ⟨i, hi, he.symm ▸ h⟩

end Listing

assert_standard_axioms exists_list
assert_standard_axioms Listing.kind

end TopologyByExample.Forcing.OrbitSelection
