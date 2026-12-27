/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.KnasterBouquetBases
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
import Mathlib.Tactic.TypeStar

/-!
# Locally finite layers in Knaster–Kuratowski bouquets

Restrict the petal basis to sets a positive distance away from the apex
and the foot. Their copies form locally finite layers. Bounded-width
collars yield additional layers from any σ-locally finite base on the index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.KnasterDowkerBouquet

variable {D : Type*} [TopologicalSpace D]

private def Buffered (V : Set KInner) := ∃ a : ℝ, 0 < a ∧
  ∀ z ∈ V, a ≤ dist z.val kBase ∧ a ≤ dist z.val kApex

private theorem locallyFinite_copies {V : Set KInner} (h : Buffered V) :
    LocallyFinite fun d : D ↦ petal d '' V := by
  obtain ⟨a, ha, hv⟩ := h
  intro x
  cases x with
  | apex =>
    refine ⟨apexBall a, (isOpen_apexBall ha).mem_nhds trivial, finite_empty.subset ?_⟩
    rintro _ ⟨_, ⟨z, hz, rfl⟩, hmem⟩
    exact ((hv z hz).2.not_gt hmem).elim
  | base _ =>
    refine ⟨baseNbhd univ a, (isOpen_baseNbhd isOpen_univ ha).mem_nhds trivial,
      finite_empty.subset ?_⟩
    rintro _ ⟨_, ⟨z, hz, rfl⟩, hmem⟩
    exact ((hv z hz).1.not_gt hmem.2).elim
  | petal d z =>
    refine ⟨range (petal d), (isOpenEmbedding_petal d).isOpen_range.mem_nhds (mem_range_self z),
      (finite_singleton d).subset ?_⟩
    rintro _ ⟨_, ⟨_, _, rfl⟩, _, he⟩
    exact (petal.inj he).1.symm

private theorem buffered_basis : ∃ B : ℕ → Set KInner,
    IsTopologicalBasis (range B) ∧ ∀ n, Buffered (B n) := by
  classical
  obtain ⟨V, hv⟩ := exists_seq_basis KInner
  let B (n : ℕ) := if Buffered (V n) then V n else ∅
  refine ⟨B, ?_, fun n ↦ ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun z U hz ho ↦ ?_
    · rintro _ ⟨n, rfl⟩
      unfold B
      split
      · exact hv.isOpen (mem_range_self _)
      exact isOpen_empty
    let a := min (dist z.val kBase) (dist z.val kApex) / 2
    have hp := lt_min (dist_kBase_pos z) (dist_kApex_pos z)
    have h₁ : a < dist z.val kBase := (half_lt_self hp).trans_le (min_le_left _ _)
    have h₂ : a < dist z.val kApex := (half_lt_self hp).trans_le (min_le_right _ _)
    obtain ⟨_, ⟨n, rfl⟩, hm, hs⟩ := hv.exists_subset_of_mem_open
      (show z ∈ U ∩ {t : KInner | a < dist t.val kBase} ∩ {t | a < dist t.val kApex}
        from ⟨⟨hz, h₁⟩, h₂⟩)
      ((ho.inter (isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const))).inter
        (isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)))
    have ha : Buffered (V n) :=
      ⟨a, half_pos hp, fun t ht ↦ ⟨(hs ht).1.2.le, (hs ht).2.le⟩⟩
    exact ⟨V n, ⟨n, ite_eq_left ha⟩, hm, fun _ ht ↦ (hs ht).1.1⟩
  unfold B
  split
  · assumption
  exact ⟨1, one_pos, fun _ h ↦ h.elim⟩

