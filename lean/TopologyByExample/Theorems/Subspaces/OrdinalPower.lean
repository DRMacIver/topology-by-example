/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.OrdinalPowerBasis
import all TopologyByExample.Theorems.Subspaces.OrdinalPowerBasis
import all TopologyByExample.Theorems.Subspaces.DiamondStar
import all TopologyByExample.Theorems.Subspaces.BoundedSupportBasis
import all TopologyByExample.Theorems.Subspaces.BoundedSupport

/-!
# Normal subspaces of the countable power of ω₁ under diamond-star

It suffices to bound the order types of the sets of coordinate values at
points attaining a maximum. On the closed remainder, each coordinate
is exceeded by another. This gives local finiteness of suitably chosen
families of witnesses to failed closure conditions, one family for each
coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Order Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.Subspaces

open OrdinalCombinatorics LindelofPieces SupportBounds

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {Y : Type*} [TopologicalSpace Y] {e : Y → ℕ → Ω} {F : ℕ → Set Y} {H : Set Y}

namespace OrdinalPower

attribute [local instance] ordinalTopology ordinalOrderTopology

-- Row a consists of points whose ith coordinate is at least a. Arrange
-- that all coordinates of each earlier row are below a. If coordinate k
-- exceeds coordinate i at x, a neighborhood respecting that strict gap
-- can then meet at most one retained row.
private theorem rows (P : Presentation F (fun x ↦ range (e x))) (hr : P.Reflects)
    (he : Continuous e) (ha : Antitone F) (hH : IsClosed H) (i : ℕ)
    (hmax : ∀ x ∈ H, ∃ k, e x i < e x k)
    (R : Ω → Set Y) (hct : ∀ a, (R a).Countable)
    (hR : ∀ a, R a ⊆ {x ∈ H | a ≤ e x i}) :
    ∃ C : Set Ω, IsClub C ∧ LocallyFinite (fun a : C ↦ R a) ∧
      ∀ a : C, Shrinks F (closure (R a)) := by
  let L (a) := ⋃ x ∈ R a, range (e x)
  have hL (a) : (L a).Countable := (hct a).biUnion fun _ _ ↦ countable_range _
  obtain ⟨E, hE, hsub⟩ := hr univ isOpen_univ
  let C := E ∩ {a : Ω | ∀ b < a, L b ⊆ Iio a}
  have hc : IsClub C := hE.inter uncountable_cof (club_of_bounds L hL)
  have below (a b : Ω) (hb : b ∈ C) (hab : a < b) (y) (hy : y ∈ R a) :
      range (e y) ⊆ Iio b :=
    fun _ hj ↦ hb.2 a hab (mem_iUnion₂.mpr ⟨y, hy, hj⟩)
  refine ⟨C, hc, fun x ↦ ?_, fun a ↦ ?_⟩
  · by_cases hx : x ∈ H
    · obtain ⟨k, hk⟩ := hmax x hx
      let U := {y | e y i ≤ e x i} ∩ {y | e x i < e y k}
      have hu : IsOpen U := (open_upper he i _).inter
        (isOpen_Ioi.preimage ((continuous_apply k).comp he))
      refine ⟨U, hu.mem_nhds ⟨le_refl (e x i), hk⟩, Set.Subsingleton.finite ?_⟩
      have aux (a b : C) (ha : (R a ∩ U).Nonempty) (hb : (R b ∩ U).Nonempty) :
          ¬a < b := by
        rintro hab
        obtain ⟨y, hy, _, hyk⟩ := ha
        obtain ⟨z, hz, hzi, _⟩ := hb
        have hlt : e y k < b.val := below a b b.property hab y hy (mem_range_self k)
        exact ((hR b hz).2.trans hzi).not_gt (hyk.trans hlt)
      exact fun a ha b hb ↦ le_antisymm (not_lt.mp (aux b a hb ha)) (not_lt.mp (aux a b ha hb))
    · exact ⟨Hᶜ, hH.isOpen_compl.mem_nhds hx,
        finite_empty.subset fun a ⟨_, hy, h⟩ ↦ (h (hR a hy).1).elim⟩
  · obtain ⟨b, hab⟩ := exists_gt a.val
    obtain ⟨c, hcc, hbc⟩ := hc.isCofinal b
    refine smaller (P.cut_small ha univ c) fun x hx ↦ hsub c hcc.1 x (mem_univ x) ?_
    exact closure_mono (fun y hy ↦ below a c hcc (hab.trans_le hbc) y hy) hx

