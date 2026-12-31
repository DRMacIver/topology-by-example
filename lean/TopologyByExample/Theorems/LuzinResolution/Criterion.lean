/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Stability
public import TopologyByExample.Theorems.LuzinResolution.Boxes

/-!
# A nullhomotopy criterion for pseudocompact domains

For thin sites, nullhomotopy of a map from a pseudocompact space
is equivalent to metrizability of the image. No separation axiom is
needed on the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {E : Set ℝ} {M : Type*} [TopologicalSpace M]

/-- Every map from a space with a countable network is nullhomotopic. -/
theorem Thin.null_network [CountableNetwork M] (h : Thin E) (f : C(M, Space E)) :
    f.Nullhomotopic :=
  null_of_sites f (h.network_sites f.continuous)

section

variable [PseudocompactSpace M]

/-- A constant final map visits at most one site. -/
theorem Thin.countable_of_null (h : Thin E) {f : C(M, Space E)}
    (hn : f.Nullhomotopic) : (sites (range f)).Countable := by
  obtain ⟨q, ⟨H⟩⟩ := hn
  obtain ⟨C, hc, hs⟩ := h.stability H.continuous
  have hq : {x | Over q x}.Subsingleton := fun _ hx _ hy ↦ Over.unique hx hy
  refine (hc.union hq.countable).mono ?_
  rintro x ⟨_, ⟨m, rfl⟩, hx⟩
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  have ht := hs x hn m 0 1 (by rw [H.apply_zero]; exact hx)
  rw [H.apply_one] at ht
  exact ht

/-- A pseudocompact image in the resolution is compact. -/
theorem compact_image (f : C(M, Space E)) : CompactSpace (range f) :=
  isCompact_iff_compactSpace.mp (closed_range IsGδ.singleton f.continuous).isCompact

/-- For pseudocompact domains nullhomotopy depends only on which
exceptional fibres the image meets. -/
theorem Thin.null_iff_sites (h : Thin E) (f : C(M, Space E)) :
    f.Nullhomotopic ↔ (sites (range f)).Countable := by
  exact ⟨h.countable_of_null, null_of_sites f⟩

theorem Thin.null_iff_secondCountable (h : Thin E) (f : C(M, Space E)) :
    f.Nullhomotopic ↔ SecondCountableTopology (range f) :=
  (h.null_iff_sites f).trans (h.sites_iff _)

/-- A map of any pseudocompact space is nullhomotopic precisely when
its image is metrizable. -/
theorem Thin.null_iff_metrizable (h : Thin E) (f : C(M, Space E)) :
    f.Nullhomotopic ↔ MetrizableSpace (range f) :=
  (h.null_iff_sites f).trans (h.sites_metrizable_iff _)

end

/-- The criterion for pseudocompact domains, together with the implications
that hold for all domains and for domains with a countable network. -/
theorem Thin.null_criterion (h : Thin E) (f : C(M, Space E)) :
    (PseudocompactSpace M → (f.Nullhomotopic ↔ MetrizableSpace (range f))) ∧
    (MetrizableSpace (range f) → f.Nullhomotopic) ∧
    (CountableNetwork M → f.Nullhomotopic) :=
  ⟨fun _ ↦ h.null_iff_metrizable f,
    fun hm ↦ null_of_sites f ((h.sites_metrizable_iff _).mpr hm), fun _ ↦ h.null_network f⟩

/-- Countably many compact pieces suffice for the same test. -/
theorem Thin.sigma_null_iff [SigmaCompactSpace M] (h : Thin E) (f : C(M, Space E)) :
    f.Nullhomotopic ↔ MetrizableSpace (range f) := by
  rw [← h.sites_metrizable_iff]
  refine ⟨fun hn ↦ ?_, null_of_sites f⟩
  let g (n : ℕ) : C(compactCovering M n, M) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hc (n) : (sites (range (f.comp (g n)))).Countable := by
    have : CompactSpace (compactCovering M n) :=
      isCompact_iff_compactSpace.mp (isCompact_compactCovering M n)
    exact h.countable_of_null (hn.comp_left (g n))
  refine (countable_iUnion hc).mono ?_
  rintro x ⟨_, ⟨m, rfl⟩, hx⟩
  obtain ⟨n, hm⟩ := exists_mem_compactCovering m
  exact mem_iUnion.mpr ⟨n, f m, ⟨⟨m, hm⟩, rfl⟩, hx⟩

end TopologyByExample.LuzinResolution
