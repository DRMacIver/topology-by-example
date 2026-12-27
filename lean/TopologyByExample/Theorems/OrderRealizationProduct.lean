/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChainCoupling
public import TopologyByExample.Theorems.OrderRealizationCW

/-!
# Order realisation preserves products

Marginalising barycentric weights gives a homeomorphism from the order
complex of a product to the product of the order complexes. The inverse
is the unique chain-supported coupling of the two measures. The greatest
supported vertex maps to the pair of greatest supported vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.McCord.Realization

variable {P Q : Type*} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]

theorem chainMass (w : Realization P) : ChainMass w.weight :=
  ⟨w.weight_nonneg, fun _ _ ↦ w.weight_comparable⟩

private theorem positive_term {I : Type*} [Fintype I] (f : I → ℝ) (h : 0 < ∑ i, f i) :
    ∃ i, 0 < f i := by
  by_contra! hn
  exact h.not_ge (Finset.sum_nonpos fun i _ ↦ hn i)

/-- Project barycentric coordinates onto the first order. -/
def left (w : Realization (P × Q)) : Realization P where
  val p := ∑ q, w.weight (p, q)
  property := by
    refine ⟨fun _ ↦ Finset.sum_nonneg fun _ _ ↦ w.weight_nonneg _, ?_, fun p p' hp hp' ↦ ?_⟩
    · rw [← Fintype.sum_prod_type, sum_weight]
    obtain ⟨q, hq⟩ := positive_term _ hp
    obtain ⟨q', hq'⟩ := positive_term _ hp'
    exact (w.weight_comparable hq hq').imp And.left And.left

/-- Project barycentric coordinates onto the second order. -/
def right (w : Realization (P × Q)) : Realization Q where
  val q := ∑ p, w.weight (p, q)
  property := by
    refine ⟨fun _ ↦ Finset.sum_nonneg fun _ _ ↦ w.weight_nonneg _, ?_, fun q q' hq hq' ↦ ?_⟩
    · rw [Finset.sum_comm, ← Fintype.sum_prod_type, sum_weight]
    obtain ⟨p, hp⟩ := positive_term _ hq
    obtain ⟨p', hp'⟩ := positive_term _ hq'
    exact (w.weight_comparable hp hp').imp And.right And.right

theorem left_weight (w : Realization (P × Q)) (p : P) :
    w.left.weight p = ∑ q, w.weight (p, q) := rfl

theorem right_weight (w : Realization (P × Q)) (q : Q) :
    w.right.weight q = ∑ p, w.weight (p, q) := rfl

theorem coupling (w : Realization (P × Q)) :
    Coupling w.left.weight w.right.weight w.weight :=
  ⟨w.chainMass, fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- A pair of realisation points gives a unique joint mass on a chain. -/
theorem existsUnique_coupling (x : Realization P) (y : Realization Q) :
    ∃! z, Coupling x.weight y.weight z :=
  Coupling.existsUnique x.chainMass y.chainMass (x.sum_weight.trans y.sum_weight.symm)

/-- The two projections jointly determine a point. -/
theorem joint_bijective : Bijective fun w : Realization (P × Q) ↦ (w.left, w.right) := by
  constructor
  · intro w z he
    have hz := z.coupling
    rw [← show w.left = z.left from congrArg Prod.fst he,
      ← show w.right = z.right from congrArg Prod.snd he] at hz
    exact Subtype.ext ((existsUnique_coupling w.left w.right).unique w.coupling hz)
  · rintro ⟨x, y⟩
    obtain ⟨z, hz, _⟩ := existsUnique_coupling x y
    have he : ∑ p, z p = 1 := by
      rw [Fintype.sum_prod_type]
      simp only [hz.row, sum_weight]
    exact ⟨⟨z, hz.nonneg, he, hz.comparable⟩,
      Prod.ext (Subtype.ext (funext hz.row)) (Subtype.ext (funext hz.col))⟩

theorem continuous_left : Continuous (left : Realization (P × Q) → Realization P) :=
  (continuous_pi fun p ↦ continuous_finsetSum _ fun q _ ↦
    continuous_weight (p, q)).subtype_mk _

theorem continuous_right : Continuous (right : Realization (P × Q) → Realization Q) :=
  (continuous_pi fun q ↦ continuous_finsetSum _ fun p _ ↦
    continuous_weight (p, q)).subtype_mk _

/-- Order realisation carries a product to the product of realisations. -/
def prodHomeomorph (P Q : Type*) [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q] :
    Realization (P × Q) ≃ₜ Realization P × Realization Q := by
  have : CompactSpace (Realization (P × Q)) := compactSpace_realization
  have : T2Space (Realization P) := t2Space
  have : T2Space (Realization Q) := t2Space
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ joint_bijective)
    (continuous_left.prodMk continuous_right)

theorem prodHomeomorph_apply (w : Realization (P × Q)) :
    prodHomeomorph P Q w = (w.left, w.right) := rfl

@[simp]
theorem prodHomeomorph_vertex (p : P) (q : Q) :
    prodHomeomorph P Q (vertex (p, q)) = (vertex p, vertex q) := by
  classical
  apply Prod.ext
  · apply Subtype.ext
    funext i
    change (vertex (p, q)).left.weight i = (vertex p).weight i
    by_cases h : i = p <;> simp [left_weight, h]
  · apply Subtype.ext
    funext j
    change (vertex (p, q)).right.weight j = (vertex q).weight j
    by_cases h : j = q <;> simp [right_weight, h]

/-- McCord's greatest-vertex comparison is compatible with products. -/
theorem greatestVertex_prod (w : Realization (P × Q)) :
    w.greatestVertex = (w.left.greatestVertex, w.right.greatestVertex) := by
  have h := w.weight_greatestVertex_pos
  refine le_antisymm (Prod.le_def.mpr ?_) ?_
  · exact ⟨w.left.le_greatestVertex (h.trans_le (w.coupling.le_row _ _)),
      w.right.le_greatestVertex (h.trans_le (w.coupling.le_col _ _))⟩
  apply w.le_greatestVertex
  rw [w.coupling.corner (fun _ ↦ w.left.le_greatestVertex)
    (fun _ ↦ w.right.le_greatestVertex)]
  exact lt_min w.left.weight_greatestVertex_pos w.right.weight_greatestVertex_pos

end TopologyByExample.McCord.Realization
