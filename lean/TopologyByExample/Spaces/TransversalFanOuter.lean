/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Bases

/-!
# Countable outer bases of countable compact sets

Finite unions of basic neighbourhoods at points of a compact
set suffice to refine any open neighbourhood of the set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraceTests

open Set Topology TopologicalSpace

variable {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y]

theorem outer_basis {K : Set Y} (hc : K.Countable) (hk : IsCompact K) :
    ∃ W : Set (Set Y), W.Countable ∧ (∀ U ∈ W, IsOpen U ∧ K ⊆ U) ∧
      ∀ G, IsOpen G → K ⊆ G → ∃ U ∈ W, U ⊆ G := by
  classical
  have := hc.to_subtype
  choose L hl hb using fun x : K ↦ (nhds_basis_opens x.val).exists_antitone_subbasis
  let B (F : Finset (K × ℕ)) := ⋃ p ∈ F, L p.1 p.2
  let W := {U ∈ range B | K ⊆ U}
  refine ⟨W, (countable_range B).mono (fun _ h ↦ h.1), ?_, ?_⟩
  · rintro _ ⟨⟨F, rfl⟩, hs⟩
    exact ⟨isOpen_iUnion fun p ↦ isOpen_iUnion fun _ ↦ (hl _ _).2, hs⟩
  intro G ho hg
  choose n _ hn using fun x : K ↦ (hb x).toHasBasis.mem_iff.mp (ho.mem_nhds (hg x.property))
  obtain ⟨T, ht⟩ := hk.elim_finite_subcover (fun x : K ↦ L x (n x))
    (fun _ ↦ (hl _ _).2) (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, (hl _ _).1⟩)
  let F := T.image fun x ↦ (x, n x)
  refine ⟨B F, ⟨mem_range_self F, ?_⟩, ?_⟩
  · intro y hy
    obtain ⟨x, hx, hm⟩ := mem_iUnion₂.mp (ht hy)
    exact mem_iUnion₂.mpr ⟨(x, n x), Finset.mem_image_of_mem _ hx, hm⟩
  intro y hy
  obtain ⟨p, hp, hm⟩ := mem_iUnion₂.mp hy
  obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hp
  exact hn x hm

end TopologyByExample.CompactTraceTests
