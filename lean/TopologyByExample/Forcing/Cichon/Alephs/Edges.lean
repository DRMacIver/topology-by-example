/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.Criterion
public import TopologyByExample.Forcing.Cichon.SmallChange.Profile

/-!
# Running the chosen forcings directly or over a prefix

Both the original vertex forcing and the quotient by any earlier
generic force the same values. This identifies the same sentences in
the language of set theory. The two proofs use the very same ordinal
parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Reflection Thinning

variable {I : Type} [PartialOrder I] {M : CTM.{u}} {D : ForcingDiagram M I}
    {r : I → Indices} {i j : I}

namespace Presents

variable (h : Presents D (Indices.values M.carrier ∘ r))

include h

/-- Start at the ground and force the desired tuple in one step. -/
theorem direct (ht : HasTables M.carrier) (i : I) :
    DiagramStep M (D.obj i) (Indices.values M.carrier (r i)) (r i).pattern := by
  refine ⟨ht, fun _ => ⟨alephNatIn_mem _, isCardinalIn_alephNatIn _⟩,
    Indices.gaps _ _, fun H hh => ?_⟩
  obtain ⟨hs, hr⟩ := h.strict.start i H hh
  exact ⟨hs, h.value hr⟩

/-- Resume from any generic at i. The original ordinal names still work at j. -/
theorem quotient (ht : HasTables M.carrier) (e : i < j)
    {H : Set ZFSet.{u}} (hh : IsGeneric (D.obj i) H) :
    DiagramStep (M.extend _ hh) ((D.map e.le).quotient hh)
      (Indices.values M.carrier (r j)) (r j).pattern := by
  refine ⟨ht.mono hh.base_subset, fun _ => ⟨hh.base_subset (alephNatIn_mem _),
    ccc_preserves_cardinals M _ (h.1.vertex i) hh (alephNatIn_mem _) (isCardinalIn_alephNatIn _)⟩,
    Indices.gaps _ _, fun K hk => ?_⟩
  obtain ⟨hs, hr⟩ := h.strict.quotient e hh K hk
  exact ⟨hs, h.value hr⟩

theorem conventional (ht : HasCodeTables M.carrier) {N : CTM.{u}} (hr : D.Reachable i N) :
    Conventional N.carrier (Indices.values N.carrier (r i)) := by
  have hN := h.for_vertex hr
  obtain ⟨G, hg, rfl⟩ := hr
  exact hN.conventional (ht _ hg.base_subset)

/-- The five profile fields determined by a pattern, with the other fields unchanged. -/
theorem projected (ht : HasCodeTables M.carrier) {N : CTM.{u}} (hr : D.Reachable i N)
    (p : UniverseProfile) : Projected N.carrier (projectProfile (r i).pattern p) := by
  have hN := h.pattern hr
  obtain ⟨G, hg, rfl⟩ := hr
  exact hN.projected (ht _ hg.base_subset) p

end Presents

end TopologyByExample.Forcing.Cichon
