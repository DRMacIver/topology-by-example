/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.BoundedSupportBasis
import all TopologyByExample.Theorems.Subspaces.BoundedSupportBasis
import all TopologyByExample.Theorems.Subspaces.DiamondStar

/-!
# Normal subspaces closed under nonzero initial projections

For a normal subspace of a product indexed by ω₁, suppose that on a club
a projection onto the earlier coordinates stays in the subspace whenever
the projected support is nonempty. If the order types of all supports
are bounded by a single countable ordinal, the subspace is countably
paracompact. This applies in particular to a compactum with the
distinguished point removed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Order Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.Subspaces

open OrdinalCombinatorics LindelofPieces

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {Y : Type*} [TopologicalSpace Y] {X : Ω → Type*}
  [∀ i, TopologicalSpace (X i)] [∀ i, SecondCountableTopology (X i)] [∀ i, T3Space (X i)]
  {e : Y → ∀ i, X i} {z : ∀ i, X i}

namespace SupportBounds

-- Any closed subspace inherits the projection property after passing
-- to a smaller club. The projections need only exist for nonempty supports.
private theorem reflect_supports (he : IsEmbedding e) (hs : ∀ x, (support e z x).Countable)
    {C : Set Ω} (hC : IsClub C)
    (hp : ∀ a ∈ C, ∀ x, (∃ i < a, e x i ≠ z i) →
      ∃ y, e y = fun i ↦ if i < a then e x i else z i)
    (H : Set Y) (hH : IsClosed H) :
    ∃ E : Set Ω, IsClub E ∧ ∀ a ∈ E, ∀ x ∈ H, (support e z x ∩ Iio a).Nonempty →
      ∃ y ∈ H, support e z y = support e z x ∩ Iio a := by
  have hcount : ∀ v ∈ e '' H, {i | v i ≠ z i}.Countable := by
    rintro _ ⟨x, -, rfl⟩
    exact hs x
  obtain ⟨D, hd, hcut⟩ := exists_club_projection_mem_closure z hcount
  refine ⟨C ∩ D, hC.inter uncountable_cof hd, fun a ha x hx hne ↦ ?_⟩
  obtain ⟨j, hj, hja⟩ := hne
  obtain ⟨y, hy⟩ := hp a ha.1 x ⟨j, hja, hj⟩
  have hmem : y ∈ H := by
    rw [← hH.closure_eq, he.closure_eq_preimage_closure_image, mem_preimage, hy]
    exact hcut a ha.2 _ (mem_image_of_mem e hx)
  refine ⟨y, hmem, ?_⟩
  ext i
  change e y i ≠ z i ↔ e x i ≠ z i ∧ i < a
  rw [hy]
  change (if i < a then e x i else z i) ≠ z i ↔ e x i ≠ z i ∧ i < a
  by_cases h : i < a
  · rw [ite_eq_left h, and_iff_left h]
  · rw [ite_eq_right h]
    exact ⟨fun h' ↦ (h' rfl).elim, fun h' ↦ (h h'.2).elim⟩

private theorem type_lt_of_cut {s : Set Ω} {a : Ω} (h : ¬s ⊆ Iio a) :
    typeLT ↥(s ∩ Iio a) < typeLT ↥s := by
  obtain ⟨i, hi, hia⟩ := not_subset.mp h
  let b : s := ⟨i, hi⟩
  let g (j : ↥(s ∩ Iio a)) : Iio b :=
    ⟨⟨j, j.property.1⟩, show j.val < i from lt_of_lt_of_le j.property.2 (le_of_not_gt hia)⟩
  have hle : typeLT ↥(s ∩ Iio a) ≤ typeLT ↥(Iio b) :=
    (RelEmbedding.ofMonotone (r := LT.lt) (s := LT.lt) g fun _ _ h ↦ h).ordinal_type_le
  exact hle.trans_lt (Ordinal.typein_lt_type _ b)

namespace Presentation

variable {F : ℕ → Set Y} {S : Y → Set Ω}

-- A countable initial segment of the coordinates gives a shrinkable
-- piece on a club. This includes the points with empty support.
private theorem initial_shrinks (P : Presentation F S) (ha : Antitone F) :
    ∃ D : Set Ω, IsClub D ∧ ∀ a ∈ D, Shrinks F {x | S x ⊆ Iio a} := by
  obtain ⟨D, hd, h⟩ := P.occupied univ
  refine ⟨D, hd, fun a ha' ↦ smaller (P.cut_small ha univ a) ?_⟩
  intro x hx
  obtain ⟨b, hb, hxb, -⟩ := P.first_cut hd isOpen_univ (mem_univ x)
  by_contra hxa
  obtain ⟨i, hi, hai, -⟩ := h a ha' b hb x hxb hxa
  exact (not_lt_of_ge hai) (hx hi)

