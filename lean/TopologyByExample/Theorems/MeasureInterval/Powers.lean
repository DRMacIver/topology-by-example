/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Operators
import TopologyByExample.Spaces.HomogeneousCellularity.Properties

/-!
# Cellularity of arbitrary products from finite subproducts

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.MeasureInterval

open Cardinal hiding univ
open Cardinals

universe u

variable {I : Type u} {X : I → Type u} [∀ i, TopologicalSpace (X i)]
  {κ : Cardinal.{u}}

/-- A uniform infinite cellularity bound on finite subproducts bounds
the entire product. No separation assumption is needed. -/
theorem cellularity_of_finite (hk : ℵ₀ ≤ κ)
    (h : ∀ J : Finset I, cellularity (∀ i : J, X i) ≤ κ) :
    cellularity (∀ i, X i) ≤ κ := by
  classical
  refine (cellularity_le_iff hk).mpr ?_
  intro U ho hd
  by_contra! hu
  choose x hx using fun a : U ↦ (ho _ a.property).2
  choose F V hv hs using fun a : U ↦ isOpen_pi_iff.mp (ho _ a.property).1 _ (hx a)
  have hk' : ℵ₀ < Order.succ κ := hk.trans_lt (Order.lt_succ _)
  obtain ⟨T, _, ht, R, hr⟩ := HomogeneousCellularity.exists_delta_system
    (isRegular_succ hk) hk' univ F (by rw [mk_univ]; exact Order.succ_le_of_lt hu)
  have : Infinite T := aleph0_le_mk_iff.mp (hk'.le.trans ht)
  have hR (a : T) : R ⊆ F a.val := by
    obtain ⟨b, hb⟩ := exists_ne a
    rw [← hr _ a.property _ b.property (fun e ↦ hb (Subtype.ext e.symm))]
    exact Finset.inter_subset_left
  let W (a : T) := univ.pi (fun i : R ↦ V a.val i)
  have hw (a : T) : IsOpen (W a) ∧ (W a).Nonempty := by
    exact ⟨isOpen_set_pi (finite_univ) fun i _ ↦ (hv _ _ (hR a i.property)).1,
      fun i ↦ x a.val i, fun i _ ↦ (hv _ _ (hR a i.property)).2⟩
  have hp (a b : T) (hab : a ≠ b) : Disjoint (W a) (W b) := by
    have hn : a.val ≠ b.val := fun e ↦ hab (Subtype.ext e)
    refine Set.disjoint_left.mpr fun t ha hb ↦ ?_
    let y (i : I) := if hi : i ∈ R then t ⟨i, hi⟩
      else if i ∈ F a.val then x a.val i else x b.val i
    have ha' : y ∈ a.val.val := by
      refine hs a.val fun i hi ↦ ?_
      change i ∈ F a.val at hi
      by_cases hq : i ∈ R
      · simpa [y, hq] using ha ⟨i, hq⟩ (mem_univ _)
      simpa [y, hq, hi] using (hv a.val i hi).2
    have hb' : y ∈ b.val.val := by
      refine hs b.val fun i hi ↦ ?_
      change i ∈ F b.val at hi
      by_cases hq : i ∈ R
      · simpa [y, hq] using hb ⟨i, hq⟩ (mem_univ _)
      have hn' : i ∉ F a.val := fun hi' ↦ hq
        (hr _ a.property _ b.property hn ▸ Finset.mem_inter.mpr ⟨hi', hi⟩)
      simpa [y, hq, hn'] using (hv b.val i hi).2
    exact Set.disjoint_left.mp (hd a.val.property b.val.property
      (fun e ↦ hn (Subtype.ext e))) ha' hb'
  have hi : Injective W := by
    intro a b hab
    by_contra hn
    obtain ⟨t, ht⟩ := (hw a).2
    exact Set.disjoint_left.mp (hp a b hn) ht (hab ▸ ht)
  have hm : #(range W) ≤ cellularity (∀ i : R, X i) := by
    refine mk_le_cellularity (forall_mem_range.mpr hw) ?_
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hn
    exact hp a b fun e ↦ hn (congrArg W e)
  rw [mk_range_eq W hi] at hm
  exact (Order.lt_succ κ).not_ge (ht.trans (hm.trans (h R)))

/-- For nonempty factors, the cellularity of a product is bounded by
an infinite cardinal exactly when all finite subproducts satisfy the bound. -/
theorem cellularity_product [∀ i, Nonempty (X i)] (hk : ℵ₀ ≤ κ) :
    cellularity (∀ i, X i) ≤ κ ↔ ∀ J : Finset I, cellularity (∀ i : J, X i) ≤ κ := by
  classical
  refine ⟨fun h J ↦ le_trans ?_ h, cellularity_of_finite hk⟩
  apply cellularity_le_of_continuous_surjective (J.continuous_restrict (A := X))
  intro t
  refine ⟨fun i ↦ if hi : i ∈ J then t ⟨i, hi⟩ else Classical.arbitrary _, ?_⟩
  funext i
  simp [Finset.restrict, i.property]

/-- In particular a space with ccc finite powers has ccc powers of
arbitrary cardinality. -/
theorem power_bound {Y : Type u} [TopologicalSpace Y] (hk : ℵ₀ ≤ κ)
    (h : ∀ n : ℕ, cellularity (Fin n → Y) ≤ κ) (J : Type u) : cellularity (J → Y) ≤ κ := by
  refine cellularity_of_finite hk fun R ↦ ?_
  let e := Homeomorph.piCongrLeft (Y := fun _ ↦ Y) (Fintype.equivFin R)
  exact (cellularity_homeomorph e).le.trans (h _)

end TopologyByExample.MeasureInterval