/-- The open petals give a σ-locally finite π-base on every bouquet. -/
theorem sigma_pi : SigmaLocallyFinitePiBase (KnasterDowkerBouquet D) := by
  rcases isEmpty_or_nonempty D with he | hn
  · have := subsingleton_of_empty_index (D := D)
    exact SigmaLocallyFinitePiBase.of_base
  obtain ⟨B, hb, ha⟩ := buffered_basis
  refine SigmaLocallyFinitePiBase.of_indexed (F := fun n d ↦ petal d '' B n)
    (fun n d ↦ (isOpenEmbedding_petal d).isOpenMap _ (hb.isOpen (mem_range_self n)))
    (fun n ↦ locallyFinite_copies (ha n)) ?_
  rintro U ho ⟨x, hx⟩
  obtain ⟨d, hd⟩ := petal_at x
  obtain ⟨z, hz⟩ := hd U ho hx
  obtain ⟨_, ⟨n, rfl⟩, hm, hs⟩ := hb.exists_subset_of_mem_open hz ((isOpen_iff.mp ho).2.2 d)
  exact ⟨n, d, ⟨_, mem_image_of_mem _ hm⟩, image_subset_iff.mpr hs⟩

private theorem collars_locallyFinite {ι : Type*} {V : ι → Set D} (hv : LocallyFinite V)
    {r : ℝ} (hr : r ≤ d0 / 3) : LocallyFinite fun i ↦ baseNbhd (V i) r := by
  intro x
  have aux (d : D) : ∃ W : Set D, IsOpen W ∧ d ∈ W ∧
      {i | (baseNbhd (V i) r ∩ strip W).Nonempty}.Finite := by
    obtain ⟨S, hs, hf⟩ := hv d
    obtain ⟨W, hw, ho, hd⟩ := mem_nhds_iff.mp hs
    refine ⟨W, ho, hd, hf.subset ?_⟩
    rintro i ⟨y, hy, hy'⟩
    cases y with
    | apex => exact False.elim hy
    | base e => exact ⟨e, hy, hw hy'⟩
    | petal e _ => exact ⟨e, hy.1, hw hy'⟩
  cases x with
  | apex =>
    have hpos : 0 < d0 / 3 := div_pos d0_pos (by norm_num)
    refine ⟨apexBall (d0 / 3), (isOpen_apexBall hpos).mem_nhds trivial, finite_empty.subset ?_⟩
    rintro i ⟨y, hy, hy'⟩
    cases y with
    | apex => exact False.elim hy
    | base _ => exact False.elim hy'
    | petal _ z =>
      have ht : d0 ≤ dist z.val kBase + dist z.val kApex := dist_triangle_left _ _ _
      have h₁ : dist z.val kBase < r := hy.2
      have h₂ : dist z.val kApex < d0 / 3 := hy'
      exact False.elim (by linarith)
  | base d | petal d _ =>
    obtain ⟨W, ho, hd, hf⟩ := aux d
    exact ⟨_, (isOpen_strip ho).mem_nhds hd, hf⟩

