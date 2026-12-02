/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosStageExtension

/-!
# The initial discrete block

The recursion starts with the discrete countable strip. There are no earlier
points or scheduled separation obligations at block index zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.NyikosDowker.StageDatum

open OrdinalCombinatorics

/-- No block precedes the index representing ordinal zero. -/
theorem not_lt_of_toOrd_zero {a : OmegaOne} (ha : a.toOrd.val = 0) (b : OmegaOne) : ¬ b < a := by
  intro hb
  have ho := (toOrd_lt_iff b a).2 hb
  rw [ha] at ho
  exact not_lt_of_ge (show (0 : Ordinal) ≤ b.toOrd.val from zero_le) ho

/-- The initial countable block has the discrete topology and empty separation records. -/
def initialDatum (a : OmegaOne) : StageDatum a where
  topology := ⊥
  record := Sum.elim (fun _ ↦ emptyRecord (blockCoordinate a 0) none)
    (Sum.elim (fun k ↦ emptyRecord (blockCoordinate a 0) (some k))
      (fun k ↦ emptyRecord (blockCoordinate a 0) (some k)))
  neighbourhood := fun j _ ↦ {(a, j)}

instance (a : OmegaOne) : DiscreteTopology (initialDatum a).Space := ⟨rfl⟩

/-- A fixed singleton neighbourhood restricts to the corresponding singleton stage point. -/
theorem initial_neighbourhood_trace (a : OmegaOne) (j : NewIndex) (n : ℕ) :
    (initialDatum a).point ⁻¹' (initialDatum a).neighbourhood j n =
      {(show (initialDatum a).Space from newPoint a j)} := by
  ext x
  change x.val = (a, j) ↔ x = (show (initialDatum a).Space from newPoint a j)
  constructor
  · intro hx
    exact @Subtype.ext Point (fun p ↦ p.1 ≤ a) x (newPoint a j) hx
  · exact congrArg (fun y : (initialDatum a).Space ↦ y.val)

/-- The actual initial discrete stage satisfies every local invariant. -/
theorem initialDatum_localGood (a : OmegaOne) (ha : a.toOrd.val = 0) :
    (initialDatum a).LocalGood := by
  refine {
    firstCountable := inferInstance
    hausdorff := inferInstance
    locallyCompact := inferInstance
    zeroDimensional := inferInstance
    rectangles := fun _ _ ↦ isOpen_discrete _
    record_valid := ?_
    record_bound := ?_
    z_cut := rfl
    w_cut := fun _ ↦ rfl
    g_cut := fun _ ↦ rfl
    w_height := fun _ ↦ empty_subset _
    g_contains := ?_
    basis := ?_
    compact := ?_
    clopen := fun _ _ ↦ ⟨isClosed_discrete _, isOpen_discrete _⟩
    support := ?_ }
  · rintro (⟨⟩ | (k | k))
    · exact ⟨isOpen_discrete _, isClosed_discrete _⟩
    · exact ⟨isOpen_discrete _, isOpen_discrete _⟩
    · exact ⟨isOpen_discrete _, isOpen_discrete _⟩
  · rintro (⟨⟩ | (k | k)) <;> exact le_rfl
  · intro _ x _
    exact (not_lt_of_toOrd_zero ha x.val.1 x.property).elim
  · intro j
    simp_rw [initial_neighbourhood_trace]
    rw [hasBasis_iff]
    intro U
    simp only [nhds_discrete, true_and, exists_const]
    change (show (initialDatum a).Space from newPoint a j) ∈ U ↔ _
    exact singleton_subset_iff.symm
  · intro j n
    rw [initial_neighbourhood_trace]
    exact isCompact_singleton
  · intro j _ x hx
    exact Or.inl hx

/-- There are no earlier compatibility or preservation requirements at the first block. -/
theorem initialDatum_good (a : OmegaOne) (ha : a.toOrd.val = 0)
    (h : ∀ b, b < a → StageDatum b) : (initialDatum a).Good h where
  toLocalGood := initialDatum_localGood a ha
  coherent b hb := (not_lt_of_toOrd_zero ha b hb).elim
  records_preserved b hb := (not_lt_of_toOrd_zero ha b hb).elim

/-- The first block has no scheduled nonzero-limit requirement. -/
theorem initialDatum_selected (a : OmegaOne) (ha : a.toOrd.val = 0)
    (E : StripEnumeration) (G : GuessingLadderSystem) : (initialDatum a).Selected E G where
  closed_cover hp := (not_lt_of_ge (ha ▸ le_rfl) hp).elim
  relative_cover hp := (not_lt_of_ge (ha ▸ le_rfl) hp).elim
  centres hp := (not_lt_of_ge (ha ▸ le_rfl) hp).elim

end TopologyByExample.NyikosDowker.StageDatum
