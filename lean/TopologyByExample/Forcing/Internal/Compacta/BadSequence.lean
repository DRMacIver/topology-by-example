/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.SequenceClosure
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Splitting a sequence without a convergent subsequence

For every infinite set `S` of selected indices, first find a cluster point. The sequence
along `S` does not converge to that point, so infinitely many terms avoid some open
neighbourhood `U`. Shrink `U` and take the indices visiting the smaller open set. The
two sets of indices are disjoint and the resulting subsequences have disjoint
closures, hence disjoint sets of cluster points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- A sequence in a compact Hausdorff space without an internal convergent subsequence. -/
structure BadSequence (M : Set ZFSet.{u}) [TransitiveZF M] (X τ f : ZFSet.{u}) : Prop where
  carrier_mem : X ∈ M
  opens_mem : τ ∈ M
  topology : IsTopology M X τ
  compact : Compact M X τ
  hausdorff : Hausdorff X τ
  seq : f ∈ funsIn M ZFSet.omega X
  bad : ∀ A ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega A →
    ∀ y ∈ X, ¬ ConvergesAlong τ f A y

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ f S : ZFSet.{u}}

/-- The function coding a bad sequence belongs to the model. -/
theorem BadSequence.mem (h : BadSequence M X τ f) : f ∈ M :=
  trans (funsIn_mem omega_mem h.carrier_mem) h.seq

/-- There are two further subsequences with disjoint closures. -/
theorem BadSequence.split_closed (h : BadSequence M X τ f) (hs : S ∈ powersetIn M ZFSet.omega)
    (hi : IsInfiniteSubOmega S) :
    ∃ A ∈ powersetIn M ZFSet.omega, ∃ B ∈ powersetIn M ZFSet.omega,
      A ⊆ S ∧ B ⊆ S ∧ IsInfiniteSubOmega A ∧ IsInfiniteSubOmega B ∧ A ∩ B = ∅ ∧
      ∀ z ∈ X, TraceAdherent τ f A z → ¬ TraceAdherent τ f B z := by
  have hsM := trans (powersetIn_mem omega_mem) hs
  obtain ⟨y, hy, hc⟩ := h.compact.cluster h.carrier_mem h.opens_mem h.seq hsM hi
  have hn := h.bad S hs hi y hy
  unfold ConvergesAlong at hn
  push Not at hn
  obtain ⟨U, hU, hyU, hn⟩ := hn
  obtain ⟨V, hV, hyV, hv⟩ :=
    h.compact.shrink h.opens_mem h.topology h.hausdorff hU hyU
  let A := ZFSet.sep (fun n ↦ apply f n ∈ V) S
  let B := ZFSet.sep (fun n ↦ apply f n ∉ U) S
  have hAs : A ⊆ ZFSet.omega := fun _ hn ↦ hi.1 (ZFSet.mem_sep.mp hn).1
  have hBs : B ⊆ ZFSet.omega := fun _ hn ↦ hi.1 (ZFSet.mem_sep.mp hn).1
  refine ⟨A, (mem_powersetIn omega_mem).mpr
    ⟨by unfold A; in_model [h.mem, h.opens_mem], hAs⟩,
    B, (mem_powersetIn omega_mem).mpr
    ⟨by unfold B; in_model [h.mem, h.opens_mem], hBs⟩,
    ZFSet.sep_subset, ZFSet.sep_subset, ⟨hAs, fun k hk ↦ ?_⟩, ⟨hBs, fun k hk ↦ ?_⟩, ?_, ?_⟩
  · obtain ⟨n, hn, hkn, he⟩ := hc V hV hyV k hk
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hn, he⟩, hkn⟩
  · obtain ⟨n, hn, hkn, he⟩ := hn k hk
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hn, he⟩, hkn⟩
  · apply ZFSet.ext
    intro n
    refine iff_of_false (fun hn ↦ ?_) (ZFSet.notMem_empty n)
    obtain ⟨ha, hb⟩ := ZFSet.mem_inter.mp hn
    have hfv := (ZFSet.mem_sep.mp ha).2
    exact (ZFSet.mem_sep.mp hb).2
      (hv _ (h.topology.subset hV hfv) fun _ _ hw ↦ ⟨_, hfv, hw⟩)
  · intro z hz ha hb
    have hzU := hv z hz (ha.adherent fun _ hn ↦ (ZFSet.mem_sep.mp hn).2)
    obtain ⟨n, hn, he⟩ := hb U hU hzU
    exact (ZFSet.mem_sep.mp hn).2 he

/-- There are two further subsequences with disjoint sets of cluster points. -/
theorem BadSequence.split (h : BadSequence M X τ f) (hs : S ∈ powersetIn M ZFSet.omega)
    (hi : IsInfiniteSubOmega S) :
    ∃ A ∈ powersetIn M ZFSet.omega, ∃ B ∈ powersetIn M ZFSet.omega,
      A ⊆ S ∧ B ⊆ S ∧ IsInfiniteSubOmega A ∧ IsInfiniteSubOmega B ∧ A ∩ B = ∅ ∧
      ∀ z ∈ X, ClusterAlong τ f A z → ¬ ClusterAlong τ f B z := by
  obtain ⟨A, ha, B, hb, h₁, h₂, hi, hj, hd, hsep⟩ := h.split_closed hs hi
  exact ⟨A, ha, B, hb, h₁, h₂, hi, hj, hd, fun z hz h h' ↦
    hsep z hz h.traceAdherent h'.traceAdherent⟩

end TopologyByExample.Forcing.Internal
