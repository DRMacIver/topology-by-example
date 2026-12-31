/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitStacks.Paths
import TopologyByExample.Forcing.OrbitStacks.Interpolate
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Extending a tree tower over its old rows

For each proposed new path take the trace of a disjoint old path, minus the row at
the lower endpoint of the proposed path. Its intersection with any row we need to
include is finite, by separating a shorter path if necessary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitStacks.Run

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R U i j k v w f : ZFSet.{u}}

local notation "W" => aleph1In V

private theorem old (h : Run V R U j f) (ht : Tree R) (hk : Anc R k j)
    (hi : Anc R i j) (hw : w ∈ j) (hv : Anc R v w) (ha : Apart W R i j v w) :
    Separate (apply f i) (apply f k) (apply f v) (apply f w) := by
  rcases (h.ord.mem (ht.lt hk)).mem_trichotomous (h.ord.mem (ht.lt hi)) with hl | rfl | hg
  · obtain ⟨m, hm, hh⟩ := (h.inc ht (ht.lt hi) (ht.chain hk hi hl)).1
    refine ⟨m, hm, fun n hn hmn ↦ ?_⟩
    obtain ⟨hp, hq⟩ := ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hn).1
    exact (hq (hh _ hp hmn)).elim
  · refine ⟨_, ZFSet.omega_zero, fun _ hn _ ↦ ?_⟩
    obtain ⟨hp, hq⟩ := ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hn).1
    exact (hq hp).elim
  exact h.sep ht (ht.lt hk) hw (ht.chain hi hk hg) hv (ha.shorten ht hk)

/-- The negative test for a triple consisting of the new lower endpoint and the
two endpoints of an old interval. -/
private def Forbidden (I R j f t n : ZFSet.{u}) : Prop :=
  ∃ i ∈ j, ∃ v ∈ j, ∃ w ∈ j, t = ZFSet.pair i (ZFSet.pair v w) ∧
    Anc R i j ∧ Anc R v w ∧ Apart I R i j v w ∧
    n ∉ apply f i ∧ n ∈ apply f w ∧ n ∉ apply f v

private theorem cut (h : Run V R U j f) (ht : Tree R) (hk : Anc R k j) (t : ZFSet.{u}) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → n ∈ apply f k → ¬ Forbidden W R j f t n := by
  by_cases hex : ∃ n, Forbidden W R j f t n
  swap
  · exact ⟨_, ZFSet.omega_zero, fun n _ _ _ hn ↦ hex ⟨n, hn⟩⟩
  obtain ⟨-, i, -, v, -, w, hw, rfl, hi, hv, ha, -⟩ := hex
  obtain ⟨m, hm, hh⟩ := h.old ht hk hi hw hv ha
  refine ⟨m, hm, fun n _ hmn hkn hn ↦ ?_⟩
  obtain ⟨i', -, v', -, w', -, he, -, -, -, hn', hw', hv'⟩ := hn
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact ZFSet.notMem_empty _ (hh n (ZFSet.mem_inter.mpr
    ⟨ZFSet.mem_sdiff.mpr ⟨hkn, hn'⟩, ZFSet.mem_sdiff.mpr ⟨hw', hv'⟩⟩) hmn)

/-- First meet the almost-inclusion and almost-disjointness constraints alone.
An additional infinite part can then be taken from outside all old rows. -/
theorem separator (h : Run V R U j f) (ht : Tree R) (hr : R ∈ V) (hf : f ∈ V) (hj : j ∈ W) :
    ∃ Z ∈ V, Z ⊆ ZFSet.omega ∧ (∀ i, Anc R i j → AlmostSubset (apply f i) Z) ∧
      ∀ i, Anc R i j → ∀ v w, w ∈ j → Anc R v w → Apart W R i j v w →
        Separate (apply f i) Z (apply f v) (apply f w) := by
  have hw := aleph1In_mem (M := V)
  have hm := trans hw hj
  have hc := isCountableIn_of_mem_aleph1In hj
  have hp := prod_mem hm hm
  have hpc := isCountableIn_prod hm hm hc hc
  obtain ⟨Z, hz, hs, ha, hb⟩ := interpolate hm hc (prod_mem hm hp)
    (isCountableIn_prod hm hp hc hpc) (P := fun i n ↦ Anc R i j ∧ n ∈ apply f i)
    (Q := Forbidden W R j f) (by unfold Anc; zfdef)
    (by unfold Forbidden Apart OnPath Anc; zfdef) (by
      intro k _ t _
      by_cases hek : Anc R k j
      · obtain ⟨m, hm, hh⟩ := h.cut ht hek t
        exact ⟨m, hm, fun n hn hl hk ↦ hh n hn hl hk.2⟩
      exact ⟨_, ZFSet.omega_zero, fun _ _ _ hk ↦ (hek hk.1).elim⟩)
  refine ⟨Z, hz, hs, fun i hi ↦ ?_, fun i hi v w hw hv hap ↦ ?_⟩
  · obtain ⟨m, hm, hh⟩ := ha i (ht.lt hi)
    exact ⟨m, hm, fun n hn hl ↦ hh n ((h.step (ht.lt hi)).1.1 hn) hl ⟨hi, hn⟩⟩
  have hvi := h.ord.mem_trans (ht.lt hv) hw
  obtain ⟨m, hm, hh⟩ := hb _ (ZFSet.pair_mem_prod.mpr
    ⟨ht.lt hi, ZFSet.pair_mem_prod.mpr ⟨hvi, hw⟩⟩)
  refine ⟨m, hm, fun n hn hl ↦ ?_⟩
  obtain ⟨hn₁, hn₂⟩ := ZFSet.mem_inter.mp hn
  obtain ⟨hnz, hni⟩ := ZFSet.mem_sdiff.mp hn₁
  exact (hh n (hs hnz) hl ⟨i, ht.lt hi, v, hvi, w, hw, rfl, hi, hv, hap,
    hni, ZFSet.mem_sdiff.mp hn₂⟩ hnz).elim

end TopologyByExample.Forcing.OrbitStacks.Run
