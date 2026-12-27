/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigma
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Cardinality of homogeneous Σ-products

Record the graph of each tuple on its support for the upper bound.
For the lower bound encode a sequence by marking one coordinate in
each of countably many disjoint blocks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

open Cardinal

variable {A X I : Type} [Infinite A] [Nontrivial X]

/-- An upper bound by countable graphs. -/
theorem card_le (b : A → X) (h : #X ≤ #A) : #(sigmaSet b) ≤ #A ^ ℵ₀ := by
  let code (x : sigmaSet b) : {s : Set (A × X) // #s ≤ ℵ₀} :=
    ⟨(fun i ↦ (i, x.val i)) '' support b x.val,
      ((show (support b x.val).Countable from x.property).image _).le_aleph0⟩
  have he {x y : sigmaSet b} (hxy : code x = code y) (i : A) (hi : x.val i ≠ b i) :
      x.val i = y.val i := by
    have hm : (i, x.val i) ∈ (code y).val := hxy ▸ mem_image_of_mem _ hi
    obtain ⟨j, _, hj⟩ := hm
    obtain ⟨rfl, he⟩ := Prod.mk.inj hj
    exact he.symm
  have hinj : Function.Injective code := by
    intro x y hxy
    refine Subtype.ext (funext fun i ↦ ?_)
    by_cases hi : x.val i = b i
    · by_contra hn
      exact hn (he hxy.symm i (fun hy ↦ hn (hi.trans hy.symm))).symm
    exact he hxy i hi
  apply (mk_le_of_injective hinj).trans
  apply (mk_bounded_set_le_of_infinite (A × X) ℵ₀).trans
  apply power_le_power_right
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' le_rfl h).trans (mul_eq_self (aleph0_le_mk A)).le

/-- A lower bound by disjoint blocks, each recording one input. -/
theorem card_ge (b : A → X) : #A ^ ℵ₀ ≤ #(sigmaSet b) := by
  classical
  obtain ⟨e⟩ : Nonempty (A × ℕ ≃ A) := by
    rw [← Cardinal.eq, mk_prod, lift_id, lift_id, mk_nat]
    exact mul_eq_left (aleph0_le_mk A) (aleph0_le_mk A) aleph0_ne_zero
  choose z hz using fun i ↦ exists_ne (b i)
  let D (u : ℕ → A) := range (fun n ↦ e (u n, n))
  let mark (u : ℕ → A) : sigmaSet b :=
    ⟨fun i ↦ if i ∈ D u then z i else b i, modify (base b) (countable_range _)
      (fun _ hi ↦ ite_eq_right hi)⟩
  have hd (u : ℕ → A) : support b (mark u).val = D u := by
    ext i
    by_cases hi : i ∈ D u <;> simp [support, mark, hi, hz]
  have hinj : Function.Injective mark := by
    intro u v h
    have he : D u = D v := by rw [← hd, ← hd, h]
    funext n
    obtain ⟨m, hm⟩ : e (u n, n) ∈ D v := he ▸ mem_range_self n
    obtain ⟨he', rfl⟩ := Prod.mk.inj (e.injective hm)
    exact he'.symm
  simpa only [mk_arrow, lift_id, mk_nat] using mk_le_of_injective hinj

/-- The cardinality is the countable power of the larger parameter. -/
theorem cardinality [Infinite I] : #(Space X I) = max #X #I ^ ℵ₀ := by
  have he : #(X × I) = max #X #I := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_eq_max_of_aleph0_le_right (mk_ne_zero X) (aleph0_le_mk I)
  rw [← he]
  exact (card_le Prod.fst (he.symm ▸ le_max_left _ _)).antisymm (card_ge Prod.fst)

end TopologyByExample.HomogeneousSigma
