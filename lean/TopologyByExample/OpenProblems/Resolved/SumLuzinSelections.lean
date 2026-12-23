/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Spaces.SumLuzin

/-!
# Selections of ω-covers on a Luzin set

Under the continuum hypothesis there is a Luzin set of reals which is Rothberger and ω-Menger but
not ω-Rothberger. Finite unions of the members of an open cover form an ω-cover unless one of them
is the whole space, so the set satisfies `U_fin(𝒪, Ω)`. Hence `U_fin(𝒪, Ω)` and Rothberger's
property do not together imply `S₁(Ω, Ω)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.SumLuzinSelections

open SelectionPrinciples CoverGames SpmAndArxivSurveys

variable {X : Type*} [TopologicalSpace X]

private theorem mem_omegaCovers {U : Set (Set X)} (h : Legal .omega U) : U ∈ omegaCovers X :=
  have hc : IsCover U := ⟨h.1, fun x ↦ (h.2.2.2 {x} (finite_singleton x)).imp fun _ hu ↦
    ⟨hu.1, hu.2 rfl⟩, h.2.2.1 (by simp)⟩
  ⟨⟨hc, h.2.1⟩, hc, fun s ↦ h.2.2.2 _ s.finite_toSet⟩

/-- `S₁(Ω, Ω)` gives the ω-Rothberger property. -/
theorem omegaRothberger_of_selectionS1 (h : SelectionS1 (omegaCovers X) (omegaCovers X)) :
    Wins .omega .one .sequence X := by
  classical
  have h' (U : ℕ → Set (Set X)) (hU : ∀ n, Legal .omega (U n)) :
      ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ range f ∈ omegaCovers X :=
    h U fun n ↦ mem_omegaCovers (hU n)
  choose! f hf hc using h'
  refine ⟨fun U n ↦ {f U n}, fun U V n he ↦ ?_, fun U hU ↦ ⟨fun n ↦
    ⟨singleton_subset_iff.mpr (hf U hU n), _, rfl⟩, fun s hs ↦ ?_⟩⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  · have hs : s.Finite := hs
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (hc U hU).2.finite_subset hs.toFinset
    exact ⟨f U n, mem_iUnion.mpr ⟨n, rfl⟩, by simpa using hn⟩

/-- A Rothberger space satisfies `S₁(𝒪, 𝒪)`. -/
theorem isRothbergerSpace (h : Wins .point .one .sequence X) : IsRothbergerSpace X := by
  intro U hU
  obtain ⟨F, -, hF⟩ := h.out
  obtain ⟨hs, hc⟩ := hF U fun n ↦ ⟨(hU n).nonempty, (hU n).isOpen, fun h ↦ (h rfl).elim, by
    rintro _ ⟨x, rfl⟩
    simpa using (hU n).covers x⟩
  choose f hf using fun n ↦ (hs n).2
  have hm (n : ℕ) : f n ∈ U n := (hs n).1 (hf n ▸ rfl)
  refine ⟨f, hm, isOpenCover_range_selection hU hm fun x ↦ ?_⟩
  obtain ⟨u, hu, hx⟩ := hc {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  rw [hf n] at hn
  exact ⟨n, hn ▸ hx rfl⟩

/-- An ω-Menger space satisfies `U_fin(𝒪, Ω)`. -/
theorem selectionUfin (h : Wins .omega .fin .sequence X) :
    SelectionUfin (openCovers X) (omegaCovers X) := by
  classical
  intro U hU
  obtain ⟨F, -, hF⟩ := h.out
  let W (n : ℕ) : Set (Set X) := {w | ∃ s : Finset (Set X), ↑s ⊆ U n ∧ ⋃₀ (s : Set (Set X)) = w}
  have hW (n : ℕ) : Legal .omega (W n) := by
    refine ⟨⟨_, ∅, by simp, rfl⟩, ?_, ?_, fun s hs ↦ ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact isOpen_sUnion fun u hu ↦ (hU n).1.isOpen u (hs hu)
    · rintro - ⟨s, hs, he⟩
      exact (hU n).2 s hs he
    · have hs : s.Finite := hs
      choose c hc hxc using (hU n).1.covers
      refine ⟨_, ⟨hs.toFinset.image c, ?_, rfl⟩, fun x hx ↦
        ⟨c x, by simpa using ⟨x, hx, rfl⟩, hxc x⟩⟩
      intro u hu
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hu
      exact hc x
  obtain ⟨hs, hc⟩ := hF W hW
  choose! g hg hgu using fun n (w : Set X) (hw : w ∈ W n) ↦ hw
  let G (n : ℕ) : Finset (Set X) := (hs n).2.toFinset.biUnion (g n)
  have hG (n : ℕ) : (G n : Set (Set X)) ⊆ U n := by
    intro u hu
    obtain ⟨w, hw, hu⟩ := Finset.mem_biUnion.mp hu
    exact hg n w ((hs n).1 ((hs n).2.mem_toFinset.mp hw)) hu
  refine ⟨fun n ↦ G n, fun n ↦ ⟨(G n).finite_toSet, hG n⟩, mem_omegaCovers
    ⟨range_nonempty _, ?_, fun _ ⟨n, hn⟩ ↦ (hU n).2 (G n) (hG n) hn, fun s hs' ↦ ?_⟩⟩
  · rintro _ ⟨n, rfl⟩
    exact isOpen_sUnion fun u hu ↦ (hU n).1.isOpen u (hG n hu)
  · obtain ⟨w, hw, hsw⟩ := hc s hs'
    obtain ⟨n, hw⟩ := mem_iUnion.mp hw
    refine ⟨_, ⟨n, rfl⟩, hsw.trans ?_⟩
    rw [← hgu n w ((hs n).1 hw)]
    exact sUnion_subset_sUnion fun u hu ↦
      Finset.mem_biUnion.mpr ⟨w, (hs n).2.mem_toFinset.mpr hw, hu⟩

/-- TBE-OP-2182 fails under the continuum hypothesis. -/
theorem not_op2182_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬TsabanS1OmegaOmegaEqualsUfinOpenOmegaInterRothberger := fun h ↦
  SumLuzinSpace.not_omegaRothberger hCH <| omegaRothberger_of_selectionS1 <| (h sumLuzinSet).mpr
    ⟨selectionUfin (SumLuzinSpace.omegaMenger hCH),
      isRothbergerSpace (SumLuzinSpace.rothberger hCH)⟩

end TopologyByExample.OpenProblems.Resolved.SumLuzinSelections