-- Fix i. At a, guess unions of boxes and keep one witness in H ∩ F i
-- with ith coordinate at least a from the closure of each guessed union.
-- After avoiding their closed union, the desired bound holds on a club.
private theorem representatives (P : Presentation F (fun x ↦ range (e x))) (hr : P.Reflects)
    (hd : DiamondStar) (he : Continuous e) (hc : ∀ n, IsClosed (F n)) (ha : Antitone F)
    (hH : IsClosed H) (i : ℕ) (hmax : ∀ x ∈ H, ∃ k, e x i < e x k) :
    ∃ D : Set Y, IsClosed D ∧ D ⊆ F i ∧ Shrinks F D ∧ ∀ W : Region F,
      closure W.outer ⊆ Dᶜ → ∃ C : Set Ω, IsClub C ∧ ∀ a ∈ C,
        ∀ y ∈ H, y ∈ F i → y ∈ closure (P.cut W.outer a) → e y i < a := by
  classical
  obtain ⟨G, hg, guess⟩ := hd
  let bad (a : Ω) (L : Set Ω) :=
    {y ∈ (H ∩ F i) ∩ closure (⋃ j ∈ L, P.box j) | a ≤ e y i}
  let T (a) := {L ∈ G a | (bad a L).Nonempty}
  let p (a) (L : T a) := L.property.2.choose
  let R (a) := range (p a)
  have hct (a) : (R a).Countable := by
    have := ((hg a).mono (show T a ⊆ G a from fun _ h ↦ h.1)).to_subtype
    exact countable_range _
  have hR (a) : R a ⊆ {x ∈ H | a ≤ e x i} :=
    range_subset_iff.mpr fun L ↦ ⟨L.property.2.choose_spec.1.1.1, L.property.2.choose_spec.2⟩
  obtain ⟨C, hC, hf, hshr⟩ := rows P hr he ha hH i hmax R hct hR
  let D := ⋃ a : C, closure (R a)
  have hDF : D ⊆ F i := iUnion_subset fun _ ↦ closure_minimal
    (range_subset_iff.mpr fun L ↦ L.property.2.choose_spec.1.1.2) (hc i)
  have hD : Shrinks F D := by
    apply shrink_local ha hshr i
    intro y _
    obtain ⟨U, hu, hf'⟩ := hf.closure y
    obtain ⟨A, haU, hA, hy⟩ := mem_nhds_iff.mp hu
    refine ⟨A, hA, hy, hf'.subset ?_⟩
    exact fun _ ⟨x, hx, hxa⟩ ↦ ⟨x, hx, haU hxa⟩
  refine ⟨D, hf.closure.isClosed_iUnion fun _ ↦ isClosed_closure, hDF, hD, fun W hw ↦ ?_⟩
  obtain ⟨E, hE, hguess⟩ := guess (P.codes W.outer)
  refine ⟨C ∩ E, hC.inter uncountable_cof hE, fun a h y hy hyn hcl ↦ ?_⟩
  by_contra! hmiss
  let L : T a := ⟨_, hguess a h.2, y, ⟨⟨hy, hyn⟩, hcl⟩, hmiss⟩
  have hW : p a L ∈ closure W.outer :=
    closure_mono (iUnion₂_subset fun j hj ↦ (P.eligible _ _ hj.1).1) L.property.2.choose_spec.1.2
  exact hw hW (mem_iUnion.mpr ⟨⟨a, h.1⟩, subset_closure (mem_range_self L)⟩)

-- Aggregate the witnesses for all coordinates before choosing the region.
-- Their closed unions are locally finite since the ith lies in F i.
private theorem bounds [NormalSpace Y] (P : Presentation F (fun x ↦ range (e x))) (hr : P.Reflects)
    (hd : DiamondStar) (he : Continuous e) (hc : ∀ n, IsClosed (F n)) (ha : Antitone F)
    (hF : ⋂ n, F n = ∅) (hH : IsClosed H) (hmax : ∀ x ∈ H, ∀ i, ∃ k, e x i < e x k) :
    ∃ W : Region F, ∃ C : Set Ω, IsClub C ∧
      (∀ a ∈ C, ∀ x ∈ W.outer, range (e x) ⊆ Iio a → x ∈ P.cut W.outer a) ∧
      ∀ i, ∀ a ∈ C, ∀ y ∈ H, y ∈ F i → y ∈ closure (P.cut W.outer a) → e y i < a := by
  choose D hD hDF hshr hrep using
    fun i ↦ representatives P hr hd he hc ha hH i (fun x hx ↦ hmax x hx i)
  have hl : LocallyFinite D := by
    intro x
    obtain ⟨m, hm⟩ := not_forall.mp fun h ↦ notMem_empty x (hF.subset (mem_iInter.mpr h))
    refine ⟨(F m)ᶜ, (hc m).isOpen_compl.mem_nhds hm, (finite_Iio m).subset ?_⟩
    exact fun i ⟨_, hi, h⟩ ↦ lt_of_not_ge fun hmi ↦ h (ha hmi (hDF i hi))
  obtain ⟨W, hw⟩ := region_avoiding hc (hl.isClosed_iUnion hD) (shrink_union ha hshr)
  choose A hA hctl using fun i ↦ hrep i W
    (hw.trans (compl_subset_compl.mpr (subset_iUnion D i)))
  obtain ⟨B, hB, hcov⟩ := hr W.outer W.op
  refine ⟨W, _, hB.inter uncountable_cof (IsClub.iInter_of_countable uncountable_cof hA),
    fun a ha x hx hs ↦ hcov a ha.1 x hx (subset_closure hs), ?_⟩
  exact fun i a ha ↦ hctl i a (mem_iInter.mp ha.2 i)