/-- A σ-locally finite base on the index extends to the bouquet. -/
theorem sigma_base [SigmaLocallyFiniteBase D] :
    SigmaLocallyFiniteBase (KnasterDowkerBouquet D) := by
  obtain ⟨B, hb, ha⟩ := buffered_basis
  obtain ⟨V, hv, hl⟩ := SigmaLocallyFiniteBase.exists_basis (X := D)
  let r (m : ℕ) := min (d0 / 3) (1 / (m + 1 : ℝ))
  have hr (m : ℕ) : 0 < r m := lt_min (div_pos d0_pos (by norm_num)) (by positivity)
  let F : ℕ ⊕ (ℕ × ℕ) ⊕ ℕ → Set (Set (KnasterDowkerBouquet D))
    | .inl n => {apexBall (r n)}
    | .inr (.inl (n, m)) => range (fun W : V n ↦ baseNbhd W.val (r m))
    | .inr (.inr n) => range (fun d : D ↦ petal d '' B n)
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ ⊕ (ℕ × ℕ) ⊕ ℕ)
  refine ⟨fun n ↦ F (e n), ?_, fun n ↦ ?_⟩
  · rw [he.iUnion_comp]
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx ho ↦ ?_
    · intro W hw
      obtain ⟨n | (⟨n, m⟩ | n), h⟩ := mem_iUnion.mp hw
      · exact (show W = apexBall (r n) from h).symm ▸ isOpen_apexBall (hr n)
      · obtain ⟨W, rfl⟩ := h
        exact isOpen_baseNbhd (hv.isOpen (mem_iUnion.mpr ⟨n, W.property⟩)) (hr m)
      obtain ⟨d, rfl⟩ := h
      exact (isOpenEmbedding_petal d).isOpenMap _ (hb.isOpen (mem_range_self _))
    cases x with
    | apex =>
      obtain ⟨a, hpos, h⟩ := (isOpen_iff.mp ho).1 hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
      refine ⟨apexBall (r n), mem_iUnion.mpr ⟨.inl n, rfl⟩, trivial, ?_⟩
      intro y hy
      cases y with
      | apex => exact hx
      | base _ => exact False.elim hy
      | petal d z => exact h d z (lt_trans hy ((min_le_right _ _).trans_lt hn))
    | base d =>
      obtain ⟨A, hA, hd, a, hpos, h, hp⟩ := (isOpen_iff.mp ho).2.1 d hx
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt hpos
      obtain ⟨W, hw, hxw, hs⟩ := hv.exists_subset_of_mem_open hd hA
      obtain ⟨n, hn⟩ := mem_iUnion.mp hw
      refine ⟨baseNbhd W (r m), mem_iUnion.mpr ⟨.inr (.inl (n, m)), ⟨⟨W, hn⟩, rfl⟩⟩, hxw, ?_⟩
      intro y hy
      cases y with
      | apex => exact False.elim hy
      | base i => exact h i (hs hy)
      | petal i z => exact hp i (hs hy.1) z (lt_trans hy.2 ((min_le_right _ _).trans_lt hm))
    | petal d z =>
      obtain ⟨_, ⟨n, rfl⟩, hz, hs⟩ := hb.exists_subset_of_mem_open
        (show z ∈ petal d ⁻¹' U from hx) ((isOpen_iff.mp ho).2.2 d)
      exact ⟨_, mem_iUnion.mpr ⟨.inr (.inr n), ⟨d, rfl⟩⟩, mem_image_of_mem _ hz,
        image_subset_iff.mpr hs⟩
  change LocallyFinite (fun b : F (e n) ↦ (b : Set (KnasterDowkerBouquet D)))
  generalize e n = j
  rcases j with n | (⟨n, m⟩ | n)
  · exact locallyFinite_of_finite _
  · exact (collars_locallyFinite (hl n) (r := r m) (min_le_left _ _)).on_range
  exact (locallyFinite_copies (ha n)).on_range

/-- The index embeds, giving the converse for σ-locally finite bases. -/
theorem sigma_base_iff :
    SigmaLocallyFiniteBase (KnasterDowkerBouquet D) ↔ SigmaLocallyFiniteBase D :=
  ⟨fun _ ↦ sigmaLocallyFiniteBase_of_isInducing isClosedEmbedding_base.isInducing,
    fun _ ↦ sigma_base⟩


/-- A fixed level of marks has a locally finite disjoint open expansion. -/
theorem open_expansion (w : KInner) :
    ∃ V : D → Set (KnasterDowkerBouquet D), (∀ d, IsOpen (V d)) ∧
      (∀ d, petal d w ∈ V d) ∧ (∀ d e, (V d ∩ V e).Nonempty → d = e) ∧ LocallyFinite V := by
  obtain ⟨B, hb, ha⟩ := buffered_basis
  obtain ⟨_, ⟨n, rfl⟩, hw, _⟩ := hb.exists_subset_of_mem_open (mem_univ w) isOpen_univ
  refine ⟨_, fun d ↦ (isOpenEmbedding_petal d).isOpenMap _ (hb.isOpen (mem_range_self n)),
    fun d ↦ mem_image_of_mem _ hw, ?_, locallyFinite_copies (ha n)⟩
  rintro _ _ ⟨_, ⟨_, _, rfl⟩, _, _, he⟩
  exact (petal.inj he).1.symm

end TopologyByExample.KnasterDowkerBouquet
