/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerProduct
public import TopologyByExample.Theorems.TinyBundle002
import TopologyByExample.Theorems.CpFanIndexed
import TopologyByExample.Theorems.LeafBundle006
import TopologyByExample.Theorems.GammaSelection
import all TopologyByExample.Theorems.CoverGames

/-!
# Finite selection from γ-covers to ω-covers under Menger productivity

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

open SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- Allowing the whole space as a cover member preserves Menger selection. -/
theorem of_menger_selection (h : Menger X) : Wins .point .fin .sequence X := by
  classical
  apply Wins.of_selections
  intro U hu
  by_cases hp : ∀ n, univ ∉ U n
  · have ho (n : ℕ) : SelectionPrinciples.IsOpenCover (U n) := by
      refine ⟨⟨(hu n).1, fun x ↦ ?_, hp n⟩, (hu n).2.1⟩
      obtain ⟨v, hv, hx⟩ := (hu n).2.2.2 {x} ⟨x, rfl⟩
      exact ⟨v, hv, hx (mem_singleton x)⟩
    obtain ⟨F, hF, hc⟩ := h U ho
    refine ⟨fun n ↦ F n, fun n ↦ ⟨hF n, (F n).finite_toSet⟩, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨v, hv, hx⟩ := (show SelectionPrinciples.IsOpenCover _ from hc).covers x
    exact ⟨v, hv, singleton_subset_iff.mpr hx⟩
  push Not at hp
  obtain ⟨i, hi⟩ := hp
  refine ⟨fun n ↦ if n = i then {univ} else ∅, fun n ↦ ?_, fun s _ ↦
    ⟨univ, mem_iUnion.mpr ⟨i, by simp⟩, subset_univ s⟩⟩
  dsimp only
  split
  · subst i
    exact ⟨singleton_subset_iff.mpr hi, finite_singleton _⟩
  exact ⟨empty_subset _, finite_empty⟩

/-- Unrestricted finite ω-selection in the cover game gives finite selection
from γ-covers to ω-covers. -/
theorem Wins.sFinite_gammaOmega (h : Wins .omega .fin .sequence X) :
    SFinite (gammaCovers X) (omegaCovers X) := by
  classical
  intro U hu
  have hw (n : ℕ) : U n ∈ omegaCovers X := gammaCovers_subset_omegaCovers (hu n)
  have hl (n : ℕ) : Legal .omega (U n) := by
    refine ⟨(hw n).1.nonempty, (hw n).1.isOpen, fun _ ↦ (hw n).1.not_univ, fun s hs ↦ ?_⟩
    change s.Finite at hs
    simpa only [hs.coe_toFinset] using (hw n).2.finite_subset hs.toFinset
  obtain ⟨F, _, hF⟩ := h.out
  obtain ⟨hf, hc⟩ := hF _ hl
  have ht (n : ℕ) : (F U n).Finite := (hf n).2
  refine ⟨fun n ↦ (ht n).toFinset, ?_, ?_⟩
  · simpa only [Finite.coe_toFinset] using fun n ↦ (hf n).1
  simp only [Finite.coe_toFinset]
  refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun s ↦ hc s s.finite_toSet
  · intro v hv
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact (hw n).1.isOpen v ((hf n).1 hn)
  intro he
  obtain ⟨n, hn⟩ := mem_iUnion.mp he
  exact (hw n).1.not_univ ((hf n).1 hn)

/-- In a separable metrizable space, finite selection from open γ-covers
to ω-covers passes to countable unions under Menger productivity. -/
theorem MengerProductive.gammaOmega_iUnion (hp : MengerProductive) {Y : Type}
    [TopologicalSpace Y] [MetrizableSpace Y] [SeparableSpace Y]
    {ι : Type*} [Countable ι] (A : ι → Set Y)
    (h : ∀ i, SFinite (gammaCovers (A i)) (omegaCovers (A i))) :
    SFinite (gammaCovers ↥(⋃ i, A i)) (omegaCovers ↥(⋃ i, A i)) := by
  let _ := metrizableSpaceMetric Y
  have := UniformSpace.secondCountable_of_separable Y
  exact (hp.omega_iUnion A fun i ↦
    of_menger_selection (menger_of_sFinite_gamma_omega (h i))).sFinite_gammaOmega

end TopologyByExample.CoverGames
