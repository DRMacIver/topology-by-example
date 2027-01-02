/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.BasisOperations
public import TopologyByExample.Forcing.Internal.Reals.CylinderTests
public import TopologyByExample.Forcing.Sequence.Binary
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The open sets of Cantor subspaces

Initial segments form a countable indexed basis with finite levels.
The uniform formula for a subspace gives precisely the trace topology,
even in ZF without any countable choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- Open subsets of a set of binary reals, tested by finite initial segments. -/
def cantorOpens (M : Set ZFSet.{u}) [TransitiveZF M] (X : ZFSet.{u}) :=
  ZFSet.sep (fun U ↦ ∀ x ∈ U, ∃ s ∈ rndBinSeqs, s ⊆ x ∧ ∀ y ∈ X, s ⊆ y → y ∈ U)
    (powersetIn M X)

derive_zf cantorOpens

namespace Cylinders

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X Y U : ZFSet.{u}}

/-- The basis of all binary strings. -/
def basis (M : Set ZFSet.{u}) [TransitiveZF M] : IndexedBasis M where
  carrier := cantorRealsIn M
  index := rndBinSeqs
  carrier_mem := cantorRealsIn_mem
  index_mem := rndBinSeqs_mem
  holds s x := s ⊆ x
  definable := by zfdef
  cover x _ := ⟨_, empty_mem_rndBinSeqs, ZFSet.empty_subset x⟩
  refine x hx s hs hxs t ht hxt := by
    have hf := isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2
    obtain ⟨a, ha⟩ := BinarySequence.seq_dom hs
    obtain ⟨b, hb⟩ := BinarySequence.seq_dom ht
    have ho : (ZFSet.omega.{u}).IsOrdinal := isOrdinal_omega
    rcases (ho.mem (zfNat_mem_omega a)).subset_total (ho.mem (zfNat_mem_omega b)) with h | h
    · have hst := subset_of_dom_subset hf hxs hxt (by rwa [ha, hb])
      exact ⟨t, ht, hxt, fun _ _ h ↦ ⟨fun _ h' ↦ h (hst h'), h⟩⟩
    · have hts := subset_of_dom_subset hf hxt hxs (by rwa [ha, hb])
      exact ⟨s, hs, hxs, fun _ _ h ↦ ⟨h, fun _ h' ↦ h (hts h')⟩⟩

/-- Length bounds on binary strings. -/
def levels (M : Set ZFSet.{u}) [TransitiveZF M] : Levels M rndBinSeqs where
  count := isCountableIn_rndBinSeqs
  fits s k := dom s ⊆ k
  definable := by zfdef
  finite k hk := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    exact BinarySequence.finite_level n
  mono _ _ _ _ _ _ h hs := fun _ hx ↦ h (hs hx)
  exhaust s hs := by
    obtain ⟨n, hn⟩ := BinarySequence.seq_dom hs
    exact ⟨_, zfNat_mem_omega n, fun _ h ↦ hn ▸ h⟩

/-- The indexed basis restricted to the subspace X. -/
abbrev sub (h : X ∈ powersetIn M (cantorRealsIn M)) :=
  (basis M).trace ((basis M).space.part h)

theorem opens (h : X ∈ powersetIn M (cantorRealsIn M)) :
    (sub h).space.opens = cantorOpens M X := by
  have hm := ((mem_powersetIn cantorRealsIn_mem).mp h).1
  ext U
  rw [cantorOpens, ZFSet.mem_sep, mem_powersetIn hm]
  constructor
  · intro hu
    refine ⟨⟨trans (sub h).space.opens_mem hu, (sub h).space.topology.subset hu⟩,
      fun x hx ↦ ?_⟩
    obtain ⟨s, hs, hxs, hs'⟩ := (sub h).neighbourhood hu hx
    exact ⟨s, hs, ((sub h).mem_basic.mp hxs).2,
      fun _ hy hsy ↦ hs' ((sub h).mem_basic.mpr ⟨hy, hsy⟩)⟩
  · rintro ⟨⟨hu, hs⟩, hr⟩
    refine (sub h).isOpen_iff.mpr ⟨hu, fun x hx ↦ ?_⟩
    obtain ⟨s, hi, hxs, hr⟩ := hr x hx
    exact ⟨s, hi, (sub h).mem_basic.mpr ⟨hs hx, hxs⟩,
      fun _ hy ↦ hr _ ((sub h).mem_basic.mp hy).1 ((sub h).mem_basic.mp hy).2⟩

theorem trace_opens (h : X ∈ powersetIn M (cantorRealsIn M)) :
    cantorOpens M X = subspaceOpens M (basis M).space.opens X := by
  rw [← opens h, sub, IndexedBasis.trace_space]
  rfl

theorem rectangle_opens (h : X ∈ powersetIn M (cantorRealsIn M))
    (k : Y ∈ powersetIn M (cantorRealsIn M)) :
    ((sub h).prod (sub k)).space.opens =
      productOpens M X (cantorOpens M X) Y (cantorOpens M Y) := by
  rw [IndexedBasis.prod_opens, opens h, opens k]
  rfl

end Cylinders

end TopologyByExample.Forcing.Internal
