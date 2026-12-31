/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDichotomy.Partition
public import TopologyByExample.Theorems.CompactFiniteDichotomy
import TopologyByExample.Theorems.Bisequential.Local
import TopologyByExample.ForbiddenTriples.Games
import all TopologyByExample.Theorems.CoverGames

/-!
# From infinite intersections to σ-compactness

Apply the dichotomy for hereditary families to compact-finite sets.
Local finiteness and Lindelöfness rule out an uncountable member of
the double orthogonal. A countable cover by members of the orthogonal
is a relatively compact cover. In a k-Menger space we can enlarge it
to a compact cover by bisequentiality of traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Bisequential

open CoverGames

open AlphaDichotomy SetTheory TopologicalSpace

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Apply the dichotomy to the family of compact-finite sets. -/
theorem orthogonal_cover [LindelofSpace X] (hp : PFAFor.{u})
    (hl : compactFinite.LocalFiniteness X) (hj : AlphaTwo (compactFinite X)) :
    ∃ C : ℕ → Set X, (⋃ n, C n) = univ ∧ ∀ n, ∀ A ∈ compactFinite X, (C n ∩ A).Finite := by
  have hs (A B : Set X) (h : A ⊆ B) (hb : B ∈ compactFinite X) :
      A ∈ compactFinite X :=
    fun K hk ↦ (hb K hk).subset (inter_subset_inter_left K h)
  refine (AlphaDichotomy.partition hp _ hs hj).resolve_left ?_
  rintro ⟨Y, hy, hY⟩
  exact hy (hl.countable fun K hk ↦ hY K fun _ ha ↦ ha K hk)

/-- The α₂ property for compact-finite sets gives a relatively compact
exhaustion under PFA whenever these sets are locally finite. -/
theorem sigmaRelative_of_alpha [LindelofSpace X] (hp : PFAFor.{u})
    (hl : compactFinite.LocalFiniteness X) (hj : AlphaTwo (compactFinite X)) :
    SigmaRelative X := by
  obtain ⟨C, hc, hC⟩ := orthogonal_cover hp hl hj
  refine ⟨C, hc, fun n U hU ↦ (compactFinite.wayBelow (hC n)).2 U hU.2.1 ?_⟩
  intro x _
  obtain ⟨V, hv, hx⟩ := hU.2.2.2 {x} ⟨x, rfl⟩
  exact ⟨V, hv, hx rfl⟩

/-- If compact bounds on countable sets are detected by compact-finite
subsets, the orthogonal cover can be enlarged to a compact cover. -/
theorem sigma_of_alpha_of_escape (hp : PFAFor.{u}) (h : CountableSubcover .compact X)
    (hl : compactFinite.LocalFiniteness X) (hj : AlphaTwo (compactFinite X))
    (he : ∀ A : Set X, A.Countable → (¬∃ K : Set X, IsCompact K ∧ A ⊆ K) →
      ∃ B ⊆ A, B.Infinite ∧ B ∈ compactFinite X) :
    SigmaCompactSpace X := by
  have : LindelofSpace X := Classical.byContradiction (ForbiddenTriples.k2_1 X h)
  obtain ⟨C, hc, hC⟩ := orthogonal_cover hp hl hj
  have bound (n) : ∃ K : Set X, IsCompact K ∧ C n ⊆ K := by
    refine compact_of_sequence_bounds h fun f hf ↦ ?_
    by_contra hn
    obtain ⟨B, hb, hi, hB⟩ := he _ (countable_range f) hn
    exact hi ((hC n B hB).subset (subset_inter (hb.trans (range_subset_iff.mpr hf)) Subset.rfl))
  choose K hk hs using bound
  exact ⟨⟨K, hk, eq_univ_of_forall fun x ↦ iUnion_mono hs (hc.ge (mem_univ x))⟩⟩

/-- Under PFA the α₂ property for compact-finite sets gives σ-compactness
in a k-Menger space where all compact-finite sets are locally finite. -/
theorem sigma_of_alpha (hp : PFAFor.{u}) (h : Wins .compact .fin .sequence X)
    (hl : compactFinite.LocalFiniteness X) (hj : AlphaTwo (compactFinite X)) :
    SigmaCompactSpace X :=
  sigma_of_alpha_of_escape hp h.countable hl hj (escape hp h)

end TopologyByExample.Bisequential
