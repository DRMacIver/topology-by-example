/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.Marks
import Mathlib.Tactic.NormNum

/-!
# Sections of the time and grid projections

An admissible interval embeds along the distinguished axis. Each full fibre
contains a section of the grid projection. At rational times this gives
infinitely many marks specializing from the same point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CoreBase.Space

variable {F : Type} [TopologicalSpace F] {v : F × Grid} {P C Q : Bool}

/-- On any set of admissible times the distinguished axis is an embedding. -/
theorem axis_embedding {I : Set ℝ} (hI : ∀ t ∈ I, Allowed P t) :
    IsEmbedding (fun t : I ↦ line v P C Q t) := by
  apply IsEmbedding.of_comp ((line v P C Q).continuous.comp continuous_subtypeVal) continuous_time
  have h : time ∘ (line v P C Q) ∘ (Subtype.val : I → ℝ) = Subtype.val :=
    funext fun t ↦ line_time (hI t t.property)
  rw [h]
  exact IsEmbedding.subtypeVal

/-- In a full fibre use the distinguished first coordinate and vary the grid point. -/
def gridSection (v : F × Grid) (C Q : Bool) {t : ℝ} (ht : Allowed P t) (h : t ≤ 3) :
    C(Grid, Space v P C Q) where
  toFun g := ordinary t (v.1, g) ht fun _ ht' ↦ (h.not_gt ht').elim
  continuous_toFun :=
    (continuous_const.prodMk ((continuous_const.prodMk continuous_id).prodMk
      continuous_const)).subtype_mk _

/-- The grid projection restricts to the identity on the chosen section. -/
theorem gridSection_leftInverse {t : ℝ} (ht : Allowed P t) (h : t ≤ 3) :
    LeftInverse (fun x : Space v P C Q ↦ x.vertex.2) (gridSection v C Q ht h) :=
  fun _ ↦ rfl

open Topology.WithLowerSet in
/-- The marks on the distinguished grid in the zero fibre include
infinitely many specializations of one point. -/
theorem infinitely_many_marks_above {D : Set (Space v P C Q)}
    (hD : ∀ x ∈ marks v P C Q, x.vertex.1 = v.1 → x ∈ D) :
    ∃ b : Space v P C Q, {d : D | b ⤳ d.val}.Infinite := by
  let i := gridSection v C Q (zero_allowed (P := P)) (by norm_num)
  let f : ℕ → D := fun n ↦ ⟨i (toLowerSet (n, 0)), hD _ ⟨0, Rat.cast_zero⟩ rfl⟩
  have hf : Injective f := by
    intro n m e
    have H : (n : ℤ) = m :=
      congrArg (fun d : D ↦ (ofLowerSet d.val.vertex.2).1) e
    exact Int.ofNat_inj.mp H
  refine ⟨i Grid.origin, (infinite_range_of_injective hf).mono ?_⟩
  rintro _ ⟨n, rfl⟩
  have h : Grid.origin ⤳ toLowerSet ((n : ℤ), (0 : ℤ)) :=
    Grid.spec.mpr ⟨Int.natCast_nonneg n, le_rfl⟩
  exact h.map i.continuous

end TopologyByExample.CoreBase.Space
