/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ProgramStep

/-!
# Basic neighbourhoods with controlled closure on a whole cone

First read disjointness of two basic opens. Then use the same
universal request argument to handle all point names outside
the prescribed larger open.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

/-- The two basic sets have no common point on any extension. -/
def Apart (i k t : ZFSet.{u}) :=
  ∀ s ∈ D.T, t ⊆ s → ∀ y ∈ D.Y, D.Hit y s i → ¬ D.Hit y s k

/-- The chart version of disjointness on a branch. -/
def Separate (G : Set ZFSet.{u}) (i k : ZFSet.{u}) :=
  ∀ y ∈ D.Y, D.Member G y i → ¬ D.Member G y k

/-- A positive answer for a point name, either in the larger open
or in a basic set missing the smaller open. -/
def Answer (i j t y : ZFSet.{u}) :=
  D.Hit y t j ∨ ∃ k ∈ D.I, D.Hit y t k ∧ D.Apart i k t

/-- The closure of i lies in j throughout this cone. -/
def Shrinks (t i j : ZFSet.{u}) := Answers D.T D.Y (fun _ _ ↦ True) (D.Answer i j) t

/-- The closure test on a branch. -/
def ShrinksOn (G : Set ZFSet.{u}) (i j : ZFSet.{u}) :=
  ∀ y ∈ D.Y, D.Member G y j ∨ ∃ k ∈ D.I, D.Member G y k ∧ D.Separate G i k

/-- Ground test for closure containment. -/
theorem shrinks_def : Definable3 V D.Shrinks := by
  have ht := D.tree
  have hy := D.names
  have hi := D.opens
  have hr := D.incidences
  unfold Shrinks Answers Answer Apart Hit
  zfdef

/-- Definability of the positive answer for fixed open indices. -/
theorem answer_def (hi : i ∈ D.I) (hj : j ∈ D.I) : Definable2 V (D.Answer i j) := by
  have ht := D.tree
  have hy := D.names
  have hI := D.opens
  have hr := D.incidences
  have hi' := trans hI hi
  have hj' := trans hI hj
  unfold Answer Apart Hit
  zfdef

/-- The positive answer persists. -/
theorem answer_up (hj : j ∈ D.I) (ht : t ∈ D.T) (hs : s ∈ D.T)
    (hts : t ⊆ s) (hy : y ∈ D.Y) (h : D.Answer i j t y) : D.Answer i j s y := by
  rcases h with h | ⟨k, hk, h, hp⟩
  · exact .inl (D.up _ ht _ hs hts _ hj _ hy h)
  exact .inr ⟨k, hk, D.up _ ht _ hs hts _ hk _ hy h, fun r hr hsr ↦ hp r hr
    fun _ h ↦ hsr (hts h)⟩

/-- The closure test persists. -/
theorem shrink_up (hts : t ⊆ s) (h : D.Shrinks t i j) : D.Shrinks s i j :=
  fun r hr hsr ↦ h r hr fun _ h ↦ hsr (hts h)

variable (hg : IsGeneric E.poset G)
include hg

/-- Combine two branch witnesses. -/
theorem above_both (ht : t ∈ G) (hs : s ∈ G) : ∃ d ∈ G, t ⊆ d ∧ s ⊆ d := by
  obtain ⟨d, hd, hdt, hds⟩ := hg.directed ht hs
  have le := @souslinTreePoset_le_iff _ _ E.T E.tree E.souslin
  exact ⟨d, hd, (le.mp hdt).2.2, (le.mp hds).2.2⟩

/-- Ground disjointness agrees with branch disjointness. -/
theorem separate_iff (hi : i ∈ E.I) (hk : k ∈ E.I) :
    E.Separate G i k ↔ ∃ t ∈ G, E.Apart i k t := by
  constructor
  · intro h
    have hv := E.incidences
    have hi' := trans E.opens hi
    have hk' := trans E.opens hk
    let P (s y : ZFSet.{u}) := E.Hit y s i ∧ E.Hit y s k
    have hd : Definable2 M.carrier P := by unfold P Hit; zfdef
    have hh : Solved E.Y P (fun _ _ ↦ False) G := by
      intro s hs y hy he
      exact (h y hy ⟨s, hs, he.1⟩ ⟨s, hs, he.2⟩).elim
    obtain ⟨t, ht, ht'⟩ := responds E.tree E.souslin hg E.names hd (by zfdef)
      (fun _ _ _ _ _ _ _ h ↦ h) hh
    refine ⟨t, ht, fun s hs hts y hy hyi hyk ↦ ?_⟩
    obtain ⟨_, _, _, hf⟩ := ht' s hs hts y hy ⟨hyi, hyk⟩
    exact hf
  rintro ⟨t, ht, h⟩ y hy ⟨s, hs, hi'⟩ ⟨r, hr, hk'⟩
  obtain ⟨u, hu, hts, hsu⟩ := E.above_both hg ht hs
  obtain ⟨v, hv, huv, hrv⟩ := E.above_both hg hu hr
  exact h _ (hg.subset hv) (fun _ h ↦ huv (hts h)) y hy
    (E.up _ (hg.subset hs) _ (hg.subset hv) (fun _ h ↦ huv (hsu h)) i hi y hy hi')
    (E.up _ (hg.subset hr) _ (hg.subset hv) hrv k hk y hy hk')

end Chart

end TopologyByExample.Forcing.LevelSelection
