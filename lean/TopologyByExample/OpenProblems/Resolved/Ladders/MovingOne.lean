/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Ladders.MovingBounds
public import Mathlib.Topology.Compactness.LocallyFinite

/-!
# Defeating ONE in the moving-off game

Use an increasing exhaustion of a countable closed initial segment by finite sets.
The replies stay in this initial segment and eventually avoid a neighbourhood of each
point there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MovingLadders

open OrdinalCombinatorics Opit2Ch01To17 Order

local notation "Ω" => OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal gives a default bound. -/
noncomputable local instance botOne : OrderBot Ω := WellFoundedLT.toOrderBot Ω

variable {X : Type} [TopologicalSpace X] {r : X → Ω} {S : Set Ω}

omit [TopologicalSpace X] in
private theorem exhaust {D : Set X} (hc : D.Countable) :
    ∃ u : ℕ → Finset X, (∀ i, ↑(u i) ⊆ D) ∧ ∀ x ∈ D, ∃ k, ∀ i > k, x ∈ u i := by
  classical
  rcases eq_empty_or_nonempty D with rfl | h
  · exact ⟨fun _ ↦ ∅, by simp⟩
  obtain ⟨e, rfl⟩ := hc.exists_eq_range h
  refine ⟨fun i ↦ (Finset.range i).image e, ?_, ?_⟩
  · intro i x hx
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hx
    exact mem_range_self j
  · rintro _ ⟨j, rfl⟩
    exact ⟨j, fun i hi ↦ Finset.mem_image_of_mem e (Finset.mem_range.mpr hi)⟩

theorem not_one [LocallyCompactSpace X] (hr : Small r)
    (hK : ∀ K : Set X, IsCompact K → ∃ a, ∀ x ∈ K, r x < a)
    (hs : IsStationary S) (hc : ∀ d ∈ S, IsClosed {x | r x < d}) :
    ¬ OneWinsG1 (compactAvoidingFamilies X) (locallyFiniteCompactFamilies X) := by
  classical
  rintro ⟨σ, hσ, win⟩
  choose C hC hn using fun x : X ↦ exists_compact_mem_nhds x
  choose step hstep hdis using fun n v (p : Finset X) ↦
    (hσ n v).2 _ (p.isCompact_biUnion fun x _ ↦ hC x)
  choose! b hb using hK
  obtain ⟨d, hd, hl, hplay⟩ := play_bounded hs hr.finsets step ∅ b
  let D := {x | r x < d}
  have hD : D.Countable := (hr d).mono (fun x h ↦ (show r x < d from h).le)
  obtain ⟨u, hu, hv⟩ := exhaust hD
  have hbnd := hplay u fun i ↦ (Finset.sup_lt_iff hl.bot_lt).mpr fun _ hx ↦ hu i hx
  let t := play step u
  have hm (i : ℕ) : t i ∈ σ i (fun j ↦ t j.val) := by
    change play step u i ∈ _
    rw [play_eq]
    exact hstep _ _ _
  have hk (i : ℕ) := (hσ i _).1 _ (hm i)
  have hsub (i : ℕ) : t i ⊆ D :=
    fun x hx ↦ (hb _ (hk i).1 x hx).trans (hbnd i)
  have lf : LocallyFinite t := by
    intro x
    by_cases hx : x ∈ D
    · obtain ⟨k, hk'⟩ := hv x hx
      refine ⟨C x, hn x, (finite_lt_nat (k+1)).subset ?_⟩
      rintro i ⟨y, hy, hy'⟩
      apply Nat.lt_succ_of_le
      by_contra! h
      have hy'' : y ∈ step i (fun j ↦ t j.val) (u i) := by
        change y ∈ play step u i at hy
        rw [play_eq] at hy
        exact hy
      exact disjoint_left.mp (hdis _ _ _) (mem_biUnion (hk' i h) hy') hy''
    · refine ⟨Dᶜ, (hc d hd).isOpen_compl.mem_nhds hx, finite_empty.subset ?_⟩
      rintro i ⟨y, hy, hy'⟩
      exact (hy' (hsub i hy)).elim
  apply win t hm
  refine ⟨⟨forall_mem_range.mpr hk, fun L hL ↦ ?_⟩, lf.on_range⟩
  obtain ⟨i, hi⟩ := (lf.finite_nonempty_inter_compact hL).exists_notMem
  exact ⟨_, mem_range_self i, disjoint_left.mpr fun x h x' ↦ hi ⟨x, x', h⟩⟩

end TopologyByExample.OpenProblems.Resolved.MovingLadders