-- Group points using a witness below b and an ith coordinate at least
-- every earlier club member. At y in F i, avoid the witnesses at the
-- last cut at most e y i. Among the later groups, at most one can meet
-- a neighborhood on which the ith coordinate is bounded by e y i.
private def piece (P : Presentation F (fun x ↦ range (e x))) (H : Set Y)
    (W : Region F) (C : Set Ω) (i : ℕ) (b : C) :=
  {x ∈ H | x ∈ P.cut W.outer b ∧ ∀ a ∈ C, a < b.val → a ≤ e x i}

private theorem shrink_pieces (P : Presentation F (fun x ↦ range (e x)))
    (he : Continuous e) (ha : Antitone F) (hH : IsClosed H)
    {W : Region F} {C : Set Ω} (hC : IsClub C) (i : ℕ)
    (hctl : ∀ a ∈ C, ∀ y ∈ H, y ∈ F i → y ∈ closure (P.cut W.outer a) → e y i < a) :
    Shrinks F (⋃ b, piece P H W C i b) := by
  have hs (b) : Shrinks F (piece P H W C i b) :=
    smaller (P.cut_small ha _ _) fun _ hx ↦ hx.2.1
  apply shrink_local ha hs i
  intro y hyi
  by_cases hy : y ∈ H
  · have ex : ∃ U, IsOpen U ∧ y ∈ U ∧ ∀ a ∈ C, a ≤ e y i → Disjoint U (P.cut W.outer a) := by
      let T := C ∩ Iic (e y i)
      by_cases hn : T.Nonempty
      · have hbound : e y i ∈ upperBounds T := fun _ h ↦ h.2
        have hne : (upperBounds T).Nonempty := ⟨_, hbound⟩
        let d := wellFounded_lt.min (upperBounds T) hne
        have hd : IsLUB T d := ⟨wellFounded_lt.min_mem _ hne,
          fun _ h ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ h)⟩
        have hdc := hC.isLUB_mem inter_subset_left hn hd
        refine ⟨(closure (P.cut W.outer d))ᶜ, isClosed_closure.isOpen_compl,
          fun hcl ↦ (hd.2 hbound).not_gt (hctl d hdc y hy hyi hcl), fun a ha hle ↦ ?_⟩
        exact disjoint_left.mpr fun _ hx hxa ↦ hx
          (subset_closure (P.cut_mono _ (hd.1 ⟨ha, hle⟩) hxa))
      · exact ⟨univ, isOpen_univ, mem_univ _, fun a ha hle ↦ (hn ⟨a, ha, hle⟩).elim⟩
    obtain ⟨U, hu, hyu, hmiss⟩ := ex
    let V := {x | e x i ≤ e y i} ∩ U
    refine ⟨V, (open_upper he i _).inter hu, ⟨le_refl (e y i), hyu⟩, Set.Subsingleton.finite ?_⟩
    have aux (a b : C) (ha : (piece P H W C i a ∩ V).Nonempty)
        (hb : (piece P H W C i b ∩ V).Nonempty) : ¬a < b := by
      intro hab
      obtain ⟨x, hx, _, hxU⟩ := ha
      obtain ⟨z, hz, hzi, _⟩ := hb
      exact disjoint_left.mp (hmiss a a.property ((hz.2.2 a a.property hab).trans hzi))
        hxU hx.2.1
    exact fun a ha b hb ↦ le_antisymm (not_lt.mp (aux b a hb ha)) (not_lt.mp (aux a b ha hb))
  · exact ⟨Hᶜ, hH.isOpen_compl, hy,
      finite_empty.subset fun _ ⟨_, hx, h⟩ ↦ (h hx.1).elim⟩

