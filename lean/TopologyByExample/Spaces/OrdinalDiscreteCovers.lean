/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.DeltaSetSpaceRank
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.StationaryPsi
import Mathlib.Tactic.TypeStar

/-!
# Discrete covers and Δ-spaces among ordinals

The first uncountable ordinal is neither σ-discrete nor a Δ-space.
Every uncountable ordinal contains it as an initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace OmegaOne

/-- A discrete subset of the first uncountable ordinal misses a club. -/
private theorem club_compl {D : Set OmegaOne} (hd : IsDiscrete D) :
    ∃ C : Set OmegaOne, FirstCountableCorsonNonEberlein.IsClub C ∧ Disjoint C D := by
  by_cases hb : BddAbove D
  · obtain ⟨a, ha⟩ := hb
    refine ⟨(Iic a)ᶜ, ⟨(isOpen_Iic a).isClosed_compl, not_bddAbove_iff.mpr fun b ↦ ?_⟩,
      disjoint_left.mpr fun x hx hxd ↦ hx (ha hxd)⟩
    obtain ⟨c, hc⟩ := exists_gt (max a b)
    exact ⟨c, not_le_of_gt (lt_of_le_of_lt (le_max_left _ _) hc),
      (le_max_right _ _).trans_lt hc⟩
  refine ⟨closure D \ D, ⟨isOpen_compl_iff.mp hd.isLocallyClosed.isOpen_coborder,
    not_bddAbove_iff.mpr fun b ↦ ?_⟩, disjoint_sdiff_left⟩
  choose next hn hlt using not_bddAbove_iff.mp hb
  let s : ℕ → OmegaOne := Nat.rec (next b) fun _ x ↦ next x
  have hs : StrictMono s := strictMono_nat_of_lt_succ fun n ↦ hlt (s n)
  have hm (n : ℕ) : s n ∈ D := by cases n <;> exact hn _
  have hb' := bddAbove_of_countable (countable_range s)
  have hlim := tendsto_atTop_ciSup hs.monotone hb'
  refine ⟨⨆ n, s n, ⟨mem_closure_of_tendsto hlim (.of_forall hm), ?_⟩,
    (hlt b).trans_le (le_ciSup hb' 0)⟩
  intro hx
  obtain ⟨U, ho, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ hx
  have hx' := (hu.symm.subset (mem_singleton _)).1
  obtain ⟨n, hn'⟩ := (hlim.eventually (ho.mem_nhds hx')).exists
  exact ((hs (Nat.lt_succ_self n)).trans_le (le_ciSup hb' (n + 1))).ne (hu.subset ⟨hn', hm n⟩)

/-- The first uncountable ordinal cannot be a countable union of discrete subspaces. -/
theorem not_sigmaDiscreteSpace : ¬SigmaDiscreteSpace OmegaOne := by
  rintro ⟨D, he, hd⟩
  choose C hc hdis using fun n ↦ club_compl (hd n)
  obtain ⟨a, ha, -⟩ := not_bddAbove_iff.mp (StationaryPsi.isClubIInter hc).2 ⊥
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ a))
  exact disjoint_left.mp (hdis n) (mem_iInter.mp ha n) hn

/-- A majorant of the stationary colouring cannot have closed sublevel sets. -/
theorem not_deltaSetSpace : ¬DeltaSetSpace OmegaOne := by
  intro h
  obtain ⟨g, hg, hc⟩ := DeltaSetSpace.iff_majorants.mp h StationaryPsi.colour
  have countable (n : ℕ) : {x | g x ≤ n}.Countable := by
    have hb : BddAbove {x | g x ≤ n} := by
      by_contra hb
      obtain ⟨x, hx, ht⟩ := StationaryPsi.statTStationary n _ ⟨hc n, hb⟩
      exact Nat.not_succ_le_self _ ((StationaryPsi.colourEq ht).symm.le.trans ((hg x).trans hx))
    obtain ⟨a, ha⟩ := hb
    exact (countable_Iic a).mono fun _ hx ↦ ha hx
  exact not_countable_univ ((countable_iUnion countable).mono fun x _ ↦
    mem_iUnion.mpr ⟨g x, le_refl (g x)⟩)

end OmegaOne

namespace OrdinalTopologySpace

variable {X : Type*} [TopologicalSpace X]

/-- An uncountable ordinal space contains a copy of the first uncountable ordinal. -/
theorem exists_embedding_omegaOne [h : OrdinalTopologySpace X] (hu : ¬Countable X) :
    ∃ f : OmegaOne → X, IsEmbedding f := by
  obtain ⟨_, _, _⟩ := h.out
  have : Nonempty (OmegaOne ≤i X) := by
    rcases PrincipalSeg.trichotomy (· < · : OmegaOne → OmegaOne → Prop) (· < · : X → X → Prop)
      with f | f | f
    · exact ⟨f⟩
    · exact ⟨f.toInitialSeg⟩
    exfalso
    apply hu
    apply countable_univ_iff.mp
    apply countable_of_injective_of_countable_image f.injective.injOn
    rw [image_univ, f.range_eq_Iio]
    exact OmegaOne.countable_Iio _
  obtain ⟨f⟩ := this
  exact ⟨f, f.strictMono.isEmbedding_of_ordConnected f.isLowerSet_range.ordConnected⟩

/-- A σ-discrete ordinal space is countable. -/
theorem countable_of_sigmaDiscrete [OrdinalTopologySpace X] [SigmaDiscreteSpace X] :
    Countable X := by
  by_contra hu
  obtain ⟨_, hf⟩ := exists_embedding_omegaOne hu
  exact OmegaOne.not_sigmaDiscreteSpace (SigmaDiscreteSpace.of_injective hf.continuous hf.injective)

/-- An ordinal Δ-space is countable. -/
theorem countable_of_deltaSet [OrdinalTopologySpace X] (h : DeltaSetSpace X) : Countable X := by
  by_contra hu
  obtain ⟨_, hf⟩ := exists_embedding_omegaOne hu
  exact OmegaOne.not_deltaSetSpace (h.of_injective hf.continuous hf.injective)

end OrdinalTopologySpace

end TopologyByExample
