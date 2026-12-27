/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Coset

/-!
# Cardinality bounds for the earlier subgroups

Adapted from Deklan Webster's cardinality argument in `BiconnectedGroups`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

/-- The item chosen at a stage. -/
abbrev Entry (X : Type) := (Coordinate → X) × X

/-- Group described by a partial history. -/
@[expose] def history (d : ℕ → Coordinate → X) (a : Stage)
    (r : ∀ b, b < a → Entry X) :=
  AddSubgroup.closure (range d ∪ range fun b : Iio a ↦ (r b b.property).1)

/-- All forbidden coordinates, including zero. -/
@[expose] def bans (a : Stage) (r : ∀ b, b < a → Entry X) :=
  insert (0 : X) (range fun b : Iio a ↦ (r b b.property).2)

omit [TopologicalSpace X] in
theorem small_generators {I : Type} [Infinite I] (u : I → Coordinate → X) (hi : #I < 𝔠) :
    #(AddSubgroup.closure (range u)) < 𝔠 := by
  rw [← Submodule.span_int_eq_addSubgroupClosure, ← Finsupp.range_linearCombination]
  change #(range (Finsupp.linearCombination ℤ u)) < 𝔠
  refine mk_range_le.trans_lt ?_
  rw [mk_finsupp_lift_of_infinite, lift_id, lift_id]
  exact max_lt hi (mk_le_aleph0.trans_lt aleph0_lt_continuum)

omit [TopologicalSpace X] in
theorem small_history (d : ℕ → Coordinate → X) (a : Stage) (r : ∀ b, b < a → Entry X) :
    #(history d a r) < 𝔠 := by
  let u := Sum.elim d (fun b : Iio a ↦ (r b b.property).1)
  have hi : #(ℕ ⊕ Iio a) < 𝔠 := by
    rw [mk_sum, lift_id, lift_id, mk_nat]
    exact add_lt_of_lt aleph0_lt_continuum.le aleph0_lt_continuum
      (BernsteinRecursion.cardinal_initial a)
  simpa [u, history, Set.Sum.elim_range] using small_generators u hi

omit [TopologicalSpace X] in
theorem small_bans (a : Stage) (r : ∀ b, b < a → Entry X) : #(bans a r) < 𝔠 :=
  mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_lt_continuum.le
    (mk_range_le.trans_lt (BernsteinRecursion.cardinal_initial a)))

/-- The subgroup at an arbitrary collection of stages. -/
abbrev built (d : ℕ → Coordinate → X) (p : Stage → Entry X) :=
  rows (range d) fun a ↦ (p a).1

/-- The exclusions when we reach a given stage. -/
abbrev banned (p : Stage → Entry X) (a : Stage) := bans a fun b _ ↦ p b

omit [TopologicalSpace X] in
theorem built_small (d : ℕ → Coordinate → X) (p : Stage → Entry X) {J : Set Stage}
    (hJ : #J < 𝔠) : #(built d p J) < 𝔠 := by
  let u := Sum.elim d (fun b : J ↦ (p b).1)
  have hi : #(ℕ ⊕ J) < 𝔠 := by
    rw [mk_sum, lift_id, lift_id, mk_nat]
    exact add_lt_of_lt aleph0_lt_continuum.le aleph0_lt_continuum hJ
  rw [built, rows, image_eq_range]
  simpa [u, Set.Sum.elim_range] using small_generators u hi

end TopologyByExample.BooleanLipham
