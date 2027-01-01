/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Splitting.Partial
import TopologyByExample.Theorems.Transversal.Slice.Induced
import TopologyByExample.Theorems.Transversal.Product.Coordinates
import TopologyByExample.Theorems.Transversal.Grid.Large
import TopologyByExample.Theorems.AlphaProductsCountable
import all TopologyByExample.Theorems.Transversal.Network
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Partial transversals in products with small coordinate networks

Equip a countable support temporarily with the topology induced by a
single coordinate. The countable cs*-network for this topology tests
cylinders in the product. Taking the networks for all non-indiscrete
coordinates gives enough tests to recognise convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal

open CardinalCharacteristics

universe u

private theorem coordinate_tests {X Z : Type*} [TopologicalSpace X] [τ : TopologicalSpace Z]
    {p : X → Z} {x : X} {D : Set X} (hp : Continuous p) (hx : x ∈ D)
    (hc : CountableCsStar (p '' D)) :
    ∃ v : ℕ → Set X, ∀ U ∈ 𝓝 (p x), ∀ A ⊆ D, A.Infinite → Converges x A →
      ∃ n, v n ⊆ p ⁻¹' U ∧ (v n ∩ A).Infinite := by
  have he : @IsInducing X Z (induced p τ) τ p := .induced _
  have h : ∃ L : Set (Set X), L.Countable ∧ @NetworkOn X (induced p τ) x D L := by
    let : TopologicalSpace X := induced p τ
    exact networkOn_of_subspace hx
      (Slice.csStar_of_inducing (he.restrict (mapsTo_image _ _)) hc)
  obtain ⟨L, hl, hw⟩ := h
  obtain ⟨v, hv⟩ := (hl.insert ∅).exists_eq_range (insert_nonempty _ _)
  refine ⟨v, fun U hu A ha hi hc ↦ ?_⟩
  obtain ⟨V, hvu, ho, hxV⟩ := mem_nhds_iff.mp hu
  have hv' : @IsOpen X (induced p τ) (p ⁻¹' V) := ⟨V, ho, rfl⟩
  obtain ⟨W, hW, hsub, hit⟩ := hw _ hv' hxV A ha hi (hc.induced_of_continuous hp)
  obtain ⟨n, rfl⟩ := show W ∈ range v from hv ▸ mem_insert_of_mem _ hW
  exact ⟨n, hsub.trans (preimage_mono hvu), hit⟩

variable {I : Type} {Y : I → Type u} [∀ i, TopologicalSpace (Y i)]

/-- Countably many tests for each non-indiscrete coordinate suffice on
a countable support in a product, even if projections have large fibres. -/
theorem testsConvergenceOn_pi {x : ∀ i, Y i} {D : Set (∀ i, Y i)}
    (hd : D.Countable) (hx : x ∈ D)
    (h : ∀ i, NontrivialTopology (Y i) → ∀ E : Set (Y i), E.Countable → CountableCsStar E) :
    ∃ v : {i : I | NontrivialTopology (Y i)} × ℕ → Set (∀ i, Y i),
      TestsConvergenceOn x D (range v) := by
  let R := {i : I | NontrivialTopology (Y i)}
  choose v hv using fun i : R ↦ coordinate_tests (continuous_apply i.val) hx
    (h i.val i.property _ (hd.image _))
  refine ⟨fun p ↦ v p.1 p.2, fun B _ hb ↦ converges_pi fun i U hu ↦ ?_⟩
  rcases TopologicalSpace.indiscrete_or_nontrivial (Y i) with hi | hi
  · rw [IndiscreteTopology.nhds_eq, mem_top] at hu
    subst U
    simp
  refine hb _ ((continuous_apply i).continuousAt.preimage_mem_nhds hu) ?_
  intro A ha hin hc
  obtain ⟨n, hU, hit⟩ := hv ⟨i, hi⟩ U hu A ha hin hc
  exact ⟨_, mem_range_self (⟨i, hi⟩, n), hU, hit⟩

private theorem range_prod_nat_lt {R : Type} {Z : Type u} (v : R × ℕ → Z)
    {κ : Cardinal.{0}} (hi : #R < κ) (hc : ℵ₀ < κ) :
    #(range v) < lift.{u} κ := by
  have h : #(R × ℕ) < κ := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_lt_of_lt hc.le hi hc
  have he := mk_range_le_lift (f := v)
  rw [lift_uzero] at he
  exact he.trans_lt (lift_lt.mpr h)

/-- The partial transversal dichotomy holds below both cardinal bounds
when each non-indiscrete factor has countable cs*-character on all
countable subspaces. -/
theorem partial_pi_of_countable_csStar
    (hb : #{i : I | NontrivialTopology (Y i)} < boundingNumber)
    (hs : #{i : I | NontrivialTopology (Y i)} < splittingNumber)
    (h : ∀ i, NontrivialTopology (Y i) → ∀ E : Set (Y i), E.Countable → CountableCsStar E) :
    PartialTransversalDichotomy (∀ i, Y i) := by
  refine partial_of_tests fun x D hd hx ↦ ?_
  obtain ⟨v, hv⟩ := testsConvergenceOn_pi hd hx h
  exact ⟨_, range_prod_nat_lt v hb aleph0_lt_boundingNumber,
    range_prod_nat_lt v hs aleph0_lt_splittingNumber, hv⟩

/-- Below the splitting number, the bounding number is the exact
threshold for nonempty products in this class. -/
theorem partial_pi_iff_of_lt_splitting [Nonempty (∀ i, Y i)]
    (hs : #{i : I | NontrivialTopology (Y i)} < splittingNumber)
    (h : ∀ i, NontrivialTopology (Y i) → ∀ E : Set (Y i), E.Countable → CountableCsStar E) :
    PartialTransversalDichotomy (∀ i, Y i) ↔
      #{i : I | NontrivialTopology (Y i)} < boundingNumber :=
  ⟨fun ht ↦ lt_of_not_ge fun hn ↦ (Grid.failure_pi hn).2 ht,
    fun hb ↦ partial_pi_of_countable_csStar hb hs h⟩

/-- If the bounding number is at most the splitting number, the same
threshold applies to products of any size in this class. -/
theorem partial_pi_iff_of_bounding_le_splitting [Nonempty (∀ i, Y i)]
    (hbs : boundingNumber ≤ splittingNumber)
    (h : ∀ i, NontrivialTopology (Y i) → ∀ E : Set (Y i), E.Countable → CountableCsStar E) :
    PartialTransversalDichotomy (∀ i, Y i) ↔
      #{i : I | NontrivialTopology (Y i)} < boundingNumber :=
  ⟨fun ht ↦ lt_of_not_ge fun hn ↦ (Grid.failure_pi hn).2 ht,
    fun hb ↦ partial_pi_of_countable_csStar hb (hb.trans_le hbs) h⟩

end TopologyByExample.Alpha.Transversal
