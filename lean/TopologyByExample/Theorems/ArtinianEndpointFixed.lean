/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinNormal
public import TopologyByExample.Theorems.ArtinianOrbitPair
import TopologyByExample.Theorems.ArtinianActions
import all TopologyByExample.Theorems.ArtinianOrbitPair

/-!
# Fixed points from a chain of specialisations or a generic point

In a completely normal space the existence of a common generisation
forces comparability. For a generic point the dimension bound limits
the number of maximal ultraconnected opens.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.ArtinianSpace

universe u

variable {X : Type*} [TopologicalSpace X] [ArtinianSpace X]

/-- Without isolated points complete normality forces each orbit
to stay within a single indistinguishability class. -/
theorem orbit_inseparable [CompletelyNormalSpace X] [AbelianHomeomorphismGroup X]
    (hn : ¬HasIsolatedPoint X) (e : X ≃ₜ X) (x : X) : Inseparable x (e x) := by
  have : AlexandrovDiscrete X := alexandrov
  obtain ⟨y, hy, he⟩ := returns_to_open hn e (isOpen_nhdsKer (s := {x}))
    ⟨x, subset_nhdsKer (mem_singleton _)⟩
  rcases completelyNormal_iff_specializes.mp ‹_› (e y) x (e x)
      (mem_nhdsKer_singleton.mp he) ((mem_nhdsKer_singleton.mp hy).map e.continuous) with h | h
  · have hs : e.symm (e x) ⤳ e x := by simpa using h
    have hr := reverse_specializes e.symm (e x) hs
    rw [e.symm_apply_apply] at hr
    exact h.antisymm hr
  exact (reverse_specializes e x h).antisymm h

/-- A countable abelian homeomorphism group has a common fixed point on
an infinite completely normal Artinian space without isolated points. -/
theorem fixed_of_completelyNormal [CompletelyNormalSpace X] [AbelianHomeomorphismGroup X]
    [CountableHomeomorphismGroup X] (hi : ¬Finite X) (hn : ¬HasIsolatedPoint X) :
    HomeomorphismFixedPointProperty X := by
  have : Infinite X := ⟨hi⟩
  obtain ⟨x, hx⟩ := (HomeoGroups.finite_inseparable_points (X := X)).exists_notMem
  exact ⟨fun e ↦ ⟨x, by_contra fun h ↦ hx ⟨e x, h, orbit_inseparable hn e x⟩⟩⟩

/-- A generic point forces a fixed-point-free homeomorphism to exchange
the only two pieces. No commutativity assumption is needed. -/
theorem fixed_of_generic_nonpseudo [HasGenericPoint X] [DimAtMostOneSpace X]
    [CountablyCompactSpace X] [CoherentSpace X] [CountableHomeomorphismGroup X]
    (hn : ¬CompactSpace X) (hp : ¬PseudonormalSpace X) :
    HomeomorphismFixedPointProperty X := by
  constructor
  intro e
  by_contra! he
  obtain ⟨m, U, ho, hc, hu, ht, ha⟩ := irredundant_cover (X := X)
  have hall : ⋃ i, U i = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x)
  obtain ⟨b, hb⟩ := HasGenericPoint.out (X := X)
  have h₀ (i) : b ∈ U i := by
    obtain ⟨x, hx⟩ := hu i
    exact (hb x).mem_open (ho i) hx
  obtain ⟨i, hi⟩ : ∃ i, ¬IsCompact (U i) := by
    by_contra! hk
    exact hn (isCompact_univ_iff.mp (hall ▸ isCompact_iUnion hk))
  have hm (l) (z : X) (hs : U l ⊆ nhdsKer {z}) : z ∈ U l := by
    obtain ⟨k, hk⟩ := hc z
    have he := ha l k fun x hx ↦ (mem_nhdsKer_singleton.mp (hs hx)).mem_open (ho k) hk
    exact he.symm ▸ hk
  obtain ⟨j, hj⟩ := permutes_ideals ho hc hu ht ha e i
  have hne : i ≠ j := by
    rintro rfl
    have := ht i
    exact moves_noncompact (hu i) hi (hm i) (ho i) he (fun _ h ↦ hj ▸ mem_image_of_mem e h)
  have hn' (l) : ¬IsCompact (U l) := by
    by_cases hl : i = l
    · exact hl ▸ hi
    by_cases h : j = l
    · rw [← h, ← hj]
      exact mt e.isEmbedding.isCompact_iff.mpr hi
    obtain ⟨V, hv, hs, hv', hd⟩ := DimAtMostOneSpace.out m U ho hall
    rw [no_shrinking hu ht ha hv hs hv'] at hd
    exact ((hd b).not_gt ((two_lt_ncard_iff (toFinite _)).mpr
      ⟨i, j, l, h₀ i, h₀ j, h₀ l, hne, hl, h⟩)).elim
  apply hp
  constructor
  intro K L hk hcl _ _
  have he' : K = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨l, hl⟩ := hc x
    have := ht l
    exact disjoint_left.mp (misses_compact_closed (hu l) (hn' l) (hm l) (ho l)
      (hk.isLindelof.isCompact hcl.isCountablyCompact) hcl) hl hx
  rw [he']
  exact ⟨∅, univ, isOpen_empty, isOpen_univ, empty_subset _, subset_univ _, empty_disjoint _⟩

end TopologyByExample.ArtinianSpace
