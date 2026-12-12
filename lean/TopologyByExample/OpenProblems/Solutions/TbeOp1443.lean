/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Solutions.TbeOp1443.Construction
public import TopologyByExample.OpenProblems.Solutions.TbeOp1443.Reduction

/-!
# TBE-OP-1443: `C_k(ℚ)` is not stratifiable

Gruenhage asked whether the space `C_k(ℚ)` of continuous real functions on the rationals, with
the compact-open topology, is stratifiable (G. Gruenhage, *Metrizable spaces and generalizations*,
in *Recent Progress in General Topology II*, 2002, Section 5). The answer is no: P. J. Nyikos,
*Non-stratifiability of `C_k(X)` for a class of separable metrizable `X`*, Topology Appl. 154
(2007) 1489–1492, proves that `C_k(X)` is not stratifiable for every non-scattered
zero-dimensional separable metrizable `X` whose compact subsets are countable, and gives a direct
argument for `X = ℚ`. This file formalizes the case `X = ℚ`.

Nyikos's proof rests on a characterization of Gartside and Reznichenko (*Near metric properties of
function spaces*, Fund. Math. 164 (2000) 97–114, Lemma 29): for zero-dimensional separable
metrizable `X`, `C_k(X)` is stratifiable iff one can assign to each nonempty clopen `W` a compact
`F W ⊆ W` and to each nonempty compact `K` a compact `φ K` so that `F W` meets `φ K` whenever `W`
meets `K`. The formalization departs from the published arguments as follows.

* Only a weaker form of the forward direction is proved, directly from the stratification
  (`TbeOp1443.Reduction`): the assignment `F` carries an extra index `n : ℕ`, chosen per compact
  set `K`. The extra index is absorbed by a pigeonhole step, since the notion of a large family
  used below is preserved by countable partitions.
* A family of sets is *thin* (`IsThin`) when one countable ordinal kills all its members under
  the iterated derived sets of Cantor–Bendixson (`iteratedDerivedSet`); "large" in Nyikos's sense
  corresponds to "not thin". The existence of compact subsets of `ℚ` of every countable height is
  proved by induction (a point with a sequence of smaller sets accumulating at it), and the fact
  that a family of subsets of a countable compact set is thin by a Baire-category argument
  (`TbeOp1443.Rank`).
* In the direct construction for `ℚ` (`TbeOp1443.Construction`), each clopen set `B_n` is the set
  of rationals near an irrational point in the real closure of the union of the current family,
  minus the neighbourhoods `V_i` of the rationals chosen so far; such a point exists because
  otherwise the family would consist of subsets of a countable compact set. The neighbourhoods
  `V_i` are balls of irrational radius, so they are clopen. All sets live in the unit ball of `ℚ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1443

/-- The space `C(ℚ, ℝ)` of continuous real functions on the rationals, with the compact-open
topology, is not stratifiable (Nyikos). -/
theorem not_isStratifiableSpace : ¬ IsStratifiableSpace C(ℚ, ℝ) := by
  intro h
  classical
  obtain ⟨F, hF, hK⟩ := exists_assignment_of_isStratifiable h
  choose! n L hL hKL using hK
  set 𝒦₀ := {K : Set ℚ | IsCompact K ∧ K ⊆ Metric.ball 0 ((1 : ℚ) : ℝ)} with h𝒦₀
  obtain ⟨m, hm⟩ : ∃ m, ¬ IsThin {K ∈ 𝒦₀ | n K = m} := by
    by_contra! hall
    exact not_isThin_compacts_ball 0 1 one_pos
      ((isThin_iUnion hall).mono fun K hK ↦ mem_iUnion.2 ⟨n K, show K ∈ {K ∈ 𝒦₀ | n K = n K}
        from ⟨hK, rfl⟩⟩)
  obtain ⟨K, hK, W, hW, hWK, hdisj⟩ := not_hitting (F m) (fun W ↦ hF m W)
    (fun K ↦ if IsCompact K then L K else ∅)
    (fun K ↦ by split_ifs with h; exacts [hL K h, isCompact_empty]) _ hm
    (fun K hK ↦ by simpa using hK.1.2)
  simp only [hK.1.1, ↓reduceIte] at hdisj
  exact hKL K hK.1.1 W hW hWK (hK.2 ▸ hdisj)

/-- Resolution of TBE-OP-1443: Gruenhage's question whether `C_k(ℚ)` is stratifiable has a
negative answer. -/
theorem disproved : ¬ RecentProgress2.GruenhageCkRationalsStratifiable :=
  not_isStratifiableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp1443
