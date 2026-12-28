/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.KnasterBouquet
public import TopologyByExample.Cardinals.StandardCompact
import Mathlib.Tactic.TypeStar

/-!
# Weights of Knaster–Kuratowski bouquets

Use the open petal bases for π-weight. For the weight one must include
the collars over a base of the index space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace Function

namespace TopologyByExample.KnasterDowkerBouquet

open Cardinals

universe u

variable {D : Type u} [TopologicalSpace D]

/-- The closure of each open petal contains its fan copy. -/
theorem petal_dense_in_copy (d : D) {U : Set (KnasterDowkerBouquet D)} (ho : IsOpen U)
    {z : K} (hz : iota d z ∈ U) : (petal d ⁻¹' U).Nonempty := by
  by_contra hn
  have hs : iota d ⁻¹' U ⊆ {kApex, kBase} := by
    intro w hw
    by_contra he
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at he
    let v : KInner := ⟨w, he⟩
    exact hn ⟨v, by rw [mem_preimage, ← iota_of_inner]; exact hw⟩
  have : PreconnectedSpace K := KnasterKuratowskiFan.preconnectedSpace
  have hc : IsClopen (iota d ⁻¹' U) :=
    ⟨(((finite_singleton _).insert _).subset hs).isClosed, ho.preimage (continuous_iota d)⟩
  have he := hc.eq_univ ⟨z, hz⟩
  have h := hs (show witnessInner.val ∈ iota d ⁻¹' U from he.symm ▸ mem_univ _)
  exact h.elim witnessInner.property.1 witnessInner.property.2

/-- Every point lies in the closure of a fixed open petal if the index is nonempty. -/
theorem petal_at [Nonempty D] (x : KnasterDowkerBouquet D) :
    ∃ d : D, ∀ U : Set (KnasterDowkerBouquet D), IsOpen U → x ∈ U → (petal d ⁻¹' U).Nonempty := by
  cases x with
  | apex =>
    exact ⟨Classical.arbitrary D, fun _ ho hx ↦
      petal_dense_in_copy _ ho (z := kApex) (by rwa [iota_kApex])⟩
  | base d =>
    exact ⟨d, fun _ ho hx ↦ petal_dense_in_copy _ ho (z := kBase) (by rwa [iota_kBase])⟩
  | petal d z => exact ⟨d, fun _ _ hx ↦ ⟨z, hx⟩⟩

omit [TopologicalSpace D] in
/-- A bouquet with no petals consists only of the apex. -/
theorem subsingleton_of_empty_index [IsEmpty D] : Subsingleton (KnasterDowkerBouquet D) := by
  have h (x : KnasterDowkerBouquet D) : x = apex := by
    cases x with
    | apex => rfl
    | base d | petal d _ => exact isEmptyElim d
  exact ⟨fun x y ↦ (h x).trans (h y).symm⟩

/-- Every point has countable π-character, independently of the index space. -/
theorem countable_pi_character : CountablePiCharacter (KnasterDowkerBouquet D) := by
  rcases isEmpty_or_nonempty D with he | hn
  · have := subsingleton_of_empty_index (D := D)
    exact CountablePiCharacter.of_first
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := (CountablePiWeight.of_second (X := KInner)).out
  constructor
  intro x
  obtain ⟨d, hd⟩ := petal_at x
  refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.image (petal d))⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨(isOpenEmbedding_petal d).isOpenMap _ (hb V hv).1, (hb V hv).2.image _⟩
  intro U ho hx
  obtain ⟨V, hv, hs⟩ := hr _ ((isOpen_iff.mp ho).2.2 d) (hd U ho hx)
  exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hs⟩

variable (D)

/-- The π-weight equals the normalised cardinality of the index space. -/
theorem piWeight_eq : piWeight (KnasterDowkerBouquet D) = max ℵ₀ #D := by
  refine le_antisymm ?_ ((density_eq D).symm.trans_le (density_le_piWeight _))
  rcases isEmpty_or_nonempty D with he | hn
  · have := subsingleton_of_empty_index (D := D)
    exact CountablePiWeight.iff.mp CountablePiWeight.of_second |>.trans (le_max_left _ _)
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := (CountablePiWeight.of_second (X := KInner)).out
  refine (piWeight_le_iff (le_max_left _ _)).mpr
    ⟨⋃ d : D, Set.image (petal d) '' B, ⟨?_, ?_⟩, ?_⟩
  · intro W hw
    obtain ⟨d, V, hv, rfl⟩ := mem_iUnion.mp hw
    exact ⟨(isOpenEmbedding_petal d).isOpenMap _ (hb V hv).1, (hb V hv).2.image _⟩
  · rintro U ho ⟨x, hx⟩
    obtain ⟨d, hd⟩ := petal_at x
    obtain ⟨V, hv, hs⟩ := hr _ ((isOpen_iff.mp ho).2.2 d) (hd U ho hx)
    exact ⟨_, mem_iUnion.mpr ⟨d, mem_image_of_mem _ hv⟩, image_subset_iff.mpr hs⟩
  exact mk_iUnion_le_of_bounds (le_max_left _ _) (le_max_right _ _) fun _ ↦
    (le_aleph0_iff_set_countable.mpr (hc.image _)).trans (le_max_left _ _)

/-- The identity of the full basis cardinal. -/
theorem weight_eq : weight (KnasterDowkerBouquet D) = max #D (weight D) := by
  have hk := (aleph0_le_weight D).trans (le_max_right #D _)
  refine le_antisymm ?_ (max_le ?_ (Standard.weight_le_of_embedding
    isClosedEmbedding_base.isEmbedding))
  · obtain ⟨B, hb, hm⟩ := exists_basis_mk_le_weight D
    let r (n : ℕ) := 1 / (n + 1 : ℝ)
    have hr (n : ℕ) : 0 < r n := by unfold r; positivity
    let A (n : ℕ) := apexBall (D := D) (r n)
    let F (V : Set D) := range fun n ↦ baseNbhd V (r n)
    let G (d : D) := Set.image (petal d) '' countableBasis KInner
    refine (weight_le_iff hk).mpr ⟨range A ∪ (⋃ V : B, F V.val) ∪ ⋃ d, G d, ?_, ?_⟩
    · refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx ho ↦ ?_
      · rintro _ ((⟨n, rfl⟩ | h) | h)
        · exact isOpen_apexBall (hr n)
        · obtain ⟨V, n, rfl⟩ := mem_iUnion.mp h
          exact isOpen_baseNbhd (hb.isOpen V.property) (hr n)
        obtain ⟨d, V, hv, rfl⟩ := mem_iUnion.mp h
        exact (isOpenEmbedding_petal d).isOpenMap _ ((isBasis_countableBasis KInner).isOpen hv)
      cases x with
      | apex =>
        obtain ⟨a, ha, h⟩ := (isOpen_iff.mp ho).1 hx
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt ha
        refine ⟨A n, Or.inl (Or.inl (mem_range_self n)), trivial, ?_⟩
        intro y hy
        cases y with
        | apex => exact hx
        | base _ => exact False.elim hy
        | petal d z => exact h d z (lt_trans hy hn)
      | base d =>
        obtain ⟨V, hv, hd, a, ha, h, hp⟩ := (isOpen_iff.mp ho).2.1 d hx
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt ha
        obtain ⟨W, hw, hxw, hs⟩ := hb.exists_subset_of_mem_open hd hv
        refine ⟨baseNbhd W (r n), Or.inl (Or.inr (mem_iUnion.mpr
          ⟨⟨W, hw⟩, mem_range_self n⟩)), hxw, ?_⟩
        intro y hy
        cases y with
        | apex => exact False.elim hy
        | base e => exact h e (hs hy)
        | petal e z => exact hp e (hs hy.1) z (lt_trans hy.2 hn)
      | petal d z =>
        obtain ⟨V, hv, hz, hs⟩ := (isBasis_countableBasis KInner).exists_subset_of_mem_open
          (show z ∈ petal d ⁻¹' U from hx) ((isOpen_iff.mp ho).2.2 d)
        exact ⟨_, Or.inr (mem_iUnion.mpr ⟨d, mem_image_of_mem _ hv⟩), mem_image_of_mem _ hz,
          image_subset_iff.mpr hs⟩
    refine mk_union_le_of_bounds hk (mk_union_le_of_bounds hk ?_ ?_) ?_
    · exact (le_aleph0_iff_set_countable.mpr (countable_range A)).trans hk
    · exact mk_iUnion_le_of_bounds hk (hm.trans (le_max_right _ _)) fun _ ↦
        (le_aleph0_iff_set_countable.mpr (countable_range _)).trans hk
    exact mk_iUnion_le_of_bounds hk (le_max_left _ _) fun _ ↦
      (le_aleph0_iff_set_countable.mpr ((countable_countableBasis KInner).image _)).trans hk
  exact ((le_max_right _ _).trans_eq (network_eq D).symm).trans (networkWeight_le_weight _)

end TopologyByExample.KnasterDowkerBouquet