private theorem shrink_no_max [NormalSpace Y] (P : Presentation F (fun x ↦ range (e x)))
    (hr : P.Reflects) (hd : DiamondStar) (he : Continuous e) (hc : ∀ n, IsClosed (F n))
    (ha : Antitone F) (hF : ⋂ n, F n = ∅) (hH : IsClosed H)
    (hmax : ∀ x ∈ H, ∀ i, ∃ k, e x i < e x k) : Shrinks F H := by
  obtain ⟨W, C, hC, hcov, hctl⟩ := bounds P hr hd he hc ha hF hH hmax
  have hsmall := shrink_union ha fun i ↦ shrink_pieces P he ha hH hC i (hctl i)
  refine smaller (Presentation.shrink_pair W.large hsmall) fun x hx ↦ ?_
  by_cases hw : x ∈ W.core
  · obtain ⟨b, hb, hxb, hmin⟩ := P.first_cut hC W.op (W.sub hw)
    right
    by_cases hn : (C ∩ Iio b).Nonempty
    · obtain ⟨d, hd, hxd, hlast⟩ := P.previous_cut hC hxb hmin hn
      have hmiss : ¬range (e x) ⊆ Iio d := fun h ↦ hxd (hcov d hd x (W.sub hw) h)
      obtain ⟨_, ⟨i, rfl⟩, hi⟩ := not_subset.mp hmiss
      exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨⟨b, hb⟩, hx, hxb,
        fun a ha hab ↦ (hlast a ha hab).trans (le_of_not_gt hi)⟩⟩
    · exact mem_iUnion.mpr ⟨0, mem_iUnion.mpr ⟨⟨b, hb⟩, hx, hxb,
        fun a ha hab ↦ (hn ⟨a, ha, hab⟩).elim⟩⟩
  · exact Or.inl hw

end OrdinalPower

/-- Under diamond-star, a normal subspace of the countable power of ω₁
is countably paracompact if the order types of the sets of coordinate
values at points attaining a maximum have a uniform countable bound. -/
theorem countablyParacompact_of_diamondStar_boundedOrdinalValuesAtMax [NormalSpace Y]
    (hd : DiamondStar) {f : Y → ℕ → TopologyByExample.OmegaOne} (hf : IsEmbedding f)
    {o : Ordinal.{0}} (hcnt : o.card ≤ ℵ₀)
    (ht : ∀ x, (∃ i, ∀ j, f x j ≤ f x i) → typeLT ↥(range (f x)) < o) :
    CountablyParacompactSpace Y := by
  let := OrdinalPower.ordinalTopology
  obtain ⟨e, he, hle, hcmp⟩ := OrdinalPower.change_index hf.isInducing
  refine paracompact_of_shrinks fun F hc ha hF ↦ ?_
  obtain ⟨P, hp⟩ := OrdinalPower.presentation he hc hF
  let M := {x | ∃ i, ∀ j, e x j ≤ e x i}
  have hM : Shrinks F M := by
    refine P.shrink_bounded hd hc ha hF (fun x ↦ countable_range _) hp hcnt ?_
    rintro x ⟨i, hi⟩
    exact (hle x).trans_lt (ht x ⟨i, fun j ↦ hcmp x j i (hi j)⟩)
  obtain ⟨V, hv, hmv, hsmall⟩ := open_envelope hc hM
  have hn (x) (hx : x ∈ Vᶜ) (i) : ∃ k, e x i < e x k := by
    by_contra! h
    exact hx (hmv ⟨i, h⟩)
  have hs := OrdinalPower.shrink_no_max P hp hd he.continuous hc ha hF hv.isClosed_compl hn
  exact smaller (Presentation.shrink_pair hsmall hs) (by rw [union_compl_self])

/-- Under diamond-star, a normal subspace of the countable power of ω₁
is countably paracompact if no point has a largest coordinate value. -/
theorem countablyParacompact_of_diamondStar_noMaxOrdinalValues [NormalSpace Y]
    (hd : DiamondStar) {f : Y → ℕ → TopologyByExample.OmegaOne} (hf : IsEmbedding f)
    (hn : ∀ x i, ∃ k, f x i < f x k) : CountablyParacompactSpace Y := by
  refine countablyParacompact_of_diamondStar_boundedOrdinalValuesAtMax hd hf
    (o := 0) (by simp) ?_
  rintro x ⟨i, hi⟩
  obtain ⟨k, hk⟩ := hn x i
  exact (hk.not_ge (hi k)).elim

end TopologyByExample.Subspaces
