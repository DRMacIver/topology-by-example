/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellGluing.Basic
public import TopologyByExample.Theorems.OrderRealizationProduct

/-!
# Gluing by supports in a finite order complex

The open simplices of an order complex are the sets of points with
fixed positive support. Under the homeomorphism between a product
order complex and a product of complexes, each projected support
depends only on the joint support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CellGluing

open Set Metric Topology McCord TwistedTorus

variable {P Q : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]

/-- The points have the same zero coordinates. -/
def SameSupport (x y : Realization P) : Prop :=
  ∀ p, x.weight p = 0 ↔ y.weight p = 0

namespace SameSupport

private theorem sum_zero {α : Type} [Fintype α] {f g : α → ℝ}
    (hf : ∀ i, 0 ≤ f i) (hg : ∀ i, 0 ≤ g i) (he : ∀ i, f i = 0 ↔ g i = 0) :
    ∑ i, f i = 0 ↔ ∑ i, g i = 0 := by
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun i _ ↦ hf i),
    Finset.sum_eq_zero_iff_of_nonneg (fun i _ ↦ hg i)]
  simp only [he]

variable {x y : Realization (P × Q)}

theorem left (h : SameSupport x y) : SameSupport x.left y.left := by
  intro p
  rw [Realization.left_weight, Realization.left_weight]
  exact sum_zero (fun _ ↦ x.weight_nonneg _) (fun _ ↦ y.weight_nonneg _)
    (fun q ↦ h (p, q))

theorem right (h : SameSupport x y) : SameSupport x.right y.right := by
  intro q
  rw [Realization.right_weight, Realization.right_weight]
  exact sum_zero (fun _ ↦ x.weight_nonneg _) (fun _ ↦ y.weight_nonneg _)
    (fun p ↦ h (p, q))

end SameSupport

theorem sameSupport_open {n : ℕ} (s : Realization.Cell P n) (x y : Fin n → ℝ)
    (hx : x ∈ ball 0 1) (hy : y ∈ ball 0 1) :
    SameSupport (Realization.cellMap s x) (Realization.cellMap s y) := by
  have h (v : Fin n → ℝ) (hv : v ∈ ball 0 1) :
      ∀ p, 0 < (Realization.cellMap s v).val p ↔ p ∈ s.val := by
    change Realization.cellMap s v ∈ {w : Realization P | ∀ p, 0 < w.val p ↔ p ∈ s.val}
    rw [← Realization.image_ball]
    exact ⟨_, hv, rfl⟩
  intro p
  have he := (h x hx p).trans (h y hy p).symm
  have hz (w : Realization P) : w.weight p = 0 ↔ ¬0 < w.val p :=
    ⟨fun hw ↦ not_lt_of_ge hw.le, fun hw ↦ le_antisymm (not_lt.mp hw) (w.weight_nonneg _)⟩
  exact (hz _).trans ((not_congr he).trans (hz _).symm)

/-- A joint cover by copies of a finite order complex, identified only
at equal points and with matching determined by support, gives a CW
structure. -/
theorem order_complex {Y ι : Type} [TopologicalSpace Y] [T2Space Y] [Finite ι]
    (f : ι → C(Realization P, Y)) (rigid : ∀ i j x y, f i x = f j y → x = y)
    (along : ∀ i j x y, SameSupport x y → f i x = f j x → f i y = f j y)
    (onto : ∀ y, ∃ i x, f i x = y) : CWComplexSpace Y := by
  have := Realization.t2Space (α := P)
  have : CompactSpace (Realization P) := compactSpace_realization
  let cw : CWComplex (univ : Set (Realization P)) := Realization.cwComplex
  refine assemble f rigid ?_ onto
  intro i j b x y hx hy
  exact along _ _ _ _ (sameSupport_open b.2 x y hx hy)

end TopologyByExample.CellGluing
