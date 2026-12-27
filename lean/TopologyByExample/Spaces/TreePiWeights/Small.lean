/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TreePiWeights.Necessary
public import TopologyByExample.Spaces.TreePiWeights.Subtrees
public import TopologyByExample.Spaces.TreePiWeights.Squares
public import TopologyByExample.Spaces.TreePiWeights.SumBases

/-!
# The precise criterion for a tree layer of π-weight ℵ₁

Pass to a subsequence entirely of P-points or entirely of non-P-points. The former
admit Fubini squares and the latter admit direct recodings on the row alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.TreePiWeights

open Cardinal Kannan Cardinals Cardinals.Standard CardinalCharacteristics

open SetTheory

/-- Construct a countable sequence of small, incomparable extensions of the row filter. -/
theorem small_assignment (hd : dominatingNumber ≤ ℵ₁) (h : HasSmallIncomparables ℵ₁) :
    ∃ v : ℕ → Ultrafilter D, (∀ i, (v i : Filter D) ≤ rows) ∧ RKIncomparable v ∧
      ∀ i, SmallBase (v i : Filter D) ℵ₁ := by
  obtain ⟨p, hp, hb⟩ := h
  let P := {n | IsPPointUltrafilter (p n)}
  rcases P.finite_or_infinite with hf | hi
  · let e := hf.infinite_compl.natEmbedding _
    let q (n : ℕ) := p (e n)
    have hq : RKIncomparable q :=
      fun i j hij ↦ hp _ _ ((Subtype.val_injective.comp e.injective).ne hij)
    exact nonPPoint_assignment hq (fun i ↦ hb (e i)) (fun i ↦ (e i).property)
  let e := hi.natEmbedding _
  let q (n : ℕ) := p (e n)
  have hq : RKIncomparable q :=
    fun i j hij ↦ hp _ _ ((Subtype.val_injective.comp e.injective).ne hij)
  refine ⟨square ∘ q, fun i ↦ square_le_rows (hq.free i),
    incomparable_squares hq (fun i ↦ (e i).property), fun i ↦ ?_⟩
  exact (hb (e i)).bind hd (fun n ↦ (q i : Filter ℕ).map (letter n))
    (fun n ↦ (hb (e i)).map (letter n))

/-- Under these hypotheses both invariants of the same assignment are ℵ₁. -/
theorem small_tree (hd : dominatingNumber ≤ ℵ₁) (h : HasSmallIncomparables ℵ₁) :
    ∃ v : ℕ → Ultrafilter D, (∀ i, (v i : Filter D) ≤ rows) ∧ RKIncomparable v ∧
      @piWeight Node (treeTopology v) = ℵ₁ ∧ @weight Node (treeTopology v) = ℵ₁ := by
  obtain ⟨v, hv, hr, hb⟩ := small_assignment hd h
  let : TopologicalSpace Node := treeTopology v
  have hp : ℵ₁ ≤ piWeight Node := aleph_one_le_boundingNumber.trans
    (boundingNumber_le_dominatingNumber.trans (piWeight_lower hv))
  have hw := piWeight_le_weight Node
  have hc := weight_le_aleph_one (v := v) hd (fun x ↦ hb (label (0, x)))
  exact ⟨v, hv, hr, le_antisymm (hw.trans hc) hp, le_antisymm hc (hp.trans hw)⟩

/-- An admissible tree of π-weight ℵ₁ exists exactly when the dominating number is ℵ₁
and there are countably many pairwise RK-incomparable ultrafilters with small bases. -/
theorem admits_aleph_one_iff :
    AdmitsTreePiWeight ℵ₁ ↔ dominatingNumber = ℵ₁ ∧ HasSmallIncomparables ℵ₁ := by
  constructor
  · intro h
    obtain ⟨hd, hu⟩ := necessary h
    exact ⟨le_antisymm hd (aleph_one_le_boundingNumber.trans boundingNumber_le_dominatingNumber),
      hu⟩
  rintro ⟨hd, hu⟩
  obtain ⟨v, hv, hr, hp, _⟩ := small_tree hd.le hu
  exact (admits_iff _).mpr ⟨v, hv, hr, hp⟩

end TopologyByExample.TreePiWeights
