/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CompactNumbers
public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Cardinals.TinyBundle004
import Mathlib.Tactic.TypeStar

/-!
# Network weight in sums, products and powers

Take the union of the networks in a sum. In a product take rectangles,
and in a power take cylinders with finitely many coordinate conditions.
The reverse bounds follow by embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Rectangles of network members refine the basic rectangles in the product. -/
theorem IsNetwork.rectangles {M : Set (Set X)} {N : Set (Set Y)}
    (hm : IsNetwork M) (hn : IsNetwork N) :
    IsNetwork (range fun p : M × N ↦ p.1.val ×ˢ p.2.val) := by
  rintro ⟨x, y⟩ U ho hu
  obtain ⟨V, W, hv, hw, hx, hy, hs⟩ := isOpen_prod_iff.mp ho x y hu
  obtain ⟨A, ha, hxa, hav⟩ := hm x V hv hx
  obtain ⟨B, hb, hyb, hbw⟩ := hn y W hw hy
  exact ⟨A ×ˢ B, ⟨(⟨A, ha⟩, ⟨B, hb⟩), rfl⟩, ⟨hxa, hyb⟩, (prod_mono hav hbw).trans hs⟩

variable (X Y)

/-- Network weight of a disjoint sum. -/
theorem networkWeight_sum :
    networkWeight (X ⊕ Y) = max (networkWeight X) (networkWeight Y) := by
  have hx := aleph0_le_networkWeight X
  refine le_antisymm ((networkWeight_le_iff (hx.trans (le_max_left _ _))).mpr ?_)
    (max_le (networkWeight_le_of_isInducing IsEmbedding.inl.isInducing)
      (networkWeight_le_of_isInducing IsEmbedding.inr.isInducing))
  obtain ⟨M, hm, hM⟩ := exists_network_mk_le_networkWeight X
  obtain ⟨N, hn, hN⟩ := exists_network_mk_le_networkWeight Y
  refine ⟨(Sum.inl '' ·) '' M ∪ (Sum.inr '' ·) '' N, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hM) (mk_image_le.trans hN)).trans_eq
      (Cardinal.add_eq_max hx))⟩
  rintro (x | y) U ho hu
  · obtain ⟨A, ha, hxa, hs⟩ := hm x _ (ho.preimage continuous_inl) hu
    exact ⟨_, Or.inl (mem_image_of_mem _ ha), mem_image_of_mem _ hxa, image_subset_iff.mpr hs⟩
  obtain ⟨B, hb, hyb, hs⟩ := hn y _ (ho.preimage continuous_inr) hu
  exact ⟨_, Or.inr (mem_image_of_mem _ hb), mem_image_of_mem _ hyb, image_subset_iff.mpr hs⟩

/-- The larger network weight bounds the network weight of the product. -/
theorem networkWeight_prod_le :
    networkWeight (X × Y) ≤ max (networkWeight X) (networkWeight Y) := by
  have hx := aleph0_le_networkWeight X
  obtain ⟨M, hm, hM⟩ := exists_network_mk_le_networkWeight X
  obtain ⟨N, hn, hN⟩ := exists_network_mk_le_networkWeight Y
  refine (networkWeight_le_iff (hx.trans (le_max_left _ _))).mpr
    ⟨_, hm.rectangles hn, mk_range_le.trans ?_⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hM hN).trans_eq (Cardinal.mul_eq_max hx (aleph0_le_networkWeight Y))

/-- Projection onto the first factor bounds its network weight. -/
theorem networkWeight_le_prod_left [Nonempty Y] :
    networkWeight X ≤ networkWeight (X × Y) :=
  networkWeight_le_of_surjective continuous_fst Prod.fst_surjective

/-- Projection onto the second factor bounds its network weight. -/
theorem networkWeight_le_prod_right [Nonempty X] :
    networkWeight Y ≤ networkWeight (X × Y) :=
  networkWeight_le_of_surjective continuous_snd Prod.snd_surjective

/-- Network weight of a product of nonempty spaces. -/
theorem networkWeight_prod [Nonempty X] [Nonempty Y] :
    networkWeight (X × Y) = max (networkWeight X) (networkWeight Y) :=
  le_antisymm (networkWeight_prod_le X Y)
    (max_le (networkWeight_le_prod_left X Y) (networkWeight_le_prod_right X Y))

variable {X Y} {I : Type}

private def cylinderSet {N : Set (Set X)} (s : Finset (I × N)) : Set (I → X) :=
  {f | ∀ p ∈ s, f p.1 ∈ p.2.val}

private theorem network_of_cylinders {N : Set (Set X)} (hn : IsNetwork N) :
    IsNetwork (range (cylinderSet (I := I) (N := N))) := by
  classical
  intro f U ho hu
  obtain ⟨s, V, hv, hsub⟩ := isOpen_pi_iff.mp ho f hu
  choose A ha hm hs using fun i : s ↦ hn (f i) _ (hv i i.property).1 (hv i i.property).2
  let g (i : s) : I × N := (i, ⟨A i, ha i⟩)
  let t := (finite_range g).toFinset
  refine ⟨_, mem_range_self t, ?_, ?_⟩
  · intro p hp
    obtain ⟨i, rfl⟩ := (finite_range g).mem_toFinset.mp hp
    exact hm i
  intro x hx
  refine hsub fun i hi ↦ hs ⟨i, hi⟩ ?_
  exact hx (g ⟨i, hi⟩) ((finite_range g).mem_toFinset.mpr (mem_range_self _))

/-- The number of coordinates and the network weight of the factor suffice for a power. -/
theorem networkWeight_power_le (I : Type) (X : Type u) [TopologicalSpace X]
    {κ : Cardinal.{u}} (hi : lift.{u} #I ≤ κ) (hx : networkWeight X ≤ κ) :
    networkWeight (I → X) ≤ κ := by
  have hκ := (aleph0_le_networkWeight X).trans hx
  obtain ⟨N, hn, hm⟩ := (networkWeight_le_iff hκ).mp hx
  refine (networkWeight_le_iff hκ).mpr ⟨_, network_of_cylinders hn, mk_range_le.trans
    (mk_finset_le_of_le hκ ?_)⟩
  rw [mk_prod, lift_id']
  exact (mul_le_mul' hi hm).trans_eq (mul_eq_self hκ)

/-- The reverse bound for a nonzero power. -/
theorem networkWeight_le_power (X : Type u) [TopologicalSpace X] (I : Type) [Nonempty I] :
    networkWeight X ≤ networkWeight (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact networkWeight_le_of_surjective (continuous_apply i) (fun x ↦ ⟨fun _ ↦ x, rfl⟩)

/-- Network weight is preserved by countable powers. -/
theorem networkWeight_countablePower (X : Type u) [TopologicalSpace X] :
    networkWeight (ℕ → X) = networkWeight X := by
  refine le_antisymm (networkWeight_power_le _ _ ?_ le_rfl) (networkWeight_le_power X ℕ)
  simpa using aleph0_le_networkWeight X

end TopologyByExample.Cardinals
