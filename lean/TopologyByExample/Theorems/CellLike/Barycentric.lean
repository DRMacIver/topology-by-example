/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PolyVertex
public import TopologyByExample.Theorems.CellLike.PolyGap

/-!
# Maps determined affinely by their vertex values

A barycentric map takes convex combinations on each simplex
to the indicated combinations in the target. Such maps are
nonexpansive in the sum distance.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- The map agrees with the barycentric average of its
values at the vertices. -/
def Bary (f : Poly P → Poly Q) : Prop :=
  ∀ x j, (f x).weight j = ∑ i, x.weight i * (f (pt i)).weight j

namespace Bary

variable {f : Poly P → Poly Q} {g : Poly Q → Poly R}

theorem id (P : Type) [PartialOrder P] [Fintype P] : Bary (fun x : Poly P ↦ x) := by
  classical
  intro x j
  simp [pt, mul_ite]

theorem order (a : P →o Q) : Bary (Realization.map a) := by
  classical
  intro x j
  simp only [order_pt, Realization.map_weight, pt, Realization.vertex_weight, mul_ite, mul_one,
    mul_zero, @eq_comm Q j]

theorem comp (hg : Bary g) (hf : Bary f) : Bary (g ∘ f) := by
  intro x j
  calc
    (g (f x)).weight j =
        ∑ b, (∑ a, x.weight a * (f (pt a)).weight b) * (g (pt b)).weight j := by
      rw [hg (f x)]
      exact Finset.sum_congr rfl fun b _ ↦ by rw [hf x b]
    _ = ∑ a, x.weight a * (g (f (pt a))).weight j := by
      simp only [Finset.sum_mul, mul_assoc]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun a _ ↦ by rw [hg (f (pt a)), Finset.mul_sum]

theorem continuous (hf : Bary f) : Continuous f := by
  apply Poly.continuous
  intro j
  have he : (fun x ↦ (f x).weight j) = fun x ↦ ∑ i, x.weight i * (f (pt i)).weight j :=
    funext fun x ↦ hf x j
  rw [he]
  fun_prop

theorem nonexpanding (hf : Bary f) (x y : Poly P) : gap (f x) (f y) ≤ gap x y := by
  calc
    gap (f x) (f y) ≤ ∑ j, ∑ i, |x.weight i - y.weight i| * (f (pt i)).weight j := by
      refine Finset.sum_le_sum fun j _ ↦ ?_
      rw [hf x j, hf y j, ← Finset.sum_sub_distrib]
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ ↦ ?_)
      rw [← sub_mul, abs_mul, abs_of_nonneg ((f (pt i)).weight_nonneg j)]
    _ = gap x y := by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun i _ ↦ by
        rw [← Finset.mul_sum, (f (pt i)).sum_weight, mul_one]

end Bary

end Poly

end TopologyByExample.CellLike
