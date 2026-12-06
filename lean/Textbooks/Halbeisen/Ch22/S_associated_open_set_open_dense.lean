/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.associated_open_set_open_dense: the associated open set of a dense set of Cohen conditions

The item records that, for a dense set `D` of Cohen conditions, the associated set `𝒪(D)` is an open dense
subset of the Baire space. The Cohen conditions are `Halbeisen.CohenSeqForcing`, the associated set is
`Halbeisen.assocOpen`, and the book's "dense in `⋃ₙ ⁿω`" is Mathlib's `IsCofinal` in the Cohen order. The
conclusion uses `Halbeisen.IsBaireOpen` for openness and the Chapter 10 notion `Halbeisen.IsDenseSet` at the
Baire space for density.

The glossary drops the condition that `D` is dense from the definition of `assocOpen`. The book relies on
it for the density clause, so it is restored here as the hypothesis `hD : IsCofinal D`, and the statement
carries it. Openness and density are stated together as one conjunction, since the item asserts them as one
claim. Nothing is deferred and no degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.associated_open_set_open_dense. For a dense set `D` of Cohen conditions, the associated set
`𝒪(D)` is an open dense subset of the Baire space. -/
theorem assocOpen_isBaireOpen_and_isDenseSet (D : Set CohenSeqForcing) (hD : IsCofinal D) :
    IsBaireOpen (assocOpen D) ∧ IsDenseSet (assocOpen D) := by
  refine ⟨isBaireOpen_assocOpen D, ?_⟩
  rw [isBaireDense_iff]
  rintro U ⟨𝒮, rfl⟩ ⟨f, hf⟩
  obtain ⟨s, hs, -⟩ := Set.mem_iUnion₂.1 hf
  obtain ⟨t, ht, hst⟩ := hD (CohenSeqForcing.ofList s)
  have hst' : s <+: t.toList := hst
  have hgt : (fun i => t.toList.getD i 0) ∈ baireBasicOpen t.toList :=
    (mem_baireBasicOpen_iff _ _).2 (fun i _ => rfl)
  exact ⟨fun i => t.toList.getD i 0, Set.mem_iUnion₂.2 ⟨t, ht, hgt⟩,
    Set.mem_iUnion₂.2 ⟨s, hs, baireBasicOpen_subset_of_prefix hst' hgt⟩⟩

end Halbeisen