-- The part of H supported in single club intervals is locally finite
-- across those intervals. A single active coordinate determines the interval.
private theorem shrink_blocks (ha : Antitone F) (ho : ∀ i, IsOpen {x | i ∈ S x})
    {H : Set Y} (hc : IsClosed H) (hn : ∀ x ∈ H, (S x).Nonempty)
    {C : Set Ω} (hC : IsClub C) (hsmall : ∀ a ∈ C, Shrinks F {x | S x ⊆ Iio a}) :
    Shrinks F {x ∈ H | ∀ a ∈ C, (S x ∩ Iio a).Nonempty → S x ⊆ Iio a} := by
  let A (b : C) := {x ∈ H | S x ⊆ Iio b.val ∧
    ∀ a ∈ C, (S x ∩ Iio a).Nonempty → b.val ≤ a}
  have hs (b) : Shrinks F (A b) :=
    smaller (hsmall b b.property) fun _ hx ↦ hx.2.1
  refine smaller (shrink_local ha hs 0 ?_) ?_
  swap
  · intro x hx
    obtain ⟨i, hi⟩ := hn x hx.1
    obtain ⟨j, hj⟩ := exists_gt i
    obtain ⟨b, hb, hjb⟩ := hC.isCofinal j
    let D := {a ∈ C | (S x ∩ Iio a).Nonempty}
    have hne : D.Nonempty := ⟨b, hb, i, hi, hj.trans_le hjb⟩
    have hm := wellFounded_lt.min_mem D hne
    exact mem_iUnion.mpr ⟨⟨_, hm.1⟩, hx.1, hx.2 _ hm.1 hm.2, fun a ha h ↦
      le_of_not_gt (wellFounded_lt.not_lt_min D (show a ∈ D from ⟨ha, h⟩))⟩
  · intro y _
    by_cases hy : y ∈ H
    · obtain ⟨i, hi⟩ := hn y hy
      refine ⟨_, ho i, hi, Set.Subsingleton.finite ?_⟩
      rintro a ⟨x, hx, hix⟩ b ⟨w, hw, hiw⟩
      exact Subtype.ext (le_antisymm (hx.2.2 b b.property ⟨i, hix, hw.2.1 hiw⟩)
        (hw.2.2 a a.property ⟨i, hiw, hx.2.1 hix⟩))
    · exact ⟨Hᶜ, hc.isOpen_compl, hy,
        finite_empty.subset fun _ ⟨_, hx, h⟩ ↦ (h hx.1).elim⟩

private theorem shrink_lower (ha : Antitone F) {o : Ordinal.{0}} (hcnt : o.card ≤ ℵ₀)
    (h : ∀ b < o, Shrinks F {x | typeLT ↥(S x) = b}) :
    Shrinks F {x | typeLT ↥(S x) < o} := by
  have : Countable (Iio o) := Cardinal.mk_le_aleph0_iff.mp (by
    rw [Ordinal.cardinalMk_Iio, Cardinal.lift_le_aleph0]
    exact hcnt)
  refine smaller (shrink_union ha fun b : Iio o ↦ h b b.property) ?_
  exact fun x hx ↦ mem_iUnion.mpr ⟨⟨_, hx⟩, rfl⟩

