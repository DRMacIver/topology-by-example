/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Conj5CompactSeparatorReductionCompact

/-!
# A common point of compact countable dispersion sets

The clopen partitions of a compact countable dispersion set select a unique
cell that is again a dispersion set. Compactness gives a point belonging to
every compact countable dispersion set in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] [Nontrivial X] [BiconnectedSpace X]

/-- If a dispersion-free metrizable biconnected space has a compact countable
dispersion set, all its compact countable dispersion sets share a point. -/
theorem exists_mem_every_compact_countable_dispersion_set
    (hnd : ¬HasDispersionPoint X) {K : Set X} (hKc : IsCompact K)
    (hKcount : K.Countable) (hKt : IsTotallyDisconnected Kᶜ) :
    ∃ p ∈ K, ∀ M : Set X, IsCompact M → M.Countable →
      IsTotallyDisconnected Mᶜ → p ∈ M := by
  classical
  let : CompactSpace K := isCompact_iff_compactSpace.mp hKc
  let : ZeroDimensionalSpace K := hKcount.zeroDimensionalSpace
  let f : K → X := Subtype.val
  have hf : Continuous f := continuous_subtypeVal
  have hfi : Function.Injective f := Subtype.val_injective
  have hcompact : ∀ U : Set K, IsClopen U → IsCompact (f '' U) :=
    fun U hU ↦ hU.isClosed.isCompact.image hf
  have hcount : ∀ U : Set K, (f '' U).Countable :=
    fun U ↦ hKcount.mono (by rintro x ⟨y, _, rfl⟩; exact y.property)
  have hsplit : ∀ U V : Set K, IsClopen U → IsClopen V →
      IsTotallyDisconnected (f '' U)ᶜ →
      IsTotallyDisconnected (f '' (U ∩ V))ᶜ ∨
      IsTotallyDisconnected (f '' (U \ V))ᶜ := by
    intro U V hU hV hUt
    apply isTotallyDisconnected_compl_left_or_right_of_compact_countable_partition hnd
      (hcompact _ (hU.inter hV)) (hcompact _ (hU.diff hV)) (hcount _) (hcount _)
    · apply disjoint_left.mpr
      rintro z ⟨u, hu, rfl⟩ ⟨v, hv, heq⟩
      exact (hfi heq ▸ hv.2) hu.2
    · have heq : f '' (U ∩ V) ∪ f '' (U \ V) = f '' U := by
        rw [← image_union, inter_union_sdiff]
      rwa [heq]
  let D : Set (Set K) := {U | IsClopen U ∧ IsTotallyDisconnected (f '' U)ᶜ}
  have huniv : (univ : Set K) ∈ D := by
    refine ⟨isClopen_univ, ?_⟩
    simpa [f] using hKt
  have hinter : ∀ U ∈ D, ∀ V ∈ D, U ∩ V ∈ D := by
    intro U hU V hV
    refine ⟨hU.1.inter hV.1, ?_⟩
    rcases hsplit U V hU.1 hV.1 hU.2 with h | h
    · exact h
    · obtain ⟨z, hz₁, hz₂⟩ := inter_nonempty_of_compact_countable_dispersion_sets
        (hcompact _ (hU.1.diff hV.1)) (hcompact _ hV.1) (hcount _) (hcount _) h hV.2
      rcases hz₁ with ⟨u, hu, rfl⟩
      rcases hz₂ with ⟨v, hv, heq⟩
      exact (hu.2 (hfi heq ▸ hv)).elim
  let : Nonempty D := ⟨⟨univ, huniv⟩⟩
  have hdir : DirectedOn (· ⊇ ·) D := by
    intro U hU V hV
    exact ⟨U ∩ V, hinter U hU V hV, inter_subset_left, inter_subset_right⟩
  have hne : ∀ U ∈ D, U.Nonempty := by
    intro U hU
    obtain ⟨x, u, hu, _⟩ := nonempty_of_isTotallyDisconnected_compl hU.2
    exact ⟨u, hu⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
    hdir hne (fun U hU ↦ hU.1.isClosed.isCompact) (fun U hU ↦ hU.1.isClosed)
  refine ⟨p, p.property, ?_⟩
  intro M hMc hMcount hMt
  by_contra hpM
  obtain ⟨U, hU, hpU, hUM⟩ := exists_isClopen_mem_of_isOpen
    (hMc.isClosed.isOpen_compl.preimage hf) hpM
  have hUt : IsTotallyDisconnected (f '' U)ᶜ := by
    rcases hsplit univ U isClopen_univ hU huniv.2 with h | h
    · simpa only [univ_inter] using h
    · have hc : Uᶜ ∈ D := ⟨hU.compl, by simpa only [← compl_eq_univ_sdiff] using h⟩
      exact ((mem_sInter.mp hp Uᶜ hc) hpU).elim
  obtain ⟨z, hzU, hzM⟩ := inter_nonempty_of_compact_countable_dispersion_sets
    (hcompact _ hU) hMc (hcount _) hMcount hUt hMt
  rcases hzU with ⟨u, hu, rfl⟩
  exact hUM hu hzM

end TopologyByExample
