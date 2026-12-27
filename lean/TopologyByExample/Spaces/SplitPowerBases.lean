/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerCuts
public import TopologyByExample.Cardinals.Basic
public import Mathlib.Topology.DiscreteSubset
import TopologyByExample.Cardinals.Inequalities

/-!
# Lower bounds on the weight of split Cantor powers

Choose one basic neighbourhood per point in a marked family.
If distinct points cannot lie in each other's prescribed open
sets, the resulting map into the basis is injective.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149 Cardinal Cardinals

theorem weight_bound {X J : Type} [TopologicalSpace X] (x : J → X) (U : J → Set X)
    (ho : ∀ j, IsOpen (U j)) (hx : ∀ j, x j ∈ U j)
    (hs : ∀ i j, x i ∈ U j → x j ∈ U i → i = j) : #J ≤ weight X := by
  obtain ⟨B, hb, he⟩ := exists_basis_mk_le_weight X
  have hf (j : J) : ∃ V : B, x j ∈ V.val ∧ V.val ⊆ U j := by
    obtain ⟨V, hv, hm, ht⟩ := hb.exists_subset_of_mem_open (hx j) (ho j)
    exact ⟨⟨V, hv⟩, hm, ht⟩
  choose V hm ht using hf
  refine (mk_le_of_injective (f := V) ?_).trans he
  intro i j hij
  exact hs i j (ht j (hij ▸ hm i)) (ht i (hij.symm ▸ hm j))

theorem spread_bound {X : Type} [TopologicalSpace X] {J : Type}
    (h : ∃ D : Set X, IsDiscrete D ∧ #D = #J) : #J ≤ spread X := by
  obtain ⟨D, hd, he⟩ := h
  refine le_max_of_le_right (le_csSup ⟨#X, ?_⟩
    ⟨D, isDiscrete_iff_discreteTopology.mp hd, he⟩)
  rintro _ ⟨S, _, rfl⟩
  exact mk_set_le S

theorem isolated_image {X J : Type} [TopologicalSpace X] (x : J → X) (U : J → Set X)
    (ho : ∀ j, IsOpen (U j)) (hx : ∀ j, x j ∈ U j)
    (hs : ∀ i j, x i ∈ U j → i = j) : ∃ D : Set X, IsDiscrete D ∧ #D = #J := by
  have hd : IsDiscrete (range x) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨j, rfl⟩
    refine ⟨U j, ho j, Set.Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨hx j, mem_range_self j⟩)⟩
    rintro _ ⟨h, i, rfl⟩
    exact congrArg x (hs i j h)
  have hi : Injective x := fun i j h ↦ hs i j (h.symm ▸ hx j)
  exact ⟨range x, hd, mk_range_eq _ hi⟩

namespace SplitSet

variable (A : SplitSet) (I : Type)

theorem bases_weight [Nonempty I] : #A.Y ≤ weight (I → A.Point) := by
  let i := Classical.arbitrary I
  refine weight_bound (fun y _ ↦ twin y false) (fun y ↦ testCut i y false)
    (fun y ↦ open_cut i y false) (fun y ↦ twin_self y false) ?_
  intro y z hy hz
  rcases lexLt_trichotomy y.val z.val with h | h | h
  · exact Subtype.ext h
  · exact (Bool.false_ne_true (hz.symm.trans (twin_right h))).elim
  exact (Bool.false_ne_true (hy.symm.trans (twin_right h))).elim

theorem factors_spread : #I ≤ spread (I → A.Point) := by
  classical
  obtain ⟨y, hy⟩ := A.nonempty
  let v : A.Y := ⟨y, hy⟩
  let x (i j : I) := twin v (decide (i = j))
  refine spread_bound (isolated_image x (fun i ↦ testCut i v true)
    (fun i ↦ open_cut i v true) ?_ ?_)
  · intro i
    change coord (x i i) v = true
    simp [x, twin_self]
  intro i j h
  change coord (x i j) v = true at h
  simpa [x, twin_self] using h

theorem factors_weight : #I ≤ weight (I → A.Point) :=
  (A.factors_spread I).trans
    ((spread_le_hereditaryDensity _).trans (hereditaryDensity_le_weight _))

end SplitSet

end TopologyByExample.SplitPower