-- After removing an open shrinkable neighbourhood of the earlier
-- levels, a point of this level cannot cross a club cut. Otherwise a
-- nonempty proper initial segment gives a surviving point of lower type.
private theorem shrink_level [NormalSpace Y] (P : Presentation F S)
    (hc : ∀ n, IsClosed (F n)) (ha : Antitone F) (ho : ∀ i, IsOpen {x | i ∈ S x})
    (hr : ∀ H : Set Y, IsClosed H → ∃ C : Set Ω, IsClub C ∧
      ∀ a ∈ C, ∀ x ∈ H, (S x ∩ Iio a).Nonempty → ∃ y ∈ H, S y = S x ∩ Iio a)
    (o : Ordinal.{0}) (hcnt : o.card ≤ ℵ₀) :
    Shrinks F {x | typeLT ↥(S x) = o} := by
  induction o using WellFoundedLT.induction with
  | ind o ih =>
    have hlo := shrink_lower (S := S) ha hcnt fun b hb ↦
      ih b hb ((Ordinal.card_le_card hb.le).trans hcnt)
    obtain ⟨D, hd, hsmall⟩ := P.initial_shrinks ha
    obtain ⟨d, hd'⟩ := hd.nonempty
    obtain ⟨U, hu, hU, hsh⟩ := open_envelope hc (shrink_pair hlo (hsmall d hd'))
    have hn (x) (hx : x ∈ Uᶜ) : (S x).Nonempty := by
      by_contra h
      exact hx (hU (.inr fun i hi ↦ (h ⟨i, hi⟩).elim))
    obtain ⟨E, hE, hcut⟩ := hr _ hu.isClosed_compl
    have hC := hE.inter uncountable_cof hd
    have hblocks := shrink_blocks ha ho hu.isClosed_compl hn hC fun a h ↦ hsmall a h.2
    refine smaller (shrink_pair hsh hblocks) ?_
    intro x hx
    by_cases h : x ∈ U
    · exact .inl h
    refine .inr ⟨h, fun a ha' hne ↦ ?_⟩
    obtain ⟨y, hy, hey⟩ := hcut a ha'.1 x h hne
    by_contra hbad
    apply hy
    apply hU
    left
    change typeLT ↥(S y) < o
    rw [hey, ← (show typeLT ↥(S x) = o from hx)]
    exact type_lt_of_cut hbad

end Presentation

end SupportBounds

open SupportBounds

/-- Suppose a normal subspace of a product indexed by ω₁ has bounded countable
support order types. If every nonzero initial projection at a club of cuts
belongs to the subspace, the subspace is countably paracompact. -/
theorem countablyParacompact_of_boundedSupport_projections [NormalSpace Y]
    (he : IsEmbedding e) (z : ∀ i, X i) {o : Ordinal.{0}} (hcnt : o.card ≤ ℵ₀)
    (ht : ∀ x, typeLT ↥{i | e x i ≠ z i} < o)
    {C : Set Ω} (hC : IsClub C)
    (hp : ∀ a ∈ C, ∀ x, (∃ i < a, e x i ≠ z i) →
      ∃ y, e y = fun i ↦ if i < a then e x i else z i) :
    CountablyParacompactSpace Y := by
  have hs (x) : (support e z x).Countable := countable_of_type hcnt (ht x)
  have ho (i) : IsOpen {x | i ∈ support e z x} :=
    isOpen_ne_fun ((continuous_apply i).comp he.continuous) continuous_const
  refine paracompact_of_shrinks fun F hc ha hF ↦ ?_
  obtain ⟨P⟩ := presentation he.isInducing hs hc hF
  have h := Presentation.shrink_lower (S := support e z) ha hcnt fun b hb ↦
    P.shrink_level hc ha ho (reflect_supports he hs hC hp) b
      ((Ordinal.card_le_card hb.le).trans hcnt)
  exact smaller h fun x _ ↦ ht x

/-- A normal subspace of a product indexed by ω₁ is countably paracompact
if the supports have bounded countable order types and adding the
distinguished point makes its image closed. -/
theorem countablyParacompact_of_boundedSupport_closedInsertion [NormalSpace Y]
    (he : IsEmbedding e) (z : ∀ i, X i) {o : Ordinal.{0}} (hcnt : o.card ≤ ℵ₀)
    (ht : ∀ x, typeLT ↥{i | e x i ≠ z i} < o) (hcl : IsClosed (insert z (range e))) :
    CountablyParacompactSpace Y := by
  have hs : ∀ v ∈ range e, {i | v i ≠ z i}.Countable := by
    rintro _ ⟨x, rfl⟩
    exact countable_of_type hcnt (ht x)
  obtain ⟨C, hc, hcut⟩ := exists_club_projection_mem_closure z hs
  refine countablyParacompact_of_boundedSupport_projections he z hcnt ht hc ?_
  rintro a ha x ⟨i, hi, hne⟩
  have hx := closure_minimal (subset_insert z (range e)) hcl
    (hcut a ha (e x) (mem_range_self x))
  rcases hx with hx | hx
  · apply (hne ?_).elim
    simpa only [ite_eq_left hi] using congrFun hx i
  · exact hx

/-- Removing the distinguished point from a compact subspace of a
product indexed by ω₁ preserves countable paracompactness if the
remainder is normal and all supports have bounded countable order types. -/
theorem countablyParacompact_of_boundedSupport_puncturedCompact
    {K : Set (∀ i, X i)} (hK : IsCompact K) (z : ∀ i, X i)
    [NormalSpace ↥(K \ {z})] {o : Ordinal.{0}} (hcnt : o.card ≤ ℵ₀)
    (ht : ∀ x ∈ K, typeLT ↥{i | x i ≠ z i} < o) :
    CountablyParacompactSpace ↥(K \ {z}) := by
  refine countablyParacompact_of_boundedSupport_closedInsertion IsEmbedding.subtypeVal
    z hcnt (fun x ↦ ht _ x.property.1) ?_
  rw [Subtype.range_val, insert_sdiff_singleton]
  exact (hK.insert z).isClosed

end TopologyByExample.Subspaces
