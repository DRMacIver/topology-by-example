/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Graph
import TopologyByExample.OpenProblems.Resolved.TowerCH
import Mathlib.Tactic

/-!
# A family of uncountable sets with pairwise finite intersections

Recursion through the second uncountable cardinal adds one more
partial graph at a time. For subsequent identifications it is convenient
to keep just a lower bound on each size and the intersection property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

open SetTheory

/-- The label set used for the isolated points. -/
abbrev Labels := W × W

theorem size_labels : #Labels = ℵ₁ := by
  rw [mk_prod, lift_id, size_W, mul_eq_self aleph0_lt_aleph_one.le]

theorem family (hMA : MartinsAxiomKappa ℵ₁) {I : Type} (hi : #I ≤ Order.succ ℵ₁) :
    ∃ B : I → Set Labels, (∀ i, ℵ₁ ≤ #(B i)) ∧ Pairwise fun i j ↦ (B i ∩ B j).Finite := by
  let J : Type := (Order.succ (ℵ₁ : Cardinal.{0})).ord.ToType
  have hJ : #J = Order.succ ℵ₁ := mk_ord_toType _
  have hsmall (a : J) : #(Iio a) ≤ ℵ₁ := by
    have h := Cardinal.mk_Iio_lt a (by simp [J, Ordinal.type_toType])
    rw [hJ] at h
    exact Order.le_of_lt_succ h
  let R (a : J) (B : Iio a → Set Labels) (C : Set Labels) :=
    Thin C ∧ ℵ₁ ≤ #C ∧ ∀ i, (B i ∩ C).Finite
  have h (a : J) (B : Iio a → Set Labels)
      (ih : ∀ b : Iio a,
        R b (fun c ↦ B ⟨c, (show c.val < b.val from c.property).trans b.property⟩) (B b)) :
      ∃ C, R a B C := by
    apply add_graph hMA (hsmall a) B (fun i ↦ (ih i).1)
    intro i j hne
    rcases lt_or_gt_of_ne hne with hl | hl
    · exact (ih j).2.2 ⟨i, hl⟩
    rw [inter_comm]
    exact (ih i).2.2 ⟨j, hl⟩
  obtain ⟨B, hb⟩ := TowerRecursion.exists_transfinite R h
  obtain ⟨e⟩ := (Cardinal.le_def I J).mp (hi.trans_eq hJ.symm)
  refine ⟨fun i ↦ B (e i), fun i ↦ (hb _).2.1, fun i j hne ↦ ?_⟩
  rcases lt_or_gt_of_ne (e.injective.ne hne) with hl | hl
  · exact (hb _).2.2 ⟨_, hl⟩
  rw [inter_comm]
  exact (hb _).2.2 ⟨_, hl⟩

end TopologyByExample.OpenProblems.Resolved.GluedHeights
