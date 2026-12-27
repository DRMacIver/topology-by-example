/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.IWeight
public import TopologyByExample.Cardinals.CoverReduction
import Mathlib.Tactic.TypeStar

/-!
# i-weight of sums and products

Extend functions on a summand by zero, with an extra function separating
the summands. Products use the functions on each factor independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
  [FunctionallyHausdorffSpace X] [FunctionallyHausdorffSpace Y]

/-- The i-weight of a disjoint sum is the larger i-weight. -/
theorem iWeight_sum : iWeight (X ⊕ Y) = max (iWeight X) (iWeight Y) := by
  let κ := max (iWeight X) (iWeight Y)
  have hk : ℵ₀ ≤ κ := (aleph0_le_iWeight X).trans (le_max_left ..)
  obtain ⟨F, hf, hs⟩ := (iWeight_le_iff (X := X) hk).mp (le_max_left ..)
  obtain ⟨G, hg, ht⟩ := (iWeight_le_iff (X := Y) hk).mp (le_max_right ..)
  let L (f : C(X, ℝ)) : C(X ⊕ Y, ℝ) :=
    ⟨Sum.elim f (fun _ ↦ 0), f.continuous.sumElim continuous_const⟩
  let R (g : C(Y, ℝ)) : C(X ⊕ Y, ℝ) :=
    ⟨Sum.elim (fun _ ↦ 0) g, continuous_const.sumElim g.continuous⟩
  let c : C(X ⊕ Y, ℝ) :=
    ⟨Sum.elim (fun _ ↦ 0) (fun _ ↦ 1), continuous_const.sumElim continuous_const⟩
  have he : SeparatesPoints (insert c (L '' F ∪ R '' G)) := by
    rintro (x | y) (a | b) hn
    · obtain ⟨f, hm, hd⟩ := hs x a (fun e ↦ hn (congrArg Sum.inl e))
      exact ⟨L f, mem_insert_of_mem _ (Or.inl (mem_image_of_mem _ hm)), hd⟩
    · exact ⟨c, mem_insert _ _, zero_ne_one⟩
    · exact ⟨c, mem_insert _ _, one_ne_zero⟩
    obtain ⟨g, hm, hd⟩ := ht y b (fun e ↦ hn (congrArg Sum.inr e))
    exact ⟨R g, mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hm)), hd⟩
  have := he.functionallyHausdorff
  refine le_antisymm ((iWeight_le_iff hk).mpr ⟨_, ?_, he⟩)
    (max_le (iWeight_le_of_injective continuous_inl Sum.inl_injective)
      (iWeight_le_of_injective continuous_inr Sum.inr_injective))
  have hu : #(L '' F ∪ R '' G : Set C(X ⊕ Y, ℝ)) ≤ κ :=
    mk_union_le_of_bounds hk (mk_image_le.trans hf) (mk_image_le.trans hg)
  exact mk_insert_le.trans ((add_le_add hu (one_le_aleph0.trans hk)).trans_eq (add_eq_self hk))

/-- Separate two points of the product in a coordinate in which they differ. -/
theorem iWeight_prod_bound :
    FunctionallyHausdorffSpace (X × Y) ∧ iWeight (X × Y) ≤ max (iWeight X) (iWeight Y) := by
  let κ := max (iWeight X) (iWeight Y)
  have hk : ℵ₀ ≤ κ := (aleph0_le_iWeight X).trans (le_max_left ..)
  obtain ⟨F, hf, hs⟩ := (iWeight_le_iff (X := X) hk).mp (le_max_left ..)
  obtain ⟨G, hg, ht⟩ := (iWeight_le_iff (X := Y) hk).mp (le_max_right ..)
  let L (f : C(X, ℝ)) : C(X × Y, ℝ) := f.comp ⟨Prod.fst, continuous_fst⟩
  let R (g : C(Y, ℝ)) : C(X × Y, ℝ) := g.comp ⟨Prod.snd, continuous_snd⟩
  have he : SeparatesPoints (L '' F ∪ R '' G) := by
    intro x y hn
    by_cases h : x.1 = y.1
    · obtain ⟨g, hm, hd⟩ := ht x.2 y.2 (fun e ↦ hn (Prod.ext h e))
      exact ⟨R g, Or.inr (mem_image_of_mem _ hm), hd⟩
    obtain ⟨f, hm, hd⟩ := hs x.1 y.1 h
    exact ⟨L f, Or.inl (mem_image_of_mem _ hm), hd⟩
  have := he.functionallyHausdorff
  exact ⟨this, (iWeight_le_iff hk).mpr
    ⟨_, mk_union_le_of_bounds hk (mk_image_le.trans hf) (mk_image_le.trans hg), he⟩⟩

/-- Upper bound even with empty factors. -/
theorem iWeight_prod_le : iWeight (X × Y) ≤ max (iWeight X) (iWeight Y) :=
  (iWeight_prod_bound X Y).2

/-- The i-weight of a nonempty product is the larger i-weight. -/
theorem iWeight_prod [Nonempty X] [Nonempty Y] :
    iWeight (X × Y) = max (iWeight X) (iWeight Y) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  have := (iWeight_prod_bound X Y).1
  refine le_antisymm (iWeight_prod_le X Y) (max_le ?_ ?_)
  · exact iWeight_le_of_injective (continuous_id.prodMk (continuous_const (y := y)))
      fun _ _ h ↦ congrArg Prod.fst h
  exact iWeight_le_of_injective ((continuous_const (y := x)).prodMk continuous_id)
    fun _ _ h ↦ congrArg Prod.snd h

end TopologyByExample.Cardinals
