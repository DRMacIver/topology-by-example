/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Gamma
public import TopologyByExample.Theorems.AlphaBranch.SelectionTests
import all TopologyByExample.Theorems.TinyBundle002
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.GammaSelection

/-!
# Ordinary γ-selection as a uniform α-test

An indexed selection is required to work eventually at each point.
For the ordinary selection principle, only the range of the choices
must be a γ-cover. Thin to disjoint ranges first to ensure that repeated
choices cannot hide infinitely many missed rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Orthogonal

open SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {S : Set X}

/-- Ordinary open γ-selection gives indexed selections. -/
theorem indexed_of_single (h : SOne (gammaCovers X) (gammaCovers X)) :
    IsEventualSelectionSet (univ : Set X) := by
  intro U ho he
  rw [← gammaTests_closed] at h
  obtain ⟨g, hg⟩ := indexed_of_tests h U (fun n m ↦ (ho n m).isClosed_compl)
    (fun x ↦ he x (mem_univ _))
  exact ⟨g, fun x _ ↦ hg x⟩

/-- Indexed selection supplies ordinary open γ-selection on every
continuous image of the subspace. -/
theorem single_image (h : IsEventualSelectionSet S)
    {p : S → Y} (hp : Continuous p) (hs : Surjective p) :
    SOne (gammaCovers Y) (gammaCovers Y) := by
  intro U hu
  choose V hv hi using fun n ↦ (hu n).2.exists_injective_seq
  let R (n k) := (p ⁻¹' V n k)ᶜ
  have hr (n k) : IsClosed (R n k) :=
    (((hu n).1.isOpen _ (hv n k)).preimage hp).isClosed_compl
  have he (x : S) (n) : ∀ᶠ k in atTop, x ∉ R n k :=
    ((hu n).2.eventually_mem_of_injective (hv n) (hi n) (p x)).mono
      fun _ hx ↦ not_not.mpr hx
  obtain ⟨g, hg⟩ := (four_closed_iff.mpr h).diagonal
    (fun _ h n ↦ (finite_Iic n).isClosed_biUnion fun i _ ↦ h i) R hr he
  refine ⟨fun n ↦ V n (g n), fun n ↦ hv n _, range_mem_gammaCovers_of_eventually _
    (fun n ↦ (hu n).1.isOpen _ (hv n _)) (fun n hn ↦ (hu n).1.not_univ (hn ▸ hv n _)) ?_⟩
  intro y
  obtain ⟨x, rfl⟩ := hs y
  exact (hg x).mono fun _ hx ↦ not_not.mp hx

/-- Closed-membership α₂ tests ordinary open γ-selection. -/
theorem two_closed_iff_single :
    OnFamilies .two (fun U : Set X ↦ IsClosed U) ↔ SOne (gammaCovers X) (gammaCovers X) := by
  have hu : ∀ U : ℕ → Set X, (∀ i, IsClosed (U i)) → ∀ n, IsClosed (⋃ i ∈ Iic n, U i) :=
    fun _ h n ↦ (finite_Iic n).isClosed_biUnion fun i _ ↦ h i
  rw [two_iff_four hu, four_iff_single hu, gammaTests_closed]

end TopologyByExample.Alpha.Orthogonal
