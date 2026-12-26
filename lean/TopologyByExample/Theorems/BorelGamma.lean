/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CoverSelection
public import TopologyByExample.Theorems.BorelSelectionImages
import all TopologyByExample.Theorems.CoverGames

/-!
# Consequences of Borel's conjecture for completely regular spaces

The projective criterion for γ-spaces needs complete regularity and the
ω-Lindelöf property. Countability of metrizable images gives the remaining
hypothesis for δ-spaces and for Rothberger spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Restrict a Rothberger selection to open covers omitting the whole space. -/
theorem rothberger_of_wins (h : Wins .point .one .sequence X) : Rothberger X := by
  classical
  intro U hu
  change ∀ n, IsOpenCover (U n) at hu
  have hleg (n : ℕ) : Legal .point (U n) := by
    refine ⟨(hu n).nonempty, (hu n).isOpen, fun _ ↦ (hu n).not_univ, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨A, ha, hx⟩ := (hu n).covers x
    exact ⟨A, ha, singleton_subset_iff.mpr hx⟩
  obtain ⟨F, _, hw⟩ := h.out
  obtain ⟨hf, hc⟩ := hw U hleg
  choose f he using fun n ↦ (show ∃ A, F U n = {A} from (hf n).2)
  have hm (n) : f n ∈ U n := (hf n).1 ((he n).symm ▸ mem_singleton _)
  refine ⟨f, hm, ⟨⟨range_nonempty _, fun x ↦ ?_, ?_⟩, ?_⟩⟩
  · obtain ⟨A, ha, hx⟩ := hc {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    rw [he, mem_singleton_iff] at hn
    exact ⟨A, ⟨n, hn.symm⟩, hx rfl⟩
  · rintro ⟨n, hn⟩
    exact (hu n).not_univ (hn ▸ hm n)
  exact forall_mem_range.mpr fun n ↦ (hu n).isOpen _ (hm n)

/-- Under Borel's conjecture, a completely regular δ-space has the γ property. -/
theorem GerlitsNagyDelta.gamma_of_borel [CompletelyRegularSpace X]
    (hc : BorelConjecture) (h : GerlitsNagyDelta X) : OmegaGamma X := by
  apply omegaGamma_of_projective h.omegaLindelof
  intro Y _ _ _ f hf hs
  have := (h.image hf hs).countable hc
  exact OmegaGamma.of_countable

/-- Under Borel's conjecture a metrizable Rothberger space is countable. -/
theorem countable_of_rothberger_borel [MetrizableSpace X]
    (hc : BorelConjecture) (h : Wins .point .one .sequence X) : Countable X :=
  (rothberger_of_wins h).countable hc

/-- Under Borel's conjecture the Rothberger and ω-Lindelöf properties together
suffice for γ in a completely regular space. -/
theorem gamma_of_rothberger_borel [CompletelyRegularSpace X] (hc : BorelConjecture)
    (hl : CountableSubcover .omega X) (h : Wins .point .one .sequence X) : OmegaGamma X := by
  apply omegaGamma_of_projective hl
  intro Y _ _ _ f hf hs
  have hm := (rothberger_of_wins h).countable_range hc hf
  rw [hs.range_eq, countable_univ_iff] at hm
  exact OmegaGamma.of_countable

end TopologyByExample.SelectionPrinciples
