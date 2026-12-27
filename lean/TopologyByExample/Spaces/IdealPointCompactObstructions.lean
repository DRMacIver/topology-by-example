/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointCompactRows
public import TopologyByExample.Theorems.IdealPointThin
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Two compact-cover obstructions in the ranked ideal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

open CoverGames

namespace Panel

variable {X : Type} [TopologicalSpace X] (P : Panel) {q : X → family.bits}
    (hq : Continuous q) (t : OmegaOne → ℕ → X) (he : ∀ a n, q (t a n) = P.bits a n)
include hq he

/-- Pull the row complements back to a space where transversals exist. -/
theorem not_k_of (hK : ∀ {A : Set OmegaOne}, A.Countable →
    ∃ K : Set X, IsCompact K ∧ ∀ a ∈ A, ∃ n, t a n ∈ K) :
    ¬CountableSubcover .compact X := by
  intro h
  let U (a) := q ⁻¹' (range (P.bits a))ᶜ
  have hu : Legal .compact (range U) := by
    refine ⟨range_nonempty _, ?_, ?_, ?_⟩
    · rintro _ ⟨a, rfl⟩
      exact (P.row_closed a).isOpen_compl.preimage hq
    · rintro _ ⟨a, h⟩
      exact (show t a 0 ∈ U a from h.symm ▸ mem_univ _) ⟨0, (he a 0).symm⟩
    intro K hk
    have hc := P.countable_rows (hk.image hq)
    obtain ⟨a, _, ha⟩ := not_subset.mp fun h ↦ not_countable_univ (hc.mono h)
    refine ⟨_, mem_range_self a, fun z hz ↦ ?_⟩
    rintro ⟨n, hn⟩
    exact ha ⟨n, z, hz, hn.symm⟩
  obtain ⟨V, hv, hc, hl⟩ := h.out _ hu
  choose a ha using fun v : V ↦ hv v.property
  have := hc.to_subtype
  obtain ⟨K, hk, ht⟩ := hK (countable_range a)
  obtain ⟨W, hw, hwk⟩ := hl K hk
  let v : V := ⟨W, hw⟩
  obtain ⟨n, hn⟩ := ht (a v) (mem_range_self v)
  exact (show t (a v) n ∈ U (a v) from (ha v).symm ▸ hwk hn) ⟨n, (he _ _).symm⟩

/-- A continuous map into the ideal hitting all the panel points rules
out productive Lindelöfness. -/
theorem not_productive_of : ¬ProductivelyLindelof X := by
  intro h
  let g := P.trace 0 ∘ q
  have hg : Continuous g := (P.continuous_trace _).comp hq
  have hr := h.image hg.rangeFactorization rangeFactorization_surjective
  apply (not_countable : ¬Countable OmegaOne)
  refine hr.countable_of_preimage (fun a ↦ P.trace 0 (P.bits a 0))
    (range_subset_iff.mpr fun a ↦ ⟨t a 0, congrArg (P.trace 0) (he a 0)⟩)
    (fun _ hs hk ↦ P.compact_hits 0 hk (hs.trans ?_))
  exact range_comp_subset_range _ _

end Panel

theorem not_k_bits : ¬CountableSubcover .compact family.bits := by
  obtain ⟨P⟩ := panel
  exact P.not_k_of continuous_id P.bits (fun _ _ ↦ rfl) P.compact_transversal

theorem not_productive_bits : ¬ProductivelyLindelof family.bits := by
  obtain ⟨P⟩ := panel
  exact P.not_productive_of continuous_id P.bits (fun _ _ ↦ rfl)

end Ranked.Tree

end TopologyByExample.IdealPoint
