/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.TbeOp4248.CountableSpreadBound

/-!
# A `T₁` space admitting no spread-preserving regular condensation

We disprove `PearlTopologyProceedings2.ArhangelskiiS14T1SpaceRegularCondensationSameSpread`,
Arhangel'skii's question whether every `T₁` space `Y` is the image of a continuous bijection
from a regular `T₁` space `X` with the same spread `s(X) = s(Y)`.

The counterexample is the set `Y = 𝒫(𝒫(𝒫(ℕ)))`, of cardinality `2 ^ 2 ^ 2 ^ ℵ₀`, with the
cofinite topology.

## Proof

In the cofinite topology every finite set is discrete, while an infinite set `D` is not: an
open set meeting `D` in a single point has finite complement, which then contains all but one
point of `D`. Hence `s(Y) = ℵ₀`.

Suppose `X` is regular and `T₁` and condenses onto `Y` with `s(X) = ℵ₀`. Then `X` is Hausdorff,
every discrete subset of `X` is countable, and `X` has as many points as `Y`. But a Hausdorff
space all of whose discrete subsets are countable has at most `2 ^ 2 ^ ℵ₀` points
(`CountableSpread.mk_le_two_pow_two_pow_aleph0`), and `2 ^ 2 ^ ℵ₀ < 2 ^ 2 ^ 2 ^ ℵ₀`.

## References and sources

* E. Pearl (ed.), *Problems from A. V. Arhangel'skii's Structure and classification of
  topological spaces and cardinal invariants*, Problems from Topology Proceedings, Topology
  Atlas, 2003, pp. 123–134, question "From §1.4" on p. 124 (read).
* The bound `|X| ≤ 2 ^ 2 ^ s(X)` for Hausdorff spaces is due to A. Hajnal and I. Juhász,
  *Discrete subspaces of topological spaces*, Indag. Math. 29 (1967) (not read here); the proof
  given in `CountableSpreadBound` is a self-contained closing-off argument.

The answer is elementary for the question as printed, given the Hajnal–Juhász bound. No
published source recording it was found. The counterexample and the outline of the cardinality
bound were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new (it may well be known); not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4248

universe u

/-- In a cofinite space every discrete subset is finite. -/
theorem finite_of_isDiscrete {α : Type u} {D : Set (CofiniteTopology α)} (hD : IsDiscrete D) :
    D.Finite := by
  rcases D.eq_empty_or_nonempty with rfl | ⟨d, hd⟩
  · exact finite_empty
  obtain ⟨V, hV, hVD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hD d hd
  have hdV : d ∈ V := (hVD.symm ▸ mem_singleton d : d ∈ V ∩ D).1
  refine ((CofiniteTopology.isOpen_iff.1 hV ⟨d, hdV⟩).insert d).subset fun x hx => ?_
  by_cases hxV : x ∈ V
  · have hx' : x ∈ V ∩ D := ⟨hxV, hx⟩
    rw [hVD] at hx'
    exact mem_insert_iff.2 (Or.inl hx')
  · exact mem_insert_of_mem _ hxV

/-- The spread of an infinite cofinite space is `ℵ₀`. -/
theorem topSpread_cofiniteTopology {α : Type u} [Infinite α] :
    topSpread (CofiniteTopology α) = ℵ₀ := by
  have hbdd : BddAbove {κ : Cardinal.{u} | ∃ D : Set (CofiniteTopology α), IsDiscrete D ∧
      #D = κ} :=
    ⟨#(CofiniteTopology α), by rintro _ ⟨D, -, rfl⟩; exact mk_set_le D⟩
  refine le_antisymm (csSup_le ⟨0, ∅, (finite_empty).isDiscrete, by simp⟩ ?_) ?_
  · rintro _ ⟨D, hD, rfl⟩
    exact (lt_aleph0_iff_set_finite.2 (finite_of_isDiscrete hD)).le
  · refine aleph0_le.2 fun n => le_csSup hbdd ?_
    obtain ⟨s, hs⟩ := Infinite.exists_subset_card_eq (CofiniteTopology α) n
    exact ⟨(s : Set (CofiniteTopology α)), s.finite_toSet.isDiscrete, by simp [hs]⟩

/-- The counterexample: the cofinite topology on `𝒫(𝒫(𝒫(ℕ)))`. -/
abbrev Y : Type := CofiniteTopology (Set (Set (Set ℕ)))

instance : Infinite Y :=
  Infinite.of_injective (β := Set (Set (Set ℕ))) CofiniteTopology.of CofiniteTopology.of.injective

/-- Not every `T₁` space is condensed onto by a regular space of the same spread: the cofinite
topology on `𝒫(𝒫(𝒫(ℕ)))` has countable spread, while a regular `T₁` space of countable spread
has at most `2 ^ 2 ^ ℵ₀` points. -/
theorem disproved :
    ¬ PearlTopologyProceedings2.ArhangelskiiS14T1SpaceRegularCondensationSameSpread := by
  intro h
  obtain ⟨X, _, f, hreg, ht1, -, hbij, hspread⟩ := h Y inferInstance
  rw [topSpread_cofiniteTopology] at hspread
  have hcount : ∀ D : Set X, IsDiscrete D → D.Countable := by
    intro D hD
    have hbdd : BddAbove {κ : Cardinal.{0} | ∃ D : Set X, IsDiscrete D ∧ #D = κ} :=
      ⟨#X, by rintro _ ⟨E, -, rfl⟩; exact mk_set_le E⟩
    have hle : #D ≤ topSpread X := le_csSup hbdd ⟨D, hD, rfl⟩
    exact le_aleph0_iff_set_countable.1 (hspread ▸ hle)
  have hX := CardinalFunctions.CountableSpread.mk_le_two_pow_two_pow_aleph0 hcount
  rw [mk_congr (Equiv.ofBijective f hbij)] at hX
  have hY : #Y = (2 : Cardinal) ^ (2 : Cardinal) ^ (2 : Cardinal) ^ ℵ₀ := by
    rw [← mk_congr CofiniteTopology.of, mk_set, mk_set, mk_set, mk_nat]
  rw [hY] at hX
  exact (cantor _).not_ge hX

end TopologyByExample.OpenProblems.Solutions.TbeOp4248
