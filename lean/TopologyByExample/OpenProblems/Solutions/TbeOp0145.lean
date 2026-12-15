/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.SpecialLuzinProduct

/-!
# Failure of productivity of the Menger property under CH

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0145

open CoverGames SelectionPrinciples

/-- The two formulations differ in their treatment of covers containing the whole
space. Such a cover allows a single move to cover everything. -/
theorem isMengerSpace_iff_wins {X : Type*} [TopologicalSpace X] :
    IsMengerSpace X ↔ Wins .point .fin .sequence X := by
  classical
  constructor
  · intro h
    have aux (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .point (U n)) :
        ∃ F : ℕ → Set (Set X), (∀ n, F n ⊆ U n ∧ (F n).Finite) ∧ Covers .point (⋃ n, F n) := by
      by_cases hp : ∀ n, univ ∉ U n
      · have ho (n : ℕ) : IsOpenCover (U n) := by
          refine ⟨⟨(hu n).1, fun x ↦ ?_, hp n⟩, (hu n).2.1⟩
          obtain ⟨v, hv, hx⟩ := (hu n).2.2.2 {x} ⟨x, rfl⟩
          exact ⟨v, hv, hx (mem_singleton x)⟩
        obtain ⟨F, hF, hc⟩ := h U ho
        refine ⟨F, fun n ↦ (hF n).symm, ?_⟩
        rintro _ ⟨x, rfl⟩
        obtain ⟨v, hv, hx⟩ := (show IsOpenCover _ from hc).covers x
        exact ⟨v, hv, singleton_subset_iff.mpr hx⟩
      push Not at hp
      obtain ⟨i, hi⟩ := hp
      refine ⟨fun n ↦ if n = i then {univ} else ∅, fun n ↦ ?_, fun s _ ↦
        ⟨univ, mem_iUnion.mpr ⟨i, by simp⟩, subset_univ s⟩⟩
      by_cases hn : n = i
      · subst n
        simpa using hi
      simp [hn]
    choose! F hs hc using aux
    refine ⟨F, ?_, fun U hu ↦ ⟨hs U hu, hc U hu⟩⟩
    intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  · intro h U hu
    change ∀ n, IsOpenCover (U n) at hu
    have hl (n : ℕ) : Legal .point (U n) := by
      refine ⟨(hu n).nonempty, (hu n).isOpen, fun he ↦ (he rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨v, hv, hx⟩ := (hu n).covers x
      exact ⟨v, hv, singleton_subset_iff.mpr hx⟩
    obtain ⟨F, _, hw⟩ := h.out
    obtain ⟨hs, hc⟩ := hw U hl
    have cov (x : X) : ∃ v ∈ ⋃ n, F U n, x ∈ v := by
      obtain ⟨v, hv, hx⟩ := hc {x} ⟨x, rfl⟩
      exact ⟨v, hv, hx (mem_singleton x)⟩
    refine ⟨F U, fun n ↦ ⟨(hs n).2, (hs n).1⟩, ⟨⟨?_, cov, ?_⟩, ?_⟩⟩
    · obtain ⟨v, hv⟩ := (hu 0).nonempty
      obtain ⟨x, _⟩ := not_forall.mp (fun h ↦ (hu 0).not_univ
        ((eq_univ_of_forall (s := v) h) ▸ hv))
      obtain ⟨w, hw, _⟩ := cov x
      exact ⟨w, hw⟩
    · intro h
      obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact (hu n).not_univ ((hs n).1 hn)
    · intro v hv
      obtain ⟨n, hn⟩ := mem_iUnion.mp hv
      exact (hu n).isOpen v ((hs n).1 hn)

/-- Under CH, taking the two factors equal already refutes productivity for
Menger subsets of the real line. -/
theorem not_menger_productive (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ SelectionAndReals.MengerConsistentlyProductive := by
  intro h
  obtain ⟨S, hS, hs⟩ := ForbiddenTriples.special_luzin_real_counter hCH
  have hm := isMengerSpace_iff_wins.mpr hS.finite
  exact hs (isMengerSpace_iff_wins.mp (h S S hm hm))

end TopologyByExample.OpenProblems.Solutions.TbeOp0145
