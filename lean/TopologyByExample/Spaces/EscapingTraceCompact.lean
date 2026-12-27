/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceConvergence
public import Mathlib.Topology.Compactness.Compact

/-!
# Compact tails and compact extensions

An open set covering the original compact copy leaves only finitely
many integers. The same finite-remainder argument applies to a tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology

variable {X : Type} [TopologicalSpace X] {M : Data X}

theorem compact_of_finite_outside {K S : Set M.Space} (hc : IsCompact K) (hs : K ⊆ S)
    (h : ∀ U, IsOpen U → K ⊆ U → (S \ U).Finite) : IsCompact S := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι V hv hV
  obtain ⟨T, hT⟩ := hc.elim_finite_subcover V hv (hs.trans hV)
  obtain ⟨R, hR⟩ := (h _ (isOpen_biUnion fun i _ ↦ hv i) hT).isCompact.elim_finite_subcover
    V hv (sdiff_subset.trans hV)
  refine ⟨T ∪ R, ?_⟩
  intro p hp
  by_cases he : p ∈ ⋃ i ∈ T, V i
  · obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp he
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hi'⟩
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (hR ⟨hp, he⟩)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hi'⟩

theorem misses_compact {K : Set X} (a : Subtype M.Escapes) (hc : IsCompact K) :
    K ∉ M.point a.val := by
  intro hn
  obtain ⟨x, _, hx⟩ := hc.ultrafilter_le_nhds' (M.point a.val) hn
  exact a.property.2 ⟨x, hx⟩

variable (M)

theorem tail_compact (a : Subtype M.Escapes) (k : ℕ) : IsCompact (M.tail a k) := by
  refine compact_of_finite_outside (K := {limit a}) isCompact_singleton
    (singleton_subset_iff.mpr (limit_tail.mpr rfl)) ?_
  intro U hu hs
  obtain ⟨l, hl⟩ := tail_of_open hu (hs rfl)
  refine ((finite_Iio l).image (added (M := M))).subset ?_
  rintro (x | n | b) ⟨hp, hn⟩
  · exact (old_tail hp).elim
  · exact ⟨n, lt_of_not_ge (fun h ↦ hn (hl (added_tail.mpr ⟨hp.1, h⟩))), rfl⟩
  exact (hn (hl (limit_tail.mpr (limit_tail.mp hp)))).elim

theorem no_escape [CompactSpace X] (a : Subtype M.Escapes) : False :=
  misses_compact a isCompact_univ Filter.univ_mem

instance [CompactSpace X] : CompactSpace M.Space := by
  refine ⟨compact_of_finite_outside (isCompact_univ.image M.old_continuous) (subset_univ _) ?_⟩
  intro U hu hs
  have hf : {n | added n ∉ U}.Finite := by
    by_contra hi
    obtain ⟨x | n | a, hx⟩ := M.accumulates _ hi
    · have he := hx U (hu.mem_nhds (hs ⟨x, mem_univ _, rfl⟩))
      exact he (finite_empty.subset fun _ h ↦ (h.1 h.2).elim)
    · have he := hx _ ((M.singleton_open n).mem_nhds rfl)
      exact he ((finite_singleton n).subset fun _ h ↦ Space.added.inj h.2)
    exact M.no_escape a
  refine (hf.image (added (M := M))).subset ?_
  rintro (x | n | a) ⟨_, hp⟩
  · exact (hp (hs ⟨x, mem_univ _, rfl⟩)).elim
  · exact ⟨n, hp, rfl⟩
  exact (M.no_escape a).elim

theorem compact_iff : CompactSpace M.Space ↔ CompactSpace X :=
  ⟨fun _ ↦ M.embedding.compactSpace, fun _ ↦ inferInstance⟩

end TopologyByExample.EscapingTraces.Data
