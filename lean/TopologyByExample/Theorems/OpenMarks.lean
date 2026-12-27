/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.CompactBounded
import Mathlib.Tactic.TypeStar

/-!
# Sequence compactness detected by isolated marks

Mark the points of one space by isolated points of another. If these
marks project back continuously from a closed subspace containing
them, then weak compactness tests on open sets yield compactness
tests on sequences of points in the former space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A choice of isolated marks inside a closed set on which their inverse extends. -/
structure OpenMarks (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- An isolated point for each point of the original space. -/
  mark : X → Y
  /-- Each mark is isolated. -/
  isolated : ∀ x, IsOpen {mark x}
  /-- A closed subspace containing the marks. -/
  carrier : Set Y
  /-- The carrier is closed. -/
  closed : IsClosed carrier
  /-- All marks lie in the carrier. -/
  mem : ∀ x, mark x ∈ carrier
  /-- The projection on the carrier, extended arbitrarily outside. -/
  proj : Y → X
  /-- Continuity is only required on the carrier. -/
  continuousOn : ContinuousOn proj carrier
  /-- The marks give a section of the projection. -/
  left : ∀ x, proj (mark x) = x

namespace OpenMarks

variable (M : OpenMarks X Y)

private theorem project_nhds {y : Y} (hy : y ∈ M.carrier) {U : Set X} (hu : U ∈ 𝓝 (M.proj y)) :
    ∃ V ∈ 𝓝 y, ∀ x, (V ∩ {M.mark x}).Nonempty → x ∈ U := by
  obtain ⟨V, hv, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp
    (M.continuousOn y hy hu)
  refine ⟨V, hv, ?_⟩
  rintro x ⟨_, hx, rfl⟩
  simpa only [mem_preimage, M.left] using hs ⟨hx, M.mem x⟩

private theorem in_carrier {y : Y}
    (h : ∀ V ∈ 𝓝 y, ∃ x, (V ∩ {M.mark x}).Nonempty) : y ∈ M.carrier := by
  by_contra hn
  obtain ⟨x, _, ha, rfl⟩ := h _ (M.closed.isOpen_compl.mem_nhds hn)
  exact ha (M.mem x)

include M

/-- Feeble compactness detects countable compactness through isolated marks. -/
theorem countablyCompact (h : FeeblyCompactSpace Y) : CountablyCompactSpace X := by
  refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_)
  obtain ⟨y, hy⟩ := h (fun n ↦ {M.mark (u n)}) (fun _ ↦ M.isolated _)
    (fun _ ↦ singleton_nonempty _)
  have hm := M.in_carrier (y := y) fun V hv ↦ by
    obtain ⟨n, hn⟩ := (hy V hv).exists
    exact ⟨u n, hn⟩
  refine ⟨M.proj y, mem_univ _, mapClusterPt_iff_frequently.mpr fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := M.project_nhds hm hu
  exact (hy V hv).mono fun n hn ↦ hs (u n) hn

/-- Sequential pseudocompactness detects sequential compactness through isolated marks. -/
theorem seqCompact (h : SequentiallyPseudocompactSpace Y) : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨y, φ, hm, hy⟩ := h (fun n ↦ {M.mark (u n)}) (fun _ ↦ M.isolated _)
    (fun _ ↦ singleton_nonempty _)
  have he := M.in_carrier (y := y) fun V hv ↦ by
    obtain ⟨n, hn⟩ := (hy V hv).exists
    exact ⟨u (φ n), hn⟩
  refine ⟨M.proj y, mem_univ _, φ, hm, tendsto_def.mpr fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := M.project_nhds he hu
  exact (hy V hv).mono fun n hn ↦ hs (u (φ n)) hn

/-- Weak compact-boundedness detects total countable compactness through isolated marks. -/
theorem totallyCountablyCompact (h : WeaklyCompactBoundedSpace Y) :
    TotallyCountablyCompactSpace X := by
  intro u
  obtain ⟨K, hk, he⟩ := h (fun n ↦ {M.mark (u n)}) (fun _ ↦ M.isolated _)
    (fun _ ↦ singleton_nonempty _)
  refine ⟨_, (hk.inter_right M.closed).image_of_continuousOn
    (M.continuousOn.mono inter_subset_right), he.mono ?_⟩
  rintro n ⟨_, rfl, hn⟩
  exact ⟨_, ⟨hn, M.mem (u n)⟩, M.left _⟩

/-- Compact-boundedness detects compact containment for every sequence of owners. -/
theorem compact_range (h : CompactBoundedSpace Y) (u : ℕ → X) :
    ∃ K : Set X, IsCompact K ∧ range u ⊆ K := by
  obtain ⟨K, hk, he⟩ := h (fun n ↦ {M.mark (u n)}) (fun _ ↦ M.isolated _)
    (fun _ ↦ singleton_nonempty _)
  refine ⟨_, (hk.inter_right M.closed).image_of_continuousOn
    (M.continuousOn.mono inter_subset_right), ?_⟩
  rintro _ ⟨n, rfl⟩
  obtain ⟨_, rfl, hn⟩ := he n
  exact ⟨_, ⟨hn, M.mem (u n)⟩, M.left _⟩

end OpenMarks

end TopologyByExample
