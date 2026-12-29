/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.Pairs
public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.Resolution
public import TopologyByExample.Theorems.TriangleGroups.Dual.ProductLabels
public import Mathlib.SetTheory.Cardinal.Finite

/-!
# Number of generators on the quotient

Each horizontal orbit contributes one copy of the vertical orbit
basis. Thus the number of generators is the convolution of the
numbers for the base and the fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Extension

open OrbitLefschetz Product

variable {G T S : Type} [Group G] [Group T] {t : Signature}

/-- The label set is a model of the orbit set. -/
def labelEquiv [MulAction G S] (L : Labels (fun (g : G) (s : S) ↦ g • s)) :
    L.I ≃ Orbits G S where
  toFun i := orbitOf G (L.rep i)
  invFun x := L.π x.out
  left_inv i := by
    refine Eq.trans ?_ (L.section_eq i)
    exact (L.eq _ _).mpr ((orbitOf_eq G _ _).mp (Quotient.out_eq _))
  right_inv x := by
    refine Eq.trans ?_ (Quotient.out_eq x)
    exact (orbitOf_eq G _ _).mpr ((L.eq _ _).mp (L.section_eq _))

variable (R : Resolution G)

/-- The shifted horizontal orbits. -/
abbrev Row (n) := Orbits G (H R n)

theorem finite_row (hf : ∀ n, Finite (Orbits G (R.B n))) (n) : Finite (Row R n) := by
  match n with
  | 0 => exact Finite.of_injective (fun w : Row R 0 ↦ (w.out : Empty)) Quotient.out_injective
  | 1 => exact Finite.of_injective (fun w : Row R 1 ↦ (w.out : Empty)) Quotient.out_injective
  | n + 2 => exact hf n

variable {p : T →* G} {q : T →* t.D} {K : Subgroup t.D} [K.FiniteIndex]
  (F : Fibre p q K) (hf : ∀ n, Finite (Orbits G (R.B n)))

/-- The three pairs of labels in the total degree. -/
def layerLabels (F : Fibre p q K) (hf : ∀ n, Finite (Orbits G (R.B n))) (n) :
    Labels (fun g ↦ moveBy R p q n g) := by
  haveI : ∀ j, Finite (Orbits G (H R j)) := finite_row R hf
  exact (pairLabels (S := H R (n + 2)) F tr₀ tr₀_one tr₀_mul (labels₀ K)).sum
    ((pairLabels (S := H R (n + 1)) F tr₁ tr₁_one tr₁_mul (labels₁ K)).sum
      (pairLabels (S := H R n) F tr₂ tr₂_one tr₂_mul (labels₂ K)))

variable [Infinite t.W] (h : ∀ g, p g = 1 → AtCorner (q g) → g = 1)

include F hf in
theorem finite_total (n) : Finite ((total R p q h).C n) := by
  let _ := diagonal R p q n
  exact Finite.of_equiv (layerLabels R F hf n).I
    (labelEquiv (G := T) (S := B R t n) (layerLabels R F hf n))

include F hf in
theorem count (n) :
    Nat.card ((total R p q h).C n) =
      Nat.card (Row R (n + 2)) * Nat.card (labels₀ K).I +
      (Nat.card (Row R (n + 1)) * Nat.card (labels₁ K).I +
      Nat.card (Row R n) * Nat.card (labels₂ K).I) := by
  let _ := diagonal R p q n
  have : ∀ j, Finite (Row R j) := finite_row R hf
  refine Eq.trans (Nat.card_congr
    (labelEquiv (G := T) (S := B R t n) (layerLabels R F hf n)).symm) ?_
  change Nat.card (Row R (n + 2) × (labels₀ K).I ⊕ Row R (n + 1) × (labels₁ K).I ⊕
    Row R n × (labels₂ K).I) = _
  rw [Nat.card_sum, Nat.card_sum, Nat.card_prod, Nat.card_prod, Nat.card_prod]

end TopologyByExample.TriangleGroups.Dual.Extension
