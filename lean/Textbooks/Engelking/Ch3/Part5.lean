/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch3
import Engelking.Ch1.Part1
import Engelking.Ch1.Part2
import Engelking.Ch1.Part3
import Engelking.Ch2.Part1
import Engelking.Ch2.Part2
import Engelking.Ch3.Part1
import Engelking.Ch3.Part2
import Engelking.Ch3.Part3
import Engelking.Ch3.Part4

/-!
# `Engelking.Ch3.Part5` (part 5 of 7)

This module consolidates 44 items of the library, each in its own section, in dependency order:

* `Engelking.Ch3.S3_1.I3_1_29`
* `Engelking.Ch3.S3_1.I3_1_30`
* `Engelking.Ch3.S3_1.I3_1_D_T0_cardinality_bound`
* `Engelking.Ch3.S3_1.I3_1_D_nw_weaker_hypothesis`
* `Engelking.Ch3.S3_3.I3_3_1`
* `Engelking.Ch3.S3_3.I3_3_27`
* `Engelking.Ch3.S3_3.I3_3_3`
* `Engelking.Ch3.S3_3.I3_3_D_remark_3_3_5`
* `Engelking.Ch3.S3_4.I3_4_3`
* `Engelking.Ch3.S3_4.I3_4_6`
* `Engelking.Ch3.S3_4.I3_4_7`
* `Engelking.Ch3.S3_4.I3_4_9`
* `Engelking.Ch3.S3_4.I3_4_10`
* `Engelking.Ch3.S3_4.I3_4_13`
* `Engelking.Ch3.S3_4.I3_4_15`
* `Engelking.Ch3.S3_4.I3_4_20`
* `Engelking.Ch3.S3_4.I3_4_4`
* `Engelking.Ch3.S3_4.I3_4_5`
* `Engelking.Ch3.S3_4.I3_4_8`
* `Engelking.Ch3.S3_4.I3_4_D_Ex_D`
* `Engelking.Ch3.S3_4.I3_4_D_R_X_differs`
* `Engelking.Ch3.S3_4.I3_4_D_coarser_than_uniform`
* `Engelking.Ch3.S3_5.I3_5_3`
* `Engelking.Ch3.S3_5.I3_5_9`
* `Engelking.Ch3.S3_5.I3_5_10`
* `Engelking.Ch3.S3_5.I3_5_4`
* `Engelking.Ch3.S3_5.I3_5_14`
* `Engelking.Ch3.S3_5.I3_5_5`
* `Engelking.Ch3.S3_5.I3_5_D_continuous_image_of_I`
* `Engelking.Ch3.S3_6.I3_6_19`
* `Engelking.Ch3.S3_6.I3_6_2`
* `Engelking.Ch3.S3_6.I3_6_20`
* `Engelking.Ch3.S3_6.I3_6_8`
* `Engelking.Ch3.S3_7.I3_7_7`
* `Engelking.Ch3.S3_7.I3_7_8`
* `Engelking.Ch3.S3_8.I3_8_13`
* `Engelking.Ch3.S3_8.I3_8_2`
* `Engelking.Ch3.S3_8.I3_8_D_finite_powers_not_normal`
* `Engelking.Ch3.S3_8.I3_8_D_sigma_compact_lindelof_normal`
* `Engelking.Ch3.S3_8.I3_8_D_sorgenfrey_properties`
* `Engelking.Ch3.S3_11.I3_11_3`
* `Engelking.Ch3.S3_11.I3_11_4`
* `Engelking.Ch3.S3_11.I3_11_16`
* `Engelking.Ch3.S3_11.I3_11_D_other_construction`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I3_1_29

open Set Topology

namespace Engelking

universe u

/-- A union of at most `κ` sets, each of size at most `κ`, has size at most `κ` (`κ` infinite). -/
private theorem card_iUnion_le_of_le {α : Type u} {ι : Type u} (f : ι → Set α) {κ : Cardinal.{u}}
    (hκ : Cardinal.aleph0 ≤ κ) (hι : Cardinal.mk ι ≤ κ) (hf : ∀ i, Cardinal.mk (f i) ≤ κ) :
    Cardinal.mk (⋃ i, f i) ≤ κ := by
  refine (Cardinal.mk_iUnion_le f).trans ?_
  calc Cardinal.mk ι * ⨆ i, Cardinal.mk (f i) ≤ κ * κ := mul_le_mul' hι (ciSup_le' hf)
    _ = κ := Cardinal.mul_eq_self hκ

/-- The base elements used at the points of `E`. -/
private def Bs {X : Type u} (B : X → Set (Set X)) (E : Set X) : Set (Set X) := ⋃ x : E, B x

/-- Points chosen (by the fixed choice function `pt`) for finite subfamilies of `Bs B E`
whose union is not the whole space. -/
private def chooseSet {X : Type u} (B : X → Set (Set X)) (pt : Set (Set X) → X) (E : Set X) :
    Set X :=
  pt '' {𝒰 | 𝒰 ⊆ Bs B E ∧ 𝒰.Finite ∧ ⋃₀ 𝒰 ≠ univ}

private def dset {X : Type u} (B : X → Set (Set X)) (pt : Set (Set X) → X) (E : Set X) :
    Set X :=
  E ∪ chooseSet B pt E

private theorem subset_dset {X : Type u} (B : X → Set (Set X)) (pt : Set (Set X) → X)
    (E : Set X) : E ⊆ dset B pt E := by
  unfold dset
  exact subset_union_left

private theorem card_Bs_le {X : Type u} {B : X → Set (Set X)} {κ : Cardinal.{u}}
    (hκ : Cardinal.aleph0 ≤ κ) (hB : ∀ x, Cardinal.mk (B x) ≤ κ) {E : Set X}
    (hE : Cardinal.mk E ≤ κ) : Cardinal.mk (Bs B E) ≤ κ :=
  card_iUnion_le_of_le (fun x : E => B x) hκ hE (fun x => hB x)

private theorem card_chooseSet_le {X : Type u} {B : X → Set (Set X)}
    {pt : Set (Set X) → X} {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) {E : Set X}
    (hE : Cardinal.mk (Bs B E) ≤ 2 ^ m) : Cardinal.mk (chooseSet B pt E) ≤ 2 ^ m := by
  let g : {t : Set (↥(Bs B E)) // Cardinal.mk t ≤ m} → X :=
    fun t => pt (Subtype.val '' t.1)
  have hsub : chooseSet B pt E ⊆ Set.range g := by
    rintro p ⟨𝒰, ⟨h𝒰T, h𝒰fin, -⟩, rfl⟩
    have hval : (Subtype.val : ↥(Bs B E) → Set X) ''
        ((Subtype.val : ↥(Bs B E) → Set X) ⁻¹' 𝒰) = 𝒰 := by
      rw [Subtype.image_preimage_coe, Set.inter_eq_right.2 h𝒰T]
    have hfin : ((Subtype.val : ↥(Bs B E) → Set X) ⁻¹' 𝒰).Finite :=
      Set.Finite.preimage Subtype.val_injective.injOn h𝒰fin
    have hcard : Cardinal.mk ((Subtype.val : ↥(Bs B E) → Set X) ⁻¹' 𝒰) ≤ m :=
      (Cardinal.lt_aleph0_iff_set_finite.2 hfin).le.trans hm
    refine ⟨⟨_, hcard⟩, ?_⟩
    show pt (Subtype.val '' ((Subtype.val : ↥(Bs B E) → Set X) ⁻¹' 𝒰)) = pt 𝒰
    rw [hval]
  calc Cardinal.mk (chooseSet B pt E) ≤ Cardinal.mk (Set.range g) :=
        Cardinal.mk_le_mk_of_subset hsub
    _ ≤ Cardinal.mk {t : Set (↥(Bs B E)) // Cardinal.mk t ≤ m} := Cardinal.mk_range_le
    _ ≤ max (Cardinal.mk (↥(Bs B E))) Cardinal.aleph0 ^ m :=
        Cardinal.mk_bounded_set_le _ m
    _ ≤ (2 ^ m) ^ m := Cardinal.power_le_power_right
        (max_le hE (hm.trans (Cardinal.cantor m).le))
    _ = 2 ^ m := by rw [← Cardinal.power_mul, Cardinal.mul_eq_self hm]

private theorem card_dset_le {X : Type u} {B : X → Set (Set X)} {pt : Set (Set X) → X}
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) (hB : ∀ x, Cardinal.mk (B x) ≤ m)
    {E : Set X} (hE : Cardinal.mk E ≤ 2 ^ m) : Cardinal.mk (dset B pt E) ≤ 2 ^ m := by
  have hκ : Cardinal.aleph0 ≤ 2 ^ m := hm.trans (Cardinal.cantor m).le
  have hBs := card_Bs_le hκ (fun x => (hB x).trans (Cardinal.cantor m).le) hE
  have hC := card_chooseSet_le (pt := pt) hm hBs
  unfold dset
  exact (Cardinal.mk_union_le _ _).trans ((add_le_add hE hC).trans
    (le_of_eq (Cardinal.add_eq_self hκ)))

/-- Closure of a set of size at most `2 ^ m` in a Hausdorff space whose points have bases of size
at most `m` has size at most `2 ^ m` (Theorem 1.5.3 applied to the closure). -/
private theorem card_closure_le {X : Type u} [TopologicalSpace X] [T2Space X]
    {B : X → Set (Set X)} {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) (hBase : ∀ x, IsBaseAt x (B x))
    (hB : ∀ x, Cardinal.mk (B x) ≤ m) {D : Set X} (hD : Cardinal.mk D ≤ 2 ^ m) :
    Cardinal.mk (closure D) ≤ 2 ^ m := by
  have hchar : character (↥(closure D)) ≤ m := by
    rw [character_le_iff]
    intro x
    rw [charAt_le_iff]
    refine ⟨(fun U : Set X => Subtype.val ⁻¹' U) '' B x.1, ?_,
      (Cardinal.mk_image_le).trans (hB x.1)⟩
    obtain ⟨hBn, hBb⟩ := hBase x.1
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact ⟨(hBn U hU).1.preimage continuous_subtypeVal, (hBn U hU).2⟩
    · rintro V ⟨hVo, hxV⟩
      obtain ⟨V', hV'o, rfl⟩ := isOpen_induced_iff.1 hVo
      obtain ⟨U, hU, hxU, hUV⟩ := hBb V' ⟨hV'o, hxV⟩
      exact ⟨_, ⟨U, hU, rfl⟩, hxU, Set.preimage_mono hUV⟩
  have hA : Dense (Subtype.val ⁻¹' D : Set (↥(closure D))) := by
    intro y
    rw [closure_subtype, Subtype.image_preimage_coe, Set.inter_eq_right.2 subset_closure]
    exact y.2
  have hdens : density (↥(closure D)) ≤ 2 ^ m :=
    (density_le_mk hA).trans
      ((Cardinal.mk_preimage_of_injective _ _ Subtype.val_injective).trans hD)
  have hpos : (2 : Cardinal.{u}) ^ m ≠ 0 :=
    (Cardinal.power_pos m (zero_lt_two : (0 : Cardinal.{u}) < 2)).ne'
  calc Cardinal.mk (↥(closure D)) ≤ density (↥(closure D)) ^ character (↥(closure D)) :=
        card_le_density_pow_character_of_t2Space _
    _ ≤ (2 ^ m) ^ character (↥(closure D)) := Cardinal.power_le_power_right hdens
    _ ≤ (2 ^ m) ^ m := Cardinal.power_le_power_left hpos hchar
    _ = 2 ^ m := by rw [← Cardinal.power_mul, Cardinal.mul_eq_self hm]

/-- One step of the transfinite construction: the closure of the previous stages together with
the chosen points. -/
private noncomputable def stepF {X : Type u} [TopologicalSpace X] {W : Type u} [LinearOrder W]
    (B : X → Set (Set X)) (pt : Set (Set X) → X) (i : W) (g : ∀ j, j < i → Set X) : Set X :=
  closure (dset B pt (⋃ j : {j : W // j < i}, g j.1 j.2))

private noncomputable def chainF {X : Type u} [TopologicalSpace X] {W : Type u} [LinearOrder W]
    [WellFoundedLT W] (B : X → Set (Set X)) (pt : Set (Set X) → X) : W → Set X :=
  fun i => WellFounded.fix (C := fun _ => Set X) wellFounded_lt (stepF B pt) i

private theorem chainF_eq {X : Type u} [TopologicalSpace X] {W : Type u} [LinearOrder W]
    [WellFoundedLT W] (B : X → Set (Set X)) (pt : Set (Set X) → X) (i : W) :
    chainF B pt i = closure (dset B pt (⋃ j : {j : W // j < i}, chainF B pt j.1)) := by
  unfold chainF
  rw [WellFounded.fix_eq]
  rfl

private theorem subset_chainF_of_le {X : Type u} [TopologicalSpace X] {W : Type u}
    [LinearOrder W] [WellFoundedLT W] {B : X → Set (Set X)} {pt : Set (Set X) → X} {i j : W}
    (h : j ≤ i) : chainF B pt j ⊆ chainF B pt i := by
  rcases h.lt_or_eq with hlt | rfl
  · rw [chainF_eq B pt i]
    have h1 : chainF B pt j ⊆ ⋃ k : {k : W // k < i}, chainF B pt k.1 :=
      subset_iUnion_of_subset (⟨j, hlt⟩ : {k : W // k < i}) subset_rfl
    exact h1.trans ((subset_dset B pt _).trans subset_closure)
  · exact subset_rfl

private theorem chainF_closed {X : Type u} [TopologicalSpace X] {W : Type u} [LinearOrder W]
    [WellFoundedLT W] (B : X → Set (Set X)) (pt : Set (Set X) → X) (i : W) :
    IsClosed (chainF B pt i) := by
  rw [chainF_eq B pt i]
  exact isClosed_closure

private theorem card_chainF_le {X : Type u} [TopologicalSpace X] [T2Space X] {W : Type u}
    [LinearOrder W] [WellFoundedLT W] {B : X → Set (Set X)} {pt : Set (Set X) → X}
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) (hBase : ∀ x, IsBaseAt x (B x))
    (hB : ∀ x, Cardinal.mk (B x) ≤ m) (hW : ∀ i : W, Cardinal.mk {j : W // j < i} ≤ m)
    (i : W) : Cardinal.mk (chainF B pt i) ≤ 2 ^ m := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    rw [chainF_eq B pt i]
    have hκ : Cardinal.aleph0 ≤ 2 ^ m := hm.trans (Cardinal.cantor m).le
    have hU : Cardinal.mk (⋃ j : {j : W // j < i}, chainF B pt j.1) ≤ 2 ^ m :=
      card_iUnion_le_of_le _ hκ ((hW i).trans (Cardinal.cantor m).le)
        (fun j => ih j.1 j.2)
    exact card_closure_le hm hBase hB (card_dset_le hm hB hU)

/-- The initial segment below a point of a well-order of type `(succ m).ord` has size at most
`m`. -/
private theorem card_lt_le {W : Type u} [LinearOrder W] [WellFoundedLT W] {m : Cardinal.{u}}
    (hW : Ordinal.type (α := W) (· < ·) = (Order.succ m).ord) (i : W) :
    Cardinal.mk {j : W // j < i} ≤ m := by
  have h1 : Ordinal.typein (α := W) (· < ·) i < (Order.succ m).ord := by
    rw [← hW]
    exact Ordinal.typein_lt_type _ i
  have h2 : (Ordinal.typein (α := W) (· < ·) i).card < Order.succ m :=
    Cardinal.lt_ord.1 h1
  calc Cardinal.mk {j : W // j < i} = (Ordinal.typein (α := W) (· < ·) i).card :=
        (Ordinal.card_typein i).symm
    _ ≤ m := Order.lt_succ_iff.1 h2

/-- A family of fewer than `succ m` indices in a well-order of type `(succ m).ord` is bounded
strictly. -/
private theorem exists_gt_of_card_lt {W : Type u} [LinearOrder W] [WellFoundedLT W]
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (hW : Ordinal.type (α := W) (· < ·) = (Order.succ m).ord) {ι : Type u} (i : ι → W)
    (hι : Cardinal.mk ι < Order.succ m) : ∃ γ : W, ∀ a, i a < γ := by
  have hreg : (Order.succ m).ord.cof = Order.succ m :=
    (Cardinal.isRegular_succ hm).cof_ord
  have hlt : ∀ a, Ordinal.typein (α := W) (· < ·) (i a) < (Order.succ m).ord := by
    intro a
    rw [← hW]
    exact Ordinal.typein_lt_type _ (i a)
  have hs : ⨆ a, Ordinal.typein (α := W) (· < ·) (i a) + 1 < (Order.succ m).ord :=
    Ordinal.iSup_add_one_lt_of_lt_cof (by rw [hreg]; exact hι) hlt
  have hs' : ⨆ a, Ordinal.typein (α := W) (· < ·) (i a) + 1 <
      Ordinal.type (α := W) (· < ·) := by
    rw [hW]; exact hs
  refine ⟨Ordinal.enum (α := W) (· < ·) ⟨_, hs'⟩, fun a => ?_⟩
  apply (Ordinal.typein_lt_typein (α := W) (· < ·)).1
  rw [Ordinal.typein_enum]
  have hb : BddAbove (Set.range fun b => Ordinal.typein (α := W) (· < ·) (i b) + 1) :=
    Ordinal.bddAbove_of_small
  exact (lt_add_one _).trans_le (le_ciSup hb a)

/-- A set of at most `m` points lying in the union of the chain lies in a single stage. -/
private theorem small_subset_chain {X : Type u} [TopologicalSpace X] {W : Type u}
    [LinearOrder W] [WellFoundedLT W] {B : X → Set (Set X)} {pt : Set (Set X) → X}
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (hW : Ordinal.type (α := W) (· < ·) = (Order.succ m).ord)
    {A : Set X} (hA : Cardinal.mk A ≤ m) (hAE : A ⊆ ⋃ i : W, chainF B pt i) :
    ∃ γ : W, A ⊆ chainF B pt γ := by
  have hi : ∀ a : A, ∃ i : W, a.1 ∈ chainF B pt i := fun a => mem_iUnion.1 (hAE a.2)
  choose i hi using hi
  obtain ⟨γ, hγ⟩ := exists_gt_of_card_lt hm hW i (hA.trans_lt (Order.lt_succ m))
  exact ⟨γ, fun a ha => subset_chainF_of_le (hγ ⟨a, ha⟩).le (hi ⟨a, ha⟩)⟩

private theorem aleph0_le_character_of_infinite (X : Type u) [TopologicalSpace X] [T2Space X]
    [CompactSpace X] [Infinite X] : Cardinal.aleph0 ≤ character X := by
  by_contra hlt
  rw [not_le] at hlt
  have hfin : ∀ x : X, ∃ B : Set (Set X), IsBaseAt x B ∧ B.Finite := by
    intro x
    obtain ⟨B, hB, hc⟩ := exists_isBaseAt_mk_eq_charAt x
    refine ⟨B, hB, ?_⟩
    exact Cardinal.lt_aleph0_iff_set_finite.1
      (hc ▸ lt_of_le_of_lt (charAt_le_character x) hlt)
  have hsing : ∀ x : X, IsOpen ({x} : Set X) := by
    intro x
    obtain ⟨B, hB, hBf⟩ := hfin x
    have heq : ({x} : Set X) = ⋂₀ B := by
      apply Set.Subset.antisymm
      · intro z hz
        rw [mem_singleton_iff] at hz
        subst hz
        exact mem_sInter.2 fun U hU => (hB.1 U hU).2
      · intro z hz
        by_contra hzx
        obtain ⟨U0, V0, hU0, hV0, hxU0, hzV0, hdisj⟩ :=
          t2_separation (Ne.symm (fun h => hzx (mem_singleton_iff.2 h)))
        obtain ⟨U, hU, hxU, hUU0⟩ := hB.2 U0 ⟨hU0, hxU0⟩
        exact Set.disjoint_left.1 hdisj (hUU0 (mem_sInter.1 hz U hU)) hzV0
    rw [heq]
    exact hBf.isOpen_sInter fun U hU => (hB.1 U hU).1
  have hdisc : DiscreteTopology X := ⟨eq_bot_of_singletons_open hsing⟩
  exact Infinite.not_finite (finite_of_compact_of_discrete (X := X))

private theorem exists_pt (X : Type u) [Nonempty X] :
    ∃ pt : Set (Set X) → X, ∀ 𝒰 : Set (Set X), 𝒰.Finite → ⋃₀ 𝒰 ≠ univ → pt 𝒰 ∉ ⋃₀ 𝒰 := by
  have h : ∀ 𝒰 : Set (Set X), ∃ p : X, 𝒰.Finite → ⋃₀ 𝒰 ≠ univ → p ∉ ⋃₀ 𝒰 := by
    intro 𝒰
    by_cases hne : ⋃₀ 𝒰 ≠ univ
    · obtain ⟨p, hp⟩ := (ne_univ_iff_exists_notMem _).1 hne
      exact ⟨p, fun _ _ => hp⟩
    · exact ⟨Classical.arbitrary X, fun _ h' => (h' (not_not.1 hne)).elim⟩
  choose pt hpt using h
  exact ⟨pt, hpt⟩

/-- Engelking 3.1.29. For an infinite compact space `X`, the cardinality of `X` is at most
`exp χ(X)`, where `exp κ = 2 ^ κ` and `χ(X)` is the character of `X`. -/
theorem card_le_exp_character_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) [Infinite X] :
    Cardinal.mk X ≤ (2 : Cardinal.{u}) ^ character X := by
  obtain ⟨hT2, hcpt⟩ := hX
  have : T2Space X := hT2
  have : CompactSpace X := hcpt
  have hm0 : Cardinal.aleph0 ≤ character X := aleph0_le_character_of_infinite X
  set m := character X with hmdef
  choose B hBase hBc using fun x : X => charAt_le_iff.1 (charAt_le_character x)
  obtain ⟨pt, hpt⟩ := exists_pt X
  obtain ⟨W, hWlo, hWwf, hWtype⟩ : ∃ (W : Type u) (_ : LinearOrder W) (_ : WellFoundedLT W),
      Ordinal.type (α := W) (· < ·) = (Order.succ m).ord :=
    ⟨(Order.succ m).ord.ToType, inferInstance, inferInstance, Ordinal.type_toType _⟩
  have hWc : Cardinal.mk W = Order.succ m := by
    rw [← Ordinal.card_type (α := W) (· < ·), hWtype, Cardinal.card_ord]
  have hκ : Cardinal.aleph0 ≤ 2 ^ m := hm0.trans (Cardinal.cantor m).le
  have hWle : Cardinal.mk W ≤ 2 ^ m := by
    rw [hWc]
    exact Order.succ_le_of_lt (Cardinal.cantor m)
  have hchain : ∀ i : W, Cardinal.mk (chainF B pt i) ≤ 2 ^ m :=
    fun i => card_chainF_le hm0 hBase hBc (fun j => card_lt_le hWtype j) i
  obtain ⟨E, hE⟩ : ∃ E : Set X, E = ⋃ i : W, chainF B pt i := ⟨_, rfl⟩
  have hEcard : Cardinal.mk E ≤ 2 ^ m := by
    rw [hE]
    exact card_iUnion_le_of_le _ hκ hWle hchain
  -- `E` is closed: a point of the closure is the limit of a set of at most `m` points of `E`.
  have hEcl : ∀ x, x ∈ closure E → x ∈ E := by
    intro x hx
    have hex : ∀ U ∈ B x, ∃ a, a ∈ U ∧ a ∈ E := by
      intro U hU
      obtain ⟨a, haU, haE⟩ :=
        mem_closure_iff.1 hx U ((hBase x).1 U hU).1 ((hBase x).1 U hU).2
      exact ⟨a, haU, haE⟩
    choose! a haU haE using hex
    have hsub : a '' B x ⊆ ⋃ i : W, chainF B pt i := by
      rw [← hE]
      rintro _ ⟨U, hU, rfl⟩
      exact haE U hU
    have hcardA : Cardinal.mk (a '' B x) ≤ m := Cardinal.mk_image_le.trans (hBc x)
    have hxcl : x ∈ closure (a '' B x) := by
      rw [mem_closure_iff]
      intro V hVo hxV
      obtain ⟨U, hU, -, hUV⟩ := (hBase x).2 V ⟨hVo, hxV⟩
      exact ⟨a U, hUV (haU U hU), ⟨U, hU, rfl⟩⟩
    obtain ⟨γ, hγ⟩ := small_subset_chain hm0 hWtype hcardA hsub
    have hsubγ : closure (a '' B x) ⊆ chainF B pt γ := closure_minimal hγ (chainF_closed B pt γ)
    rw [hE]
    exact mem_iUnion.2 ⟨γ, hsubγ hxcl⟩
  have hEclosed : IsClosed E := isClosed_of_closure_subset (fun x hx => hEcl x hx)
  have hEcpt : IsCompact E := hEclosed.isCompact
  -- `E = X`: otherwise a point `y ∉ E` is separated from every point of `E` by a base element,
  -- and compactness of `E` gives a finite family contradicting the choice function `pt`.
  have hEuniv : E = univ := by
    by_contra hne
    obtain ⟨y, hy⟩ := (ne_univ_iff_exists_notMem _).1 hne
    have hsep : ∀ x ∈ E, ∃ U ∈ B x, y ∉ U := by
      intro x hxE
      have hxy : x ≠ y := fun h => hy (h ▸ hxE)
      obtain ⟨U0, V0, hU0, hV0, hxU0, hyV0, hdisj⟩ := t2_separation hxy
      obtain ⟨U, hU, -, hUU0⟩ := (hBase x).2 U0 ⟨hU0, hxU0⟩
      exact ⟨U, hU, fun hyU => Set.disjoint_left.1 hdisj (hUU0 hyU) hyV0⟩
    choose! U hUB hUy using hsep
    have hUo : ∀ x : E, IsOpen (U x.1) := fun x => ((hBase x.1).1 (U x.1) (hUB x.1 x.2)).1
    have hcov : E ⊆ ⋃ x : E, U x.1 := fun x hx =>
      mem_iUnion.2 ⟨⟨x, hx⟩, ((hBase x).1 (U x) (hUB x hx)).2⟩
    obtain ⟨t, ht⟩ := hEcpt.elim_finite_subcover (fun x : E => U x.1) hUo hcov
    set 𝒰 : Set (Set X) := (fun x : E => U x.1) '' (t : Set E) with h𝒰
    have h𝒰fin : 𝒰.Finite := (Finset.finite_toSet t).image _
    have hy𝒰 : y ∉ ⋃₀ 𝒰 := by
      rintro ⟨V, ⟨x, -, rfl⟩, hyV⟩
      exact hUy x.1 x.2 hyV
    have h𝒰ne : ⋃₀ 𝒰 ≠ univ := fun h => hy𝒰 (h ▸ mem_univ y)
    have hidx : ∀ x : E, ∃ i : W, x.1 ∈ chainF B pt i := fun x => by
      have hx : x.1 ∈ ⋃ i : W, chainF B pt i := by
        rw [← hE]
        exact x.2
      exact mem_iUnion.1 hx
    choose idx hidx using hidx
    have hfinι : Cardinal.mk (t : Set E) < Order.succ m :=
      (Cardinal.lt_aleph0_iff_set_finite.2 (Finset.finite_toSet t)).trans_le
        (hm0.trans (Order.le_succ m))
    obtain ⟨γ, hγ⟩ := exists_gt_of_card_lt hm0 hWtype (fun x : (t : Set E) => idx x.1) hfinι
    have hpoint : ∀ x : E, x ∈ t → x.1 ∈ ⋃ j : {j : W // j < γ}, chainF B pt j.1 := by
      intro x hx
      exact mem_iUnion.2 ⟨⟨idx x, hγ ⟨x, hx⟩⟩, hidx x⟩
    have h𝒰sub : 𝒰 ⊆ Bs B (⋃ j : {j : W // j < γ}, chainF B pt j.1) := by
      rintro _ ⟨x, hx, rfl⟩
      exact mem_iUnion.2 ⟨⟨x.1, hpoint x hx⟩, hUB x.1 x.2⟩
    have hchoose : pt 𝒰 ∈ chooseSet B pt (⋃ j : {j : W // j < γ}, chainF B pt j.1) :=
      ⟨𝒰, ⟨h𝒰sub, h𝒰fin, h𝒰ne⟩, rfl⟩
    have hEγ : pt 𝒰 ∈ chainF B pt γ := by
      rw [chainF_eq B pt γ]
      exact subset_closure (Or.inr hchoose)
    have hEmem : pt 𝒰 ∈ E := by
      rw [hE]
      exact mem_iUnion.2 ⟨γ, hEγ⟩
    obtain ⟨i, hi, hmem⟩ := mem_iUnion₂.1 (ht hEmem)
    exact hpt 𝒰 h𝒰fin h𝒰ne ⟨U i.1, ⟨i, hi, rfl⟩, hmem⟩
  rw [hEuniv, Cardinal.mk_univ] at hEcard
  exact hEcard

end Engelking

end I3_1_29

section I3_1_30

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.30. A first-countable compact space has cardinality at most the continuum. -/
theorem isCompactSpace_firstCountable_mk_le_continuum (X : Type u) [TopologicalSpace X]
    (hX : Engelking.IsCompactSpace X) (hfc : Engelking.FirstCountable X) :
    Cardinal.mk X ≤ Cardinal.continuum := by
  rcases finite_or_infinite X with hfin | hinf
  · -- A finite space is countable, hence of size at most the continuum.
    exact (Cardinal.lt_aleph0_of_finite X).le.trans Cardinal.aleph0_le_continuum
  · -- Infinite case: `|X| ≤ 2 ^ χ(X)` by 3.1.29, and `χ(X) ≤ ℵ₀`.
    have hfc' : character X ≤ Cardinal.aleph0 := hfc
    have h29 := card_le_exp_character_of_isCompactSpace hX (X := X)
    calc Cardinal.mk X ≤ (2 : Cardinal.{u}) ^ character X := h29
      _ ≤ (2 : Cardinal.{u}) ^ Cardinal.aleph0 :=
          Cardinal.power_le_power_left two_ne_zero hfc'
      _ = Cardinal.continuum := Cardinal.two_power_aleph0

end Engelking

end I3_1_30

section I3_1_D_T0_cardinality_bound

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.D.T0-cardinality-bound. For a `T₀`-space `X`, the cardinality of `X` is at most
`exp nw(X)`, where `exp κ = 2 ^ κ`. This is the network-weight analogue of the bound 1.5.1. -/
theorem card_le_exp_networkWeight_of_t0Space {X : Type u} [TopologicalSpace X] [T0Space X] :
    Cardinal.mk X ≤ (2 : Cardinal.{u}) ^ networkWeight X := by
  -- Take a network `𝒩` of cardinality `nw(X)`.
  obtain ⟨𝒩, hN, hmk⟩ := exists_isNetwork_mk_eq_networkWeight (X := X)
  -- Send `x` to the family of members of `𝒩` containing it.
  let f : X → Set 𝒩 := fun x => {M : 𝒩 | x ∈ (M : Set X)}
  have hf : Function.Injective f := by
    intro x y hxy
    by_contra hne
    -- `T₀`: some open set contains exactly one of `x`, `y`.
    obtain ⟨U, hU, h⟩ := (t0Space_iff_exists_open_exactly_one (X := X)).1 inferInstance x y hne
    -- Shrink that open set to a network member around the point it contains.
    have key : ∀ a b : X, ∀ W : Set X, IsOpen W → a ∈ W → b ∉ W → f a ≠ f b := by
      intro a b W hW ha hb hab
      obtain ⟨M, hM, haM, hMW⟩ := hN a W ⟨hW, ha⟩
      have hmem : (⟨M, hM⟩ : 𝒩) ∈ f a := haM
      rw [hab] at hmem
      exact hb (hMW hmem)
    rcases h with ⟨hx, hy⟩ | ⟨hy, hx⟩
    · exact key x y U hU hx hy hxy
    · exact key y x U hU hy hx hxy.symm
  calc Cardinal.mk X ≤ Cardinal.mk (Set 𝒩) := Cardinal.mk_le_of_injective hf
    _ = 2 ^ Cardinal.mk 𝒩 := Cardinal.mk_set
    _ = 2 ^ networkWeight X := by rw [hmk]

end Engelking

end I3_1_D_T0_cardinality_bound

section I3_1_D_nw_weaker_hypothesis

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.D.nw-weaker-hypothesis. The weight bound of corollary 3.1.20 still holds when
the hypothesis `w(A_s) ≤ m` on the covering sets is weakened to `nw(A_s) ≤ m`: if a compact space
is covered by indexed sets `A s` (`s ∈ S`), each of network weight at most `m`, where `m` is infinite
and `|S| ≤ m`, then the space has weight at most `m`. -/
theorem weight_le_of_isCover_subspace_networkWeight_le {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {S : Type u} (A : S → Set X) (hA : IsCover A)
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) (hS : Cardinal.mk S ≤ m)
    (hnw : ∀ s : S, networkWeight (A s) ≤ m) :
    weight X ≤ m := by
  classical
  -- Each piece `A s` has a network `N s` of cardinality at most `m`.
  have hN : ∀ s : S, ∃ N : Set (Set (A s)), IsNetwork N ∧ Cardinal.mk N ≤ m := by
    intro s
    obtain ⟨N, hNnet, hNcard⟩ := exists_isNetwork_mk_eq_networkWeight (X := A s)
    exact ⟨N, hNnet, by rw [hNcard]; exact hnw s⟩
  choose N hNnet hNcard using hN
  -- The images in `X` of all these network members form a network for `X`:
  -- a neighbourhood of `x` meets some `A s`, and the trace on `A s` is a neighbourhood there.
  let g : (Σ s : S, ↥(N s)) → Set X := fun p => Subtype.val '' p.2.1
  have hNet : IsNetwork (Set.range g) := by
    intro x U hU
    obtain ⟨s, hxs⟩ := isCover_iff_forall_exists.1 hA x
    have hV : IsNbhd (⟨x, hxs⟩ : A s) (Subtype.val ⁻¹' U : Set (A s)) :=
      ⟨hU.1.preimage continuous_subtypeVal, hU.2⟩
    obtain ⟨M, hMN, hxM, hsub⟩ := hNnet s ⟨x, hxs⟩ _ hV
    refine ⟨Subtype.val '' M, ⟨⟨s, ⟨M, hMN⟩⟩, rfl⟩, ⟨⟨x, hxs⟩, hxM, rfl⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hsub hy
  -- Count the network: at most `|S| · m = m`.
  have hcard : Cardinal.mk (Set.range g) ≤ m := by
    calc Cardinal.mk (Set.range g)
        ≤ Cardinal.mk (Σ s : S, ↥(N s)) := Cardinal.mk_range_le
      _ = Cardinal.sum (fun s : S => Cardinal.mk ↥(N s)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : S => m) := Cardinal.sum_le_sum _ _ (fun s => hNcard s)
      _ = Cardinal.mk S * m := Cardinal.sum_const' _ _
      _ ≤ m * m := by gcongr
      _ = m := Cardinal.mul_eq_self hm
  -- For compact spaces, network weight equals weight (book item 3.1.19).
  rw [← networkWeight_eq_weight_of_isCompactSpace hX]
  exact (networkWeight_le_mk hNet).trans hcard

end Engelking

end I3_1_D_nw_weaker_hypothesis

section I3_3_1

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a locally compact space is `T₁`. Take a point `y` in the closure of `{x}`, and a
neighbourhood `U` of `y` with compact Hausdorff closure. Then `x ∈ U`, and inside the closure of `U`
the point `y` lies in the closure of `{x}`, which is `{x}` there by `T₁`. -/
private theorem t1Space_of_isLocallyCompactSpace_I3_3_1 {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : T1Space X := by
  refine ⟨fun x => isClosed_of_closure_subset fun y hy => ?_⟩
  obtain ⟨U, ⟨hUo, hyU⟩, hK⟩ := h y
  obtain ⟨z, hzU, hzx⟩ := mem_closure_iff.1 hy U hUo hyU
  have hxz : z = x := hzx
  have hxU : x ∈ U := by
    rw [← hxz]
    exact hzU
  obtain ⟨hT2, hcpt⟩ := isCompactSpace_iff.1 hK
  have := hT2
  have := hcpt
  have hb : (⟨y, subset_closure hyU⟩ : closure U) ∈
      closure ({⟨x, subset_closure hxU⟩} : Set (closure U)) := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, image_singleton]
    exact hy
  have hba : (⟨y, subset_closure hyU⟩ : closure U) = ⟨x, subset_closure hxU⟩ := by
    have h1 : (⟨y, subset_closure hyU⟩ : closure U) ∈
        ({⟨x, subset_closure hxU⟩} : Set (closure U)) := by
      rwa [(isClosed_singleton (x := (⟨x, subset_closure hxU⟩ : closure U))).closure_eq] at hb
    exact h1
  show y = x
  exact congrArg Subtype.val hba

/-- Auxiliary: a locally compact space is completely regular. For `x ∉ F` closed, take a
neighbourhood `U` of `x` with compact Hausdorff closure `K`; in `K` the closed set
`F₀ = (K \ U) ∪ (K ∩ F)` misses `x`, so a function `f₁ : K → I` separates them. Extend `f₁` by
the constant `1` on `X \ U`; the two closed pieces `K` and `X \ U` agree on their overlap. -/
private theorem completelyRegular_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : CompletelyRegularSpace X := by
  classical
  refine ⟨fun x F hF hx => ?_⟩
  obtain ⟨U, ⟨hUo, hxU⟩, hK⟩ := h x
  obtain ⟨hT2, hcpt⟩ := isCompactSpace_iff.1 hK
  have := hT2
  have := hcpt
  have hF0 : IsClosed (Subtype.val ⁻¹' F ∪ Subtype.val ⁻¹' Uᶜ : Set (closure U)) :=
    (hF.preimage continuous_subtypeVal).union
      ((hUo.isClosed_compl).preimage continuous_subtypeVal)
  have hxF0 : (⟨x, subset_closure hxU⟩ : closure U) ∉
      (Subtype.val ⁻¹' F ∪ Subtype.val ⁻¹' Uᶜ : Set (closure U)) := by
    rintro (h1 | h1)
    · exact hx h1
    · exact h1 hxU
  obtain ⟨f1, hf1c, hf1x, hf1F⟩ :=
    CompletelyRegularSpace.completely_regular _ _ hF0 hxF0
  refine ⟨fun y => if hy : y ∈ closure U then f1 ⟨y, hy⟩ else 1, ?_, ?_, ?_⟩
  · have hK1 : ContinuousOn (fun y => if hy : y ∈ closure U then f1 ⟨y, hy⟩ else 1)
        (closure U) := by
      rw [continuousOn_iff_continuous_domRestrict]
      convert hf1c using 1
      funext y
      simp [y.2]
    have hK2 : ContinuousOn (fun y => if hy : y ∈ closure U then f1 ⟨y, hy⟩ else 1) Uᶜ := by
      refine ContinuousOn.congr (f := fun _ : X => (1 : unitInterval)) continuousOn_const
        fun y hy => ?_
      dsimp only
      by_cases hyK : y ∈ closure U
      · simp only [hyK, ↓reduceDIte]
        exact hf1F (show (⟨y, hyK⟩ : closure U) ∈
          (Subtype.val ⁻¹' F ∪ Subtype.val ⁻¹' Uᶜ : Set (closure U)) from Or.inr hy)
      · simp only [hyK, ↓reduceDIte]
    have hcover : closure U ∪ Uᶜ = univ := by
      refine eq_univ_of_forall fun y => ?_
      by_cases hy : y ∈ U
      · exact Or.inl (subset_closure hy)
      · exact Or.inr hy
    rw [← continuousOn_univ]
    rw [← hcover]
    exact ContinuousOn.union_of_isClosed hK1 hK2 isClosed_closure hUo.isClosed_compl
  · dsimp only
    simp only [subset_closure hxU, ↓reduceDIte]
    exact hf1x
  · intro y hy
    dsimp only
    by_cases hyK : y ∈ closure U
    · simp only [hyK, ↓reduceDIte]
      exact hf1F (show (⟨y, hyK⟩ : closure U) ∈
        (Subtype.val ⁻¹' F ∪ Subtype.val ⁻¹' Uᶜ : Set (closure U)) from Or.inl hy)
    · simp only [hyK, ↓reduceDIte, Pi.one_apply]

/-- Engelking 3.3.1. A locally compact space is a Tychonoff space (`T₁` and completely regular),
in the book's sense of `IsTychonoff`. -/
theorem isTychonoff_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : IsTychonoff X := by
  rw [isTychonoff_iff]
  exact ⟨t1Space_of_isLocallyCompactSpace_I3_3_1 h, completelyRegular_of_isLocallyCompactSpace h⟩

end Engelking

end I3_3_1

section I3_3_27

open Set Topology
namespace Engelking

universe u

/-- A locally compact space is Hausdorff. This is the Hausdorff part of the book's Tychonoff
theorem (3.3.1), read off from the `T₁` and completely regular parts. -/
private theorem t2Space_of_lc_27 {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : T2Space X := by
  obtain ⟨h1, h2⟩ := isTychonoff_iff.1 (isTychonoff_of_isLocallyCompactSpace h)
  have := h1
  have := h2
  infer_instance

/-- The product of two locally compact spaces is locally compact: a product of neighbourhoods
with compact closures has compact closure, since the closure of a product is the product of the
closures. -/
private theorem isLocallyCompactSpace_prod_27 {X : Type u} [TopologicalSpace X]
    {Z : Type u} [TopologicalSpace Z] (hX : IsLocallyCompactSpace X)
    (hZ : IsLocallyCompactSpace Z) : IsLocallyCompactSpace (X × Z) := by
  rintro ⟨x, z⟩
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hX x
  obtain ⟨V, ⟨hVo, hzV⟩, hd⟩ := hZ z
  have : T2Space X := t2Space_of_lc_27 hX
  have : T2Space Z := t2Space_of_lc_27 hZ
  have hcU : IsCompact (closure U) := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hc).2
  have hdV : IsCompact (closure V) := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hd).2
  refine ⟨U ×ˢ V, ⟨hUo.prod hVo, ⟨hxU, hzV⟩⟩, ?_⟩
  rw [closure_prod_eq]
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 (hcU.prod hdV)⟩

/-- Engelking 3.3.27. The Cartesian product of a locally compact space and a k-space is a k-space.
Write the k-space `Y` as the image of a locally compact `Z` under a quotient map `g`. By 3.3.17
the map `id × g : X × Z → X × Y` is a quotient map, and `X × Z` is locally compact. The Hausdorff
clause for `X × Y` follows from the Hausdorff property of `X` (3.3.1) and of `Y`. -/
theorem isKSpace_prod_of_isLocallyCompactSpace_isKSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsLocallyCompactSpace X) (hY : IsKSpace Y) :
    IsKSpace (X × Y) := by
  obtain ⟨hT2Y, Z, tZ, g, hZlc, hg⟩ := hY
  have : T2Space X := t2Space_of_lc_27 hX
  have : T2Space Y := hT2Y
  exact ⟨inferInstance, X × Z, inferInstance, Prod.map (id : X → X) g,
    isLocallyCompactSpace_prod_27 hX hZlc,
    isQuotientMapping_prodMap_id_of_isLocallyCompactSpace hX hg⟩

end Engelking

end I3_3_27

section I3_3_3

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.3. Corollary of 3.3.2. For a compact subspace `A` of a locally compact space `X`
and an open `V ⊇ A`, there is a continuous `f : X → I` with `f = 0` on `A`, `f = 1` off `V`, and
each sublevel set `f⁻¹([0, a])` compact for every `a < 1`. -/
theorem exists_continuous_unitInterval_zero_one_compact_preimage_Icc
    {X : Type u} [TopologicalSpace X] (hX : Engelking.IsLocallyCompactSpace X)
    {A V : Set X} (hA : Engelking.IsCompactSpace ↥A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ f : X → unitInterval, Continuous f ∧ (∀ x ∈ A, f x = 0) ∧
      (∀ x, x ∉ V → f x = 1) ∧
      ∀ a : ℝ, a < 1 → Engelking.IsCompactSpace ↥{x : X | (f x : ℝ) ∈ Set.Icc (0 : ℝ) a} := by
  classical
  -- A locally compact space is Tychonoff (3.3.1), hence Hausdorff and regular, and then
  -- Mathlib's locally compact notion applies.
  obtain ⟨hT1, hCR⟩ := isTychonoff_iff.1 (isTychonoff_of_isLocallyCompactSpace hX)
  have : RegularSpace X := inferInstance
  have : T2Space X := inferInstance
  have : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hX
  have hAc : IsCompact A := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hA).2
  -- A compact set `k` with `A ⊆ int k` and `k ⊆ V`.
  obtain ⟨k, -, -, hAk, hkV⟩ := exists_compact_closed_between hAc hV hAV
  -- Urysohn bump `g`: equal to `1` on `A`, `0` off `int k`, with compact support.
  have hdisj : Disjoint A (interior k)ᶜ :=
    Set.disjoint_left.2 fun x hxA hxn => hxn (hAk hxA)
  obtain ⟨g, hgA, hgt, hgc, hgI⟩ :=
    exists_continuous_one_zero_of_isCompact hAc isOpen_interior.isClosed_compl hdisj
  -- The function `f = 1 - g`.
  let f : X → unitInterval := fun x => ⟨1 - g x, ⟨sub_nonneg.2 (hgI x).2, by linarith [(hgI x).1]⟩⟩
  have hfc : Continuous f := Continuous.subtype_mk (continuous_const.sub g.continuous) _
  refine ⟨f, hfc, ?_, ?_, ?_⟩
  · intro x hx
    apply Subtype.ext
    have h1 : g x = 1 := by simpa using hgA hx
    show 1 - g x = 0
    rw [h1]; norm_num
  · intro x hx
    apply Subtype.ext
    have hxn : x ∈ (interior k)ᶜ := fun h => hx (hkV (interior_subset h))
    have h1 : g x = 0 := by simpa using hgt hxn
    show 1 - g x = 1
    rw [h1]; norm_num
  · intro a ha
    have hclosed : IsClosed {x : X | (f x : ℝ) ∈ Set.Icc (0 : ℝ) a} :=
      isClosed_Icc.preimage (continuous_subtypeVal.comp hfc)
    have hsub : {x : X | (f x : ℝ) ∈ Set.Icc (0 : ℝ) a} ⊆ tsupport g := by
      intro x hx
      have h2 : 1 - g x ≤ a := hx.2
      have hpos : g x ≠ 0 := by
        intro h0
        rw [h0] at h2
        linarith
      exact subset_tsupport _ (Function.mem_support.2 hpos)
    have hcpt : IsCompact {x : X | (f x : ℝ) ∈ Set.Icc (0 : ℝ) a} :=
      IsCompact.of_isClosed_subset hgc.isCompact hclosed hsub
    exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcpt⟩

end Engelking

end I3_3_3

section I3_3_D_remark_3_3_5

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.5.11 (cited from a later section, not proved here). For every non-compact locally
compact space `X`, the weight of its Alexandroff compactification (the one-point compactification
`OnePoint X`, as in `Engelking.alexandroff`) equals the weight of `X`. No separation axiom is
assumed on `X` beyond what `IsLocallyCompactSpace` already gives. -/
def Cited.weight_onePoint_eq_weight : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsLocallyCompactSpace X →
    ¬ IsCompactSpace X → weight (OnePoint X) = weight X

/-- A locally compact space is Hausdorff: a point `y` outside the closure of a neighbourhood `U` of
`x` is cut off by `U` and `(closure U)ᶜ`; a point `y` inside the closure is separated from `x`
inside the compact Hausdorff set `closure U`, and the separating sets restrict to open sets of `X`
that are disjoint. -/
private theorem t2Space_of_isLocallyCompactSpace_aux_I3_3_D_remark_3_3_5 {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) : T2Space X := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hX x
  by_cases hy : y ∈ closure U
  · have hT2 : T2Space ↥(closure U) := (isCompactSpace_iff.1 hc).1
    have hne : (⟨x, subset_closure hxU⟩ : ↥(closure U)) ≠ ⟨y, hy⟩ := by
      intro h
      exact hxy (congrArg Subtype.val h)
    obtain ⟨v1, v2, hv1, hv2, h1, h2, hd⟩ := t2_separation hne
    obtain ⟨W1, hW1, rfl⟩ := isOpen_induced_iff.1 hv1
    obtain ⟨W2, hW2, rfl⟩ := isOpen_induced_iff.1 hv2
    refine ⟨W1 ∩ U, W2, hW1.inter hUo, hW2, ⟨h1, hxU⟩, h2, ?_⟩
    refine Set.disjoint_left.2 fun a ha hb => ?_
    have hmem : a ∈ closure U := subset_closure ha.2
    exact Set.disjoint_left.1 hd
      (show (⟨a, hmem⟩ : ↥(closure U)) ∈ Subtype.val ⁻¹' W1 from ha.1)
      (show (⟨a, hmem⟩ : ↥(closure U)) ∈ Subtype.val ⁻¹' W2 from hb)
  · refine ⟨U, (closure U)ᶜ, hUo, isClosed_closure.isOpen_compl, hxU, hy, ?_⟩
    exact Set.disjoint_left.2 fun a ha hb => hb (subset_closure ha)

/-- A Hausdorff space of finite weight is finite: the map sending a point to the family of basic
sets containing it is injective into the power set of a finite base. -/
private theorem finite_of_weight_lt_aleph0_aux_I3_3_D_remark_3_3_5 {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : weight X < Cardinal.aleph0) : Finite X := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  have hBfin : B.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (hcard ▸ h)
  have : Finite B := hBfin.to_subtype
  refine Finite.of_injective (fun x : X => ({U : B | x ∈ (U : Set X)} : Set B)) ?_
  intro x y hxy
  by_contra hne
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := t2_separation hne
  obtain ⟨V, hV, hxV, hVu⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x u ⟨hu, hxu⟩
  have hmem : (⟨V, hV⟩ : B) ∈ ({U : B | x ∈ (U : Set X)} : Set B) := hxV
  dsimp only at hxy
  rw [hxy] at hmem
  have hyV : y ∈ V := hmem
  exact Set.disjoint_left.1 huv (hVu hyV) hyv

/-- Engelking 3.3.D.remark-3.3.5. The result that `nw(X) = w(X)` for locally compact spaces
(3.3.5) follows from two results: the equality `nw = w` for compact spaces (3.1.19), taken as the
hypothesis `h31`, and the weight of the Alexandroff compactification (3.5.11), taken as the cited
hypothesis `h35`. Neither hypothesis is assumed on `X` itself beyond local compactness. -/
theorem networkWeight_eq_weight_of_isLocallyCompactSpace_of_compact_and_alexandroff
    (h31 : ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → networkWeight Y = weight Y)
    (h35 : Cited.weight_onePoint_eq_weight.{u})
    (X : Type u) [TopologicalSpace X] (hX : IsLocallyCompactSpace X) :
    networkWeight X = weight X := by
  by_cases hc : IsCompactSpace X
  · exact h31 X hc
  have hT2 : T2Space X := t2Space_of_isLocallyCompactSpace_aux_I3_3_D_remark_3_3_5 hX
  have := hT2
  have hLC : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hX
  have hYc : IsCompactSpace (OnePoint X) := isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hw : weight (OnePoint X) = weight X := h35 X hX hc
  have hYnw : networkWeight (OnePoint X) = weight (OnePoint X) := h31 (OnePoint X) hYc
  obtain ⟨𝒩, h𝒩, hcard⟩ := exists_isNetwork_mk_eq_networkWeight (X := X)
  -- The images of the members of a network of `X`, together with the singleton `{∞}`, form a
  -- network of the one-point compactification.
  have hnet : IsNetwork ((fun N : Set X => ((↑) : X → OnePoint X) '' N) '' 𝒩 ∪
      ({{(OnePoint.infty : OnePoint X)}} : Set (Set (OnePoint X)))) := by
    intro z U hU
    induction z using OnePoint.rec with
    | infty =>
      exact ⟨{OnePoint.infty}, Or.inr (mem_singleton _), mem_singleton _,
        singleton_subset_iff.2 hU.2⟩
    | coe x =>
      have hVo : IsOpen ((↑) ⁻¹' U : Set X) := IsOpen.preimage OnePoint.continuous_coe hU.1
      have hxV : x ∈ ((↑) ⁻¹' U : Set X) := hU.2
      obtain ⟨M, hM𝒩, hxM, hMV⟩ := h𝒩 x _ ⟨hVo, hxV⟩
      exact ⟨((↑) : X → OnePoint X) '' M, Or.inl ⟨M, hM𝒩, rfl⟩,
        Set.mem_image_of_mem _ hxM, Set.image_subset_iff.2 hMV⟩
  have hcount : Cardinal.mk ↥
      ((fun N : Set X => ((↑) : X → OnePoint X) '' N) '' 𝒩 ∪
        ({{(OnePoint.infty : OnePoint X)}} : Set (Set (OnePoint X))))
        ≤ Cardinal.mk 𝒩 + 1 := by
    refine (Cardinal.mk_union_le _ _).trans (add_le_add Cardinal.mk_image_le ?_)
    exact (Cardinal.mk_singleton _).le
  have hle : weight X ≤ networkWeight X + 1 := by
    calc weight X = weight (OnePoint X) := hw.symm
      _ = networkWeight (OnePoint X) := hYnw.symm
      _ ≤ Cardinal.mk _ := networkWeight_le_mk hnet
      _ ≤ Cardinal.mk 𝒩 + 1 := hcount
      _ = networkWeight X + 1 := by rw [hcard]
  refine le_antisymm networkWeight_le_weight ?_
  by_cases hκ : Cardinal.aleph0 ≤ networkWeight X
  · calc weight X ≤ networkWeight X + 1 := hle
      _ = networkWeight X := Cardinal.add_one_eq hκ
  · exfalso
    have hlt : networkWeight X < Cardinal.aleph0 := lt_of_not_ge hκ
    have hw_lt : weight X < Cardinal.aleph0 :=
      lt_of_le_of_lt hle (Cardinal.add_lt_aleph0 hlt Cardinal.one_lt_aleph0)
    have := finite_of_weight_lt_aleph0_aux_I3_3_D_remark_3_3_5 hw_lt
    exact hc (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)

end Engelking

end I3_3_D_remark_3_3_5

section I3_4_3

open Set Topology
namespace Engelking

universe u

/-- Helper: if `x` lies in an open set `U` whose closure is a compact space (Engelking's sense) and
`O` is an open neighbourhood of `x`, then there is a compact set `C ⊆ O` with `x` in its interior.
The point is that the compact closure, being Hausdorff, supplies a compact neighbourhood of `x`
inside the open set `U ∩ O`. -/
private theorem exists_compact_nhd_inside {X : Type u} [TopologicalSpace X] {x : X} {U O : Set X}
    (hU : IsOpen U) (hxU : x ∈ U) (hO : IsOpen O) (hxO : x ∈ O)
    (hK : Engelking.IsCompactSpace (closure U)) :
    ∃ C : Set X, IsCompact C ∧ C ⊆ O ∧ x ∈ interior C := by
  rw [Engelking.isCompactSpace_iff] at hK
  obtain ⟨_, _⟩ := hK
  let x' : closure U := ⟨x, subset_closure hxU⟩
  have hSopen : IsOpen (Subtype.val ⁻¹' (U ∩ O) : Set (closure U)) :=
    continuous_subtypeVal.isOpen_preimage _ (hU.inter hO)
  have hx'S : x' ∈ (Subtype.val ⁻¹' (U ∩ O) : Set (closure U)) := ⟨hxU, hxO⟩
  obtain ⟨s, hsnhd, hsS, hsc⟩ := local_compact_nhds (hSopen.mem_nhds hx'S)
  obtain ⟨V, hVs, hVo, hx'V⟩ := mem_nhds_iff.1 hsnhd
  obtain ⟨G, hG, rfl⟩ := isOpen_induced_iff.1 hVo
  refine ⟨Subtype.val '' s, hsc.image continuous_subtypeVal, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact (hsS hp).2
  · rw [mem_interior]
    refine ⟨G ∩ U, ?_, hG.inter hU, ⟨hx'V, hxU⟩⟩
    rintro y ⟨hyG, hyU⟩
    exact ⟨⟨y, subset_closure hyU⟩,
      hVs (show (⟨y, subset_closure hyU⟩ : closure U) ∈ Subtype.val ⁻¹' G from hyG), rfl⟩

/-- Engelking 3.4.3. If `X` is locally compact, then for every space `Y` the compact-open topology
on `Y^X = C(X, Y)` is acceptable, i.e. both proper and admissible in the book's sense. -/
theorem isAcceptableTopology_compactOpen_of_isLocallyCompactSpace
    (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (hX : IsLocallyCompactSpace X) :
    IsAcceptableTopology (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) := by
  refine ⟨isProperTopology_compactOpen X Y, ?_⟩
  -- Admissibility, as in the book's argument via evaluation: a point `(z₀, x₀)` and an open `W`
  -- containing `g z₀ x₀` are handled by a compact neighbourhood `C` of `x₀` mapped into `W`.
  intro Z _ g hg
  rw [continuous_iff_continuousAt]
  rintro ⟨z₀, x₀⟩
  refine tendsto_nhds.2 fun W hW hmem => ?_
  obtain ⟨U, ⟨hUo, hx₀U⟩, hK⟩ := hX x₀
  obtain ⟨C, hCc, hCO, hx₀C⟩ :=
    exists_compact_nhd_inside hUo hx₀U ((g z₀).continuous.isOpen_preimage W hW) hmem hK
  have hM : IsOpen {f : C(X, Y) | Set.MapsTo f C W} :=
    ContinuousMap.isOpen_setOfPred_mapsTo hCc hW
  have hgM : g z₀ ∈ {f : C(X, Y) | Set.MapsTo f C W} := fun x hx => hCO hx
  have h1 : {z | g z ∈ {f : C(X, Y) | Set.MapsTo f C W}} ∈ 𝓝 z₀ :=
    hg.continuousAt.eventually_mem (hM.mem_nhds hgM)
  have h2 : {z | g z ∈ {f : C(X, Y) | Set.MapsTo f C W}} ×ˢ interior C ∈ 𝓝 (z₀, x₀) := by
    rw [nhds_prod_eq]
    exact Filter.prod_mem_prod h1 (isOpen_interior.mem_nhds hx₀C)
  filter_upwards [h2] with p hp
  exact hp.1 (interior_subset hp.2)

end Engelking

end I3_4_3

section I3_4_6

open Set Topology
namespace Engelking

universe u

/-- Key step of the book's argument: for `f ∈ M(C, U)` with `C` compact and `U` open, there is a finite
family `G` of sets of the form `M(K, V)` with `K` compact and `V ∈ P` such that `f ∈ ⋂ G ⊂ M(C, U)`. -/
private theorem exists_finite_Mset_inter {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] {P : Set (Set Y)} (hP : IsSubbase P) {C : Set X} {U : Set Y}
    (hC : IsCompact C) (hU : IsOpen U) (f : C(X, Y)) (hf : f ∈ Mset C U) :
    ∃ G : Set (Set C(X, Y)),
      G ⊆ {S | ∃ (C' : Set X) (U' : Set Y), IsCompact C' ∧ U' ∈ P ∧ S = Mset C' U'} ∧
      G.Finite ∧ f ∈ ⋂₀ G ∧ ⋂₀ G ⊆ Mset C U := by
  have hPI : (∀ U ∈ P, IsOpen U) ∧ IsBase (finiteIntersections P) := hP
  -- For each point `x`, a finite intersection of members of `P` around `f x`, lying in `U` when `x ∈ C`.
  have hloc : ∀ x : X, ∃ F : Finset (Set Y), (↑F : Set (Set Y)) ⊆ P ∧
      (x ∈ C → f x ∈ ⋂₀ (↑F : Set (Set Y)) ∧ ⋂₀ (↑F : Set (Set Y)) ⊆ U) := by
    intro x
    by_cases hx : x ∈ C
    · obtain ⟨B, hB, hfxB, hBU⟩ :=
        (isBase_iff_isTopologicalBasis.1 hPI.2).exists_subset_of_mem_open
          ((mem_Mset_iff.1 hf) x hx) hU
      obtain ⟨F, -, hFP, rfl⟩ := hB
      exact ⟨F, hFP, fun _ => ⟨hfxB, hBU⟩⟩
    · exact ⟨∅, by simp, fun h => absurd h hx⟩
  choose F hFP hFx using hloc
  -- The sets `f⁻¹(⋂ F x)` are open and cover `C`.
  have hOo : ∀ x : X, IsOpen (f ⁻¹' (⋂₀ (↑(F x) : Set (Set Y)))) := fun x =>
    f.continuous.isOpen_preimage _ ((F x).finite_toSet.isOpen_sInter fun V hV => hPI.1 V (hFP x hV))
  have hcov : C ⊆ ⋃ c : C, f ⁻¹' (⋂₀ (↑(F c.1) : Set (Set Y))) := fun y hy =>
    Set.mem_iUnion.2 ⟨⟨y, hy⟩, (hFx y hy).1⟩
  -- Finite subcover, then a compact cover `K c ⊆ f⁻¹(⋂ F c)` of `C`.
  obtain ⟨t, htC⟩ := hC.elim_finite_subcover (fun c : C => f ⁻¹' (⋂₀ (↑(F c.1) : Set (Set Y))))
    (fun c => hOo c.1) hcov
  obtain ⟨K, hKc, hKO, hKeq⟩ := hC.finite_compact_cover t
    (fun c : C => f ⁻¹' (⋂₀ (↑(F c.1) : Set (Set Y)))) (fun c _ => hOo c.1) htC
  refine ⟨⋃ c ∈ t, (fun V : Set Y => Mset (K c) V) '' (↑(F c.1) : Set (Set Y)), ?_, ?_, ?_, ?_⟩
  · intro S hS
    obtain ⟨c, hc, V, hV, rfl⟩ := Set.mem_iUnion₂.1 hS
    exact ⟨K c, V, hKc c, hFP c.1 hV, rfl⟩
  · exact Set.Finite.biUnion t.finite_toSet fun c _ => (F c.1).finite_toSet.image _
  · refine Set.mem_sInter.2 fun S hS => ?_
    obtain ⟨c, hc, V, hV, rfl⟩ := Set.mem_iUnion₂.1 hS
    refine mem_Mset_iff.2 fun y hy => ?_
    have hfy : f y ∈ ⋂₀ (↑(F c.1) : Set (Set Y)) := hKO c hy
    exact Set.mem_sInter.1 hfy V hV
  · intro g hg
    refine mem_Mset_iff.2 fun y hy => ?_
    rw [hKeq] at hy
    obtain ⟨c, hc, hyK⟩ := Set.mem_iUnion₂.1 hy
    have hgV : g y ∈ ⋂₀ (↑(F c.1) : Set (Set Y)) := Set.mem_sInter.2 fun V hV => by
      have hgmem : g ∈ Mset (K c) V :=
        Set.mem_sInter.1 hg (Mset (K c) V) (Set.mem_iUnion₂.2 ⟨c, hc, V, hV, rfl⟩)
      exact mem_Mset_iff.1 hgmem y hyK
    exact (hFx c.1 c.2).2 hgV

/-- Engelking 3.4.6. If `P` is a subbase of a space `Y`, then the sets `M(C, U)`, with `C` a compact
subset of `X` and `U ∈ P`, form a subbase of the space `Y^X = C(X, Y)` carrying the compact-open
topology. -/
theorem isSubbase_Mset_compact_open (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] [Nonempty Y] (P : Set (Set Y)) (hP : IsSubbase P) :
    IsSubbase {S : Set C(X, Y) | ∃ (C : Set X) (U : Set Y), IsCompact C ∧ U ∈ P ∧ S = Mset C U} := by
  have hPI : (∀ U ∈ P, IsOpen U) ∧ IsBase (finiteIntersections P) := hP
  have hPo : ∀ U ∈ P, IsOpen U := hPI.1
  have hcovP : ⋃₀ P = univ := (isSubbase_iff.1 hP).2.2
  -- Key step: each `M(C, U)` with `U` open is open in the topology generated by the family.
  have key : ∀ (C : Set X) (U : Set Y), IsCompact C → IsOpen U →
      IsOpen[TopologicalSpace.generateFrom
        {S : Set C(X, Y) | ∃ (C : Set X) (U : Set Y), IsCompact C ∧ U ∈ P ∧ S = Mset C U}] (Mset C U) := by
    intro C U hC hU
    refine @isOpen_iff_forall_mem_open C(X, Y) (TopologicalSpace.generateFrom _) _ |>.2
      fun f hf => ?_
    obtain ⟨G, hGQ, hGfin, hfG, hGsub⟩ := exists_finite_Mset_inter hP hC hU f hf
    exact ⟨⋂₀ G, hGsub,
      @Set.Finite.isOpen_sInter _ (TopologicalSpace.generateFrom _) _ hGfin
        (fun S hS => TopologicalSpace.isOpen_generateFrom_of_mem (hGQ hS)),
      hfG⟩
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨U0, hU0, -⟩ := Set.mem_sUnion.1 (show y ∈ ⋃₀ P by rw [hcovP]; exact mem_univ y)
  refine isSubbase_iff.2 ⟨?_, ?_, ?_⟩
  · rintro S ⟨C, U, hC, hU, rfl⟩
    exact isOpen_Mset_of_compact hC (hPo U hU)
  · apply le_antisymm
    · change (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) ≤ _
      refine TopologicalSpace.le_generateFrom_iff_subset_isOpen.2 ?_
      rintro S ⟨C, U, hC, hU, rfl⟩
      exact isOpen_Mset_of_compact hC (hPo U hU)
    · change TopologicalSpace.generateFrom _ ≤ (ContinuousMap.compactOpen : TopologicalSpace C(X, Y))
      rw [compactOpen_eq_generateFrom_Mset]
      refine TopologicalSpace.le_generateFrom_iff_subset_isOpen.2 ?_
      rintro S ⟨C, U, hC, hU, rfl⟩
      exact key C U hC hU
  · refine eq_univ_of_forall fun f => Set.mem_sUnion.2
      ⟨Mset ∅ U0, ⟨∅, U0, isCompact_empty, hU0, rfl⟩, ?_⟩
    exact mem_Mset_iff.2 fun x hx => absurd hx (Set.notMem_empty x)

end Engelking

end I3_4_6

section I3_4_7

open Set Topology
namespace Engelking

universe u

/-- A finite open cover of a compact set in a Hausdorff space can be shrunk to compact pieces. -/
private lemma shrink_of_isCompact {E ι : Type u} [TopologicalSpace E] [T2Space E] {K : Set E}
    (hK : IsCompact K) (t : Finset ι) (u : ι → Set E) (hu : ∀ i, IsOpen (u i))
    (hcov : K ⊆ ⋃ i ∈ t, u i) :
    ∃ C : ι → Set E, (∀ i, IsCompact (C i)) ∧ (∀ i, C i ⊆ u i) ∧ K ⊆ ⋃ i ∈ t, C i := by
  classical
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let w : t → Set K := fun i => Subtype.val ⁻¹' u i
  have hw : ∀ i, IsOpen (w i) := fun i => continuous_subtypeVal.isOpen_preimage _ (hu i)
  have hcov' : (univ : Set K) ⊆ ⋃ i, w i := by
    rintro x -
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 (hcov x.2)
    exact mem_iUnion.2 ⟨⟨i, hi⟩, hx⟩
  obtain ⟨v, hvcov, hvclosed, hvsub⟩ :=
    exists_subset_iUnion_closed_subset isClosed_univ hw (fun _ _ => Set.toFinite _) hcov'
  refine ⟨fun i => if h : i ∈ t then Subtype.val '' v ⟨i, h⟩ else ∅, ?_, ?_, ?_⟩
  · intro i
    by_cases h : i ∈ t
    · simp only [h, ↓reduceDIte]
      exact ((hvclosed _).isCompact).image continuous_subtypeVal
    · simp only [h, ↓reduceDIte]
      exact isCompact_empty
  · intro i
    by_cases h : i ∈ t
    · simp only [h, ↓reduceDIte]
      rintro _ ⟨y, hy, rfl⟩
      exact hvsub ⟨i, h⟩ hy
    · simp only [h, ↓reduceDIte]
      exact empty_subset _
  · intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hvcov (mem_univ (⟨x, hx⟩ : K)))
    refine mem_iUnion₂.2 ⟨i.1, i.2, ?_⟩
    simp only [i.2, ↓reduceDIte]
    exact ⟨⟨x, hx⟩, hi, rfl⟩

/-- Near a point of `{f | MapsTo f K U}`, the curried preimages of finitely many compact-open
basic sets give an open set inside `M(K, U)`. -/
private lemma exists_nbhd_curry_preimage {X Y Z : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [TopologicalSpace Z] [T2Space X] [T2Space Z] {K : Set (Z × X)}
    (hK : IsCompact K) {U : Set Y} (hU : IsOpen U) (f : C(Z × X, Y)) (hf : MapsTo f K U) :
    ∃ O : Set C(Z, C(X, Y)), IsOpen O ∧ f ∈ ContinuousMap.curry ⁻¹' O ∧
      ContinuousMap.curry ⁻¹' O ⊆ {g : C(Z × X, Y) | MapsTo g K U} := by
  classical
  have hOf : IsOpen (f ⁻¹' U) := f.continuous.isOpen_preimage U hU
  have hr : ∀ q : K, ∃ a : Set Z, ∃ b : Set X, IsOpen a ∧ IsOpen b ∧ (q : Z × X).1 ∈ a ∧
      (q : Z × X).2 ∈ b ∧ a ×ˢ b ⊆ f ⁻¹' U := by
    rintro ⟨q, hq⟩
    exact isOpen_prod_iff.1 hOf q.1 q.2 (hf hq)
  choose a b ha hb hqa hqb hsub using hr
  have hcov : K ⊆ ⋃ q : K, a q ×ˢ b q := fun p hp =>
    mem_iUnion.2 ⟨⟨p, hp⟩, hqa ⟨p, hp⟩, hqb ⟨p, hp⟩⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun q : K => a q ×ˢ b q)
    (fun q => (ha q).prod (hb q)) hcov
  obtain ⟨C, hCc, hCsub, hCcov⟩ := shrink_of_isCompact hK t (fun q : K => a q ×ˢ b q)
    (fun q => (ha q).prod (hb q)) ht
  have hOpenM : ∀ (A' : Set Z) (B' : Set X), IsCompact A' → IsCompact B' →
      IsOpen {g : C(Z, C(X, Y)) | ∀ z ∈ A', ∀ x ∈ B', g z x ∈ U} := by
    intro A' B' hA' hB'
    have hset : {g : C(Z, C(X, Y)) | ∀ z ∈ A', ∀ x ∈ B', g z x ∈ U} =
        {g : C(Z, C(X, Y)) | MapsTo g A' {h : C(X, Y) | MapsTo h B' U}} := rfl
    rw [hset]
    exact ContinuousMap.isOpen_setOfPred_mapsTo hA' (ContinuousMap.isOpen_setOfPred_mapsTo hB' hU)
  refine ⟨⋂ q ∈ t, {g : C(Z, C(X, Y)) | ∀ z ∈ Prod.fst '' C q, ∀ x ∈ Prod.snd '' C q,
    g z x ∈ U}, ?_, ?_, ?_⟩
  · exact isOpen_biInter_finset fun q _ =>
      hOpenM _ _ ((hCc q).image continuous_fst) ((hCc q).image continuous_snd)
  · rw [Set.mem_preimage]
    refine mem_iInter₂.2 fun q hq => ?_
    rintro z ⟨p, hp, rfl⟩ x ⟨p', hp', rfl⟩
    exact hsub q (mk_mem_prod (hCsub q hp).1 (hCsub q hp').2)
  · intro g hg
    show MapsTo g K U
    intro p hp
    obtain ⟨q, hq, hpq⟩ := mem_iUnion₂.1 (hCcov hp)
    have hg' := mem_iInter₂.1 (show ContinuousMap.curry g ∈ _ from hg) q hq
    have := hg' p.1 ⟨p, hpq, rfl⟩ p.2 ⟨p, hpq, rfl⟩
    simpa using this

/-- Every open set of a space topologised by a family `G` is, around each of its points, an
intersection of finitely many members of `G`. -/
private lemma exists_finite_sInter {W : Type u} {t : TopologicalSpace W} {G : Set (Set W)}
    (h : t = TopologicalSpace.generateFrom G) {V : Set W} (hV : IsOpen[t] V) {y : W}
    (hy : y ∈ V) :
    ∃ F : Finset (Set W), (↑F : Set (Set W)) ⊆ G ∧ y ∈ ⋂₀ (↑F : Set (Set W)) ∧
      ⋂₀ (↑F : Set (Set W)) ⊆ V := by
  obtain ⟨u, ⟨s, ⟨hsfin, hssub⟩, rfl⟩, hyu, huV⟩ :=
    (TopologicalSpace.isTopologicalBasis_of_subbasis h).exists_subset_of_mem_open hy hV
  refine ⟨hsfin.toFinset, ?_, ?_, ?_⟩
  · simpa using hssub
  · simpa using hyu
  · simpa using huV

private lemma gens_spec {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {Q : Set C(X, Y)}
    (hQ : Q ∈ image2 (fun (K : Set X) (U : Set Y) => {f : C(X, Y) | MapsTo f K U})
      {K | IsCompact K} {U | IsOpen U}) :
    ∃ (B : Set X) (U : Set Y), IsCompact B ∧ IsOpen U ∧ Q = {f : C(X, Y) | MapsTo f B U} := by
  obtain ⟨B, hB, U', hU', rfl⟩ := hQ
  exact ⟨B, U', hB, hU', rfl⟩

/-- Continuity of the exponential map, from the subbase description of the compact-open topology
on `C(X, Y)`. -/
private lemma continuous_curry_aux {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] [T2Space Z] {G : Set (Set C(X, Y))}
    (hG : (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) = TopologicalSpace.generateFrom G)
    (hGs : ∀ Q ∈ G, ∃ (B : Set X) (U : Set Y), IsCompact B ∧ IsOpen U ∧
      Q = {f : C(X, Y) | MapsTo f B U}) :
    Continuous (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
  classical
  have hQopen : ∀ Q ∈ G, IsOpen Q := by
    intro Q hQ
    rw [hG]
    exact TopologicalSpace.isOpen_generateFrom_of_mem hQ
  have hopenQ : ∀ (a : Set Z) (Q : Set C(X, Y)), IsCompact a → Q ∈ G →
      IsOpen {f : C(Z × X, Y) | MapsTo (ContinuousMap.curry f) a Q} := by
    intro a Q ha hQ
    obtain ⟨B, U, hB, hU, rfl⟩ := hGs Q hQ
    have hset : {f : C(Z × X, Y) | MapsTo (ContinuousMap.curry f) a {h : C(X, Y) | MapsTo h B U}} =
        {f : C(Z × X, Y) | MapsTo f (a ×ˢ B) U} := by
      ext f
      exact ⟨fun h p hp => h hp.1 hp.2, fun h z hz x hx => h (mk_mem_prod hz hx)⟩
    rw [hset]
    exact ContinuousMap.isOpen_setOfPred_mapsTo (ha.prod hB) hU
  refine ContinuousMap.continuous_compactOpen.2 fun A hA V hV => ?_
  rw [isOpen_iff_forall_mem_open]
  intro f0 hf0
  have hf0' : MapsTo (ContinuousMap.curry f0) A V := hf0
  have hloc : ∀ a : A, ∃ F : Finset (Set C(X, Y)), (↑F : Set (Set C(X, Y))) ⊆ G ∧
      ContinuousMap.curry f0 a ∈ ⋂₀ (↑F : Set (Set C(X, Y))) ∧
      ⋂₀ (↑F : Set (Set C(X, Y))) ⊆ V := fun a =>
    exists_finite_sInter hG hV (hf0' a.2)
  choose F hF1 hF2 hF3 using hloc
  have hsopen : ∀ a : A, IsOpen (ContinuousMap.curry f0 ⁻¹' ⋂₀ (↑(F a) : Set (Set C(X, Y)))) := by
    intro a
    refine (ContinuousMap.curry f0).continuous.isOpen_preimage _ ?_
    exact (F a).finite_toSet.isOpen_sInter fun Q hQ => hQopen Q (hF1 a hQ)
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover
    (fun a : A => ContinuousMap.curry f0 ⁻¹' ⋂₀ (↑(F a) : Set (Set C(X, Y)))) hsopen
    (fun z hz => mem_iUnion.2 ⟨⟨z, hz⟩, hF2 ⟨z, hz⟩⟩)
  obtain ⟨C, hCc, hCsub, hCcov⟩ := shrink_of_isCompact hA t
    (fun a : A => ContinuousMap.curry f0 ⁻¹' ⋂₀ (↑(F a) : Set (Set C(X, Y)))) hsopen ht
  refine ⟨⋂ a ∈ t, ⋂ Q ∈ F a, {f : C(Z × X, Y) | MapsTo (ContinuousMap.curry f) (C a) Q},
    ?_, ?_, ?_⟩
  · intro f hf
    show MapsTo (ContinuousMap.curry f) A V
    intro z hz
    obtain ⟨a, ha, hza⟩ := mem_iUnion₂.1 (hCcov hz)
    have hm : ∀ Q ∈ F a, ContinuousMap.curry f z ∈ Q := fun Q hQ => by
      have hm' : MapsTo (ContinuousMap.curry f) (C a) Q :=
        mem_iInter₂.1 (mem_iInter₂.1 hf a ha) Q hQ
      exact hm' hza
    exact hF3 a (Set.mem_sInter.2 fun Q hQ => hm Q hQ)
  · apply isOpen_biInter_finset
    intro a _
    apply isOpen_biInter_finset
    intro Q hQ
    exact hopenQ (C a) Q (hCc a) (hF1 a hQ)
  · refine mem_iInter₂.2 fun a ha => mem_iInter₂.2 fun Q hQ => ?_
    show MapsTo (ContinuousMap.curry f0) (C a) Q
    intro z hz
    have h1 : ContinuousMap.curry f0 z ∈ ⋂₀ (↑(F a) : Set (Set C(X, Y))) := hCsub a hz
    exact Set.mem_sInter.1 h1 Q hQ

/-- Engelking 3.4.7. For Hausdorff spaces `X` and `Z` and an arbitrary space `Y`, the exponential
mapping `Λ` (Mathlib's `ContinuousMap.curry`), sending a continuous map on `Z × X` to the family of its
slices, is a homeomorphic embedding of `Y^(Z × X)` into `(Y^X)^Z`, with the compact-open topologies. -/
theorem isEmbedding_curry_compactOpen {X Z Y : Type u} [TopologicalSpace X] [TopologicalSpace Z]
    [TopologicalSpace Y] [T2Space X] [T2Space Z] :
    Topology.IsEmbedding (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
  have hcont : Continuous (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) :=
    continuous_curry_aux ContinuousMap.compactOpen_eq (fun Q hQ => gens_spec hQ)
  have hle : (ContinuousMap.compactOpen : TopologicalSpace C(Z × X, Y)) ≤
      TopologicalSpace.induced (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y)))
        (ContinuousMap.compactOpen : TopologicalSpace C(Z, C(X, Y))) :=
    continuous_iff_le_induced.1 hcont
  have hge : TopologicalSpace.induced (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y)))
        (ContinuousMap.compactOpen : TopologicalSpace C(Z, C(X, Y))) ≤
      (ContinuousMap.compactOpen : TopologicalSpace C(Z × X, Y)) := by
    refine le_generateFrom ?_
    rintro _ ⟨K, hK, U, hU, rfl⟩
    refine (@isOpen_iff_forall_mem_open _
      (TopologicalSpace.induced (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y)))
        (ContinuousMap.compactOpen : TopologicalSpace C(Z, C(X, Y)))) _).2 ?_
    intro f hf
    obtain ⟨O, hO, hfO, hOsub⟩ := exists_nbhd_curry_preimage hK hU f hf
    exact ⟨ContinuousMap.curry ⁻¹' O, hOsub, isOpen_induced hO, hfO⟩
  have heq := le_antisymm hle hge
  have hind : Topology.IsInducing (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
    constructor
    exact heq
  have hinj : Function.Injective (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
    intro f g h
    refine ContinuousMap.ext fun p => ?_
    have h2 := DFunLike.congr_fun (DFunLike.congr_fun h p.1) p.2
    simpa using h2
  exact ⟨hind, hinj⟩

end Engelking

end I3_4_7

section I3_4_9

open Set Topology
namespace Engelking

universe u

/-- If `Z × X` is a `k`-space, then every continuous map `g : Z → C(X, Y)` is the exponential
image of a continuous map on `Z × X`. The map `(z, x) ↦ g z x` is continuous: by 3.3.21 it
suffices to check its restriction to each compact `C`, and such a restriction lives on
`Z × X₀` with `X₀` the (compact) projection of `C` to `X`, where it is the uncurrying of a
continuous family of maps. -/
private lemma curry_surjective_of_isKSpace {Z X Y : Type u} [TopologicalSpace Z]
    [TopologicalSpace X] [TopologicalSpace Y] (hZX : IsKSpace (Z × X)) :
    Function.Surjective (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
  intro g
  let f : Z × X → Y := fun p => g p.1 p.2
  have hf : Continuous f := by
    rcases isEmpty_or_nonempty Z with hZe | hZn
    · exact _root_.continuous_of_discreteTopology
    obtain ⟨z0⟩ := hZn
    have hT2 : T2Space (Z × X) := hZX.1
    have hT2X : T2Space X := (isEmbedding_prodMkRight z0).t2Space
    rw [continuous_iff_forall_compact_restrict_continuous hZX]
    intro C hC
    obtain ⟨-, hC'⟩ := hC
    have hCc : IsCompact C := isCompact_iff_compactSpace.2 hC'
    have hX0c : IsCompact (Prod.snd '' C) := hCc.image continuous_snd
    have : CompactSpace (Prod.snd '' C : Set X) := isCompact_iff_compactSpace.1 hX0c
    let G : C(Z, C((Prod.snd '' C : Set X), Y)) :=
      ⟨fun z => (g z).restrict (Prod.snd '' C),
        (ContinuousMap.continuous_restrict (Prod.snd '' C)).comp g.continuous⟩
    have hG := ContinuousMap.continuous_uncurry_of_continuous G
    have h1 : Continuous (fun p : C =>
        ((p.1.1, ⟨p.1.2, mem_image_of_mem Prod.snd p.2⟩) : Z × (Prod.snd '' C : Set X))) :=
      (continuous_fst.comp continuous_subtypeVal).prodMk
        (Continuous.subtype_mk (continuous_snd.comp continuous_subtypeVal)
          (fun p => mem_image_of_mem Prod.snd p.2))
    exact hG.comp h1
  refine ⟨⟨f, hf⟩, ?_⟩
  ext z x
  rfl

/-- Engelking 3.4.9. If the product `Z × X` is a k-space, then for every space `Y` the exponential
mapping `Λ : Y^(Z × X) → (Y^X)^Z` (Mathlib's `ContinuousMap.curry`, with the compact-open topologies
on all function spaces) is a homeomorphism. -/
theorem isHomeomorphism_curry_of_isKSpace_prod
    (Z X Y : Type u) [TopologicalSpace Z] [TopologicalSpace X] [TopologicalSpace Y]
    (hZX : IsKSpace (Z × X)) :
    IsHomeomorphism (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
  classical
  have hsurj := curry_surjective_of_isKSpace (Y := Y) hZX
  rw [isHomeomorphism_iff]
  by_cases hne : Nonempty Z ∧ Nonempty X
  · obtain ⟨⟨z0⟩, ⟨x0⟩⟩ := hne
    have hT2 : T2Space (Z × X) := hZX.1
    have : T2Space Z := (isEmbedding_prodMkLeft x0).t2Space
    have : T2Space X := (isEmbedding_prodMkRight z0).t2Space
    exact isHomeomorph_iff_isEmbedding_surjective.2 ⟨isEmbedding_curry_compactOpen, hsurj⟩
  · have hempty : IsEmpty (Z × X) := by
      rw [not_and_or, not_nonempty_iff, not_nonempty_iff] at hne
      rcases hne with h | h
      · exact isEmpty_prod.2 (Or.inl h)
      · exact isEmpty_prod.2 (Or.inr h)
    have : Subsingleton C(Z × X, Y) :=
      ⟨fun f g => ContinuousMap.ext fun p => isEmptyElim p⟩
    have : Subsingleton C(Z, C(X, Y)) := by
      rw [not_and_or, not_nonempty_iff, not_nonempty_iff] at hne
      rcases hne with h | h
      · exact ⟨fun f g => ContinuousMap.ext fun z => isEmptyElim z⟩
      · exact ⟨fun f g => ContinuousMap.ext fun z =>
          ContinuousMap.ext fun x => isEmptyElim x⟩
    exact ⟨_root_.continuous_of_discreteTopology, fun _ _ => isOpen_discrete _,
      fun a b _ => Subsingleton.elim a b, hsurj⟩

end Engelking

end I3_4_9

section I3_4_10

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.4.10. If `Z` and `X` are first-countable Hausdorff spaces, then for every space `Y` the
exponential mapping `Λ : Y^(Z × X) → (Y^X)^Z` (Mathlib's `ContinuousMap.curry`, with the compact-open
topologies on all function spaces) is a homeomorphism. -/
theorem isHomeomorphism_curry_of_firstCountable_hausdorff
    (Z X Y : Type u) [TopologicalSpace Z] [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Z] [T2Space X] (hZ : FirstCountable Z) (hX : FirstCountable X) :
    IsHomeomorphism (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
  -- A product of two first-countable spaces is first-countable, hence a k-space (3.3.20),
  -- so the hypothesis of 3.4.9 is satisfied.
  have hZc : FirstCountableTopology Z := Engelking.firstCountable_iff.1 hZ
  have hXc : FirstCountableTopology X := Engelking.firstCountable_iff.1 hX
  have hprod : FirstCountable (Z × X) := Engelking.firstCountable_iff.2 inferInstance
  exact isHomeomorphism_curry_of_isKSpace_prod Z X Y (isKSpace_of_firstCountable hprod)

end Engelking

end I3_4_10

section I3_4_13

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.4.13. If `Y` is a regular space, then the function space `Y^X = C(X, Y)`, with the
compact-open topology, is also regular. -/
theorem isRegularSpace_compactOpen_of_isRegularSpace (X : Type u) (Y : Type u)
    [TopologicalSpace X] [TopologicalSpace Y] (hY : IsRegularSpace Y) :
    @IsRegularSpace C(X, Y) ContinuousMap.compactOpen := by
  -- `T₁` part: the compact-open topology inherits `T₁` from `Y`.
  have hY1 : T1Space Y := hY.1
  have hT1 : T1Space C(X, Y) := inferInstance
  -- The sets `M(C, U)` with `C` compact and `U` open form a subbase of the compact-open topology.
  have hP : IsSubbase {S : Set C(X, Y) | ∃ (C : Set X) (U : Set Y),
      IsCompact C ∧ IsOpen U ∧ S = Mset C U} := by
    rw [isSubbase_iff]
    refine ⟨?_, compactOpen_eq_generateFrom_Mset, ?_⟩
    · rintro _ ⟨C, U, hC, hU, rfl⟩
      exact isOpen_Mset_of_compact hC hU
    · refine eq_univ_of_forall fun f => ?_
      exact ⟨Mset ∅ univ, ⟨∅, univ, isCompact_empty, isOpen_univ, rfl⟩,
        mem_Mset_iff.2 fun x hx => by simp at hx⟩
  -- By 1.5.5 it suffices to check the closure condition on subbasic neighbourhoods.
  refine (isRegularSpace_iff_closure_subset_of_mem_isSubbase hT1 _ hP).2 ?_
  rintro f _ ⟨C, W, hC, hW, rfl⟩ hfV
  have hfW : ∀ x ∈ C, f x ∈ W := mem_Mset_iff.1 hfV.2
  -- `f(C)` is compact and misses the closed set `Y \ W`.
  have hA : IsCompact (f '' C) := hC.image f.continuous
  have hB : IsClosed Wᶜ := hW.isClosed_compl
  have hAB : f '' C ∩ Wᶜ = ∅ :=
    Set.eq_empty_iff_forall_notMem.2 fun y ⟨⟨x, hx, hxy⟩, hy⟩ => hy (hxy ▸ hfW x hx)
  -- Regularity of `Y` gives open `U ⊇ f(C)` and `V ⊇ Y \ W` with `U ∩ V = ∅`.
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    isCompact_isClosed_separated_of_isRegularSpace hY hA hB hAB
  -- Then `closure U ⊆ W`.
  have hclU : closure U ⊆ W := by
    have h1 : closure U ⊆ Vᶜ :=
      closure_minimal (fun y hy hyV => Set.eq_empty_iff_forall_notMem.1 hUV y ⟨hy, hyV⟩)
        hV.isClosed_compl
    intro y hy
    by_contra hyW
    exact h1 hy (hBV hyW)
  refine ⟨Mset C U, ⟨isOpen_Mset_of_compact hC hU, mem_Mset_iff.2 fun x hx => hAU ⟨x, hx, rfl⟩⟩, ?_⟩
  have hmono : Mset C U ⊆ Mset C (closure U) :=
    fun g hg => mem_Mset_iff.2 fun x hx => subset_closure (mem_Mset_iff.1 hg x hx)
  have hclosedM : IsClosed (Mset C (closure U)) :=
    isClosed_Mset_compactOpen C isClosed_closure
  have hsub : Mset C (closure U) ⊆ Mset C W :=
    fun g hg => mem_Mset_iff.2 fun x hx => hclU (mem_Mset_iff.1 hg x hx)
  exact (closure_minimal hmono hclosedM).trans hsub

end Engelking

end I3_4_13

section I3_4_15

open Set Topology
namespace Engelking

universe u

-- The sup-function of Lemma 3.4.14 only uses that `C` is compact (quasi-compact) in `X`; its
-- proof is repeated here with `IsCompact C`, since the compact-open topology is generated by
-- `M(C, U)` for all compact `C`, not only Hausdorff ones.

/-- Auxiliary: the real value of `supOnSubset` is the supremum in `ℝ`. -/
private theorem supSub15_val {X : Type u} [TopologicalSpace X] (C : Set X)
    (f : C(X, unitInterval)) :
    ((supOnSubset C f : unitInterval) : ℝ) = sSup ((fun x => (f x : ℝ)) '' C) :=
  rfl

/-- Auxiliary: the values of `f : X → I` are bounded above by `1`. -/
private theorem bddAbove_supSub15 {X : Type u} [TopologicalSpace X] (C : Set X)
    (f : C(X, unitInterval)) : BddAbove ((fun x => (f x : ℝ)) '' C) :=
  ⟨1, by rintro _ ⟨x, -, rfl⟩; exact (f x).2.2⟩

/-- Auxiliary: `{f | a < sup_{x ∈ C} f(x)}` is open for compact `C`. -/
private theorem isOpen_lt_supSub15 {X : Type u} [TopologicalSpace X] (C : Set X) (a : ℝ) :
    IsOpen {f : C(X, unitInterval) | a < ((supOnSubset C f : unitInterval) : ℝ)} := by
  rcases lt_or_ge a 0 with ha | ha
  · have e : {f : C(X, unitInterval) | a < ((supOnSubset C f : unitInterval) : ℝ)} = univ :=
      eq_univ_of_forall fun f => lt_of_lt_of_le ha (supOnSubset C f).2.1
    rw [e]
    exact isOpen_univ
  · let A : Set unitInterval := {y | (y : ℝ) ≤ a}
    have hA : IsClosed A := isClosed_le continuous_subtypeVal continuous_const
    have e : {f : C(X, unitInterval) | a < ((supOnSubset C f : unitInterval) : ℝ)} =
        (Mset C A)ᶜ := by
      ext f
      have hsup : a < sSup ((fun x => (f x : ℝ)) '' C) ↔ ∃ x ∈ C, a < (f x : ℝ) := by
        constructor
        · intro h
          have hne : ((fun x => (f x : ℝ)) '' C).Nonempty := by
            rcases eq_empty_or_nonempty ((fun x => (f x : ℝ)) '' C) with h0 | h0
            · rw [h0, Real.sSup_empty] at h
              linarith
            · exact h0
          obtain ⟨_, ⟨x, hx, rfl⟩, hlt⟩ := exists_lt_of_lt_csSup hne h
          exact ⟨x, hx, hlt⟩
        · rintro ⟨x, hx, hlt⟩
          exact lt_of_lt_of_le hlt (le_csSup (bddAbove_supSub15 C f) ⟨x, hx, rfl⟩)
      rw [mem_ofPred_eq, supSub15_val, hsup, mem_compl_iff, mem_Mset_iff]
      simp only [A, mem_ofPred_eq]
      push Not
      rfl
    rw [e]
    exact (isClosed_Mset_compactOpen C hA).isOpen_compl

/-- Auxiliary: `{f | sup_{x ∈ C} f(x) < b}` is open for compact `C`. -/
private theorem isOpen_supSub15_lt {X : Type u} [TopologicalSpace X] {C : Set X}
    (hC : IsCompact C) (b : ℝ) :
    IsOpen {f : C(X, unitInterval) | ((supOnSubset C f : unitInterval) : ℝ) < b} := by
  rcases le_or_gt b 0 with hb | hb
  · have e : {f : C(X, unitInterval) | ((supOnSubset C f : unitInterval) : ℝ) < b} = ∅ := by
      ext f
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_lt]
      exact le_trans hb (supOnSubset C f).2.1
    rw [e]
    exact isOpen_empty
  · let U : Set unitInterval := {y | (y : ℝ) < b}
    have hU : IsOpen U := isOpen_lt continuous_subtypeVal continuous_const
    have e : {f : C(X, unitInterval) | ((supOnSubset C f : unitInterval) : ℝ) < b} =
        Mset C U := by
      ext f
      rw [mem_ofPred_eq, supSub15_val, mem_Mset_iff]
      constructor
      · intro h x hx
        show ((f x : unitInterval) : ℝ) < b
        exact lt_of_le_of_lt (le_csSup (bddAbove_supSub15 C f) ⟨x, hx, rfl⟩) h
      · intro h
        rcases eq_empty_or_nonempty C with hC0 | hCne
        · rw [image_eq_empty.2 hC0, Real.sSup_empty]
          exact hb
        · have hcont : Continuous (fun x => ((f x : unitInterval) : ℝ)) :=
            continuous_subtypeVal.comp f.continuous
          obtain ⟨x, hx, hxeq⟩ := (hC.image hcont).sSup_mem (hCne.image _)
          rw [← hxeq]
          exact h x hx
    rw [e]
    exact isOpen_Mset_of_compact hC hU

/-- Auxiliary: the map `f ↦ sup_{x ∈ C} f(x)` from `I^X` to `I` is continuous for a compact `C`. -/
private theorem supSub15_continuous {X : Type u} [TopologicalSpace X] {C : Set X}
    (hK : IsCompact C) : Continuous (supOnSubset C : C(X, unitInterval) → unitInterval) := by
  have hΦ : Continuous (fun f : C(X, unitInterval) => sSup ((fun x => (f x : ℝ)) '' C)) := by
    refine continuous_iff_continuousAt.2 fun g => tendsto_order.2 ⟨fun a ha => ?_, fun b hb => ?_⟩
    · exact (isOpen_lt_supSub15 C a).mem_nhds ha
    · exact (isOpen_supSub15_lt hK b).mem_nhds hb
  exact hΦ.subtype_mk (fun f => (supOnSubset C f).2)

/-- Engelking 3.4.15. If `Y` is a Tychonoff space and `X` is any space, then the function space
`Y^X = C(X, Y)` with the compact-open topology is again a Tychonoff space. -/
theorem isTychonoff_compactOpen (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (hY : IsTychonoff Y) :
    @IsTychonoff C(X, Y) (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) := by
  have hT1 : T1Space Y := (isTychonoff_iff.1 hY).1
  have := hT1
  -- the sets `M(C, U)` form a subbase of the compact-open topology
  have hP : IsSubbase {S : Set C(X, Y) |
      ∃ (C : Set X) (U : Set Y), IsCompact C ∧ IsOpen U ∧ S = Mset C U} := by
    rw [isSubbase_iff]
    refine ⟨?_, compactOpen_eq_generateFrom_Mset, ?_⟩
    · rintro _ ⟨C, U, hC, hU, rfl⟩
      exact isOpen_Mset_of_compact hC hU
    · refine eq_univ_of_forall fun f =>
        mem_sUnion.2 ⟨Mset ∅ univ, ⟨∅, univ, isCompact_empty, isOpen_univ, rfl⟩, ?_⟩
      rw [mem_Mset_iff]
      simp
  refine (isTychonoff_iff_subbase_member_exists_continuous hP).2 ?_
  rintro f _ ⟨C, U, hC, hU, rfl⟩ hf
  rw [mem_Mset_iff] at hf
  -- the compact set `f(C)` and the closed set `Y \ U` are disjoint
  have hK : IsCompact (⇑f '' C) := hC.image f.continuous
  have hFc : IsClosed Uᶜ := hU.isClosed_compl
  have hdisj : Disjoint (⇑f '' C) Uᶜ := by
    refine Set.disjoint_left.2 ?_
    rintro _ ⟨x, hx, rfl⟩ hy
    exact hy (hf x hx)
  obtain ⟨g, hg, hg0, hg1⟩ :=
    exists_continuous_zero_one_of_isCompact_of_isClosed hY hK hFc hdisj
  let gC : C(Y, unitInterval) := ⟨g, hg⟩
  have hΦ : Continuous (fun h : C(X, Y) => gC.comp h) := ContinuousMap.continuous_postcomp gC
  have hsupval : ∀ h : C(X, Y), ((supOnSubset C (gC.comp h) : unitInterval) : ℝ) =
      sSup ((fun x => ((gC.comp h) x : ℝ)) '' C) := fun h => rfl
  refine ⟨fun h => supOnSubset C (gC.comp h), (supSub15_continuous hC).comp hΦ, ?_, ?_⟩
  · -- the value at `f` is `0`
    apply Subtype.ext
    show ((supOnSubset C (gC.comp f) : unitInterval) : ℝ) = ((0 : unitInterval) : ℝ)
    rw [hsupval]
    refine le_antisymm (Real.sSup_le ?_ ?_) ?_
    · rintro _ ⟨x, hx, rfl⟩
      have h0 : g (f x) = 0 := hg0 _ ⟨x, hx, rfl⟩
      show ((g (f x) : unitInterval) : ℝ) ≤ ((0 : unitInterval) : ℝ)
      rw [h0]
    · exact le_refl _
    · exact Real.sSup_nonneg (by rintro _ ⟨x, -, rfl⟩; exact (gC.comp f x).2.1)
  · -- outside `M(C, U)` the value is `1`
    intro h hh
    obtain ⟨x, hx, hxU⟩ : ∃ x ∈ C, h x ∈ Uᶜ := by
      by_contra hc
      push Not at hc
      exact hh (mem_Mset_iff.2 fun x hx => by simpa using hc x hx)
    have hgx : g (h x) = 1 := hg1 _ hxU
    have hbdd : BddAbove ((fun z => ((gC.comp h) z : ℝ)) '' C) :=
      ⟨1, by rintro _ ⟨z, -, rfl⟩; exact (gC.comp h z).2.2⟩
    have hv : ((gC.comp h x : unitInterval) : ℝ) = 1 := by
      show ((g (h x) : unitInterval) : ℝ) = 1
      rw [hgx]
      rfl
    apply Subtype.ext
    show ((supOnSubset C (gC.comp h) : unitInterval) : ℝ) = ((1 : unitInterval) : ℝ)
    rw [hsupval]
    refine le_antisymm (Real.sSup_le ?_ zero_le_one) ?_
    · rintro _ ⟨z, -, rfl⟩
      exact (gC.comp h z).2.2
    · have := le_csSup hbdd ⟨x, hx, rfl⟩
      show (1 : ℝ) ≤ sSup _
      linarith

end Engelking

end I3_4_15

section I3_4_20

open Set Topology
namespace Engelking

universe u v

/-- Helper: the closure of an evenly continuous family is evenly continuous (the argument of 3.4.17,
stated with the target space in its own universe `v`). -/
private theorem isEvenlyContinuous_closure_aux (X : Type u) (Y : Type v) [TopologicalSpace X]
    [TopologicalSpace Y] (hY : IsRegularSpace Y) (F : Set (X → Y))
    (hF : IsEvenlyContinuous F) : IsEvenlyContinuous (closure F) := by
  have : RegularSpace Y := (isRegularSpace_iff.1 hY).2
  intro x0 y0 V hV
  obtain ⟨t, ht, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hV.1.mem_nhds hV.2)
  have ht' : IsNbhd y0 (interior t) := ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 ht⟩
  obtain ⟨U, W, hU, hW, hcond⟩ := hF x0 y0 (interior t) ht'
  have hS : IsClosed ({g : X → Y | g x0 ∉ W} ∪ ⋂ u ∈ U, (fun g : X → Y => g u) ⁻¹' t) := by
    refine IsClosed.union ?_ ?_
    · have hc : IsClosed ((fun g : X → Y => g x0) ⁻¹' Wᶜ) :=
        hW.1.isClosed_compl.preimage (continuous_apply x0)
      exact hc
    · exact isClosed_biInter fun u _ => htc.preimage (continuous_apply u)
  have hFS : F ⊆ {g : X → Y | g x0 ∉ W} ∪ ⋂ u ∈ U, (fun g : X → Y => g u) ⁻¹' t := by
    intro f hf
    by_cases h : f x0 ∈ W
    · right
      simp only [mem_iInter, mem_preimage]
      intro u hu
      exact interior_subset (hcond f hf h u hu)
    · left
      exact h
  refine ⟨U, W, hU, hW, fun f hf hfx u hu => ?_⟩
  rcases closure_minimal hFS hS hf with h | h
  · exact absurd hfx h
  · have hu' : f u ∈ t := mem_iInter₂.1 h u hu
    exact htV hu'

/-- Helper: the forward implication of 3.4.20. An evenly continuous family whose pointwise images
have compact closures is compact in the compact-open topology (for closed `F`). -/
private theorem isCompact_of_evenlyContinuous_of_compact_closure (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] (hY : IsRegularSpace Y) (F : Set C(X, Y))
    (hF : IsClosed F)
    (hE : IsEvenlyContinuous ((fun f : C(X, Y) => (f : X → Y)) '' F))
    (hK : ∀ x : X, IsCompact (closure ((fun f : C(X, Y) => f x) '' F))) :
    IsCompact F := by
  set A : Set (X → Y) := (fun f : C(X, Y) => (f : X → Y)) '' F with hA
  have hcl : closure A ⊆
      Set.pi Set.univ (fun x : X => closure ((fun f : C(X, Y) => f x) '' F)) := by
    refine closure_minimal ?_ (isClosed_set_pi fun x _ => isClosed_closure)
    rintro _ ⟨f, hf, rfl⟩ x _
    exact subset_closure ⟨f, hf, rfl⟩
  have hPc : IsCompact (closure A) :=
    (isCompact_univ_pi hK).of_isClosed_subset isClosed_closure hcl
  have hEc : IsEvenlyContinuous (closure A) := isEvenlyContinuous_closure_aux X Y hY A hE
  set G : Set C(X, Y) := {f | (f : X → Y) ∈ closure A} with hG
  have hGcoe : (fun f : C(X, Y) => (f : X → Y)) '' G = closure A := by
    ext g
    constructor
    · rintro ⟨f, hf, rfl⟩
      exact hf
    · intro hg
      exact ⟨⟨g, hEc.continuous hg⟩, hg, rfl⟩
  let _inst : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  have hGpw : IsCompact G := by
    have hind : Topology.IsInducing (fun f : C(X, Y) => (f : X → Y)) := ⟨rfl⟩
    exact (hind.isCompact_iff).2 (by rw [hGcoe]; exact hPc)
  have hGE : IsEvenlyContinuous ((fun f : C(X, Y) => (f : X → Y)) '' G) := by
    rw [hGcoe]
    exact hEc
  have hΩ := evaluationMap_restrict_continuous_of_isEvenlyContinuous X Y G hGE
  have hΦ : Continuous (Function.uncurry fun (z : ↥G) (x : X) => (z : C(X, Y)) x) := hΩ
  have hΛ : @Continuous ↥G C(X, Y) _ ContinuousMap.compactOpen
      (fun z : ↥G => (z : C(X, Y))) :=
    ContinuousMap.continuous_of_continuous_uncurry (fun z : ↥G => (z : C(X, Y))) hΦ
  have _cpt : CompactSpace ↥G := isCompact_iff_compactSpace.1 hGpw
  have hImg : (fun z : ↥G => (z : C(X, Y))) '' Set.univ = G := by
    ext f
    constructor
    · rintro ⟨z, -, rfl⟩
      exact z.2
    · intro hf
      exact ⟨⟨f, hf⟩, Set.mem_univ _, rfl⟩
  have hGco : @IsCompact C(X, Y) ContinuousMap.compactOpen G := by
    rw [← hImg]
    exact @IsCompact.image ↥G C(X, Y) _ ContinuousMap.compactOpen Set.univ _ isCompact_univ hΛ
  have hFG : F ⊆ G := fun f hf => subset_closure ⟨f, hf, rfl⟩
  exact @IsCompact.of_isClosed_subset C(X, Y) ContinuousMap.compactOpen G F hGco hF hFG

/-- Helper (as in 3.4.3): inside an open set `O`, a point `x` of an open set `U` with compact closure
has a compact neighbourhood. -/
private theorem exists_compact_nhd_inside_20 {X : Type u} [TopologicalSpace X] {x : X} {U O : Set X}
    (hU : IsOpen U) (hxU : x ∈ U) (hO : IsOpen O) (hxO : x ∈ O)
    (hK : Engelking.IsCompactSpace (closure U)) :
    ∃ C : Set X, IsCompact C ∧ C ⊆ O ∧ x ∈ interior C := by
  rw [Engelking.isCompactSpace_iff] at hK
  obtain ⟨_, _⟩ := hK
  let x' : closure U := ⟨x, subset_closure hxU⟩
  have hSopen : IsOpen (Subtype.val ⁻¹' (U ∩ O) : Set (closure U)) :=
    continuous_subtypeVal.isOpen_preimage _ (hU.inter hO)
  have hx'S : x' ∈ (Subtype.val ⁻¹' (U ∩ O) : Set (closure U)) := ⟨hxU, hxO⟩
  obtain ⟨s, hsnhd, hsS, hsc⟩ := local_compact_nhds (hSopen.mem_nhds hx'S)
  obtain ⟨V, hVs, hVo, hx'V⟩ := mem_nhds_iff.1 hsnhd
  obtain ⟨G, hG, rfl⟩ := isOpen_induced_iff.1 hVo
  refine ⟨Subtype.val '' s, hsc.image continuous_subtypeVal, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact (hsS hp).2
  · rw [mem_interior]
    refine ⟨G ∩ U, ?_, hG.inter hU, ⟨hx'V, hxU⟩⟩
    rintro y ⟨hyG, hyU⟩
    exact ⟨⟨y, subset_closure hyU⟩,
      hVs (show (⟨y, subset_closure hyU⟩ : closure U) ∈ Subtype.val ⁻¹' G from hyG), rfl⟩

/-- Helper: a continuous map `W → C(Z, Y)` with `Z` locally compact (Engelking's sense) gives a
jointly continuous uncurried map `W × Z → Y` (the admissibility argument of 3.4.3, in general
universes). -/
private theorem continuous_uncurry_of_isLocallyCompactSpace_20 {Z : Type u} {Y : Type v}
    [TopologicalSpace Z] [TopologicalSpace Y] (hZ : IsLocallyCompactSpace Z)
    {W : Type*} [TopologicalSpace W] (G : W → C(Z, Y)) (hG : Continuous G) :
    Continuous (fun p : W × Z => G p.1 p.2) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨w₀, z₀⟩
  refine tendsto_nhds.2 fun O hO hmem => ?_
  obtain ⟨U, ⟨hUo, hz₀U⟩, hK⟩ := hZ z₀
  obtain ⟨C, hCc, hCO, hz₀C⟩ :=
    exists_compact_nhd_inside_20 hUo hz₀U ((G w₀).continuous.isOpen_preimage O hO) hmem hK
  have hM : IsOpen {f : C(Z, Y) | Set.MapsTo f C O} :=
    ContinuousMap.isOpen_setOfPred_mapsTo hCc hO
  have hGM : G w₀ ∈ {f : C(Z, Y) | Set.MapsTo f C O} := fun z hz => hCO hz
  have h1 : {w | G w ∈ {f : C(Z, Y) | Set.MapsTo f C O}} ∈ 𝓝 w₀ :=
    hG.continuousAt.eventually_mem (hM.mem_nhds hGM)
  have h2 : {w | G w ∈ {f : C(Z, Y) | Set.MapsTo f C O}} ×ˢ interior C ∈ 𝓝 (w₀, z₀) := by
    rw [nhds_prod_eq]
    exact Filter.prod_mem_prod h1 (isOpen_interior.mem_nhds hz₀C)
  filter_upwards [h2] with p hp
  exact hp.1 (interior_subset hp.2)

/-- Helper: the closure of a compact set in a regular space is compact (no `T₀` needed). -/
private theorem isCompact_closure_of_regular_20 {Y : Type v} [TopologicalSpace Y] [RegularSpace Y]
    {K : Set Y} (hK : IsCompact K) : IsCompact (closure K) := by
  refine isCompact_of_finite_subcover fun U hUo hKU => ?_
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo (subset_closure.trans hKU)
  have hW : (⋃ i ∈ t, U i) ∈ 𝓝ˢ K := (isOpen_biUnion fun i _ => hUo i).mem_nhdsSet.2 ht
  obtain ⟨V, -, hKV, hVW⟩ := hK.exists_isOpen_closure_subset hW
  exact ⟨t, (closure_mono hKV).trans hVW⟩

/-- Helper: a compact family in the compact-open topology of `C(X, Y)`, `Y` regular, is evenly
continuous. The k-space quotient `g : Z → X` makes `x ↦ (f ↦ f x)` continuous from `X` into
`C(F, Y)`; a compact tube argument then gives the uniform neighbourhoods. -/
private theorem evenlyContinuous_image_of_isCompact_20 (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] [RegularSpace Y] (hX : IsKSpace X)
    (F : Set C(X, Y)) (hc : IsCompact F) :
    IsEvenlyContinuous ((fun f : C(X, Y) => (f : X → Y)) '' F) := by
  obtain ⟨_, Z, tZ, g, hZlc, hgq⟩ := hX
  obtain ⟨hgc, hgQ⟩ := isQuotientMapping_iff.1 hgq
  have : CompactSpace ↥F := isCompact_iff_compactSpace.1 hc
  have hG : Continuous (fun f : ↥F => ((f : C(X, Y)).comp ⟨g, hgc⟩ : C(Z, Y))) :=
    (ContinuousMap.continuous_precomp (⟨g, hgc⟩ : C(Z, X))).comp continuous_subtypeVal
  have hJ := continuous_uncurry_of_isLocallyCompactSpace_20 hZlc _ hG
  let eF : X → C(↥F, Y) := fun x =>
    ⟨fun f => (f : C(X, Y)) x, (continuous_eval_const x).comp continuous_subtypeVal⟩
  have hF' : Continuous eF := by
    refine hgQ.continuous_iff.2 ?_
    show Continuous (fun z => eF (g z))
    refine ContinuousMap.continuous_of_continuous_uncurry _ ?_
    exact hJ.comp continuous_swap
  intro x0 y0 V hV
  obtain ⟨hVo, hyV⟩ := hV
  obtain ⟨t, htn, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hVo.mem_nhds hyV)
  have hSc : IsCompact {f : ↥F | (f : C(X, Y)) x0 ∈ t} :=
    (htc.preimage ((continuous_eval_const x0).comp continuous_subtypeVal)).isCompact
  have hMo : IsOpen {h : C(↥F, Y) | Set.MapsTo h {f : ↥F | (f : C(X, Y)) x0 ∈ t} V} :=
    ContinuousMap.isOpen_setOfPred_mapsTo hSc hVo
  refine ⟨eF ⁻¹' {h : C(↥F, Y) | Set.MapsTo h {f : ↥F | (f : C(X, Y)) x0 ∈ t} V},
    interior t, ⟨hF'.isOpen_preimage _ hMo, ?_⟩,
    ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 htn⟩, ?_⟩
  · exact fun f hf => htV hf
  · rintro _ ⟨g', hg', rfl⟩ hW u hu
    have h0 : (g' : C(X, Y)) x0 ∈ t := interior_subset hW
    exact hu (show (⟨g', hg'⟩ : ↥F) ∈ {f : ↥F | (f : C(X, Y)) x0 ∈ t} from h0)

/-- Engelking 3.4.20 (The Ascoli theorem). Let `X` be a k-space and `Y` a regular space, and let
`F` be a closed subset of `Y^X = C(X, Y)` with the compact-open topology. Then `F` is compact if and
only if `F` is evenly continuous as a family of maps `X → Y`, and for every `x ∈ X` the set of values
`{f x : f ∈ F}` has compact closure in `Y`. -/
theorem isCompact_iff_evenlyContinuous_and_compact_closure_image
    (X : Type u) (Y : Type v) [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsKSpace X) (hY : IsRegularSpace Y)
    (F : Set C(X, Y)) (hF : IsClosed F) :
    IsCompact F ↔
      IsEvenlyContinuous ((fun f : C(X, Y) => (f : X → Y)) '' F) ∧
        ∀ x : X, IsCompact (closure ((fun f : C(X, Y) => f x) '' F)) := by
  constructor
  · intro hc
    have : RegularSpace Y := (isRegularSpace_iff.1 hY).2
    exact ⟨evenlyContinuous_image_of_isCompact_20 X Y hX F hc,
      fun x => isCompact_closure_of_regular_20 (hc.image (continuous_eval_const x))⟩
  · rintro ⟨hE, hK⟩
    exact isCompact_of_evenlyContinuous_of_compact_closure X Y hY F hF hE hK

end Engelking

end I3_4_20

section I3_4_4

open Set Topology
namespace Engelking

universe u

-- Inverse of `∇`: restrict a continuous map on the sum to each summand.
private def nablaInvC {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] {Y : Type u}
    [TopologicalSpace Y] (g : C(Σ s, X s, Y)) : ∀ s, C(X s, Y) :=
  fun s => g.comp ⟨Sigma.mk s, continuous_sigmaMk⟩

-- Restricting to a summand is continuous in the compact-open topology (precomposition).
private theorem nablaInvC_continuous {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] : Continuous (nablaInvC (S := S) (X := X) (Y := Y)) :=
  continuous_pi fun s => ContinuousMap.continuous_precomp ⟨Sigma.mk s, continuous_sigmaMk⟩

private theorem nablaInvC_nablaMap {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] (f : ∀ s, C(X s, Y)) : nablaInvC (nablaMap f) = f :=
  funext fun _ => ContinuousMap.ext fun _ => rfl

private theorem nablaMap_nablaInvC {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] (g : C(Σ s, X s, Y)) : nablaMap (nablaInvC g) = g :=
  ContinuousMap.ext fun p => by
    obtain ⟨s, x⟩ := p
    rfl

private theorem nablaMap_injective {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] :
    Function.Injective (nablaMap (S := S) (X := X) (Y := Y)) :=
  fun _ _ h => funext fun s => ContinuousMap.ext fun x =>
    congrArg (fun k : C(Σ s, X s, Y) => k ⟨s, x⟩) h

-- A map `∇ f` lies in `M(K, U)` iff each summand's restriction lies in `M(K_s, U)`, for the
-- finitely many summands `s ∈ t` that cover `K`.
private theorem mapsTo_nablaMap_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] {K : Set (Σ s, X s)} {U : Set Y} {t : Finset S}
    (ht : K ⊆ ⋃ s ∈ t, Sigma.fst ⁻¹' ({s} : Set S)) (f : ∀ s, C(X s, Y)) :
    MapsTo (nablaMap f) K U ↔ ∀ s ∈ t, ∀ x ∈ Sigma.mk s ⁻¹' K, f s x ∈ U := by
  constructor
  · intro h s _ x hx
    exact h (show (⟨s, x⟩ : Σ s, X s) ∈ K from hx)
  · intro h p hp
    obtain ⟨a, x⟩ := p
    obtain ⟨s, hs, hps⟩ := Set.mem_iUnion₂.1 (ht hp)
    have has : a = s := hps
    subst has
    exact h _ hs x hp

-- Continuity of `∇` for the compact-open topology: the preimage of each subbasic set `M(K, U)`
-- is a finite intersection of open sets, because a compact `K` meets finitely many summands.
private theorem nablaMap_continuous {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] : Continuous (nablaMap (S := S) (X := X) (Y := Y)) := by
  refine ContinuousMap.continuous_compactOpen.2 fun K hK U hU => ?_
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun s : S => Sigma.fst ⁻¹' ({s} : Set S))
    (fun s => isOpen_sigma_fst_preimage _) (fun p _ => Set.mem_iUnion.2 ⟨p.1, rfl⟩)
  have hKs : ∀ s, IsCompact (Sigma.mk s ⁻¹' K) := fun s =>
    (Topology.IsClosedEmbedding.sigmaMk (i := s)).isCompact_preimage hK
  have hset : {f : ∀ s, C(X s, Y) | MapsTo (nablaMap f) K U} =
      ⋂ s ∈ t, (fun f : ∀ s, C(X s, Y) => f s) ⁻¹'
        {g : C(X s, Y) | MapsTo g (Sigma.mk s ⁻¹' K) U} := by
    ext f
    simp only [Set.mem_ofPred_eq, Set.mem_iInter, Set.mem_preimage]
    exact mapsTo_nablaMap_iff (U := U) ht f
  rw [hset]
  exact isOpen_biInter_finset fun s _ =>
    (continuous_apply s).isOpen_preimage _ (ContinuousMap.isOpen_setOfPred_mapsTo (hKs s) hU)

/-- Engelking 3.4.4. For a family of non-empty spaces `X s` and a space `Y`, the combination map
`∇ : ∏_s Y^{X_s} → Y^{⊕_s X_s}` is a homeomorphism, where all function spaces carry the
compact-open topology and the product and sum carry their usual topologies. -/
theorem nablaMap_isHomeomorphism {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, Nonempty (X s)) {Y : Type u} [TopologicalSpace Y] :
    IsHomeomorphism (nablaMap (S := S) (X := X) (Y := Y)) := by
  have _unused := hX
  clear _unused
  unfold IsHomeomorphism
  exact ⟨nablaMap_continuous, ⟨nablaMap_injective, fun g => ⟨nablaInvC g, nablaMap_nablaInvC g⟩⟩,
    nablaInvC, nablaInvC_nablaMap, nablaInvC_continuous⟩

end Engelking

end I3_4_4

section I3_4_5

open Set Topology
namespace Engelking

universe u v w

-- Continuity of the diagonal map for the compact-open topology: the proof follows the
-- compact-by-compact argument for the pairing map, with finitely many coordinates at a time.
private theorem continuous_diagonal_compactOpen {X : Type u} [TopologicalSpace X] [T2Space X]
    {S : Type v} {Y : S → Type w} [∀ s, TopologicalSpace (Y s)] :
    Continuous (fun f : ∀ s, C(X, Y s) => ContinuousMap.pi f) := by
  refine continuous_iff_continuousAt.2 fun f ↦
    ContinuousMap.tendsto_nhds_compactOpen.2 fun K hK U hU H ↦ ?_
  refine hK.induction_on (Filter.Eventually.of_forall fun _ => mapsTo_empty _ _)
    (fun _ _ hst he ↦ he.mono fun _ hp ↦ hp.mono_left hst)
    (fun _ _ hs ht ↦ (hs.and ht).mono fun _ ↦ mapsTo_union.2) fun x hx ↦ ?_
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  have : T2Space K := inferInstance
  have : LocallyCompactSpace K := inferInstance
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.mp hU (ContinuousMap.pi f x) (H hx)
  have hV : (I : Set S).pi u ∈ 𝓝 (ContinuousMap.pi f x) :=
    (isOpen_set_pi I.finite_toSet fun a ha => (hu a ha).1).mem_nhds fun a ha => (hu a ha).2
  obtain ⟨L, hL, hLc, hLI⟩ :=
    exists_mem_nhdsWithin_isCompact_mapsTo (ContinuousMap.pi f).continuous hx hV
  refine ⟨L, hL, ?_⟩
  have hev : ∀ᶠ g : ∀ s, C(X, Y s) in 𝓝 f, ∀ s ∈ I, MapsTo (g s) L (u s) := by
    refine (Filter.eventually_all_finset I).2 fun s hs => ?_
    have hfs : MapsTo (f s) L (u s) := fun y hy => hLI hy s hs
    exact ((continuous_apply s).tendsto f).eventually
      (ContinuousMap.eventually_mapsTo hLc (hu s hs).1 hfs)
  filter_upwards [hev] with g hg y hy
  exact hIU (Set.mem_pi.2 fun s hs => hg s hs hy)

-- The diagonal map as a homeomorphism for the compact-open topologies.
private def diagonalHomeo {X : Type u} [TopologicalSpace X] [T2Space X]
    {S : Type v} {Y : S → Type w} [∀ s, TopologicalSpace (Y s)] :
    (∀ s, C(X, Y s)) ≃ₜ C(X, ∀ s, Y s) where
  toEquiv :=
    { toFun := fun f => ContinuousMap.pi f
      invFun := fun g s => (ContinuousMap.eval s).comp g
      left_inv := fun f => by
        funext s
        exact ContinuousMap.ext fun x => rfl
      right_inv := fun g => by
        exact ContinuousMap.ext fun x => funext fun s => rfl }
  continuous_toFun := continuous_diagonal_compactOpen
  continuous_invFun := continuous_pi fun s =>
    ContinuousMap.continuous_postcomp (ContinuousMap.eval s)

/-- Engelking 3.4.5. For a space `X` and a family `(Y_s)_{s ∈ S}` of spaces, the diagonal map
`Δ`, which sends a family `(f_s)` of continuous maps `X → Y_s` to the map `x ↦ (f_s x)_s`, is a
homeomorphism from `∏_s Y_s^X` onto `(∏_s Y_s)^X`, where every function space carries the
compact-open topology (the default instance on `C(·, ·)`). Here `Δ` is Mathlib's `ContinuousMap.pi`. -/
theorem isHomeomorphism_diagonal_compactOpen {X : Type u} [TopologicalSpace X] [T2Space X]
    {S : Type v} {Y : S → Type w} [∀ s, TopologicalSpace (Y s)] :
    IsHomeomorphism (fun f : ∀ s, C(X, Y s) => ContinuousMap.pi f) := by
  exact isHomeomorphism_iff.2 diagonalHomeo.isHomeomorph

end Engelking

end I3_4_5

section I3_4_8

open Set Topology
namespace Engelking

universe u

/-- Helper: a space in which every point has an open neighbourhood with Hausdorff compact closure is
Hausdorff. If `x ≠ y` and `y` lies in the closure `K` of a neighbourhood `U` of `x`, separate `x`
and `y` inside the Hausdorff space `K`; the traces of the separating open sets on `U` and on the
second set are then disjoint in `X`. If `y ∉ K`, the complement of `K` does the job. -/
private theorem t2Space_of_isLocallyCompact {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) : T2Space X := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨U, ⟨hUo, hxU⟩, hK⟩ := hX x
  rw [isCompactSpace_iff] at hK
  obtain ⟨hT2K, _⟩ := hK
  by_cases hyK : y ∈ closure U
  · have hne : (⟨x, subset_closure hxU⟩ : closure U) ≠ ⟨y, hyK⟩ :=
      fun h => hxy (congrArg Subtype.val h)
    obtain ⟨V, W, hV, hW, hxV, hyW, hVW⟩ := t2_separation hne
    obtain ⟨G, hG, rfl⟩ := isOpen_induced_iff.1 hV
    obtain ⟨H, hH, rfl⟩ := isOpen_induced_iff.1 hW
    refine ⟨G ∩ U, H, hG.inter hUo, hH, ⟨hxV, hxU⟩, hyW, ?_⟩
    rw [Set.disjoint_left]
    rintro z ⟨hzG, hzU⟩ hzH
    exact Set.disjoint_left.1 hVW (show (⟨z, subset_closure hzU⟩ : closure U) ∈
      Subtype.val ⁻¹' G from hzG) (show (⟨z, subset_closure hzU⟩ : closure U) ∈
      Subtype.val ⁻¹' H from hzH)
  · refine ⟨U, (closure U)ᶜ, hUo, isClosed_closure.isOpen_compl, hxU, hyK, ?_⟩
    rw [Set.disjoint_left]
    intro z hzU hzc
    exact hzc (subset_closure hzU)

/-- Engelking 3.4.8. For spaces `Y`, `Z` and `X`, with `Z` Hausdorff and `X` locally compact, the
exponential mapping `Λ : Y^(Z × X) → (Y^X)^Z` is a homeomorphism when all function spaces carry the
compact-open topology. Here `Λ` is Mathlib's `ContinuousMap.curry` and the function spaces are
`C(·, ·)` with their default compact-open topology. -/
theorem isHomeomorph_curry_of_t2Space_of_isLocallyCompactSpace
    (Y Z X : Type u) [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace X]
    [T2Space Z] (hX : IsLocallyCompactSpace X) :
    IsHomeomorph (ContinuousMap.curry : C(Z × X, Y) → C(Z, C(X, Y))) := by
  -- The book's route: Theorem 3.4.7 gives that `Λ` is an embedding (this needs `X` Hausdorff,
  -- which the local-compactness hypothesis provides); surjectivity is by uncurrying, which is
  -- continuous because `X` is locally compact.
  have : T2Space X := t2Space_of_isLocallyCompact hX
  have : LocallyCompactSpace X := (isLocallyCompactSpace_iff_locallyCompactSpace).1 hX
  rw [isHomeomorph_iff_isEmbedding_surjective]
  refine ⟨isEmbedding_curry_compactOpen, fun F => ⟨ContinuousMap.uncurry F, ?_⟩⟩
  exact ContinuousMap.ext fun z => ContinuousMap.ext fun x => rfl

end Engelking

end I3_4_8

section I3_4_D_Ex_D

open Set Topology
namespace Engelking

open scoped Classical

/-! ### A closed discrete family of bump functions in `C(I, I)`

The idea: `ℕ^{ℵ₁}` (a non-normal space, by Ch2 2.3.E) sits as a closed subspace of
`C(I, I^I)`. Each coordinate of `I^I` carries a bump function from a closed discrete family
`{β_n}` in `C(I, I)`, and the index set of coordinates is `ℵ₁`-sized inside `I`. -/

/-- The peak points `1/(n+1)` of the bump functions. -/
private noncomputable def stonePeak (n : ℕ) : unitInterval :=
  ⟨1 / ((n : ℝ) + 1), div_nonneg zero_le_one (by positivity),
    (div_le_one (by positivity)).2 (by linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)])⟩

/-- The radius of the support of the `n`-th bump. -/
private noncomputable def stoneRadius (n : ℕ) : ℝ := 1 / (2 * ((n : ℝ) + 1) ^ 2)

private lemma stoneRadius_pos (n : ℕ) : 0 < stoneRadius n := by
  unfold stoneRadius; positivity

/-- Distinct peaks are at distance at least the radius of either bump. -/
private lemma stoneRadius_le {n m : ℕ} (h : n ≠ m) :
    stoneRadius n ≤ |(stonePeak m : ℝ) - (stonePeak n : ℝ)| := by
  show stoneRadius n ≤ |1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1)|
  rcases lt_or_gt_of_ne h with hlt | hlt
  · have h2 : (n : ℝ) + 2 ≤ (m : ℝ) + 1 := by
      have : n + 2 ≤ m + 1 := by omega
      exact_mod_cast this
    have hA : 1 / ((m : ℝ) + 1) ≤ 1 / ((n : ℝ) + 2) :=
      one_div_le_one_div_of_le (by positivity) h2
    have hB : 1 / ((n : ℝ) + 2) ≤ 1 / ((n : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    have key : stoneRadius n ≤ 1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + 2) := by
      unfold stoneRadius
      rw [div_sub_div _ _ (by positivity) (by positivity),
        div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    rw [abs_sub_comm, abs_of_nonneg (by linarith)]
    linarith
  · have h1 : (m : ℝ) + 1 ≤ (n : ℝ) := by
      have : m + 1 ≤ n := hlt
      exact_mod_cast this
    have hn : (0 : ℝ) < n := by linarith [(m.cast_nonneg : (0 : ℝ) ≤ m)]
    have hA : 1 / (n : ℝ) ≤ 1 / ((m : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) h1
    have key : stoneRadius n ≤ 1 / (n : ℝ) - 1 / ((n : ℝ) + 1) := by
      unfold stoneRadius
      rw [div_sub_div _ _ hn.ne' (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    have hnn : 0 ≤ 1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1) := by
      have : 1 / ((n : ℝ) + 1) ≤ 1 / ((m : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) (by linarith)
      linarith
    rw [abs_of_nonneg hnn]
    linarith


private lemma stoneVal_mem (n : ℕ) (t : unitInterval) :
    max 0 (1 - |(t : ℝ) - (stonePeak n : ℝ)| / stoneRadius n) ∈ Set.Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (by
    have := div_nonneg (abs_nonneg ((t : ℝ) - (stonePeak n : ℝ))) (stoneRadius_pos n).le
    linarith)⟩

/-- The `n`-th bump: a tent of height `1` at `stonePeak n`, vanishing outside radius
`stoneRadius n`. -/
private noncomputable def stoneBump (n : ℕ) : C(unitInterval, unitInterval) where
  toFun t := ⟨max 0 (1 - |(t : ℝ) - (stonePeak n : ℝ)| / stoneRadius n), stoneVal_mem n t⟩
  continuous_toFun := Continuous.subtype_mk (by fun_prop) _

private lemma stoneBump_apply_val (n : ℕ) (t : unitInterval) :
    ((stoneBump n t : unitInterval) : ℝ) =
      max 0 (1 - |(t : ℝ) - (stonePeak n : ℝ)| / stoneRadius n) := rfl

private lemma stoneBump_peak (n m : ℕ) :
    stoneBump n (stonePeak m) = if n = m then 1 else 0 := by
  by_cases h : n = m
  · subst h
    simp only [↓reduceIte]
    apply Subtype.ext
    rw [stoneBump_apply_val]
    simp
  · simp only [h, ↓reduceIte]
    apply Subtype.ext
    rw [stoneBump_apply_val]
    have h1 := stoneRadius_le h
    have h2 : 1 ≤ |(stonePeak m : ℝ) - (stonePeak n : ℝ)| / stoneRadius n := by
      rw [le_div_iff₀ (stoneRadius_pos n)]
      linarith
    rw [max_eq_left (by linarith)]
    simp

private lemma stoneBump_injective : Function.Injective stoneBump := by
  intro n m hnm
  by_contra h
  have h1 := congrArg (fun f : C(unitInterval, unitInterval) => f (stonePeak n)) hnm
  simp [stoneBump_peak, Ne.symm h] at h1

private lemma stoneBump_dist {n m : ℕ} (h : n ≠ m) : 1 ≤ dist (stoneBump n) (stoneBump m) := by
  have h1 := ContinuousMap.dist_apply_le_dist (f := stoneBump n) (g := stoneBump m) (stonePeak n)
  have e1 : stoneBump n (stonePeak n) = 1 := by rw [stoneBump_peak]; simp
  have e2 : stoneBump m (stonePeak n) = 0 := by rw [stoneBump_peak]; simp [Ne.symm h]
  rw [e1, e2] at h1
  have h2 : dist (1 : unitInterval) 0 = 1 := by simp [Subtype.dist_eq]
  linarith

/-- The family of bumps is closed and discrete in `C(I, I)`. -/
private lemma stone_closed : IsClosed (Set.range stoneBump) := by
  refine Metric.isClosed_of_pairwise_le_dist one_pos ?_
  rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩ hne
  exact stoneBump_dist (fun h => hne (by rw [h]))

/-- The slice of `f : I → I^I` at the coordinate `s`, as an element of `C(I, I)`. -/
private noncomputable def stoneSlice (s : unitInterval) :
    C(unitInterval, unitInterval → unitInterval) → C(unitInterval, unitInterval) :=
  fun f => (ContinuousMap.eval (X := fun _ : unitInterval => unitInterval) s).comp f

private lemma continuous_stoneSlice (s : unitInterval) : Continuous (stoneSlice s) :=
  ContinuousMap.continuous_postcomp _

/-- Allowed slices at the coordinate `s`: the whole family for coordinates in the image of `ι`,
and the zero bump elsewhere. -/
private noncomputable def stoneDset {S : Type} (ι : S ↪ unitInterval) (s : unitInterval) :
    Set C(unitInterval, unitInterval) :=
  if s ∈ Set.range ι then Set.range stoneBump else {stoneBump 0}

private lemma isClosed_stoneDset {S : Type} (ι : S ↪ unitInterval) (s : unitInterval) :
    IsClosed (stoneDset ι s) := by
  unfold stoneDset
  split_ifs
  · exact stone_closed
  · exact isClosed_singleton

/-- The closed subspace of maps all of whose slices are allowed. -/
private def stoneR {S : Type} (ι : S ↪ unitInterval) :
    Set C(unitInterval, unitInterval → unitInterval) :=
  ⋂ s : unitInterval, {f | stoneSlice s f ∈ stoneDset ι s}

private lemma isClosed_stoneR {S : Type} (ι : S ↪ unitInterval) : IsClosed (stoneR ι) :=
  isClosed_iInter fun s => (isClosed_stoneDset ι s).preimage (continuous_stoneSlice s)

/-- Extend `g : S → ℕ` to all of `I` (by `0` off the image of `ι`). -/
private noncomputable def stoneExt {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ)
    (s : unitInterval) : ℕ :=
  if h : s ∈ Set.range ι then g (Classical.choose h) else 0

private lemma stoneExt_apply {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) (a : S) :
    stoneExt ι g (ι a) = g a := by
  have h : ι a ∈ Set.range ι := ⟨a, rfl⟩
  unfold stoneExt
  simp only [h, ↓reduceDIte]
  congr 1
  exact ι.injective (Classical.choose_spec h)

private lemma stoneExt_nonrange {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) (s : unitInterval)
    (h : s ∉ Set.range ι) : stoneExt ι g s = 0 := by
  unfold stoneExt
  simp only [h, ↓reduceDIte]

private lemma continuous_stoneExt {S : Type} (ι : S ↪ unitInterval) (s : unitInterval) :
    Continuous fun g : S → ℕ => stoneExt ι g s := by
  by_cases h : s ∈ Set.range ι
  · have : (fun g : S → ℕ => stoneExt ι g s) = fun g => g (Classical.choose h) := by
      funext g
      simp only [stoneExt, h, ↓reduceDIte]
    rw [this]
    exact continuous_apply _
  · have : (fun g : S → ℕ => stoneExt ι g s) = fun _ => 0 := by
      funext g
      simp only [stoneExt, h, ↓reduceDIte]
    rw [this]
    exact continuous_const

/-- The embedding `g ↦ (t ↦ (s ↦ β_{g̃(s)}(t)))` of `ℕ^S` into `C(I, I^I)`. -/
private noncomputable def stoneE {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) :
    C(unitInterval, unitInterval → unitInterval) :=
  ContinuousMap.pi fun s : unitInterval => stoneBump (stoneExt ι g s)

private lemma stoneE_apply {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) (t s : unitInterval) :
    stoneE ι g t s = stoneBump (stoneExt ι g s) t := rfl

private lemma stoneSlice_E {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) (s : unitInterval) :
    stoneSlice s (stoneE ι g) = stoneBump (stoneExt ι g s) :=
  ContinuousMap.ext fun _ => rfl

private lemma continuous_cmPi :
    Continuous (fun F : unitInterval → C(unitInterval, unitInterval) => ContinuousMap.pi F) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  apply continuous_pi
  intro s
  exact continuous_eval.comp (((continuous_apply s).comp continuous_fst).prodMk continuous_snd)

private lemma continuous_stoneE {S : Type} (ι : S ↪ unitInterval) : Continuous (stoneE ι) := by
  have hΦ : Continuous fun g : S → ℕ => (fun s : unitInterval => stoneBump (stoneExt ι g s)) := by
    apply continuous_pi
    intro s
    exact (_root_.continuous_of_discreteTopology (f := stoneBump)).comp (continuous_stoneExt ι s)
  exact continuous_cmPi.comp hΦ

private lemma stoneE_mem {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) :
    stoneE ι g ∈ stoneR ι := by
  refine Set.mem_iInter.2 fun s => ?_
  show stoneSlice s (stoneE ι g) ∈ stoneDset ι s
  rw [stoneSlice_E]
  unfold stoneDset
  split_ifs with h
  · exact ⟨_, rfl⟩
  · rw [stoneExt_nonrange ι g s h, Set.mem_singleton_iff]

private lemma exists_stoneIdx {S : Type} (ι : S ↪ unitInterval)
    (f : C(unitInterval, unitInterval → unitInterval)) (hf : f ∈ stoneR ι) (a : S) :
    ∃ n, stoneSlice (ι a) f = stoneBump n := by
  have h : stoneSlice (ι a) f ∈ stoneDset ι (ι a) := Set.mem_iInter.1 hf (ι a)
  have hmem : ι a ∈ Set.range ι := ⟨a, rfl⟩
  unfold stoneDset at h
  simp only [hmem, ↓reduceIte] at h
  obtain ⟨n, hn⟩ := h
  exact ⟨n, hn.symm⟩

private lemma stoneSlice_nonrange {S : Type} (ι : S ↪ unitInterval)
    (f : C(unitInterval, unitInterval → unitInterval)) (hf : f ∈ stoneR ι) (s : unitInterval)
    (hs : s ∉ Set.range ι) : stoneSlice s f = stoneBump 0 := by
  have h : stoneSlice s f ∈ stoneDset ι s := Set.mem_iInter.1 hf s
  unfold stoneDset at h
  simp only [hs, ↓reduceIte, Set.mem_singleton_iff] at h
  exact h

/-- The index of the bump describing the `a`-th coordinate of a point of `stoneR`. -/
private noncomputable def stoneRho {S : Type} (ι : S ↪ unitInterval) (f : stoneR ι) (a : S) : ℕ :=
  Classical.choose (exists_stoneIdx ι f.1 f.2 a)

private lemma stoneRho_spec {S : Type} (ι : S ↪ unitInterval) (f : stoneR ι) (a : S) :
    stoneSlice (ι a) f.1 = stoneBump (stoneRho ι f a) :=
  Classical.choose_spec (exists_stoneIdx ι f.1 f.2 a)

private lemma stoneE_rho {S : Type} (ι : S ↪ unitInterval) (f : stoneR ι) :
    stoneE ι (stoneRho ι f) = f.1 := by
  refine ContinuousMap.ext fun t => funext fun s => ?_
  by_cases hs : s ∈ Set.range ι
  · obtain ⟨a, rfl⟩ := hs
    rw [stoneE_apply, stoneExt_apply]
    show stoneBump (stoneRho ι f a) t = stoneSlice (ι a) f.1 t
    rw [stoneRho_spec]
  · rw [stoneE_apply, stoneExt_nonrange ι _ s hs]
    show stoneBump 0 t = stoneSlice s f.1 t
    rw [stoneSlice_nonrange ι f.1 f.2 s hs]

private lemma stoneRho_E {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) :
    stoneRho ι ⟨stoneE ι g, stoneE_mem ι g⟩ = g := by
  funext a
  have h := stoneRho_spec ι ⟨stoneE ι g, stoneE_mem ι g⟩ a
  rw [stoneSlice_E, stoneExt_apply] at h
  exact (stoneBump_injective h).symm

private lemma continuous_stoneRho {S : Type} (ι : S ↪ unitInterval) :
    Continuous (stoneRho ι) := by
  apply continuous_pi
  intro a
  rw [continuous_discrete_rng]
  intro n
  have hset : (fun f : stoneR ι => stoneRho ι f a) ⁻¹' {n} =
      {f : stoneR ι | (1 / 2 : ℝ) < ((stoneSlice (ι a) f.1 (stonePeak n) : unitInterval) : ℝ)} := by
    ext f
    show stoneRho ι f a = n ↔ (1 / 2 : ℝ) < ((stoneSlice (ι a) f.1 (stonePeak n) : unitInterval) : ℝ)
    constructor
    · intro hf
      rw [stoneRho_spec ι f a, hf, stoneBump_peak]
      norm_num
    · intro hgt
      rw [stoneRho_spec ι f a, stoneBump_peak] at hgt
      by_contra hne
      simp only [hne, ↓reduceIte] at hgt
      norm_num at hgt
  rw [hset]
  exact isOpen_lt continuous_const
    (continuous_subtypeVal.comp
      ((continuous_eval_const (stonePeak n)).comp
        ((continuous_stoneSlice (ι a)).comp continuous_subtypeVal)))

/-- The bijection between `ℕ^S` and the closed subspace `stoneR ι`. -/
private noncomputable def stoneEquiv {S : Type} (ι : S ↪ unitInterval) :
    (S → ℕ) ≃ stoneR ι where
  toFun g := ⟨stoneE ι g, stoneE_mem ι g⟩
  invFun f := stoneRho ι f
  left_inv g := stoneRho_E ι g
  right_inv f := Subtype.ext (stoneE_rho ι f)

private noncomputable def stoneHomeo {S : Type} (ι : S ↪ unitInterval) :
    (S → ℕ) ≃ₜ stoneR ι where
  toEquiv := stoneEquiv ι
  continuous_toFun := (continuous_stoneE ι).subtype_mk (stoneE_mem ι)
  continuous_invFun := continuous_stoneRho ι

private lemma isClosedEmbedding_stoneE {S : Type} (ι : S ↪ unitInterval) :
    IsClosedEmbedding (stoneE ι) :=
  (isClosed_stoneR ι).isClosedEmbedding_subtypeVal.comp (stoneHomeo ι).isClosedEmbedding

/-- Engelking 3.4.D.Ex-D (A. H. Stone). The space of all continuous maps from the interval `I`
into the Tychonoff cube `I → I` (with `I = unitInterval`), with the compact-open topology (the
default topology on `C(I, I^I)`), is not normal. The book's hint routes through an embedding of
`D(ℵ₀)` into the cube; that embedding cannot exist (the cube is compact), so it is not included. -/
theorem not_isNormalSpace_C_unitInterval_cube :
    ¬ IsNormalSpace C(unitInterval, unitInterval → unitInterval) := by
  intro hN
  have hcard : Cardinal.mk (Cardinal.aleph 1).out ≤ Cardinal.mk unitInterval := by
    rw [Cardinal.mk_out]
    have hI : Cardinal.mk unitInterval = Cardinal.continuum := Cardinal.mk_Icc_real zero_lt_one
    rw [hI]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨ι⟩ := (Cardinal.le_def _ _).1 hcard
  have : NormalSpace C(unitInterval, unitInterval → unitInterval) := (isNormalSpace_iff.1 hN).2
  have hcl : IsClosedEmbedding (stoneE ι) := isClosedEmbedding_stoneE ι
  have : NormalSpace (Power ℕ (Cardinal.aleph 1)) := hcl.normalSpace
  exact not_isNormalSpace_power_nat_aleph_one (isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩)

end Engelking

end I3_4_D_Ex_D

section I3_4_D_R_X_differs

open Set Topology
namespace Engelking

/-- Auxiliary: on any product-type function space, the topology of pointwise convergence is coarser
than the compact-open topology (every basic pointwise box is a finite intersection of
`M({x}, U)`, and singletons are compact). -/
private theorem compactOpen_le_pointwise_aux (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :
    (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) ≤ pointwiseTopology X Y := by
  intro W hW
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hW
  rw [isOpen_iff_forall_mem_open]
  intro f hf
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hV (f : X → Y) hf
  refine ⟨⋂ a ∈ I, Mset {a} (u a), ?_, ?_, ?_⟩
  · intro g hg
    show (g : X → Y) ∈ V
    apply hsub
    intro a ha
    exact (mem_Mset_iff.1 (mem_iInter₂.1 hg a ha)) a (mem_singleton a)
  · apply isOpen_biInter_finset
    intro a ha
    exact isOpen_Mset_of_compact isCompact_singleton (hu a ha).1
  · refine mem_iInter₂.2 fun a ha => mem_Mset_iff.2 fun x hx => ?_
    rw [mem_singleton_iff.1 hx]
    exact (hu a ha).2

/-- Engelking 3.4.D.R-X-differs. On `ℝ^ℕ = C(ℕ, ℝ)` the compact-open topology coincides with the
topology of pointwise convergence, because the only compact subsets of the discrete space `ℕ` are
finite. -/
theorem compactOpen_eq_pointwiseTopology_nat_real :
    (ContinuousMap.compactOpen : TopologicalSpace C(ℕ, ℝ)) = pointwiseTopology ℕ ℝ := by
  apply le_antisymm
  · exact compactOpen_le_pointwise_aux ℕ ℝ
  · -- every compact-open set `M(C, U)` with `C` finite is pointwise open, since it is a finite
    -- intersection of the pointwise-open sets `M({x}, U)`
    rw [compactOpen_eq_generateFrom_Mset, TopologicalSpace.le_generateFrom_iff_subset_isOpen]
    rintro S ⟨C, U, hC, hU, rfl⟩
    show IsOpen[pointwiseTopology ℕ ℝ] (Mset C U)
    have hfin : C.Finite := hC.finite_of_discrete
    have hEq : Mset C U = ⋂ x ∈ C, (fun f : C(ℕ, ℝ) => f x) ⁻¹' U := by
      ext f
      simp [mem_Mset_iff]
    rw [hEq]
    let _inst : TopologicalSpace C(ℕ, ℝ) := pointwiseTopology ℕ ℝ
    have hc : ∀ x : ℕ, Continuous (fun f : C(ℕ, ℝ) => f x) := fun x =>
      (continuous_apply x).comp continuous_induced_dom
    exact hfin.isOpen_biInter fun x _ => (hc x).isOpen_preimage U hU

/-- Engelking 3.4.D.R-X-differs. On `ℝ^ℕ = C(ℕ, ℝ)` the compact-open topology differs from the
topology of uniform convergence (the book deduces this from Example 2.6.8, together with the
coincidence of the compact-open topology with pointwise convergence). -/
theorem compactOpen_ne_uniformTopology_nat_real :
    (ContinuousMap.compactOpen : TopologicalSpace C(ℕ, ℝ)) ≠ uniformTopology ℕ := by
  intro h
  exact uniformTopology_ne_pointwiseTopology_nat (h.symm.trans compactOpen_eq_pointwiseTopology_nat_real)

/-- Engelking 3.4.D.R-X-differs. On the function space `I^I = C(I, I)`, where `I = [0, 1]`, the
compact-open topology differs from the topology of pointwise convergence. -/
theorem compactOpen_ne_pointwiseTopology_unitInterval :
    (ContinuousMap.compactOpen : TopologicalSpace C(unitInterval, unitInterval)) ≠
      pointwiseTopology unitInterval unitInterval := by
  intro h
  -- The set `{f | ∀ x, f x ≠ 1}` is compact-open open, but not pointwise open at the constant `0`.
  have hSopen : IsOpen[ContinuousMap.compactOpen]
      (Mset (univ : Set unitInterval) {y : unitInterval | y ≠ 1}) :=
    isOpen_Mset_of_compact isCompact_univ isOpen_ne
  rw [h] at hSopen
  obtain ⟨V, hV, hpre⟩ := isOpen_induced_iff.1 hSopen
  let f0 : C(unitInterval, unitInterval) := ContinuousMap.const unitInterval (0 : unitInterval)
  have hf0S : f0 ∈ Mset (univ : Set unitInterval) {y : unitInterval | y ≠ 1} :=
    mem_Mset_iff.2 fun x _ => by simp [f0]
  have hf0V : (f0 : unitInterval → unitInterval) ∈ V := by
    rw [← hpre] at hf0S
    exact hf0S
  have hVnhds : V ∈ nhds (f0 : unitInterval → unitInterval) := hV.mem_nhds hf0V
  rw [nhds_pi, Filter.mem_pi] at hVnhds
  obtain ⟨F, hFfin, t, ht, hsub⟩ := hVnhds
  have hinf : Infinite unitInterval := Set.infinite_coe_iff.2 (Set.Icc_infinite zero_lt_one)
  obtain ⟨t0, ht0⟩ := ((Set.infinite_univ (α := unitInterval)).sdiff hFfin).nonempty
  have ht0F : t0 ∉ F := ht0.2
  obtain ⟨f, hf0F, hf1, hfI⟩ :=
    exists_continuous_zero_one_of_isClosed hFfin.isClosed isClosed_singleton
      (Set.disjoint_singleton_right.2 ht0F)
  let g : C(unitInterval, unitInterval) :=
    ⟨fun x => ⟨f x, hfI x⟩, Continuous.subtype_mk f.continuous fun x => hfI x⟩
  have hgt : ∀ x ∈ F, (g : unitInterval → unitInterval) x ∈ t x := by
    intro x hx
    have h0 : (g : unitInterval → unitInterval) x = 0 :=
      Subtype.ext (by simp [g, hf0F hx])
    have hx0 := ht x
    simp only [f0, ContinuousMap.const_apply] at hx0
    rw [h0]
    exact mem_of_mem_nhds hx0
  have hgV : (g : unitInterval → unitInterval) ∈ V := hsub fun x hx => hgt x hx
  have hgS : g ∈ Mset (univ : Set unitInterval) {y : unitInterval | y ≠ 1} := by
    rw [← hpre]
    exact hgV
  have hg1 : (g : unitInterval → unitInterval) t0 = 1 :=
    Subtype.ext (by simp [g, hf1 (mem_singleton t0)])
  exact mem_Mset_iff.1 hgS t0 (mem_univ t0) hg1

end Engelking

end I3_4_D_R_X_differs

section I3_4_D_coarser_than_uniform

open Set Topology
namespace Engelking

universe u

/-- If `g` maps the compact set `K` into the open set `V`, then a small uniform ball around `g`
consists of maps that still map `K` into `V`. The radius comes from compactness: the image
`g '' K` has a thickening inside `V`. -/
private lemma isOpen_mapsTo_uniform {X : Type u} [TopologicalSpace X] {K : Set X}
    (hK : IsCompact K) {V : Set ℝ} (hV : IsOpen V) :
    IsOpen[uniformTopology X] {g : C(X, ℝ) | ∀ x ∈ K, g x ∈ V} := by
  rw [@isOpen_iff_forall_mem_open _ (uniformTopology X)]
  intro g hg
  have hgV : g '' K ⊆ V := by
    rintro _ ⟨x, hx, rfl⟩
    exact hg x hx
  obtain ⟨δ, hδ, hthick⟩ := (hK.image g.continuous).exists_thickening_subset_open hV hgV
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  set i : ℕ+ := n.succPNat with hi_def
  have hi : 1 / ((i : ℕ) : ℝ) < δ := by simpa [hi_def] using hn
  have hball := (uniformBall_isBaseAt g).1 _ ⟨i, rfl⟩
  refine ⟨uniformBall g i, ?_, hball.1, hball.2⟩
  intro f hf x hx
  obtain ⟨a, ha, hfa⟩ := hf
  apply hthick
  rw [Metric.mem_thickening_iff]
  refine ⟨g x, mem_image_of_mem g hx, ?_⟩
  rw [Real.dist_eq, abs_sub_comm]
  exact lt_trans (hfa x) (lt_trans ha hi)

/-- Engelking 3.4.D.coarser-than-uniform. On the space `ℝ^X` of continuous real-valued maps, the
compact-open topology is coarser than the topology of uniform convergence: every set open in the
compact-open topology is open in the uniform topology. Stated with `Engelking.Finer`, where
`Finer O₁ O₂` means that `O₁` has at least the open sets of `O₂`. -/
theorem finer_uniformTopology_compactOpen (X : Type u) [TopologicalSpace X] :
    Finer (uniformTopology X) (ContinuousMap.compactOpen (X := X) (Y := ℝ)) := by
  intro U hU
  have hc : @Continuous C(X, ℝ) C(X, ℝ) (uniformTopology X) ContinuousMap.compactOpen id := by
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, V, hV, rfl⟩
    exact isOpen_mapsTo_uniform hK hV
  exact continuous_def.1 hc U hU

end Engelking

end I3_4_D_coarser_than_uniform

section I3_5_3

open Set Topology
namespace Engelking

universe u

/-- The density of the compact space of a compactification is at most the density of the space:
the image of a dense subset of `X` is dense in `cX`, since `c` is continuous with dense range. -/
private theorem density_compactification_le (X : Type u) [TopologicalSpace X] (K : Compactification X) :
    density K.Y ≤ density X := by
  obtain ⟨A, hAd, hAc⟩ := exists_dense_mk_eq_density (X := X)
  have hdense : Dense (K.c '' A) :=
    DenseRange.dense_image K.dense K.isEmbedding.continuous hAd
  calc density K.Y ≤ Cardinal.mk (K.c '' A) := density_le_mk hdense
    _ ≤ Cardinal.mk A := Cardinal.mk_image_le
    _ = density X := hAc

/-- Engelking 3.5.3. The underlying set of every compactification `K` of a space `X` has cardinality at most
`2 ^ 2 ^ d(X)`, where `d(X)` is the density of `X`. -/
theorem compactification_mk_le_exp_exp_density (X : Type u) [TopologicalSpace X] (K : Compactification X) :
    Cardinal.mk K.Y ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ density X) := by
  have hd : (2 : Cardinal.{u}) ^ density K.Y ≤ (2 : Cardinal.{u}) ^ density X :=
    Cardinal.power_le_power_left two_ne_zero (density_compactification_le X K)
  exact (card_le_two_pow_two_pow_density_of_t2Space K.Y).trans
    (Cardinal.power_le_power_left two_ne_zero hd)

/-- Engelking 3.5.3. The weight of every compactification `K` of a space `X` is at most `2 ^ d(X)`, where
`d(X)` is the density of `X`. -/
theorem compactification_weight_le_exp_density (X : Type u) [TopologicalSpace X] (K : Compactification X) :
    weight K.Y ≤ (2 : Cardinal.{u}) ^ density X := by
  have hreg : IsRegularSpace K.Y := isRegularSpace_iff_t3Space.2 inferInstance
  exact (weight_le_two_pow_density_of_isRegularSpace K.Y hreg).trans
    (Cardinal.power_le_power_left two_ne_zero (density_compactification_le X K))

end Engelking

end I3_5_3

section I3_5_9

open Set Topology
namespace Engelking
universe u

private theorem embeds_cube_of_card (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (κ : Cardinal.{u}) (hκ : Cardinal.aleph0 ≤ κ) (hC : Cardinal.mk C(Y, unitInterval) ≤ κ) :
    ∃ e : Y → TychonoffCube κ, IsEmbedding e := by
  classical
  have hS : Cardinal.mk (C(Y, unitInterval) ⊕ κ.out) = κ := by
    simp only [Cardinal.mk_sum, Cardinal.mk_out, Cardinal.lift_id]
    exact Cardinal.add_eq_right hκ hC
  obtain ⟨h⟩ := tychonoffCube_homeomorph hS
  let F : Y → (C(Y, unitInterval) ⊕ κ.out → unitInterval) :=
    fun y s => Sum.elim (fun f : C(Y, unitInterval) => f y) (fun _ => (0 : unitInterval)) s
  have hF : Continuous F := by
    refine continuous_pi fun s => ?_
    rcases s with f | r
    · exact f.continuous
    · exact continuous_const
  have hinj : Function.Injective F := by
    intro y y' hyy
    by_contra hne
    have hd : Disjoint ({y} : Set Y) {y'} := by
      rw [Set.disjoint_singleton]; exact hne
    obtain ⟨g, hg0, hg1, hgI⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton) (isClosed_singleton) hd
    let f : C(Y, unitInterval) :=
      ⟨fun z => Set.projIcc (0:ℝ) 1 zero_le_one (g z), continuous_projIcc.comp g.continuous⟩
    have h1 := congrFun hyy (Sum.inl f)
    have h2 : f y = f y' := h1
    have h3 : g y = 0 := hg0 rfl
    have h4 : g y' = 1 := hg1 rfl
    have h5 := congrArg Subtype.val h2
    simp only [f, ContinuousMap.coe_mk, h3, h4, Set.projIcc_left, Set.projIcc_right] at h5
    norm_num at h5
  have hemb : IsEmbedding (fun y => h.symm (F y)) :=
    h.symm.isEmbedding.comp (Continuous.isClosedEmbedding (hF) hinj).isEmbedding
  exact ⟨fun y => h.symm (F y), hemb⟩

private theorem embeds_cube_of_finite (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [Finite Y] (κ : Cardinal.{u}) (hκ : κ ≠ 0) : ∃ e : Y → TychonoffCube κ, IsEmbedding e := by
  have : DiscreteTopology Y := Finite.instDiscreteTopology
  have : Infinite unitInterval := Set.Icc.infinite (zero_lt_one : (0:ℝ) < 1)
  have hne : Nonempty κ.out := by
    rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_out]; exact hκ
  obtain ⟨φ⟩ : Nonempty (Y ↪ unitInterval) :=
    ⟨(Finite.equivFin Y).toEmbedding.trans (Fin.valEmbedding.trans (Infinite.natEmbedding unitInterval))⟩
  let F : Y → TychonoffCube κ := fun y _ => φ y
  have hF : Continuous F := continuous_pi fun _ => _root_.continuous_of_discreteTopology
  have hinj : Function.Injective F := by
    intro y y' hyy
    have := congrFun hyy hne.some
    exact φ.injective this
  exact ⟨F, (Continuous.isClosedEmbedding hF hinj).isEmbedding⟩

private theorem inTychonoffCube_of_compactification (X : Type u) [TopologicalSpace X]
    (K : Compactification X) : InTychonoffCube K := by
  classical
  unfold InTychonoffCube
  have h2 : (2 : Cardinal.{u}) < Cardinal.aleph0 := Cardinal.lt_aleph0.2 ⟨2, by norm_num⟩
  have hpos : (2 : Cardinal.{u}) ^ density X ≠ 0 :=
    (Cardinal.power_pos _ (by norm_num : (0 : Cardinal.{u}) < 2)).ne'
  rcases lt_or_ge (density X) Cardinal.aleph0 with hd | hd
  · have hd2 : (2 : Cardinal.{u}) ^ density X < Cardinal.aleph0 := Cardinal.power_lt_aleph0 h2 hd
    have hfin : Cardinal.mk K.Y < Cardinal.aleph0 :=
      lt_of_le_of_lt (compactification_mk_le_exp_exp_density X K) (Cardinal.power_lt_aleph0 h2 hd2)
    have : Finite K.Y := Cardinal.lt_aleph0_iff_finite.1 hfin
    exact embeds_cube_of_finite K.Y _ hpos
  · have hκ : Cardinal.aleph0 ≤ (2 : Cardinal.{u}) ^ density X := hd.trans (Cardinal.cantor _).le
    apply embeds_cube_of_card K.Y _ hκ
    obtain ⟨A, hAd, hAc⟩ := exists_dense_mk_eq_density (X := X)
    have hD : Dense (K.c '' A) := DenseRange.dense_image K.dense K.isEmbedding.continuous hAd
    have hinj : Function.Injective (fun f : C(K.Y, unitInterval) => fun a : A => f (K.c a)) := by
      intro f g hfg
      have hEq : ∀ y ∈ K.c '' A, f y = g y := by
        rintro _ ⟨a, ha, rfl⟩
        exact congrFun hfg ⟨a, ha⟩
      have := Continuous.ext_on hD f.continuous g.continuous hEq
      exact ContinuousMap.ext (fun y => congrFun this y)
    have hI : Cardinal.lift.{u} (Cardinal.mk unitInterval) ≤ (2 : Cardinal.{u}) ^ density X := by
      have h1 : Cardinal.mk unitInterval ≤ Cardinal.continuum := by
        rw [← Cardinal.mk_real]
        exact Cardinal.mk_subtype_le _
      have h3 : Cardinal.lift.{u} (Cardinal.mk unitInterval) ≤ Cardinal.lift.{u} Cardinal.continuum :=
        Cardinal.lift_le.2 h1
      rw [Cardinal.lift_continuum] at h3
      exact h3.trans (Cardinal.power_le_power_left two_ne_zero hd)
    have hcard : Cardinal.mk C(K.Y, unitInterval) ≤ (2 : Cardinal.{u}) ^ density X := by
      calc Cardinal.mk C(K.Y, unitInterval) ≤ Cardinal.mk (A → unitInterval) :=
            Cardinal.mk_le_of_injective hinj
        _ = Cardinal.lift.{u} (Cardinal.mk unitInterval) ^ Cardinal.lift.{0} (Cardinal.mk A) :=
            Cardinal.mk_arrow _ _
        _ ≤ ((2 : Cardinal.{u}) ^ density X) ^ Cardinal.lift.{0} (Cardinal.mk A) :=
            Cardinal.power_le_power_right hI
        _ = ((2 : Cardinal.{u}) ^ density X) ^ density X := by rw [hAc]; simp
        _ = (2 : Cardinal.{u}) ^ (density X * density X) := by rw [Cardinal.power_mul]
        _ = (2 : Cardinal.{u}) ^ density X := by rw [Cardinal.mul_eq_self hd]
    exact hcard


/-! Main construction. The least upper bound of `C₀` is the closure of the diagonal map of all the
representatives of the classes in `C₀`, taken in one product indexed by a set of size living in `Type u`. -/

/-- The cube in which all the compactifications of `X` embed (up to equivalence). -/
private abbrev Tc (X : Type u) [TopologicalSpace X] : Type u :=
  TychonoffCube ((2 : Cardinal.{u}) ^ density X)

/-- Index set: the maps `f : X → Tc X` which are the composite `e ∘ c` of a cube embedding `e` of a
compactification `K` whose class lies in `C₀`. It lives in `Type u`. -/
private def Idx (X : Type u) [TopologicalSpace X] (C₀ : Set (CompactificationClass X)) : Type u :=
  {f : X → Tc X // ∃ (K : Compactification X) (hK : InTychonoffCube K) (e : K.Y → Tc X),
    classOf K hK ∈ C₀ ∧ IsEmbedding e ∧ ∀ x, e (K.c x) = f x}

private def diagMap (X : Type u) [TopologicalSpace X] (C₀ : Set (CompactificationClass X)) :
    X → (Idx X C₀ → Tc X) :=
  fun x p => p.1 x

private theorem idx_continuous {X : Type u} [TopologicalSpace X] {C₀ : Set (CompactificationClass X)}
    (p : Idx X C₀) : Continuous p.1 := by
  obtain ⟨K, _, e, _, he, hfe⟩ := p.2
  have : p.1 = fun x => e (K.c x) := funext fun x => (hfe x).symm
  rw [this]
  exact he.continuous.comp K.isEmbedding.continuous

private instance compactSpace_closure_private {Z : Type u} [TopologicalSpace Z] [CompactSpace Z]
    (S : Set Z) : CompactSpace (closure S) :=
  isCompact_iff_compactSpace.1 isClosed_closure.isCompact

/-- The compactification given by the closure of the diagonal in the product over `Idx`. -/
private def limComp (X : Type u) [TopologicalSpace X] (C₀ : Set (CompactificationClass X))
    (p0 : Idx X C₀) : Compactification X where
  Y := closure (Set.range (diagMap X C₀))
  c := fun x => ⟨diagMap X C₀ x, subset_closure ⟨x, rfl⟩⟩
  isEmbedding := by
    have hcont : Continuous (fun x => (⟨diagMap X C₀ x, subset_closure ⟨x, rfl⟩⟩ :
        closure (Set.range (diagMap X C₀)))) :=
      Continuous.subtype_mk (continuous_pi fun p => idx_continuous p) _
    have hg : Continuous (fun l : closure (Set.range (diagMap X C₀)) => l.1 p0) :=
      (continuous_apply p0).comp continuous_subtypeVal
    refine IsEmbedding.of_comp hcont hg ?_
    have hp0 : IsEmbedding p0.1 := by
      obtain ⟨K, _, e, _, he, hfe⟩ := p0.2
      have : p0.1 = fun x => e (K.c x) := funext fun x => (hfe x).symm
      rw [this]
      exact he.comp K.isEmbedding
    exact hp0
  dense := by
    intro y
    have himg : (Subtype.val) '' Set.range
        (fun x => (⟨diagMap X C₀ x, subset_closure ⟨x, rfl⟩⟩ :
          closure (Set.range (diagMap X C₀)))) = Set.range (diagMap X C₀) := by
      ext z
      constructor
      · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
        exact ⟨x, rfl⟩
      · rintro ⟨x, rfl⟩
        exact ⟨_, ⟨x, rfl⟩, rfl⟩
    rw [closure_subtype, himg]
    exact y.2

private theorem exists_classOf_eq {X : Type u} [TopologicalSpace X] (q : CompactificationClass X) :
    ∃ (K : Compactification X) (hK : InTychonoffCube K), classOf K hK = q := by
  obtain ⟨⟨K, hK⟩, rfl⟩ := Quotient.exists_rep q
  exact ⟨K, hK, rfl⟩

/-- Engelking 3.5.9. Every nonempty subfamily of the family `C(X)` of compactification classes has a least upper
bound in `C(X)` for the order `≤`. -/
theorem compactificationClass_exists_isLUB_of_nonempty (X : Type u) [TopologicalSpace X]
    (C₀ : Set (CompactificationClass X)) (hC₀ : C₀.Nonempty) :
    ∃ L : CompactificationClass X, IsLUB C₀ L := by
  classical
  obtain ⟨q₀, hq₀⟩ := hC₀
  obtain ⟨K₀, hK₀, rfl⟩ := exists_classOf_eq q₀
  have he₀ := hK₀.choose_spec
  let p0 : Idx X C₀ := ⟨fun x => hK₀.choose (K₀.c x), K₀, hK₀, hK₀.choose, hq₀, he₀,
    fun x => rfl⟩
  have hL : InTychonoffCube (limComp X C₀ p0) := inTychonoffCube_of_compactification X _
  refine ⟨classOf (limComp X C₀ p0) hL, ?_, ?_⟩
  · intro q hq
    obtain ⟨K, hK, rfl⟩ := exists_classOf_eq q
    refine (classOf_le_classOf_iff hK hL).2 ?_
    have he := hK.choose_spec
    let e := hK.choose
    let p : Idx X C₀ := ⟨fun x => e (K.c x), K, hK, e, hq, he, fun x => rfl⟩
    have hclosed : IsClosed (Set.range e) := (isCompact_range he.continuous).isClosed
    have hF : closure (Set.range (diagMap X C₀)) ⊆ (fun y : Idx X C₀ → Tc X => y p) ⁻¹' Set.range e :=
      closure_minimal (by
        rintro _ ⟨x, rfl⟩
        exact ⟨K.c x, rfl⟩) (hclosed.preimage (continuous_apply p))
    have hmem : ∀ l : closure (Set.range (diagMap X C₀)), l.1 p ∈ Set.range e :=
      fun l => hF l.2
    refine ⟨fun l => he.toHomeomorph.symm ⟨l.1 p, hmem l⟩, ?_, ?_⟩
    · exact he.toHomeomorph.symm.continuous.comp
        (Continuous.subtype_mk ((continuous_apply p).comp continuous_subtypeVal) _)
    · intro x
      exact IsEmbedding.toHomeomorph_symm_apply he (K.c x)
  · intro M hM
    obtain ⟨Mrep, hMrep, rfl⟩ := exists_classOf_eq M
    refine (classOf_le_classOf_iff hL hMrep).2 ?_
    have hρ : ∀ p : Idx X C₀, ∃ ρ : Mrep.Y → Tc X, Continuous ρ ∧ ∀ x, ρ (Mrep.c x) = p.1 x := by
      intro p
      obtain ⟨K, hK, e, hq, he, hfe⟩ := p.2
      obtain ⟨f, hf, hfc⟩ := (classOf_le_classOf_iff hK hMrep).1 (hM hq)
      refine ⟨fun m => e (f m), he.continuous.comp hf, fun x => ?_⟩
      show e (f (Mrep.c x)) = p.1 x
      rw [hfc x]
      exact hfe x
    choose ρ hρc hρeq using hρ
    have hΦ : Continuous (fun m : Mrep.Y => fun p : Idx X C₀ => ρ p m) :=
      continuous_pi fun p => hρc p
    have hsub : Set.range Mrep.c ⊆
        (fun m : Mrep.Y => fun p : Idx X C₀ => ρ p m) ⁻¹'
          closure (Set.range (diagMap X C₀)) := by
      rintro _ ⟨x, rfl⟩
      have : (fun p : Idx X C₀ => ρ p (Mrep.c x)) = diagMap X C₀ x :=
        funext fun p => hρeq p x
      show (fun p : Idx X C₀ => ρ p (Mrep.c x)) ∈ closure (Set.range (diagMap X C₀))
      rw [this]
      exact subset_closure ⟨x, rfl⟩
    have hcl : closure (Set.range Mrep.c) ⊆
        (fun m : Mrep.Y => fun p : Idx X C₀ => ρ p m) ⁻¹'
          closure (Set.range (diagMap X C₀)) :=
      closure_minimal hsub (isClosed_closure.preimage hΦ)
    have hall : ∀ m : Mrep.Y, m ∈ closure (Set.range Mrep.c) := fun m => by
      rw [Mrep.dense.closure_range]
      exact Set.mem_univ m
    refine ⟨fun m => ⟨fun p : Idx X C₀ => ρ p m, hcl (hall m)⟩, Continuous.subtype_mk hΦ _, ?_⟩
    intro x
    exact Subtype.ext (funext fun p => hρeq p x)

end Engelking

end I3_5_9

section I3_5_10

open Set Topology
namespace Engelking

universe u

/-! Helpers. The cube-embedding argument of 3.5.3 and 3.5.9 is needed to know that `C(X)` is
nonempty: a class of `C(X)` must come from a compactification embeddable in a Tychonoff cube.
The copies below are the same arguments as the private lemmas in `I3_5_9`. -/

private theorem top_embeds_cube_of_card (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (κ : Cardinal.{u}) (hκ : Cardinal.aleph0 ≤ κ) (hC : Cardinal.mk C(Y, unitInterval) ≤ κ) :
    ∃ e : Y → TychonoffCube κ, IsEmbedding e := by
  classical
  have hS : Cardinal.mk (C(Y, unitInterval) ⊕ κ.out) = κ := by
    simp only [Cardinal.mk_sum, Cardinal.mk_out, Cardinal.lift_id]
    exact Cardinal.add_eq_right hκ hC
  obtain ⟨h⟩ := tychonoffCube_homeomorph hS
  let F : Y → (C(Y, unitInterval) ⊕ κ.out → unitInterval) :=
    fun y s => Sum.elim (fun f : C(Y, unitInterval) => f y) (fun _ => (0 : unitInterval)) s
  have hF : Continuous F := by
    refine continuous_pi fun s => ?_
    rcases s with f | r
    · exact f.continuous
    · exact continuous_const
  have hinj : Function.Injective F := by
    intro y y' hyy
    by_contra hne
    have hd : Disjoint ({y} : Set Y) {y'} := by
      rw [Set.disjoint_singleton]; exact hne
    obtain ⟨g, hg0, hg1, hgI⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton) (isClosed_singleton) hd
    let f : C(Y, unitInterval) :=
      ⟨fun z => Set.projIcc (0:ℝ) 1 zero_le_one (g z), continuous_projIcc.comp g.continuous⟩
    have h1 := congrFun hyy (Sum.inl f)
    have h2 : f y = f y' := h1
    have h3 : g y = 0 := hg0 rfl
    have h4 : g y' = 1 := hg1 rfl
    have h5 := congrArg Subtype.val h2
    simp only [f, ContinuousMap.coe_mk, h3, h4, Set.projIcc_left, Set.projIcc_right] at h5
    norm_num at h5
  have hemb : IsEmbedding (fun y => h.symm (F y)) :=
    h.symm.isEmbedding.comp (Continuous.isClosedEmbedding (hF) hinj).isEmbedding
  exact ⟨fun y => h.symm (F y), hemb⟩

private theorem top_embeds_cube_of_finite (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [Finite Y] (κ : Cardinal.{u}) (hκ : κ ≠ 0) : ∃ e : Y → TychonoffCube κ, IsEmbedding e := by
  have : DiscreteTopology Y := Finite.instDiscreteTopology
  have : Infinite unitInterval := Set.Icc.infinite (zero_lt_one : (0:ℝ) < 1)
  have hne : Nonempty κ.out := by
    rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_out]; exact hκ
  obtain ⟨φ⟩ : Nonempty (Y ↪ unitInterval) :=
    ⟨(Finite.equivFin Y).toEmbedding.trans (Fin.valEmbedding.trans (Infinite.natEmbedding unitInterval))⟩
  let F : Y → TychonoffCube κ := fun y _ => φ y
  have hF : Continuous F := continuous_pi fun _ => _root_.continuous_of_discreteTopology
  have hinj : Function.Injective F := by
    intro y y' hyy
    have := congrFun hyy hne.some
    exact φ.injective this
  exact ⟨F, (Continuous.isClosedEmbedding hF hinj).isEmbedding⟩

private theorem top_inTychonoffCube_of_compactification (X : Type u) [TopologicalSpace X]
    (K : Compactification X) : InTychonoffCube K := by
  classical
  unfold InTychonoffCube
  have h2 : (2 : Cardinal.{u}) < Cardinal.aleph0 := Cardinal.lt_aleph0.2 ⟨2, by norm_num⟩
  have hpos : (2 : Cardinal.{u}) ^ density X ≠ 0 :=
    (Cardinal.power_pos _ (by norm_num : (0 : Cardinal.{u}) < 2)).ne'
  rcases lt_or_ge (density X) Cardinal.aleph0 with hd | hd
  · have hd2 : (2 : Cardinal.{u}) ^ density X < Cardinal.aleph0 := Cardinal.power_lt_aleph0 h2 hd
    have hfin : Cardinal.mk K.Y < Cardinal.aleph0 :=
      lt_of_le_of_lt (compactification_mk_le_exp_exp_density X K) (Cardinal.power_lt_aleph0 h2 hd2)
    have : Finite K.Y := Cardinal.lt_aleph0_iff_finite.1 hfin
    exact top_embeds_cube_of_finite K.Y _ hpos
  · have hκ : Cardinal.aleph0 ≤ (2 : Cardinal.{u}) ^ density X := hd.trans (Cardinal.cantor _).le
    apply top_embeds_cube_of_card K.Y _ hκ
    obtain ⟨A, hAd, hAc⟩ := exists_dense_mk_eq_density (X := X)
    have hD : Dense (K.c '' A) := DenseRange.dense_image K.dense K.isEmbedding.continuous hAd
    have hinj : Function.Injective (fun f : C(K.Y, unitInterval) => fun a : A => f (K.c a)) := by
      intro f g hfg
      have hEq : ∀ y ∈ K.c '' A, f y = g y := by
        rintro _ ⟨a, ha, rfl⟩
        exact congrFun hfg ⟨a, ha⟩
      have := Continuous.ext_on hD f.continuous g.continuous hEq
      exact ContinuousMap.ext (fun y => congrFun this y)
    have hI : Cardinal.lift.{u} (Cardinal.mk unitInterval) ≤ (2 : Cardinal.{u}) ^ density X := by
      have h1 : Cardinal.mk unitInterval ≤ Cardinal.continuum := by
        rw [← Cardinal.mk_real]
        exact Cardinal.mk_subtype_le _
      have h3 : Cardinal.lift.{u} (Cardinal.mk unitInterval) ≤ Cardinal.lift.{u} Cardinal.continuum :=
        Cardinal.lift_le.2 h1
      rw [Cardinal.lift_continuum] at h3
      exact h3.trans (Cardinal.power_le_power_left two_ne_zero hd)
    have hcard : Cardinal.mk C(K.Y, unitInterval) ≤ (2 : Cardinal.{u}) ^ density X := by
      calc Cardinal.mk C(K.Y, unitInterval) ≤ Cardinal.mk (A → unitInterval) :=
            Cardinal.mk_le_of_injective hinj
        _ = Cardinal.lift.{u} (Cardinal.mk unitInterval) ^ Cardinal.lift.{0} (Cardinal.mk A) :=
            Cardinal.mk_arrow _ _
        _ ≤ ((2 : Cardinal.{u}) ^ density X) ^ Cardinal.lift.{0} (Cardinal.mk A) :=
            Cardinal.power_le_power_right hI
        _ = ((2 : Cardinal.{u}) ^ density X) ^ density X := by rw [hAc]; simp
        _ = (2 : Cardinal.{u}) ^ (density X * density X) := by rw [Cardinal.power_mul]
        _ = (2 : Cardinal.{u}) ^ density X := by rw [Cardinal.mul_eq_self hd]
    exact hcard

/-- The Stone–Čech compactification of a Tychonoff space, as a glossary `Compactification`. -/
private def top_stoneCechCompactification (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X) :
    Compactification X :=
  haveI : T35Space X := (isTychonoff_iff_t35Space (X := X)).1 hX
  { Y := StoneCech X
    c := stoneCechUnit
    isEmbedding := ⟨isInducing_stoneCechUnit, injective_stoneCechUnit_of_t35Space⟩
    dense := denseRange_stoneCechUnit }

/-- Engelking 3.5.10. For a Tychonoff space `X`, the preorder of classes of compactifications `C(X)`
has a largest element (an element that is `≥` every other element). -/
theorem exists_isTop_compactificationClass {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    ∃ K : CompactificationClass X, IsTop K := by
  classical
  let K0 := top_stoneCechCompactification X hX
  have hK0 : InTychonoffCube K0 := top_inTychonoffCube_of_compactification X K0
  obtain ⟨L, hL⟩ := compactificationClass_exists_isLUB_of_nonempty X Set.univ
    ⟨classOf K0 hK0, Set.mem_univ _⟩
  exact ⟨L, fun b => hL.1 (Set.mem_univ b)⟩

end Engelking

end I3_5_10

section I3_5_4

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.5.4. Two compactifications `K₁`, `K₂` of a space `X` are equivalent if and only if each
of them is `≤` the other, in the order on compactifications (3.5.D.order). -/
theorem compactificationEquiv_iff_le_and_ge {X : Type u} [TopologicalSpace X]
    (K₁ K₂ : Compactification X) :
    CompactificationEquiv K₁ K₂ ↔ CompactificationLE K₁ K₂ ∧ CompactificationLE K₂ K₁ := by
  unfold CompactificationEquiv CompactificationLE
  constructor
  · -- An equivalence `f` gives the two maps `f⁻¹` and `f` witnessing the two inequalities.
    rintro ⟨f, hf⟩
    refine ⟨⟨f.symm, f.symm.continuous, fun x => ?_⟩, ⟨f, f.continuous, fun x => hf x⟩⟩
    rw [← hf x, Homeomorph.symm_apply_apply]
  · rintro ⟨⟨g, hg, hgc⟩, ⟨h, hh, hhc⟩⟩
    -- `h ∘ g` is a continuous self-map of `K₂.Y` fixing the dense set `c₂(X)`, hence the identity.
    have hL : ∀ y : K₂.Y, h (g y) = y := by
      have hcl := isClosed_eq_set_of_continuous_of_t2Space (f := fun y : K₂.Y => h (g y))
        (g := id) (hh.comp hg) continuous_id
      have hsub : Set.range K₂.c ⊆ {y : K₂.Y | h (g y) = id y} := by
        rintro _ ⟨x, rfl⟩
        simp only [Set.mem_ofPred_eq, id]
        rw [hgc x, hhc x]
      have hd : closure (Set.range K₂.c) = univ := (K₂.dense : Dense (Set.range K₂.c)).closure_eq
      intro y
      have hy : y ∈ closure (Set.range K₂.c) := by rw [hd]; trivial
      exact (hcl.closure_subset_iff.2 hsub) hy
    -- Symmetrically, `g ∘ h` is the identity on `K₁.Y`.
    have hR : ∀ x : K₁.Y, g (h x) = x := by
      have hcl := isClosed_eq_set_of_continuous_of_t2Space (f := fun x : K₁.Y => g (h x))
        (g := id) (hg.comp hh) continuous_id
      have hsub : Set.range K₁.c ⊆ {x : K₁.Y | g (h x) = id x} := by
        rintro _ ⟨x, rfl⟩
        simp only [Set.mem_ofPred_eq, id]
        rw [hhc x, hgc x]
      have hd : closure (Set.range K₁.c) = univ := (K₁.dense : Dense (Set.range K₁.c)).closure_eq
      intro x
      have hx : x ∈ closure (Set.range K₁.c) := by rw [hd]; trivial
      exact (hcl.closure_subset_iff.2 hsub) hx
    let e : K₁.Y ≃ₜ K₂.Y :=
      { toFun := h
        invFun := g
        left_inv := hR
        right_inv := hL
        continuous_toFun := hh
        continuous_invFun := hg }
    exact ⟨e, fun x => hhc x⟩

end Engelking

end I3_5_4

section I3_5_14

open Set Topology
namespace Engelking

universe u

/-! Auxiliary lemmas (all private). -/
private lemma isEmbedding_of_leftInverseOn {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (c : X → Y) (G : Y → X) (U : Set Y) (hU : IsOpen U) (hG : ContinuousOn G U) (hc : Continuous c)
    (hcU : ∀ x, c x ∈ U) (hGc : ∀ x, G (c x) = x) : IsEmbedding c := by
  refine ⟨⟨le_antisymm (continuous_iff_le_induced.1 hc) ?_⟩, fun a b h => ?_⟩
  · rw [TopologicalSpace.le_def]
    intro s hs
    rw [isOpen_induced_iff]
    refine ⟨U ∩ G ⁻¹' s, hG.isOpen_inter_preimage hU hs, ?_⟩
    ext x
    simp [hcU x, hGc x]
  · have := congrArg G h
    simpa [hGc] using this

private lemma unitSphere_isCompact (n : ℕ) : IsCompact (unitSphere n) := by
  refine Metric.isCompact_of_isClosed_isBounded (isClosed_eq ?_ continuous_const) ?_
  · fun_prop
  · refine (Metric.isBounded_iff_subset_closedBall 0).2 ⟨1, fun x hx => ?_⟩
    have hx' : ∑ i, x i ^ 2 = 1 := hx
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
    intro i
    have h1 : x i ^ 2 ≤ 1 := by
      have := Finset.single_le_sum (f := fun j => x j ^ 2) (fun j _ => sq_nonneg (x j))
        (Finset.mem_univ i)
      linarith
    rw [Real.norm_eq_abs]
    exact (sq_le_one_iff_abs_le_one _).1 h1

private lemma unitSphere_compactSpace (n : ℕ) : CompactSpace (unitSphere n) :=
  isCompact_iff_compactSpace.1 (unitSphere_isCompact n)

private noncomputable def stereoVec (n : ℕ) (x : Fin n → ℝ) : Fin (n + 1) → ℝ :=
  Fin.snoc (α := fun _ => ℝ) (fun i => 2 * x i / (∑ j, x j ^ 2 + 1))
    ((∑ j, x j ^ 2 - 1) / (∑ j, x j ^ 2 + 1))

private lemma stereoVec_mem (n : ℕ) (x : Fin n → ℝ) : stereoVec n x ∈ unitSphere n := by
  show ∑ i, stereoVec n x i ^ 2 = 1
  rw [Fin.sum_univ_castSucc]
  simp only [stereoVec, Fin.snoc_castSucc, Fin.snoc_last]
  have hs : (0 : ℝ) ≤ ∑ j, x j ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
  set s := ∑ j, x j ^ 2 with hsdef
  have hne : s + 1 ≠ 0 := by positivity
  have h1 : ∑ i, (2 * x i / (s + 1)) ^ 2 = 4 * s / (s + 1) ^ 2 := by
    simp only [div_pow, mul_pow]
    rw [← Finset.sum_div, ← Finset.mul_sum]
    norm_num
    rw [hsdef]
  rw [h1]
  field_simp
  ring

private noncomputable def stereoSph (n : ℕ) (x : Fin n → ℝ) : unitSphere n :=
  ⟨stereoVec n x, stereoVec_mem n x⟩

private lemma stereoVec_continuous (n : ℕ) : Continuous (stereoVec n) := by
  have hsum : Continuous fun x : Fin n → ℝ => ∑ j, x j ^ 2 := by fun_prop
  have hpos : ∀ x : Fin n → ℝ, ∑ j, x j ^ 2 + 1 ≠ 0 := fun x => by positivity
  refine continuous_pi fun j => ?_
  induction j using Fin.lastCases with
  | last =>
    simp only [stereoVec, Fin.snoc_last]
    exact (hsum.sub continuous_const).div (hsum.add continuous_const) hpos
  | cast i =>
    simp only [stereoVec, Fin.snoc_castSucc]
    exact (continuous_const.mul (continuous_apply i)).div (hsum.add continuous_const) hpos

private lemma stereoSph_continuous (n : ℕ) : Continuous (stereoSph n) :=
  Continuous.subtype_mk (stereoVec_continuous n) _

private noncomputable def stereoInv (n : ℕ) (z : unitSphere n) : Fin n → ℝ :=
  fun i => z.1 (Fin.castSucc i) / (1 - z.1 (Fin.last n))

private lemma stereoInv_continuousOn (n : ℕ) :
    ContinuousOn (stereoInv n) {z : unitSphere n | z.1 (Fin.last n) ≠ 1} := by
  refine continuousOn_pi.2 fun i => ?_
  refine ContinuousOn.div ?_ ?_ ?_
  · exact (((continuous_apply _).comp continuous_subtypeVal).comp continuous_id).continuousOn
  · exact (continuous_const.sub ((continuous_apply _).comp continuous_subtypeVal)).continuousOn
  · intro z hz
    exact sub_ne_zero.2 (Ne.symm hz)

private lemma stereoInv_stereoSph (n : ℕ) (x : Fin n → ℝ) : stereoInv n (stereoSph n x) = x := by
  funext i
  have hs : (0 : ℝ) ≤ ∑ j, x j ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
  have hne : ∑ j, x j ^ 2 + 1 ≠ 0 := by positivity
  simp only [stereoInv, stereoSph, stereoVec, Fin.snoc_castSucc, Fin.snoc_last]
  field_simp
  ring

private lemma stereoSph_last_ne (n : ℕ) (x : Fin n → ℝ) :
    (stereoSph n x).1 (Fin.last n) ≠ 1 := by
  have hne : ∑ j, x j ^ 2 + 1 ≠ 0 := by
    have hs : (0 : ℝ) ≤ ∑ j, x j ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
    positivity
  intro h
  simp only [stereoSph, stereoVec, Fin.snoc_last] at h
  rw [div_eq_one_iff_eq hne] at h
  linarith

private lemma stereoSph_isEmbedding (n : ℕ) : IsEmbedding (stereoSph n) :=
  isEmbedding_of_leftInverseOn (stereoSph n) (stereoInv n) {z : unitSphere n | z.1 (Fin.last n) ≠ 1}
    (isOpen_ne_fun ((continuous_apply _).comp continuous_subtypeVal) continuous_const)
    (stereoInv_continuousOn n) (stereoSph_continuous n)
    (fun x => stereoSph_last_ne n x) (stereoInv_stereoSph n)

/-- the point of `Sⁿ` omitted by the stereographic projection -/
private noncomputable def northPole (n : ℕ) : unitSphere n :=
  ⟨(Pi.single (Fin.last n) (1 : ℝ) : Fin (n + 1) → ℝ), by
    show ∑ i, (Pi.single (Fin.last n) (1 : ℝ) : Fin (n + 1) → ℝ) i ^ 2 = 1
    rw [Finset.sum_eq_single (Fin.last n)]
    · simp
    · intro b _ hb
      simp [hb]
    · intro h
      exact absurd (Finset.mem_univ _) h⟩

private lemma range_stereoSph (n : ℕ) : range (stereoSph n) = {northPole n}ᶜ := by
  ext z
  simp only [mem_compl_iff, mem_singleton_iff]
  constructor
  · rintro ⟨x, rfl⟩ hz
    apply stereoSph_last_ne n x
    rw [hz]
    simp [northPole]
  · intro hz
    have hzl : z.1 (Fin.last n) ≠ 1 := by
      intro h1
      apply hz
      have hsum : ∑ i, z.1 i ^ 2 = 1 := z.2
      rw [Fin.sum_univ_castSucc, h1] at hsum
      have hzero : ∑ i : Fin n, z.1 (Fin.castSucc i) ^ 2 = 0 := by linarith
      have hz0 : ∀ i : Fin n, z.1 (Fin.castSucc i) = 0 := fun i => by
        have := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg _)).1 hzero i
          (Finset.mem_univ i)
        exact pow_eq_zero_iff two_ne_zero |>.1 this
      apply Subtype.ext
      funext j
      induction j using Fin.lastCases with
      | last => simp [northPole, h1]
      | cast i => simp [northPole, hz0 i]
    refine ⟨stereoInv n z, ?_⟩
    have hb : (1 - z.1 (Fin.last n)) ≠ 0 := sub_ne_zero.2 (Ne.symm hzl)
    have hsq : ∑ i : Fin n, z.1 (Fin.castSucc i) ^ 2 = 1 - z.1 (Fin.last n) ^ 2 := by
      have hsum : ∑ i, z.1 i ^ 2 = 1 := z.2
      rw [Fin.sum_univ_castSucc] at hsum
      linarith
    have hs2 : (∑ i : Fin n, (z.1 (Fin.castSucc i) / (1 - z.1 (Fin.last n))) ^ 2) *
        (1 - z.1 (Fin.last n)) ^ 2 = 1 - z.1 (Fin.last n) ^ 2 := by
      rw [Finset.sum_mul]
      simp only [div_pow, div_mul_cancel₀ _ (pow_ne_zero 2 hb)]
      exact hsq
    have hs1 : (∑ i : Fin n, (z.1 (Fin.castSucc i) / (1 - z.1 (Fin.last n))) ^ 2) *
        (1 - z.1 (Fin.last n)) = 1 + z.1 (Fin.last n) := by
      apply mul_right_cancel₀ hb
      linear_combination hs2
    have hne1 : (∑ i : Fin n, (z.1 (Fin.castSucc i) / (1 - z.1 (Fin.last n))) ^ 2) + 1 ≠ 0 := by
      positivity
    apply Subtype.ext
    funext j
    induction j using Fin.lastCases with
    | last =>
      simp only [stereoSph, stereoVec, stereoInv, Fin.snoc_last]
      rw [div_eq_iff hne1]
      linear_combination hs1
    | cast i =>
      simp only [stereoSph, stereoVec, stereoInv, Fin.snoc_castSucc]
      generalize hS : (∑ i : Fin n, (z.1 (Fin.castSucc i) / (1 - z.1 (Fin.last n))) ^ 2) = s at hs1 hne1 ⊢
      rw [div_eq_iff hne1]
      field_simp
      linear_combination (-z.1 (Fin.castSucc i)) * hs1

private lemma alex_of_embedding {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    [CompactSpace Y] (c : X → Y) (hc : IsEmbedding c) (y : Y) (hy : range c = {y}ᶜ) :
    ∃ h : OnePoint X ≃ₜ Y, ∀ x : X, h (x : OnePoint X) = c x :=
  ⟨OnePoint.equivOfIsEmbeddingOfRangeEq y c hc hy,
    fun x => OnePoint.equivOfIsEmbeddingOfRangeEq_apply_coe y c hc hy x⟩

private lemma dense_of_alex {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [NoncompactSpace X]
    (c : X → Y) (h : OnePoint X ≃ₜ Y) (hc : ∀ x : X, h (x : OnePoint X) = c x) : DenseRange c := by
  have hfun : c = fun x : X => h (x : OnePoint X) := funext fun x => (hc x).symm
  rw [hfun]
  exact DenseRange.comp h.surjective.denseRange OnePoint.denseRange_coe h.continuous
private lemma unitSphere_alexandroff_facts (n : ℕ) :
    IsCompactSpace (unitSphere n) ∧ ∃ c : (Fin n → ℝ) → unitSphere n, IsEmbedding c ∧
      range c = {northPole n}ᶜ := by
  exact ⟨⟨inferInstance, unitSphere_compactSpace n⟩, stereoSph n, stereoSph_isEmbedding n, range_stereoSph n⟩

private noncomputable def lineToFin1 : ℝ ≃ₜ (Fin 1 → ℝ) := (Homeomorph.funUnique (Fin 1) ℝ).symm

private lemma circle_embedding_facts :
    IsEmbedding (fun t : ℝ => stereoSph 1 (lineToFin1 t)) ∧
      range (fun t : ℝ => stereoSph 1 (lineToFin1 t)) = {northPole 1}ᶜ := by
  refine ⟨(stereoSph_isEmbedding 1).comp lineToFin1.isEmbedding, ?_⟩
  have hsurj : Function.Surjective (lineToFin1) := lineToFin1.surjective
  rw [show (fun t : ℝ => stereoSph 1 (lineToFin1 t)) = (stereoSph 1) ∘ lineToFin1 from rfl,
    hsurj.range_comp, range_stereoSph]

/-- the open-interval parametrisation `ℝ → (0,1)` -/
private noncomputable def halfLine (t : ℝ) : ℝ := (1 + t / (1 + |t|)) / 2

private lemma abs_div_one_add_abs_lt (t : ℝ) : |t / (1 + |t|)| < 1 := by
  rw [abs_div, abs_of_pos (by positivity : (0:ℝ) < 1 + |t|), div_lt_one (by positivity)]
  linarith

private lemma halfLine_mem (t : ℝ) : halfLine t ∈ Set.Icc (0:ℝ) 1 ∧ halfLine t ≠ 0 ∧ halfLine t ≠ 1 := by
  have h := abs_lt.1 (abs_div_one_add_abs_lt t)
  have hpos : (0:ℝ) < 1 + |t| := by positivity
  unfold halfLine
  refine ⟨⟨by linarith [h.1], by linarith [h.2]⟩, ?_, ?_⟩
  · intro h0; have := h.1; have : t / (1 + |t|) = -1 := by linarith
    linarith [h.1]
  · intro h1; linarith [h.2]

private noncomputable def halfUI (t : ℝ) : unitInterval :=
  ⟨halfLine t, (halfLine_mem t).1⟩

private lemma halfUI_continuous : Continuous halfUI := by
  have hne : ∀ t : ℝ, 1 + |t| ≠ 0 := fun t => by positivity
  have hcont : Continuous fun t : ℝ => t / (1 + |t|) :=
    continuous_id.div (continuous_const.add continuous_abs) hne
  exact Continuous.subtype_mk ((continuous_const.add hcont).div_const 2) _

private noncomputable def unitIntervalInv (s : unitInterval) : ℝ :=
  (2 * (s : ℝ) - 1) / (1 - |2 * (s : ℝ) - 1|)

private lemma unitIntervalInv_continuousOn :
    ContinuousOn unitIntervalInv {s : unitInterval | (s : ℝ) ≠ 0 ∧ (s : ℝ) ≠ 1} := by
  have hc : Continuous fun s : unitInterval => (s : ℝ) := continuous_subtypeVal
  refine ContinuousOn.div ?_ ?_ ?_
  · exact ((hc.const_mul 2).sub continuous_const).continuousOn
  · exact (continuous_const.sub (((hc.const_mul 2).sub continuous_const).abs)).continuousOn
  · intro s hs
    have h0 : 0 < (s : ℝ) := lt_of_le_of_ne s.2.1 (Ne.symm hs.1)
    have h1 : (s : ℝ) < 1 := lt_of_le_of_ne s.2.2 hs.2
    have hu : |2 * (s : ℝ) - 1| < 1 := abs_lt.2 ⟨by linarith, by linarith⟩
    exact (sub_pos.2 hu).ne'

private lemma unitIntervalInv_halfUI (t : ℝ) : unitIntervalInv (halfUI t) = t := by
  have hpos : (0:ℝ) < 1 + |t| := by positivity
  unfold unitIntervalInv halfUI halfLine
  simp only
  have hu : (2 * ((1 + t / (1 + |t|)) / 2) - 1) = t / (1 + |t|) := by ring
  rw [hu, abs_div, abs_of_pos hpos]
  have h1 : 1 - |t| / (1 + |t|) = 1 / (1 + |t|) := by
    field_simp
    ring
  rw [h1]
  field_simp

private lemma halfLine_unitIntervalInv (s : ℝ) (h0 : 0 < s) (h1 : s < 1) :
    halfLine ((2 * s - 1) / (1 - |2 * s - 1|)) = s := by
  have hu : |2 * s - 1| < 1 := abs_lt.2 ⟨by linarith, by linarith⟩
  have hp : 0 < 1 - |2 * s - 1| := by linarith
  unfold halfLine
  rw [abs_div, abs_of_pos hp]
  have hB : (1 - |2 * s - 1|) ≠ 0 := hp.ne'
  have key : (2 * s - 1) / (1 - |2 * s - 1|) /
      (1 + |2 * s - 1| / (1 - |2 * s - 1|)) = 2 * s - 1 := by
    field_simp
    ring
  rw [key]
  ring

private lemma halfUI_isEmbedding : IsEmbedding halfUI :=
  isEmbedding_of_leftInverseOn halfUI unitIntervalInv
    {s : unitInterval | (s : ℝ) ≠ 0 ∧ (s : ℝ) ≠ 1}
    (IsOpen.inter (isOpen_ne_fun continuous_subtypeVal continuous_const)
      (isOpen_ne_fun continuous_subtypeVal continuous_const))
    unitIntervalInv_continuousOn halfUI_continuous
    (fun t => ⟨(halfLine_mem t).2.1, (halfLine_mem t).2.2⟩) unitIntervalInv_halfUI

private lemma unitInterval_denseRange_halfUI : DenseRange halfUI := by
  have hd0 : Dense ({(0 : unitInterval)}ᶜ : Set unitInterval) := dense_compl_singleton _
  have hd1 : Dense ({(1 : unitInterval)}ᶜ : Set unitInterval) := dense_compl_singleton _
  have hdense : Dense ({(0 : unitInterval)}ᶜ ∩ {(1 : unitInterval)}ᶜ : Set unitInterval) :=
    hd0.inter_of_isOpen_left hd1 (isOpen_compl_singleton)
  have hrange : range halfUI = ({(0 : unitInterval)}ᶜ ∩ {(1 : unitInterval)}ᶜ) := by
    ext s
    constructor
    · rintro ⟨t, rfl⟩
      exact ⟨fun h => (halfLine_mem t).2.1 (congrArg Subtype.val h),
        fun h => (halfLine_mem t).2.2 (congrArg Subtype.val h)⟩
    · rintro ⟨hs0, hs1⟩
      refine ⟨unitIntervalInv s, ?_⟩
      have hs0' : (s : ℝ) ≠ 0 := fun h => hs0 (Subtype.ext (by simpa using h))
      have hs1' : (s : ℝ) ≠ 1 := fun h => hs1 (Subtype.ext (by simpa using h))
      apply Subtype.ext
      exact halfLine_unitIntervalInv _ (lt_of_le_of_ne s.2.1 (Ne.symm hs0'))
        (lt_of_le_of_ne s.2.2 hs1')
  unfold DenseRange
  rw [hrange]
  exact hdense

private lemma embedding_of_discrete_open {X Y : Type*} [TopologicalSpace X] [DiscreteTopology X]
    [TopologicalSpace Y] (c : X → Y) (hinj : Function.Injective c)
    (hopen : ∀ s : Set X, IsOpen (c '' s)) : IsEmbedding c := by
  refine ⟨⟨DiscreteTopology.eq_bot.trans (le_antisymm bot_le ?_)⟩, hinj⟩
  rw [TopologicalSpace.le_def]
  intro s _
  rw [isOpen_induced_iff]
  exact ⟨c '' s, hopen s, hinj.preimage_image s⟩

private lemma aSpace_exists_some_mem (m : Cardinal.{u}) [Infinite (DiscreteSpace m)]
    {V : Set (ASpace m)} (hV : IsOpen V) (hn : (none : ASpace m) ∈ V) :
    ∃ a : DiscreteSpace m, (some a : ASpace m) ∈ V := by
  by_contra hcon
  have hcon' : ∀ a : DiscreteSpace m, (some a : ASpace m) ∉ V := fun a h => hcon ⟨a, h⟩
  have hfin := ((isOpen_aSpace_iff m V).1 hV).resolve_left (not_not.2 hn)
  have hsub : Set.range (fun a : DiscreteSpace m => (some a : ASpace m)) ⊆ Vᶜ := by
    rintro _ ⟨a, rfl⟩
    exact hcon' a
  exact (Set.infinite_range_of_injective (fun a b h => Option.some_injective _ h)) (hfin.subset hsub)

private def aSome_I3_5_14 (m : Cardinal.{u}) (x : DiscreteSpace m) : ASpace m := (some x : ASpace m)

private lemma aSome_injective (m : Cardinal.{u}) : Function.Injective (aSome_I3_5_14 m) :=
  fun _ _ h => Option.some_injective _ h

private lemma aSome_range (m : Cardinal.{u}) : Set.range (aSome_I3_5_14 m) = {none}ᶜ := by
  ext y
  constructor
  · rintro ⟨a, rfl⟩
    exact Option.some_ne_none a
  · intro hy
    cases y with
    | none => exact absurd rfl hy
    | some a => exact ⟨a, rfl⟩

private lemma aSome_isEmbedding (m : Cardinal.{u}) : IsEmbedding (aSome_I3_5_14 m) :=
  embedding_of_discrete_open _ (aSome_injective m) (fun s => by
    refine (isOpen_aSpace_iff m _).2 (Or.inl ?_)
    rintro ⟨x, _, hx⟩
    exact Option.some_ne_none x hx)

private lemma discrete_sum_card (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (k : ℕ) (hk : 1 ≤ k) :
    Cardinal.mk (DiscreteSpace m × Fin k) = Cardinal.mk (DiscreteSpace m) := by
  rw [Cardinal.mk_prod, Cardinal.mk_fin, mk_discreteSpace]
  simp only [Cardinal.lift_uzero, Cardinal.lift_natCast]
  have hk1 : (k : Cardinal.{u}) ≠ 0 := by exact_mod_cast (by omega : k ≠ 0)
  have hkm : (k : Cardinal.{u}) ≤ m := le_trans Cardinal.natCast_le_aleph0 hm
  exact Cardinal.mul_eq_left hm hkm hk1

/-! ### The ordinal space `W` -/

private lemma ordinalW_limit : Order.IsSuccLimit (Ordinal.omega 1) := Cardinal.isSuccLimit_omega 1

private noncomputable def ordinalWTop_I3_5_14 : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private lemma le_ordinalWTop_I3_5_14 (z : OrdinalW) : z ≤ ordinalWTop_I3_5_14 := by
  show z.1 ≤ Ordinal.omega 1
  exact Set.mem_Iic.1 z.2

private lemma ordinalWZero_le_I3_5_14 (z : OrdinalW) : ordinalWZero ≤ z := by
  show (0 : Ordinal) ≤ z.1
  exact zero_le

private lemma ordinalWZero_ne_top : ordinalWZero ≠ ordinalWTop_I3_5_14 := by
  intro h
  have h1 : (0 : Ordinal) = Ordinal.omega 1 := congrArg Subtype.val h
  exact ordinalW_limit.not_isMin (h1 ▸ isMin_bot)

private local instance ordinalW_wellFoundedLT_I3_5_14 : WellFoundedLT OrdinalW :=
  inferInstanceAs (WellFoundedLT (Set.Iic (Ordinal.omega 1)))

private lemma ordinalW_finite_cover {ι : Type*} (V : ι → Set OrdinalW) (hV : ∀ i, IsOpen (V i))
    (hcov : ∀ x, ∃ i, x ∈ V i) (x : OrdinalW) :
    ∃ F : Finset ι, ∀ z, z ≤ x → ∃ i ∈ F, z ∈ V i := by
  classical
  induction x using WellFoundedLT.induction with
  | _ x ih =>
    obtain ⟨i₀, hi₀⟩ := hcov x
    by_cases hx0 : x = ordinalWZero
    · refine ⟨{i₀}, fun z hz => ⟨i₀, Finset.mem_singleton_self _, ?_⟩⟩
      have hz0 : z = ordinalWZero := le_antisymm (hx0 ▸ hz) (ordinalWZero_le_I3_5_14 z)
      rw [hz0]
      rw [hx0] at hi₀
      exact hi₀
    · obtain ⟨B, hB, hxB, hBsub⟩ :=
        (isBase_iff_isTopologicalBasis.1 ordinalWBase_isBase).exists_subset_of_mem_open hi₀ (hV i₀)
      rcases hB with ⟨y, x', _, rfl⟩ | hB0
      · have hyx : y < x := hxB.1
        obtain ⟨F, hF⟩ := ih y hyx
        refine ⟨insert i₀ F, fun z hz => ?_⟩
        by_cases hzy : z ≤ y
        · obtain ⟨i, hi, hzi⟩ := hF z hzy
          exact ⟨i, Finset.mem_insert_of_mem hi, hzi⟩
        · exact ⟨i₀, Finset.mem_insert_self _ _, hBsub ⟨lt_of_not_ge hzy, le_trans hz hxB.2⟩⟩
      · rw [Set.mem_singleton_iff.1 hB0, Set.mem_singleton_iff] at hxB
        exact absurd hxB hx0

private lemma ordinalW_compactSpace : CompactSpace OrdinalW := by
  refine ⟨isCompact_iff_finite_subcover.2 fun {ι} V hV hcov => ?_⟩
  obtain ⟨F, hF⟩ := ordinalW_finite_cover V hV
    (fun x => Set.mem_iUnion.1 (hcov (Set.mem_univ x))) ordinalWTop_I3_5_14
  refine ⟨F, fun z _ => ?_⟩
  obtain ⟨i, hi, hzi⟩ := hF z (le_ordinalWTop_I3_5_14 z)
  exact Set.mem_iUnion₂.2 ⟨i, hi, hzi⟩


/-- Engelking 3.5.14: the circle `S¹` is a compactification of `ℝ`. It is compact (Hausdorff and quasi-compact),
and there is an embedding of `ℝ` into it with dense image. -/
theorem circle_isCompactification_real :
    IsCompactSpace Circle ∧ ∃ c : ℝ → Circle, IsEmbedding c ∧ DenseRange c := by
  have hK : CompactSpace (unitSphere 1) := unitSphere_compactSpace 1
  have hcpt : IsCompactSpace Circle := ⟨inferInstance, hK⟩
  obtain ⟨hc, hr⟩ := circle_embedding_facts
  obtain ⟨h, hh⟩ := alex_of_embedding _ hc (northPole 1) hr
  exact ⟨hcpt, _, hc, dense_of_alex _ h hh⟩


/-- Engelking 3.5.14: the closed interval `I` is a compactification of `ℝ`. It is compact, and there is an embedding
of `ℝ` into it with dense image. -/
theorem unitInterval_isCompactification_real :
    IsCompactSpace unitInterval ∧ ∃ c : ℝ → unitInterval, IsEmbedding c ∧ DenseRange c := by
  exact
    ⟨⟨inferInstance, inferInstance⟩, halfUI, halfUI_isEmbedding, unitInterval_denseRange_halfUI⟩


/-- Engelking 3.5.14: the circle `S¹` is the Alexandroff compactification of `ℝ`. Its compactification map is the
embedding `c` and it is identified with the one-point compactification `OnePoint ℝ` by a homeomorphism `h`
that is `c` on `ℝ`. -/
theorem circle_isAlexandroffCompactification_real :
    IsCompactSpace Circle ∧ ∃ c : ℝ → Circle, IsEmbedding c ∧ DenseRange c ∧
      ∃ h : OnePoint ℝ ≃ₜ Circle, ∀ x : ℝ, h (x : OnePoint ℝ) = c x := by
  have hK : CompactSpace (unitSphere 1) := unitSphere_compactSpace 1
  have hcpt : IsCompactSpace Circle := ⟨inferInstance, hK⟩
  obtain ⟨hc, hr⟩ := circle_embedding_facts
  obtain ⟨h, hh⟩ := alex_of_embedding _ hc (northPole 1) hr
  exact ⟨hcpt, _, hc, dense_of_alex _ h hh, h, hh⟩


/-- Engelking 3.5.14: for `n ≥ 1`, the `n`-sphere `Sⁿ` is a compactification of the Euclidean space `ℝⁿ`. It is
compact, and there is an embedding of `ℝⁿ` into it with dense image. The hypothesis `1 ≤ n` is the degenerate-case
convention of `docs/DECISIONS.md` D7: for `n = 0` the sphere is two points, and a single point is not dense in it. -/
theorem sphere_isCompactification_euclidean (n : ℕ) (hn : 1 ≤ n) :
    IsCompactSpace ↥(unitSphere n) ∧
      ∃ c : (Fin n → ℝ) → ↥(unitSphere n), IsEmbedding c ∧ DenseRange c := by
  obtain ⟨hcpt, c, hc, hr⟩ := unitSphere_alexandroff_facts n
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  have : NoncompactSpace (Fin n → ℝ) := inferInstance
  have : CompactSpace (unitSphere n) := unitSphere_compactSpace n
  have hcpt : IsCompactSpace (unitSphere n) := ⟨inferInstance, unitSphere_compactSpace n⟩
  obtain ⟨h, hh⟩ := alex_of_embedding c hc (northPole n) hr
  exact ⟨hcpt, c, hc, dense_of_alex c h hh⟩


/-- Engelking 3.5.14: for every `n`, the `n`-cube `Iⁿ` is a compactification of the Euclidean space `ℝⁿ`. It is
compact, and there is an embedding of `ℝⁿ` into it with dense image. -/
theorem cube_isCompactification_euclidean (n : ℕ) :
    IsCompactSpace (Fin n → unitInterval) ∧
      ∃ c : (Fin n → ℝ) → (Fin n → unitInterval), IsEmbedding c ∧ DenseRange c := by
  exact
    ⟨⟨inferInstance, inferInstance⟩, Pi.map (fun _ : Fin n => halfUI),
      IsEmbedding.piMap (fun _ => halfUI_isEmbedding),
      DenseRange.piMap (fun _ => unitInterval_denseRange_halfUI)⟩


/-- Engelking 3.5.14: for every `n`, the `n`-sphere `Sⁿ` is the Alexandroff compactification of `ℝⁿ`. It is compact,
and its compactification map `c` is identified with the one-point compactification `OnePoint (Fin n → ℝ)` by a
homeomorphism `h` that is `c` on `ℝⁿ`. (For `n = 0` both sides are two-point spaces, so this holds without a
restriction on `n`.) -/
theorem sphere_isAlexandroffCompactification_euclidean (n : ℕ) (hn : 1 ≤ n) :
    IsCompactSpace ↥(unitSphere n) ∧
      ∃ c : (Fin n → ℝ) → ↥(unitSphere n), IsEmbedding c ∧ DenseRange c ∧
        ∃ h : OnePoint (Fin n → ℝ) ≃ₜ ↥(unitSphere n),
          ∀ x : Fin n → ℝ, h (x : OnePoint (Fin n → ℝ)) = c x := by
  obtain ⟨hcpt, c, hc, hr⟩ := unitSphere_alexandroff_facts n
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  have : NoncompactSpace (Fin n → ℝ) := inferInstance
  have : CompactSpace (unitSphere n) := unitSphere_compactSpace n
  obtain ⟨h, hh⟩ := alex_of_embedding c hc (northPole n) hr
  exact ⟨hcpt, c, hc, dense_of_alex c h hh, h, hh⟩

/-- Engelking 3.5.14: the ordinal space `W` is the Alexandroff compactification of its subspace `W₀ = W ∖ {ω₁}`.
It is compact, the inclusion of `W₀` is a dense embedding, and the one-point compactification of `W₀` is
identified with `W` by a homeomorphism that restricts to the inclusion. -/
theorem ordinalW_isAlexandroffCompactification_ordinalW0 :
    IsCompactSpace OrdinalW ∧
      IsEmbedding (Subtype.val : ↥ordinalW0 → OrdinalW) ∧
      DenseRange (Subtype.val : ↥ordinalW0 → OrdinalW) ∧
      ∃ h : OnePoint ↥ordinalW0 ≃ₜ OrdinalW, ∀ x : ↥ordinalW0, h (x : OnePoint ↥ordinalW0) = x.1 := by
  have hT2 : T2Space OrdinalW := ordinalW_t2Space
  have hcpt : CompactSpace OrdinalW := ordinalW_compactSpace
  have hemb : IsEmbedding (Subtype.val : ↥ordinalW0 → OrdinalW) := Topology.IsEmbedding.subtypeVal
  have hrange : Set.range (Subtype.val : ↥ordinalW0 → OrdinalW) = {ordinalWTop_I3_5_14}ᶜ := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩ hx
      exact y.2 (congrArg Subtype.val hx)
    · intro hx
      exact ⟨⟨x, fun h => hx (Subtype.ext h)⟩, rfl⟩
  have hdense : DenseRange (Subtype.val : ↥ordinalW0 → OrdinalW) := by
    unfold DenseRange
    rw [dense_iff_inter_open]
    rintro U hU ⟨y, hy⟩
    by_cases hyt : y = ordinalWTop_I3_5_14
    · obtain ⟨B, hB, hyB, hBU⟩ :=
        (isBase_iff_isTopologicalBasis.1 ordinalWBase_isBase).exists_subset_of_mem_open hy hU
      rcases hB with ⟨a, b, hab, rfl⟩ | hB0
      · have hay : a < y := hyB.1
        have hay' : a.1 < Ordinal.omega 1 := by
          rw [hyt] at hay
          exact hay
        have hsucc : Order.succ a.1 < Ordinal.omega 1 := ordinalW_limit.succ_lt hay'
        let z : OrdinalW := ⟨Order.succ a.1, Set.mem_Iic.2 hsucc.le⟩
        have hz0 : z.1 ≠ Ordinal.omega 1 := hsucc.ne
        have hazz : a < z := by
          show a.1 < Order.succ a.1
          exact Order.lt_succ_of_not_isMax (not_isMax_of_lt hay')
        have hzy : z ≤ b := by
          have h1 : z ≤ ordinalWTop_I3_5_14 := le_ordinalWTop_I3_5_14 z
          have h2 : ordinalWTop_I3_5_14 ≤ b := by
            rw [← hyt]
            exact hyB.2
          exact le_trans h1 h2
        exact ⟨z, hBU ⟨hazz, hzy⟩, ⟨⟨z, hz0⟩, rfl⟩⟩
      · have hB' := Set.mem_singleton_iff.1 hB0
        subst hB'
        have hy0 : y = ordinalWZero := Set.mem_singleton_iff.1 hyB
        exact absurd (hyt.symm.trans hy0) (fun h => ordinalWZero_ne_top h.symm)
    · exact ⟨y, hy, ⟨⟨y, fun h => hyt (Subtype.ext h)⟩, rfl⟩⟩
  obtain ⟨h, hh⟩ := alex_of_embedding (Subtype.val : ↥ordinalW0 → OrdinalW) hemb ordinalWTop_I3_5_14 hrange
  exact ⟨⟨hT2, hcpt⟩, hemb, hdense, h, hh⟩


/-- Engelking 3.5.14: for an infinite cardinal `m`, the space `A(m)` is the Alexandroff compactification of the
discrete space `D(m)`. It is compact, the map sending each point of `D(m)` to the same point of `A(m)` is a dense
embedding, and the one-point compactification of `D(m)` is identified with `A(m)` by a homeomorphism restricting to
that map. -/
theorem aSpace_isAlexandroffCompactification_discreteSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsCompactSpace (ASpace m) ∧
      ∃ c : DiscreteSpace m → ASpace m, (∀ x : DiscreteSpace m, c x = (some x : ASpace m)) ∧
        IsEmbedding c ∧ DenseRange c ∧
        ∃ h : OnePoint (DiscreteSpace m) ≃ₜ ASpace m,
          ∀ x : DiscreteSpace m, h (x : OnePoint (DiscreteSpace m)) = c x := by
  have hinf : Infinite (DiscreteSpace m) := Cardinal.infinite_iff.2 (by rw [mk_discreteSpace]; exact hm)
  obtain ⟨hT2, hC⟩ := isCompactSpace_iff.1 (isCompactSpace_aSpace m hm)
  have hc := aSome_isEmbedding m
  obtain ⟨h, hh⟩ := alex_of_embedding (aSome_I3_5_14 m) hc none (aSome_range m)
  have hdense : DenseRange (aSome_I3_5_14 m) := by
    unfold DenseRange
    rw [dense_iff_inter_open]
    rintro U hU ⟨y, hy⟩
    cases y with
    | none =>
      obtain ⟨a, ha⟩ := aSpace_exists_some_mem m hU hy
      exact ⟨aSome_I3_5_14 m a, ha, a, rfl⟩
    | some a => exact ⟨aSome_I3_5_14 m a, hy, a, rfl⟩
  exact ⟨isCompactSpace_aSpace m hm, aSome_I3_5_14 m, fun x => rfl, hc, hdense, h, fun x => hh x⟩


/-- Engelking 3.5.14: for an infinite cardinal `m` and every finite number `k ≥ 1` of summands, the topological sum
`A(m) ⊕ … ⊕ A(m)` (`k` copies) is a compactification of the discrete space `D(m)`. -/
theorem sum_aSpace_isCompactification_discreteSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (k : ℕ) (hk : 1 ≤ k) :
    IsCompactSpace (Σ _ : Fin k, ASpace m) ∧
      ∃ c : DiscreteSpace m → (Σ _ : Fin k, ASpace m), IsEmbedding c ∧ DenseRange c := by
  have hinf : Infinite (DiscreteSpace m) := Cardinal.infinite_iff.2 (by rw [mk_discreteSpace]; exact hm)
  obtain ⟨hT2, hC⟩ := isCompactSpace_iff.1 (isCompactSpace_aSpace m hm)
  have hsum : IsCompactSpace (Σ _ : Fin k, ASpace m) := ⟨inferInstance, inferInstance⟩
  obtain ⟨e⟩ := Cardinal.eq.1 (discrete_sum_card m hm k hk).symm
  let c : DiscreteSpace m → (Σ _ : Fin k, ASpace m) := fun x => ⟨(e x).2, aSome_I3_5_14 m (e x).1⟩
  have hkey : ∀ (x : DiscreteSpace m) (i : Fin k), c x ≠ ⟨i, none⟩ := fun x i h => by
    have h2 := eq_of_heq (Sigma.mk.inj_iff.1 h).2
    exact Option.some_ne_none _ h2
  have hinj : Function.Injective c := by
    intro x y hxy
    have h1 := (Sigma.mk.inj_iff.1 hxy).1
    have h2 := eq_of_heq (Sigma.mk.inj_iff.1 hxy).2
    have h3 : (e x).1 = (e y).1 := aSome_injective m h2
    exact e.injective (Prod.ext h3 h1)
  have hc : IsEmbedding c := by
    refine embedding_of_discrete_open c hinj (fun s => ?_)
    rw [isOpen_sigma_iff]
    intro i
    refine (isOpen_aSpace_iff m _).2 (Or.inl ?_)
    rintro ⟨x, _, hx⟩
    exact hkey x i hx
  refine ⟨hsum, c, hc, ?_⟩
  unfold DenseRange
  rw [dense_iff_inter_open]
  rintro U hU ⟨⟨i, y⟩, hy⟩
  have hpt : ∀ (a : DiscreteSpace m), c (e.symm (a, i)) = ⟨i, aSome_I3_5_14 m a⟩ := fun a => by
    simp [c]
  cases y with
  | none =>
    have hV : IsOpen ((fun z : ASpace m => (⟨i, z⟩ : Σ _ : Fin k, ASpace m)) ⁻¹' U) :=
      hU.preimage continuous_sigmaMk
    obtain ⟨a, ha⟩ := aSpace_exists_some_mem m hV hy
    exact ⟨c (e.symm (a, i)), by rw [hpt]; exact ha, e.symm (a, i), rfl⟩
  | some a => exact ⟨c (e.symm (a, i)), by rw [hpt]; exact hy, e.symm (a, i), rfl⟩


/-! ### Helpers for the Alexandroff double circle (Engelking 3.1.26) -/

private lemma dc_nbhd_axioms_I3_5_14 : NbhdSystemAxioms doubleCircleNbhd :=
  ⟨alexandroffDoubleCircle_openNbhd_BP1.1, alexandroffDoubleCircle_openNbhd_BP1.2,
    alexandroffDoubleCircle_openNbhd_BP2, alexandroffDoubleCircle_openNbhd_BP3⟩

private lemma dc_t2_I3_5_14 : T2Space AlexandroffDoubleCircle := alexandroffDoubleCircle_openNbhd_t2Space

private lemma dc_isOpen_iff {U : Set AlexandroffDoubleCircle} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V ∈ doubleCircleNbhd x, V ⊆ U := by
  constructor
  · intro hU x hx
    obtain ⟨A, hA, rfl⟩ := dc_nbhd_axioms_I3_5_14.isOpen_topologyOfNbhdSystem_iff.1 hU
    obtain ⟨W, hWA, hxW⟩ := Set.mem_sUnion.1 hx
    obtain ⟨y, hy⟩ := Set.mem_iUnion.1 (hA hWA)
    obtain ⟨V, hV, hVW⟩ := dc_nbhd_axioms_I3_5_14.trans x y W hxW hy
    exact ⟨V, hV, hVW.trans (Set.subset_sUnion_of_mem hWA)⟩
  · intro h
    rw [dc_nbhd_axioms_I3_5_14.isOpen_topologyOfNbhdSystem_iff]
    refine ⟨{W | W ∈ ⋃ x, doubleCircleNbhd x ∧ W ⊆ U}, fun W hW => hW.1, ?_⟩
    apply Set.Subset.antisymm
    · intro x hx
      obtain ⟨V, hV, hVU⟩ := h x hx
      exact Set.mem_sUnion.2 ⟨V, ⟨Set.mem_iUnion.2 ⟨x, hV⟩, hVU⟩, dc_nbhd_axioms_I3_5_14.mem x V hV⟩
    · rintro x ⟨W, ⟨_, hWU⟩, hxW⟩
      exact hWU hxW

private lemma dc_mem_C2 {z : AlexandroffDoubleCircle} (h : z.1 ∈ circleC2) :
    ({z} : Set AlexandroffDoubleCircle) ∈ doubleCircleNbhd z :=
  Or.inr ⟨h, rfl⟩

private lemma dc_isOpen_singleton {q : AlexandroffDoubleCircle} (hq : q.1 ∈ circleC2) :
    IsOpen ({q} : Set AlexandroffDoubleCircle) := by
  rw [dc_isOpen_iff]
  rintro x rfl
  exact ⟨{x}, dc_mem_C2 hq, subset_rfl⟩

private lemma dc_mem_cases (q : AlexandroffDoubleCircle) : q.1 ∈ circleC1 ∨ q.1 ∈ circleC2 := q.2

private lemma dc_C1_C2 {p : ℝ × ℝ} (h1 : p ∈ circleC1) (h2 : p ∈ circleC2) : False := by
  have a : p.1 ^ 2 + p.2 ^ 2 = 1 := h1
  have b : p.1 ^ 2 + p.2 ^ 2 = 2 := h2
  linarith

private noncomputable def dcPsi (t : ℝ) : ℝ × ℝ := (Real.cos t, Real.sin t)

private lemma dcPsi_mem (t : ℝ) : dcPsi t ∈ circleC1 := Real.cos_sq_add_sin_sq t

private lemma projC1ToC2_mem {w : ℝ × ℝ} (hw : w ∈ circleC1) : projC1ToC2 w ∈ circleC2 := by
  have h : w.1 ^ 2 + w.2 ^ 2 = 1 := hw
  show (projC1ToC2 w).1 ^ 2 + (projC1ToC2 w).2 ^ 2 = 2
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have e : (projC1ToC2 w).1 ^ 2 + (projC1ToC2 w).2 ^ 2 = (Real.sqrt 2 ^ 2) * (w.1 ^ 2 + w.2 ^ 2) := by
    simp only [projC1ToC2, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    ring
  rw [e, h2, h]
  norm_num

private def dcOfC1 (p : ℝ × ℝ) (hp : p ∈ circleC1) : AlexandroffDoubleCircle :=
  (⟨p, Or.inl hp⟩ : ↥(circleC1 ∪ circleC2))

private def dcOfC2 (p : ℝ × ℝ) (hp : p ∈ circleC2) : AlexandroffDoubleCircle :=
  (⟨p, Or.inr hp⟩ : ↥(circleC1 ∪ circleC2))

private lemma dc_ext {p q : AlexandroffDoubleCircle} (h : p.1 = q.1) : p = q := Subtype.ext h

/-- the point `ψ(t) = (cos t, sin t)` of `C₁` -/
private noncomputable def dcPt (t : ℝ) : AlexandroffDoubleCircle := dcOfC1 (dcPsi t) (dcPsi_mem t)

/-- the point `p(ψ(t)) = √2 · ψ(t)` of `C₂` -/
private noncomputable def dcPt2 (t : ℝ) : AlexandroffDoubleCircle :=
  dcOfC2 (projC1ToC2 (dcPsi t)) (projC1ToC2_mem (dcPsi_mem t))

private lemma dcPsi_eq_rot (s t : ℝ) : dcPsi t = rotPlane (t - s) (dcPsi s) := by
  simp only [dcPsi, rotPlane]
  have h1 : t - s + s = t := by ring
  rw [Prod.mk.injEq]
  constructor
  · rw [← Real.cos_add, h1]
  · rw [← Real.sin_add, h1]

private lemma dc_arc_of_close (s t : ℝ) (j : ℕ+) (h : |t - s| < 1 / (2 * ((j : ℕ) : ℝ))) :
    dcPsi t ∈ arcOfC1 (dcPsi s) j :=
  ⟨t - s, h, dcPsi_eq_rot s t⟩

private lemma dc_mem_arc_nbhd {s t : ℝ} {j : ℕ+} (h : |t - s| < 1 / (2 * ((j : ℕ) : ℝ))) :
    dcPt t ∈ doubleCircleU (dcPt s) j :=
  Set.mem_union_left _ (dc_arc_of_close s t j h)

private lemma dc_mem_proj_nbhd {s t : ℝ} {j : ℕ+} (h : |t - s| < 1 / (2 * ((j : ℕ) : ℝ)))
    (hne : dcPsi t ≠ dcPsi s) : dcPt2 t ∈ doubleCircleU (dcPt s) j :=
  Set.mem_union_right _ ⟨dcPsi t, ⟨dc_arc_of_close s t j h, hne⟩, rfl⟩

private lemma dcPsi_ne (s ε : ℝ) (hε : 0 < ε) (hε2 : ε < 2 * Real.pi) : dcPsi (s + ε) ≠ dcPsi s := by
  intro h
  simp only [dcPsi, Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  have hc := Real.cos_sub (s + ε) s
  rw [add_sub_cancel_left, h1, h2] at hc
  have hcos1 : Real.cos ε = 1 := by
    rw [hc]
    have := Real.sin_sq_add_cos_sq s
    nlinarith
  exact hε.ne' ((Real.cos_eq_one_iff_of_lt_of_lt (by linarith [Real.pi_pos]) hε2).1 hcos1)

private lemma dcPsi_param (w : ℝ × ℝ) (hw : w ∈ circleC1) :
    ∃ t ∈ Set.Icc (0:ℝ) (2 * Real.pi), w = dcPsi t := by
  have hw' : w.1 ^ 2 + w.2 ^ 2 = 1 := hw
  obtain ⟨x, y⟩ := w
  simp only at hw'
  have hx1 : -1 ≤ x := by nlinarith [sq_nonneg y, sq_nonneg (x + 1)]
  have hx2 : x ≤ 1 := by nlinarith [sq_nonneg y, sq_nonneg (x - 1)]
  have hcos : Real.cos (Real.arccos x) = x := Real.cos_arccos hx1 hx2
  have hsin : Real.sin (Real.arccos x) = |y| := by
    rw [Real.sin_arccos, show 1 - x ^ 2 = y ^ 2 by linarith, Real.sqrt_sq_eq_abs]
  have ha0 : 0 ≤ Real.arccos x := Real.arccos_nonneg x
  have haπ : Real.arccos x ≤ Real.pi := Real.arccos_le_pi x
  rcases le_or_gt 0 y with hy | hy
  · refine ⟨Real.arccos x, ⟨ha0, by linarith [Real.pi_pos]⟩, ?_⟩
    simp only [dcPsi]
    rw [hcos, hsin, abs_of_nonneg hy]
  · refine ⟨2 * Real.pi - Real.arccos x, ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩, ?_⟩
    simp only [dcPsi]
    rw [Real.cos_two_pi_sub, Real.sin_two_pi_sub, hcos, hsin, abs_of_neg hy]
    simp

private lemma dc_exists_C2_in (y : AlexandroffDoubleCircle) (hy : y.1 ∈ circleC1) (j : ℕ+) :
    ∃ z ∈ doubleCircleU y j, z.1 ∈ circleC2 := by
  obtain ⟨s, -, hs⟩ := dcPsi_param y.1 hy
  have hjpos : (0:ℝ) < ((j : ℕ) : ℝ) := by exact_mod_cast j.pos
  have hj1 : (1:ℝ) ≤ ((j : ℕ) : ℝ) := by exact_mod_cast j.pos
  have hδpos : 0 < 1 / (2 * ((j : ℕ) : ℝ)) := by positivity
  have hδle : 1 / (2 * ((j : ℕ) : ℝ)) ≤ 1 := by
    rw [div_le_one (by positivity)]
    linarith
  have hεpos : 0 < 1 / (2 * ((j : ℕ) : ℝ)) / 2 := by positivity
  have hεlt : 1 / (2 * ((j : ℕ) : ℝ)) / 2 < 2 * Real.pi := by linarith [Real.pi_gt_three]
  have hdist : |(s + 1 / (2 * ((j : ℕ) : ℝ)) / 2) - s| < 1 / (2 * ((j : ℕ) : ℝ)) := by
    rw [add_sub_cancel_left, abs_of_pos hεpos]
    linarith
  refine ⟨dcPt2 (s + 1 / (2 * ((j : ℕ) : ℝ)) / 2), ?_, projC1ToC2_mem (dcPsi_mem _)⟩
  have hz : (dcPt2 (s + 1 / (2 * ((j : ℕ) : ℝ)) / 2)).1 = projC1ToC2 (dcPsi (s + 1 / (2 * ((j : ℕ) : ℝ)) / 2)) := rfl
  refine Set.mem_union_right _ ⟨dcPsi (s + 1 / (2 * ((j : ℕ) : ℝ)) / 2), ⟨?_, ?_⟩, hz.symm⟩
  · rw [hs]
    exact dc_arc_of_close s _ j hdist
  · rw [hs]
    exact dcPsi_ne s _ hεpos hεlt

/-- Compactness of the double circle, via the open arcs around `C₁`-points (3.1.26). -/
private lemma dc_compactSpace : CompactSpace AlexandroffDoubleCircle := by
  classical
  refine ⟨isCompact_iff_finite_subcover.2 fun {ι} V hV hcov => ?_⟩
  have hC1 : ∀ s : ℝ, ∃ i : ι, ∃ j : ℕ+, dcPt s ∈ V i ∧ doubleCircleU (dcPt s) j ⊆ V i := by
    intro s
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hcov (Set.mem_univ (dcPt s)))
    obtain ⟨W, hW, hWV⟩ := dc_isOpen_iff.1 (hV i) (dcPt s) hi
    rcases hW with ⟨_, j, rfl⟩ | ⟨hC2, _⟩
    · exact ⟨i, j, hi, hWV⟩
    · exact (dc_C1_C2 (dcPsi_mem s) hC2).elim
  have hC2 : ∀ s : ℝ, ∃ k : ι, dcPt2 s ∈ V k := fun s => Set.mem_iUnion.1 (hcov (Set.mem_univ _))
  choose I J hI hJ using hC1
  choose K hK using hC2
  obtain ⟨T, hT⟩ := isCompact_Icc.elim_finite_subcover
    (fun s : ℝ => Set.Ioo (s - 1 / (2 * ((J s : ℕ) : ℝ))) (s + 1 / (2 * ((J s : ℕ) : ℝ))))
    (fun s => isOpen_Ioo)
    (fun t _ => Set.mem_iUnion.2 ⟨t, by
      have : (0:ℝ) < 1 / (2 * ((J t : ℕ) : ℝ)) := by
        have : (0:ℝ) < ((J t : ℕ) : ℝ) := by exact_mod_cast (J t).pos
        positivity
      exact ⟨by linarith, by linarith⟩⟩)
  have hcover : ∀ q : AlexandroffDoubleCircle, ∃ s ∈ T, q ∈ V (I s) ∨ q ∈ V (K s) := by
    intro q
    rcases dc_mem_cases q with hq1 | hq2
    · obtain ⟨t, ht, hqt⟩ := dcPsi_param q.1 hq1
      obtain ⟨s, hsT, hts⟩ := Set.mem_iUnion₂.1 (hT ht)
      have hclose : |t - s| < 1 / (2 * ((J s : ℕ) : ℝ)) :=
        abs_sub_lt_iff.2 ⟨by linarith [hts.2], by linarith [hts.1]⟩
      have hq : q = dcPt t := dc_ext hqt
      exact ⟨s, hsT, Or.inl (hJ s (by rw [hq]; exact dc_mem_arc_nbhd hclose))⟩
    · have hr : 0 < Real.sqrt 2 := by positivity
      have hw1 : (q.1.1 / Real.sqrt 2) ^ 2 + (q.1.2 / Real.sqrt 2) ^ 2 = 1 := by
        have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
        have hq2' : q.1.1 ^ 2 + q.1.2 ^ 2 = 2 := hq2
        rw [div_pow, div_pow, ← add_div, hq2', h2]
        norm_num
      obtain ⟨t, ht, hwt⟩ := dcPsi_param (q.1.1 / Real.sqrt 2, q.1.2 / Real.sqrt 2) hw1
      have hqeq : q.1 = projC1ToC2 (dcPsi t) := by
        rw [← hwt]
        ext
        · simp only [projC1ToC2, Prod.smul_fst, smul_eq_mul]
          field_simp
        · simp only [projC1ToC2, Prod.smul_snd, smul_eq_mul]
          field_simp
      obtain ⟨s, hsT, hts⟩ := Set.mem_iUnion₂.1 (hT ht)
      have hclose : |t - s| < 1 / (2 * ((J s : ℕ) : ℝ)) :=
        abs_sub_lt_iff.2 ⟨by linarith [hts.2], by linarith [hts.1]⟩
      by_cases heq : dcPsi t = dcPsi s
      · have hq : q = dcPt2 s := dc_ext (by
          show q.1 = projC1ToC2 (dcPsi s)
          rw [hqeq, heq])
        exact ⟨s, hsT, Or.inr (by rw [hq]; exact hK s)⟩
      · have hq : q = dcPt2 t := dc_ext hqeq
        exact ⟨s, hsT, Or.inl (hJ s (by rw [hq]; exact dc_mem_proj_nbhd hclose heq))⟩
  refine ⟨T.image I ∪ T.image K, ?_⟩
  intro q _
  obtain ⟨s, hsT, h⟩ := hcover q
  rcases h with h | h
  · exact Set.mem_iUnion₂.2 ⟨I s, Finset.mem_union_left _ (Finset.mem_image_of_mem I hsT), h⟩
  · exact Set.mem_iUnion₂.2 ⟨K s, Finset.mem_union_right _ (Finset.mem_image_of_mem K hsT), h⟩

private lemma dc_card_C2 :
    Cardinal.mk {q : AlexandroffDoubleCircle // q.1 ∈ circleC2} = Cardinal.continuum.{0} := by
  apply le_antisymm
  · have hinj : Function.Injective (fun q : {q : AlexandroffDoubleCircle // q.1 ∈ circleC2} => q.1.1) :=
      fun a b h => Subtype.ext (Subtype.ext h)
    calc Cardinal.mk {q : AlexandroffDoubleCircle // q.1 ∈ circleC2}
        ≤ Cardinal.mk (ℝ × ℝ) := Cardinal.mk_le_of_injective hinj
      _ = Cardinal.continuum := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real, Cardinal.continuum_mul_self]
  · rw [← Cardinal.mk_Ioo_real (show (-1:ℝ) < 1 by norm_num)]
    have hmem : ∀ x : Set.Ioo (-1:ℝ) 1, ((x.1, Real.sqrt (2 - x.1 ^ 2)) : ℝ × ℝ) ∈ circleC2 := by
      intro x
      have h1 : (0:ℝ) ≤ 2 - x.1 ^ 2 := by nlinarith [x.2.1, x.2.2]
      show x.1 ^ 2 + (Real.sqrt (2 - x.1 ^ 2)) ^ 2 = 2
      rw [Real.sq_sqrt h1]
      ring
    refine Cardinal.mk_le_of_injective (f := fun x : Set.Ioo (-1:ℝ) 1 =>
      (⟨dcOfC2 _ (hmem x), hmem x⟩ : {q : AlexandroffDoubleCircle // q.1 ∈ circleC2})) ?_
    intro a b h
    have h2 := congrArg (fun q : {q : AlexandroffDoubleCircle // q.1 ∈ circleC2} => q.1.1.1) h
    exact Subtype.ext h2

private lemma c1_exists : ∃ c : DiscreteSpace Cardinal.continuum.{0} → AlexandroffDoubleCircle,
    IsEmbedding c ∧ DenseRange c ∧ (∀ x, (c x).1 ∈ circleC2) ∧
      ∀ q : AlexandroffDoubleCircle, q.1 ∈ circleC2 → ∃ x, c x = q := by
  obtain ⟨e⟩ := Cardinal.eq.1 ((mk_discreteSpace _).trans dc_card_C2.symm)
  have hsurj : ∀ q : AlexandroffDoubleCircle, q.1 ∈ circleC2 → ∃ x, (e x).1 = q :=
    fun q hq => ⟨e.symm ⟨q, hq⟩, by simp⟩
  refine ⟨fun x => (e x).1, ?_, ?_, fun x => (e x).2, hsurj⟩
  · refine embedding_of_discrete_open _ (fun a b h => e.injective (Subtype.ext h)) ?_
    intro s
    rw [dc_isOpen_iff]
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨{(e x).1}, dc_mem_C2 (e x).2, Set.singleton_subset_iff.2 ⟨x, hx, rfl⟩⟩
  · rw [DenseRange, dense_iff_inter_open]
    rintro U hU ⟨y, hy⟩
    rcases dc_mem_cases y with hy1 | hy2
    · obtain ⟨V, hV, hVU⟩ := dc_isOpen_iff.1 hU y hy
      rcases hV with ⟨_, j, rfl⟩ | ⟨hC2, _⟩
      · obtain ⟨z, hzV, hz2⟩ := dc_exists_C2_in y hy1 j
        obtain ⟨x, hx⟩ := hsurj z hz2
        exact ⟨z, hVU hzV, x, hx⟩
      · exact (dc_C1_C2 hy1 hC2).elim
    · obtain ⟨x, hx⟩ := hsurj y hy2
      exact ⟨y, hy, x, hx⟩

/-- Engelking 3.5.14: the Alexandroff double circle is a compactification of the discrete space `D(𝔠)`, where `𝔠`
is the continuum. It is compact, and there is an embedding of `D(𝔠)` into it with dense image. -/
theorem alexandroffDoubleCircle_isCompactification_discreteContinuum :
    IsCompactSpace AlexandroffDoubleCircle ∧
      ∃ c : DiscreteSpace Cardinal.continuum.{0} → AlexandroffDoubleCircle,
        IsEmbedding c ∧ DenseRange c := by
  obtain ⟨c, hc1, hc2, -, -⟩ := c1_exists
  exact ⟨⟨dc_t2_I3_5_14, dc_compactSpace⟩, c, hc1, hc2⟩

/-! ### Helpers for the incomparability statement (Engelking 3.5.14, double circle vs `A ⊕ A`) -/

private lemma dc_delta_pos (j : ℕ+) : (0:ℝ) < 1 / (2 * ((j : ℕ) : ℝ)) := by
  have : (0:ℝ) < ((j : ℕ) : ℝ) := by exact_mod_cast j.pos
  positivity

private lemma dc_continuous_param : Continuous (fun t : ℝ => dcPt t) := by
  rw [continuous_iff_continuousAt]
  intro s
  unfold ContinuousAt
  rw [tendsto_nhds]
  intro U hU hsU
  obtain ⟨V, hV, hVU⟩ := dc_isOpen_iff.1 hU (dcPt s) hsU
  rcases hV with ⟨_, j, rfl⟩ | ⟨hC2, _⟩
  · filter_upwards [Metric.ball_mem_nhds s (dc_delta_pos j)] with t ht
    apply hVU
    apply dc_mem_arc_nbhd
    rw [Metric.mem_ball, Real.dist_eq] at ht
    exact ht
  · exact (dc_C1_C2 (dcPsi_mem s) hC2).elim

private lemma dc_fiber_open (P : Fin 2 → Prop) :
    IsOpen {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | P p.1} := by
  rw [isOpen_sigma_iff]
  intro k
  by_cases hk : P k
  · simp [hk]
  · simp [hk]

private lemma dc_fiber_clopen (j : Fin 2) :
    IsClopen {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | p.1 = j} := by
  refine ⟨?_, dc_fiber_open (fun k => k = j)⟩
  have hcomp : {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | p.1 = j} =
      {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | p.1 ≠ j}ᶜ := by
    ext p
    simp
  rw [hcomp]
  exact (dc_fiber_open (fun k => k ≠ j)).isClosed_compl

private lemma sum_aSpace_exists (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (k : ℕ) (hk : 1 ≤ k) :
    ∃ c : DiscreteSpace m → (Σ _ : Fin k, ASpace m), IsEmbedding c ∧ DenseRange c ∧
      ∀ (i : Fin k) (a : DiscreteSpace m), ∃ x, c x = ⟨i, aSome_I3_5_14 m a⟩ := by
  have hinf : Infinite (DiscreteSpace m) :=
    Cardinal.infinite_iff.2 (by rw [mk_discreteSpace]; exact hm)
  obtain ⟨e⟩ := Cardinal.eq.1 (discrete_sum_card m hm k hk).symm
  let c : DiscreteSpace m → (Σ _ : Fin k, ASpace m) := fun x => ⟨(e x).2, aSome_I3_5_14 m (e x).1⟩
  have hkey : ∀ (x : DiscreteSpace m) (i : Fin k), c x ≠ ⟨i, none⟩ := fun x i h => by
    have h2 := eq_of_heq (Sigma.mk.inj_iff.1 h).2
    exact Option.some_ne_none _ h2
  have hinj : Function.Injective c := by
    intro x y hxy
    have h1 := (Sigma.mk.inj_iff.1 hxy).1
    have h2 := eq_of_heq (Sigma.mk.inj_iff.1 hxy).2
    have h3 : (e x).1 = (e y).1 := aSome_injective m h2
    exact e.injective (Prod.ext h3 h1)
  have hc : IsEmbedding c := by
    refine embedding_of_discrete_open c hinj (fun s => ?_)
    rw [isOpen_sigma_iff]
    intro i
    refine (isOpen_aSpace_iff m _).2 (Or.inl ?_)
    rintro ⟨x, _, hx⟩
    exact hkey x i hx
  have hpt : ∀ (a : DiscreteSpace m) (i : Fin k), c (e.symm (a, i)) = ⟨i, aSome_I3_5_14 m a⟩ :=
    fun a i => by simp [c]
  refine ⟨c, hc, ?_, fun i a => ⟨e.symm (a, i), hpt a i⟩⟩
  unfold DenseRange
  rw [dense_iff_inter_open]
  rintro U hU ⟨⟨i, y⟩, hy⟩
  cases y with
  | none =>
    have hV : IsOpen ((fun z : ASpace m => (⟨i, z⟩ : Σ _ : Fin k, ASpace m)) ⁻¹' U) :=
      hU.preimage continuous_sigmaMk
    obtain ⟨a, ha⟩ := aSpace_exists_some_mem m hV hy
    exact ⟨c (e.symm (a, i)), by rw [hpt]; exact ha, e.symm (a, i), rfl⟩
  | some a => exact ⟨c (e.symm (a, i)), by rw [hpt]; exact hy, e.symm (a, i), rfl⟩

private lemma no_f (c1 : DiscreteSpace Cardinal.continuum.{0} → AlexandroffDoubleCircle)
    (c2 : DiscreteSpace Cardinal.continuum.{0} → (Σ _ : Fin 2, ASpace Cardinal.continuum.{0}))
    (hc1d : DenseRange c1) (hc1C2 : ∀ x, (c1 x).1 ∈ circleC2)
    (hc2s : ∀ (i : Fin 2) (a : DiscreteSpace Cardinal.continuum.{0}), ∃ x, c2 x = ⟨i, some a⟩) :
    ¬ ∃ f : (Σ _ : Fin 2, ASpace Cardinal.continuum.{0}) → AlexandroffDoubleCircle,
        Continuous f ∧ ∀ x, f (c2 x) = c1 x := by
  rintro ⟨f, hf, hfc⟩
  have := dc_t2_I3_5_14
  have : CompactSpace (ASpace Cardinal.continuum.{0}) :=
    (isCompactSpace_iff.1 (isCompactSpace_aSpace _ Cardinal.aleph0_le_continuum)).2
  have hclosed : IsClosed (Set.range f) := (isCompact_range hf).isClosed
  have hsurj : ∀ q : AlexandroffDoubleCircle, ∃ p, f p = q := by
    intro q
    have hsub : closure (Set.range c1) ⊆ Set.range f :=
      closure_minimal (by rintro _ ⟨x, rfl⟩; exact ⟨c2 x, hfc x⟩) hclosed
    have hq : q ∈ closure (Set.range c1) := by
      rw [hc1d.closure_range]
      trivial
    exact hsub hq
  have hC2img : ∀ p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0}, p.2 ≠ none → (f p).1 ∈ circleC2 := by
    rintro ⟨i, y⟩ hy
    cases y with
    | none => exact absurd rfl hy
    | some a =>
      obtain ⟨x, hx⟩ := hc2s i a
      have h := hfc x
      rw [hx] at h
      rw [h]
      exact hc1C2 x
  have hcase : ∀ q : AlexandroffDoubleCircle, q.1 ∈ circleC1 → q = f ⟨0, none⟩ ∨ q = f ⟨1, none⟩ := by
    intro q hq
    obtain ⟨⟨i, y⟩, hp⟩ := hsurj q
    cases y with
    | none =>
      rw [← hp]
      fin_cases i
      · exact Or.inl rfl
      · exact Or.inr rfl
    | some a =>
      have h2 := hC2img ⟨i, some a⟩ (Option.some_ne_none a)
      rw [hp] at h2
      exact (dc_C1_C2 hq h2).elim
  have h01 : dcPt 0 ≠ dcPt (Real.pi / 2) := by
    intro h
    have h' := congrArg (fun q : AlexandroffDoubleCircle => q.1.1) h
    norm_num [dcPt, dcPsi, dcOfC1] at h'
  have h02 : dcPt 0 ≠ dcPt Real.pi := by
    intro h
    have h' := congrArg (fun q : AlexandroffDoubleCircle => q.1.1) h
    norm_num [dcPt, dcPsi, dcOfC1] at h'
  have h12 : dcPt (Real.pi / 2) ≠ dcPt Real.pi := by
    intro h
    have h' := congrArg (fun q : AlexandroffDoubleCircle => q.1.1) h
    norm_num [dcPt, dcPsi, dcOfC1] at h'
  rcases hcase (dcPt 0) (dcPsi_mem 0) with a | a <;>
    rcases hcase (dcPt (Real.pi / 2)) (dcPsi_mem _) with b | b <;>
    rcases hcase (dcPt Real.pi) (dcPsi_mem _) with c | c <;>
    first
    | exact h01 (a.trans b.symm)
    | exact h02 (a.trans c.symm)
    | exact h12 (b.trans c.symm)

private lemma no_g (c1 : DiscreteSpace Cardinal.continuum.{0} → AlexandroffDoubleCircle)
    (c2 : DiscreteSpace Cardinal.continuum.{0} → (Σ _ : Fin 2, ASpace Cardinal.continuum.{0}))
    (hc1i : Function.Injective c1)
    (hc2s : ∀ (i : Fin 2) (a : DiscreteSpace Cardinal.continuum.{0}), ∃ x, c2 x = ⟨i, some a⟩) :
    ¬ ∃ g : AlexandroffDoubleCircle → (Σ _ : Fin 2, ASpace Cardinal.continuum.{0}),
        Continuous g ∧ ∀ x, g (c1 x) = c2 x := by
  rintro ⟨g, hg, hgc⟩
  have := dc_compactSpace
  have : Infinite (DiscreteSpace Cardinal.continuum.{0}) :=
    Cardinal.infinite_iff.2 (by rw [mk_discreteSpace]; exact Cardinal.aleph0_le_continuum)
  -- `C₁` is connected, so `g` maps it into a single clopen piece of the sum
  have hconst : ∀ t : ℝ, (g (dcPt t)).1 = (g (dcPt 0)).1 := by
    intro t
    have hcl : IsClopen ((fun t : ℝ => g (dcPt t)) ⁻¹'
        {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | p.1 = (g (dcPt 0)).1}) :=
      (dc_fiber_clopen (g (dcPt 0)).1).preimage (hg.comp dc_continuous_param)
    rcases isClopen_iff.1 hcl with h | h
    · have h0 : (0:ℝ) ∈ ((fun t : ℝ => g (dcPt t)) ⁻¹'
          {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | p.1 = (g (dcPt 0)).1}) := rfl
      rw [h] at h0
      simp at h0
    · have ht : t ∈ ((fun t : ℝ => g (dcPt t)) ⁻¹'
          {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | p.1 = (g (dcPt 0)).1}) := by
        rw [h]; trivial
      exact ht
  obtain ⟨j, hj⟩ : ∃ j : Fin 2, j ≠ (g (dcPt 0)).1 := by
    have hex : ∀ i : Fin 2, ∃ j : Fin 2, j ≠ i := fun i => by
      fin_cases i
      · exact ⟨1, by decide⟩
      · exact ⟨0, by decide⟩
    exact hex _
  -- the points sent into the other piece form a closed, compact, discrete, infinite set
  set Y : Set AlexandroffDoubleCircle := {q | (g q).1 = j} with hYdef
  have hYclosed : IsClosed Y := (dc_fiber_clopen j).isClosed.preimage hg
  have hYC2 : ∀ q ∈ Y, q.1 ∈ circleC2 := by
    intro q hq
    rcases dc_mem_cases q with h1 | h2
    · exfalso
      obtain ⟨t, -, ht⟩ := dcPsi_param q.1 h1
      have hq' : q = dcPt t := dc_ext ht
      have hq2 : (g q).1 = (g (dcPt 0)).1 := by rw [hq']; exact hconst t
      exact hj (hq2 ▸ (show (g q).1 = j from hq)).symm
    · exact h2
  have hYcpt : IsCompact Y := hYclosed.isCompact
  obtain ⟨F, hFY, hFfin, hcov⟩ := hYcpt.elim_finite_subcover_image
    (b := Y) (c := fun q : AlexandroffDoubleCircle => ({q} : Set AlexandroffDoubleCircle))
    (fun q hq => dc_isOpen_singleton (hYC2 q hq))
    (fun q hq => Set.mem_iUnion₂.2 ⟨q, hq, rfl⟩)
  have hYfin : Y.Finite := hFfin.subset (fun q hq => by
    obtain ⟨i, hi, hqi⟩ := Set.mem_iUnion₂.1 (hcov hq)
    rw [Set.mem_singleton_iff.1 hqi]
    exact hi)
  have hsel : ∀ a : DiscreteSpace Cardinal.continuum.{0}, ∃ x, c2 x = ⟨j, some a⟩ :=
    fun a => hc2s j a
  choose xa hxa using hsel
  have hYinf : Y.Infinite := by
    apply Set.infinite_of_injective_forall_mem (f := fun a => c1 (xa a))
    · intro a b hab
      have h1 : xa a = xa b := hc1i hab
      have h2 : c2 (xa a) = c2 (xa b) := by rw [h1]
      rw [hxa a, hxa b] at h2
      exact Option.some_injective _ (eq_of_heq (Sigma.mk.inj_iff.1 h2).2)
    · intro a
      show (g (c1 (xa a))).1 = j
      rw [hgc, hxa a]
  exact hYinf hYfin

/-- Engelking 3.5.14: the Alexandroff double circle compactification of `D(𝔠)` and the compactification
`A(𝔠) ⊕ A(𝔠)` of `D(𝔠)` are incomparable for the order of compactifications: there are dense embeddings `c₁`
and `c₂` of `D(𝔠)` into them such that neither compactification maps continuously onto the other while fixing
`D(𝔠)` pointwise. Here the order is `K₁ ≤ K₂` iff some continuous `f : K₂ → K₁` satisfies `f ∘ c₂ = c₁`. -/
theorem alexandroffDoubleCircle_and_aSpaceSum_incomparable :
    ∃ (c₁ : DiscreteSpace Cardinal.continuum.{0} → AlexandroffDoubleCircle)
      (c₂ : DiscreteSpace Cardinal.continuum.{0} → (Σ _ : Fin 2, ASpace Cardinal.continuum.{0})),
      IsEmbedding c₁ ∧ DenseRange c₁ ∧ IsEmbedding c₂ ∧ DenseRange c₂ ∧
        ¬ (∃ f : (Σ _ : Fin 2, ASpace Cardinal.continuum.{0}) → AlexandroffDoubleCircle,
            Continuous f ∧ ∀ x : DiscreteSpace Cardinal.continuum.{0}, f (c₂ x) = c₁ x) ∧
        ¬ (∃ g : AlexandroffDoubleCircle → (Σ _ : Fin 2, ASpace Cardinal.continuum.{0}),
            Continuous g ∧ ∀ x : DiscreteSpace Cardinal.continuum.{0}, g (c₁ x) = c₂ x) := by
  obtain ⟨c1, hc1e, hc1d, hc1C2, hc1s⟩ := c1_exists
  obtain ⟨c2, hc2e, hc2d, hc2s⟩ :=
    sum_aSpace_exists Cardinal.continuum.{0} Cardinal.aleph0_le_continuum 2 (by norm_num)
  exact ⟨c1, c2, hc1e, hc1d, hc2e, hc2d, no_f c1 c2 hc1d hc1C2 hc2s,
    no_g c1 c2 hc1e.injective hc2s⟩

end Engelking

end I3_5_14

section I3_5_5

open Set Topology

namespace Engelking

universe u

/-- A homeomorphism between compactifications that respects the embeddings carries the closure of each
image set to the closure of the image set in the other compactification, so disjointness is preserved. -/
private theorem disjoint_closure_image_iff_of_equiv {X : Type u} [TopologicalSpace X]
    (K₁ K₂ : Compactification X) (f : K₁.Y ≃ₜ K₂.Y) (hf : ∀ x, f (K₁.c x) = K₂.c x) (A B : Set X) :
    Disjoint (closure (K₁.c '' A)) (closure (K₁.c '' B)) ↔
      Disjoint (closure (K₂.c '' A)) (closure (K₂.c '' B)) := by
  have key : ∀ S : Set X, closure (K₂.c '' S) = f '' closure (K₁.c '' S) := by
    intro S
    have h1 : K₂.c '' S = f '' (K₁.c '' S) := by
      rw [Set.image_image]
      exact Set.image_congr fun x _ => (hf x).symm
    rw [h1, f.image_closure]
  rw [key A, key B]
  exact (Set.disjoint_image_iff f.injective).symm

/-- If every pair of closed sets of `X` whose images have disjoint closures in `K₁` also has disjoint
closures in `K₂`, then `K₁ ≤ K₂` in the order of compactifications. The continuous map is obtained by
extending `c₁ ∘ c₂⁻¹` from the dense set `c₂(X)` to `c₂X`, using Theorem 3.2.1. -/
private theorem compactificationLE_of_disjoint_closure {X : Type u} [TopologicalSpace X]
    (K₁ K₂ : Compactification X)
    (h : ∀ A B : Set X, IsClosed A → IsClosed B →
      closure (K₁.c '' A) ∩ closure (K₁.c '' B) = ∅ →
        closure (K₂.c '' A) ∩ closure (K₂.c '' B) = ∅) :
    CompactificationLE K₁ K₂ := by
  obtain ⟨g, hgdef⟩ : ∃ g : Set.range K₂.c → K₁.Y,
      ∀ a, g a = K₁.c (K₂.isEmbedding.toHomeomorph.symm a) := ⟨_, fun _ => rfl⟩
  have hg : Continuous g := by
    have : g = fun a => K₁.c (K₂.isEmbedding.toHomeomorph.symm a) := funext hgdef
    rw [this]
    exact K₁.isEmbedding.continuous.comp K₂.isEmbedding.toHomeomorph.symm.continuous
  have hgx : ∀ x : X, g ⟨K₂.c x, Set.mem_range_self x⟩ = K₁.c x := by
    intro x
    rw [hgdef, Topology.IsEmbedding.toHomeomorph_symm_apply]
  have pre : ∀ B : Set K₁.Y, Subtype.val '' (g ⁻¹' B) = K₂.c '' (K₁.c ⁻¹' B) := by
    intro B
    ext y
    constructor
    · rintro ⟨⟨a, ha⟩, hgB, rfl⟩
      obtain ⟨x, rfl⟩ := ha
      refine ⟨x, ?_, rfl⟩
      show K₁.c x ∈ B
      rw [← hgx x]
      exact hgB
    · rintro ⟨x, hxB, rfl⟩
      refine ⟨⟨K₂.c x, Set.mem_range_self x⟩, ?_, rfl⟩
      show g ⟨K₂.c x, Set.mem_range_self x⟩ ∈ B
      rw [hgx x]
      exact hxB
  have hcond : ∀ B₁ B₂ : Set K₁.Y, IsClosed B₁ → IsClosed B₂ → Disjoint B₁ B₂ →
      Disjoint (closure (Subtype.val '' (g ⁻¹' B₁))) (closure (Subtype.val '' (g ⁻¹' B₂))) := by
    intro B₁ B₂ hB₁ hB₂ hdisj
    rw [pre B₁, pre B₂]
    have hsub : ∀ B : Set K₁.Y, IsClosed B → closure (K₁.c '' (K₁.c ⁻¹' B)) ⊆ B :=
      fun B hB => closure_minimal (Set.image_preimage_subset _ _) hB
    have hd : Disjoint (closure (K₁.c '' (K₁.c ⁻¹' B₁))) (closure (K₁.c '' (K₁.c ⁻¹' B₂))) :=
      Disjoint.mono (hsub B₁ hB₁) (hsub B₂ hB₂) hdisj
    exact (disjoint_iff_inter_eq_empty).mpr
      (h _ _ (hB₁.preimage K₁.isEmbedding.continuous) (hB₂.preimage K₁.isEmbedding.continuous)
        (Set.disjoint_iff_inter_eq_empty.mp hd))
  obtain ⟨C, hC, hCg⟩ := (Engelking.isContinuouslyExtendable_iff_disjoint_closures_preimage
    (Set.range K₂.c) K₂.dense g hg (Compactification.isCompactSpace_Y K₁)).2 hcond
  unfold CompactificationLE
  refine ⟨C, hC, fun x => ?_⟩
  exact (congrFun hCg ⟨K₂.c x, Set.mem_range_self x⟩).trans (hgx x)

/-- Engelking 3.5.5. Two compactifications of a space are equivalent exactly when, for every pair of closed
subsets of the space, the closures of their images in the first compactification are disjoint precisely when
the closures of their images in the second compactification are disjoint. -/
theorem compactificationEquiv_iff_disjoint_closure_images {X : Type u} [TopologicalSpace X]
    (K₁ K₂ : Compactification X) :
    CompactificationEquiv K₁ K₂ ↔
      ∀ A B : Set X, IsClosed A → IsClosed B →
        (closure (K₁.c '' A) ∩ closure (K₁.c '' B) = ∅ ↔
          closure (K₂.c '' A) ∩ closure (K₂.c '' B) = ∅) := by
  constructor
  · intro hE A B _ _
    unfold CompactificationEquiv at hE
    obtain ⟨f, hf⟩ := hE
    rw [← Set.disjoint_iff_inter_eq_empty, ← Set.disjoint_iff_inter_eq_empty]
    exact disjoint_closure_image_iff_of_equiv K₁ K₂ f hf A B
  · intro h
    have h12 : CompactificationLE K₁ K₂ :=
      compactificationLE_of_disjoint_closure K₁ K₂ (fun A B hA hB => (h A B hA hB).mp)
    have h21 : CompactificationLE K₂ K₁ :=
      compactificationLE_of_disjoint_closure K₂ K₁ (fun A B hA hB => (h A B hA hB).mpr)
    exact (compactificationEquiv_iff_le_and_ge K₁ K₂).mpr ⟨h12, h21⟩

end Engelking

end I3_5_5

section I3_5_D_continuous_image_of_I

open Set Topology
namespace Engelking

/-- Engelking 3.5.D.continuous-image-of-I (cited, not proved here). Every compact space `Y` that is a
continuous image of the unit interval `I` (Problem 6.3.14 in the book) is homeomorphic to the remainder of
some compactification of the real line `ℝ`. The book derives this from Theorem 3.5.13 and the
Alexandroff-type compactifications of `ℝ`. -/
def Cited.continuousImageOfI_remainder_real : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsCompactSpace Y →
    (∃ f : unitInterval → Y, Continuous f ∧ Function.Surjective f) →
    ∃ K : Compactification ℝ, Nonempty (Y ≃ₜ ↥K.remainder)

/-- Engelking 3.5.D.continuous-image-of-I (cited, not proved here). The same conclusion as
`Cited.continuousImageOfI_remainder_real`, with the remainder of a compactification of the discrete space
`D(ℵ₀)`. The book derives it from Theorem 3.5.13. -/
def Cited.continuousImageOfI_remainder_discrete_aleph0 : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsCompactSpace Y →
    (∃ f : unitInterval → Y, Continuous f ∧ Function.Surjective f) →
    ∃ K : Compactification (DiscreteSpace (Cardinal.aleph0.{0})), Nonempty (Y ≃ₜ ↥K.remainder)

/-- Engelking 3.5.D.continuous-image-of-I (cited, not proved here). The same conclusion for the discrete
space `D(𝔠)` of cardinality the continuum. The book obtains it from the `D(ℵ₀)` case together with
Example 3.1.26. -/
def Cited.continuousImageOfI_remainder_discrete_continuum : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsCompactSpace Y →
    (∃ f : unitInterval → Y, Continuous f ∧ Function.Surjective f) →
    ∃ K : Compactification (DiscreteSpace (Cardinal.continuum.{0})), Nonempty (Y ≃ₜ ↥K.remainder)

end Engelking

end I3_5_D_continuous_image_of_I

section I3_6_19

open Set Topology
namespace Engelking

/-- Engelking 3.6.19 (LOCAL DEF): the remainder `βℕ ∖ ℕ` of the Čech–Stone compactification of `ℕ`, as a
subspace of `βℕ` (`betaCompactification ℕ hN`, with the embedding `c` of `ℕ`). -/
noncomputable abbrev BetaNRemainder (hN : IsTychonoff ℕ) : Type :=
  {p : (betaCompactification ℕ hN).Y // p ∉ Set.range (betaCompactification ℕ hN).c}

/-- Engelking 3.6.19 (LOCAL DEF): the set `X = ℕ ∪ {x_t : t ∈ I}` inside `βℕ`, for a choice `x` of one point
`x_t` for each index `t`. The space of the example is this set with the subspace topology. -/
noncomputable def exampleSpaceSet (hN : IsTychonoff ℕ) (x : unitInterval → BetaNRemainder hN) :
    Set (betaCompactification ℕ hN).Y :=
  Set.range (betaCompactification ℕ hN).c ∪ Set.range (fun t => (x t).1)

/-! Auxiliary facts (private). -/

/-- The copy of `ℕ` is open in `βℕ`: it is locally compact, hence (3.3.9) open in its closure `βℕ`. -/
private theorem range_c_isOpen (K : Compactification ℕ) : IsOpen (Set.range K.c) := by
  have hhom : ℕ ≃ₜ Set.range K.c := K.isEmbedding.toHomeomorph
  have hM : LocallyCompactSpace ↥(Set.range K.c) :=
    (Homeomorph.locallyCompactSpace_iff hhom).1 inferInstance
  obtain ⟨F, V, hF, hV, heq⟩ :=
    exists_isClosed_isOpen_eq_inter_of_isLocallyCompactSpace (Set.range K.c)
      (isLocallyCompactSpace_iff_locallyCompactSpace.2 hM)
  have hsub : Set.range K.c ⊆ F := by
    rw [heq]
    exact inter_subset_left
  have hFu : F = univ := by
    apply eq_univ_of_univ_subset
    rw [← K.dense.closure_range]
    exact closure_minimal hsub hF
  rw [hFu, univ_inter] at heq
  rw [heq]
  exact hV

private theorem xt_mem_exampleSpaceSet {hN : IsTychonoff ℕ} (x : unitInterval → BetaNRemainder hN)
    (t : unitInterval) : (x t).1 ∈ exampleSpaceSet hN x :=
  Set.mem_union_right _ ⟨t, rfl⟩

/-- A point of `X ∖ ℕ` is one of the chosen points `x_t`. -/
private theorem exists_xt_eq {hN : IsTychonoff ℕ} (x : unitInterval → BetaNRemainder hN)
    (p : ↥(exampleSpaceSet hN x)) (hp : p.1 ∉ Set.range (betaCompactification ℕ hN).c) :
    ∃ t, (x t).1 = p.1 := by
  obtain h | ⟨t, ht⟩ := p.2
  · exact absurd h hp
  · exact ⟨t, ht⟩

/-- Distinct members of the disjoint family cannot share a point. -/
private theorem eq_of_xs_mem_U {hN : IsTychonoff ℕ} {U : unitInterval → Set (BetaNRemainder hN)}
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    {x : unitInterval → BetaNRemainder hN} (hx : ∀ t, x t ∈ U t) {s t : unitInterval}
    (h : x s ∈ U t) : s = t := by
  by_contra hne
  exact Set.disjoint_left.1 (hU_disjoint hne) (hx s) h

/-- `ℕ` is dense in `X`. -/
private theorem dense_nat_aux {hN : IsTychonoff ℕ} (x : unitInterval → BetaNRemainder hN) :
    Dense {p : ↥(exampleSpaceSet hN x) | p.1 ∈ Set.range (betaCompactification ℕ hN).c} := by
  rw [dense_iff_closure_eq]
  have himg : Subtype.val '' {p : ↥(exampleSpaceSet hN x) | p.1 ∈ Set.range (betaCompactification ℕ hN).c}
      = Set.range (betaCompactification ℕ hN).c := by
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact hp
    · intro hy
      exact ⟨⟨y, Set.mem_union_left _ hy⟩, hy, rfl⟩
  rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, himg,
    (betaCompactification ℕ hN).dense.closure_range, preimage_univ]

/-- `X` is separable. -/
private theorem separable_aux {hN : IsTychonoff ℕ} (x : unitInterval → BetaNRemainder hN) :
    Engelking.Separable ↥(exampleSpaceSet hN x) := by
  apply separable_iff.2
  have hc : {p : ↥(exampleSpaceSet hN x) | p.1 ∈ Set.range (betaCompactification ℕ hN).c}.Countable := by
    have heq : {p : ↥(exampleSpaceSet hN x) | p.1 ∈ Set.range (betaCompactification ℕ hN).c}
        = Set.range (fun n : ℕ => (⟨(betaCompactification ℕ hN).c n,
            Set.mem_union_left _ (Set.mem_range_self n)⟩ : ↥(exampleSpaceSet hN x))) := by
      ext p
      constructor
      · intro hp
        obtain ⟨n, hn⟩ := hp
        exact ⟨n, Subtype.ext hn⟩
      · rintro ⟨n, rfl⟩
        exact Set.mem_range_self n
    rw [heq]
    exact countable_range _
  exact ⟨⟨_, hc, dense_nat_aux x⟩⟩

/-- The remainder `X ∖ ℕ` is closed in `X`. -/
private theorem remainder_closed_aux {hN : IsTychonoff ℕ} (x : unitInterval → BetaNRemainder hN) :
    IsClosed {p : ↥(exampleSpaceSet hN x) | p.1 ∉ Set.range (betaCompactification ℕ hN).c} :=
  ((range_c_isOpen (betaCompactification ℕ hN)).preimage continuous_subtypeVal).isClosed_compl

/-- The remainder `X ∖ ℕ` has cardinality `𝔠`, via `t ↦ x_t`. -/
private theorem remainder_card_aux {hN : IsTychonoff ℕ} {U : unitInterval → Set (BetaNRemainder hN)}
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    Cardinal.mk {p : ↥(exampleSpaceSet hN x) // p.1 ∉ Set.range (betaCompactification ℕ hN).c} =
      Cardinal.continuum := by
  let f : unitInterval → {p : ↥(exampleSpaceSet hN x) // p.1 ∉ Set.range (betaCompactification ℕ hN).c} :=
    fun t => ⟨⟨(x t).1, xt_mem_exampleSpaceSet x t⟩, (x t).2⟩
  have hf : Function.Bijective f := by
    constructor
    · intro s t hst
      have h1 : (x s).1 = (x t).1 := congrArg (fun p => p.1.1) hst
      have h2 : x s = x t := Subtype.ext h1
      exact eq_of_xs_mem_U hU_disjoint hx (by rw [h2]; exact hx t)
    · rintro ⟨⟨y, hy⟩, hyc⟩
      obtain ⟨t, ht⟩ := exists_xt_eq x ⟨y, hy⟩ hyc
      exact ⟨t, Subtype.ext (Subtype.ext ht)⟩
  rw [← Cardinal.mk_unitInterval]
  exact Cardinal.mk_congr (Equiv.ofBijective f hf).symm

/-- The remainder `X ∖ ℕ` is a discrete subspace: each of its points is isolated in it. -/
private theorem remainder_discrete_aux {hN : IsTychonoff ℕ} {U : unitInterval → Set (BetaNRemainder hN)}
    (hU_open : ∀ t, IsOpen (U t))
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    DiscreteTopology
      ↥{p : ↥(exampleSpaceSet hN x) | p.1 ∉ Set.range (betaCompactification ℕ hN).c} := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨q, hq⟩
  obtain ⟨t, ht⟩ := exists_xt_eq x q hq
  obtain ⟨W, hW, hpre⟩ := isOpen_induced_iff.1 (hU_open t)
  have hmem : ∀ r : BetaNRemainder hN, r.1 ∈ W ↔ r ∈ U t := fun r => by
    rw [← hpre]
    exact Iff.rfl
  have hcont : Continuous (fun a : ↥{p : ↥(exampleSpaceSet hN x) |
      p.1 ∉ Set.range (betaCompactification ℕ hN).c} => a.1.1) :=
    continuous_subtypeVal.comp continuous_subtypeVal
  have hset : ({⟨q, hq⟩} : Set ↥{p : ↥(exampleSpaceSet hN x) |
      p.1 ∉ Set.range (betaCompactification ℕ hN).c}) = (fun a => a.1.1) ⁻¹' W := by
    ext a
    change a = ⟨q, hq⟩ ↔ a.1.1 ∈ W
    constructor
    · rintro rfl
      show q.1 ∈ W
      rw [← ht]
      exact (hmem (x t)).2 (hx t)
    · intro h
      obtain ⟨s, hs⟩ := exists_xt_eq x a.1 a.2
      have hr : (⟨a.1.1, a.2⟩ : BetaNRemainder hN) = x s := Subtype.ext hs.symm
      have h2 : x s ∈ U t := by
        rw [← hr]
        exact (hmem ⟨a.1.1, a.2⟩).1 h
      have hst : s = t := eq_of_xs_mem_U hU_disjoint hx h2
      rw [hst] at hs
      apply Subtype.ext
      apply Subtype.ext
      exact hs.symm.trans ht
  rw [hset]
  exact hW.preimage hcont

set_option linter.unusedVariables false in
/-- Engelking 3.6.19. The space `X = ℕ ∪ {x_t}` is a Tychonoff space. Here `{U_t}_{t ∈ I}` is the family of
pairwise disjoint non-empty open subsets of `βℕ ∖ ℕ` from 3.6.18, and each `x_t` is a chosen point of `U_t`. -/
theorem exampleSpace_isTychonoff (hN : IsTychonoff ℕ) (U : unitInterval → Set (BetaNRemainder hN))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    IsTychonoff ↥(exampleSpaceSet hN x) := by
  exact Engelking.isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

set_option linter.unusedVariables false in
/-- Engelking 3.6.19. The space `X = ℕ ∪ {x_t}` is not normal. Same hypotheses as in
`exampleSpace_isTychonoff`. -/
theorem exampleSpace_not_isNormalSpace (hN : IsTychonoff ℕ) (U : unitInterval → Set (BetaNRemainder hN))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    ¬ IsNormalSpace ↥(exampleSpaceSet hN x) := by
  intro hNorm
  exact not_exists_isClosed_discrete_card_eq_continuum (separable_aux x) hNorm
    ⟨_, remainder_closed_aux x, remainder_discrete_aux hU_open hU_disjoint x hx,
      remainder_card_aux hU_disjoint x hx⟩

set_option linter.unusedVariables false in
/-- Engelking 3.6.19 (proof step). In `X = ℕ ∪ {x_t}`, the set `X ∖ ℕ` is closed. Same hypotheses as in
`exampleSpace_isTychonoff`. -/
theorem exampleSpace_remainder_isClosed (hN : IsTychonoff ℕ) (U : unitInterval → Set (BetaNRemainder hN))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    IsClosed {p : ↥(exampleSpaceSet hN x) | p.1 ∉ Set.range (betaCompactification ℕ hN).c} := by
  exact remainder_closed_aux x

set_option linter.unusedVariables false in
/-- Engelking 3.6.19 (proof step). In `X = ℕ ∪ {x_t}`, the space `X ∖ ℕ` consists of isolated points, i.e. it
is a discrete subspace. Same hypotheses as in `exampleSpace_isTychonoff`. (Corrected, D4: the points are
isolated in `X ∖ ℕ`, not in `X`.) -/
theorem exampleSpace_remainder_isolated (hN : IsTychonoff ℕ) (U : unitInterval → Set (BetaNRemainder hN))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    DiscreteTopology
      ↥{p : ↥(exampleSpaceSet hN x) | p.1 ∉ Set.range (betaCompactification ℕ hN).c} :=
  remainder_discrete_aux hU_open hU_disjoint x hx

set_option linter.unusedVariables false in
/-- Engelking 3.6.19 (proof step). The set `X ∖ ℕ` has cardinality `𝔠`, so it is homeomorphic to the discrete
space `D(𝔠)` (the discreteness is `exampleSpace_remainder_isolated`). Same hypotheses as in
`exampleSpace_isTychonoff`. -/
theorem exampleSpace_remainder_mk (hN : IsTychonoff ℕ) (U : unitInterval → Set (BetaNRemainder hN))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    Cardinal.mk {p : ↥(exampleSpaceSet hN x) // p.1 ∉ Set.range (betaCompactification ℕ hN).c} =
      Cardinal.continuum := by
  exact remainder_card_aux hU_disjoint x hx

set_option linter.unusedVariables false in
/-- Engelking 3.6.19 (proof step). The copy of `ℕ` in `X = ℕ ∪ {x_t}` is dense in `X`. Same hypotheses as in
`exampleSpace_isTychonoff`. -/
theorem exampleSpace_nat_dense (hN : IsTychonoff ℕ) (U : unitInterval → Set (BetaNRemainder hN))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → BetaNRemainder hN) (hx : ∀ t, x t ∈ U t) :
    Dense {p : ↥(exampleSpaceSet hN x) | p.1 ∈ Set.range (betaCompactification ℕ hN).c} := by
  exact dense_nat_aux x

end Engelking

end I3_6_19

section I3_6_2

open Set Topology

namespace Engelking

universe u

/-- A closed set and a disjoint closed set in a compact Hausdorff space are separated by a continuous
`[0, 1]`-valued function (Urysohn's lemma, using normality from 3.1.9). -/
private theorem exists_unitInterval_separating {Y : Type u} [TopologicalSpace Y] [T2Space Y]
    [CompactSpace Y] {s t : Set Y} (hs : IsClosed s) (ht : IsClosed t) (hd : Disjoint s t) :
    ∃ g : Y → unitInterval, Continuous g ∧ (∀ y ∈ s, g y = 0) ∧ ∀ y ∈ t, g y = 1 := by
  have : NormalSpace Y := inferInstance
  obtain ⟨f, hs0, ht1, hf⟩ := exists_continuous_zero_one_of_isClosed hs ht hd
  refine ⟨fun y => ⟨f y, hf y⟩, f.continuous.subtype_mk _, fun y hy => Subtype.ext ?_,
    fun y hy => Subtype.ext ?_⟩
  · simpa using hs0 hy
  · simpa using ht1 hy

/-- If the closures in a compactification `K` of two sets are disjoint, the two sets are completely
separated in `X`: pull back a Urysohn function on the compact Hausdorff space `K.Y` along `K.c`. -/
private theorem completelySeparated_of_disjoint_closure {X : Type u} [TopologicalSpace X]
    (K : Compactification X) (A B : Set X)
    (h : closure (K.c '' A) ∩ closure (K.c '' B) = ∅) : CompletelySeparated A B := by
  have hd : Disjoint (closure (K.c '' A)) (closure (K.c '' B)) := Set.disjoint_iff_inter_eq_empty.2 h
  obtain ⟨g, hg, hg0, hg1⟩ := exists_unitInterval_separating isClosed_closure isClosed_closure hd
  refine ⟨fun x => g (K.c x), ⟨hg.comp K.isEmbedding.continuous, ?_, ?_⟩⟩
  · intro x hx
    exact hg0 _ (subset_closure ⟨x, hx, rfl⟩)
  · intro x hx
    exact hg1 _ (subset_closure ⟨x, hx, rfl⟩)

/-- Engelking 3.6.2. Completely separated subsets of a Tychonoff space $X$ have disjoint closures in the
Čech–Stone compactification. Here `betaCompactification X hX` is `βX`, and the closures are taken in `βX`
of the images of the two sets under the embedding `c`. -/
theorem beta_closure_disjoint_of_completelySeparated {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (A B : Set X) (hAB : CompletelySeparated A B) :
    closure ((betaCompactification X hX).c '' A) ∩
      closure ((betaCompactification X hX).c '' B) = ∅ := by
  obtain ⟨f, hfc, hf0, hf1⟩ := hAB
  -- Extend `f`, viewed as a map into the compact space `ULift I`, over `βX` (Theorem 3.6.1).
  obtain ⟨F, hF, hFc⟩ := exists_continuous_extension_betaCompactification hX
    (Z := ULift.{u} unitInterval) (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)
    (fun x => ULift.up (f x)) (Homeomorph.ulift.symm.continuous.comp hfc)
  have hG : Continuous (fun y => (F y).down) := Homeomorph.ulift.continuous.comp hF
  have hGc : ∀ x : X, (F ((betaCompactification X hX).c x)).down = f x := by
    intro x
    rw [hFc x]
  -- `F⁻¹(0)` is closed and contains the closure of the image of `A`; similarly for `B` and `1`.
  have hA : closure ((betaCompactification X hX).c '' A) ⊆ (fun y => (F y).down) ⁻¹' {0} := by
    apply closure_minimal _ (isClosed_singleton.preimage hG)
    rintro _ ⟨a, ha, rfl⟩
    show (F ((betaCompactification X hX).c a)).down = 0
    rw [hGc a]
    exact hf0 a ha
  have hB : closure ((betaCompactification X hX).c '' B) ⊆ (fun y => (F y).down) ⁻¹' {1} := by
    apply closure_minimal _ (isClosed_singleton.preimage hG)
    rintro _ ⟨b, hb, rfl⟩
    show (F ((betaCompactification X hX).c b)).down = 1
    rw [hGc b]
    exact hf1 b hb
  rw [Set.eq_empty_iff_forall_notMem]
  rintro y ⟨h1, h2⟩
  have e0 : (F y).down = 0 := hA h1
  have e1 : (F y).down = 1 := hB h2
  exact zero_ne_one (e0.symm.trans e1)

/-- Engelking 3.6.2 (second part). Let `K` be a compactification of a Tychonoff space `X` such that every
pair of completely separated subsets of `X` has disjoint closures in `K`. Then `K` is equivalent to the
Čech–Stone compactification `βX`. -/
theorem compactificationEquiv_beta_of_completelySeparated_closure_disjoint {X : Type u}
    [TopologicalSpace X] (hX : IsTychonoff X) (K : Compactification X)
    (hK : ∀ A B : Set X, CompletelySeparated A B →
      closure (K.c '' A) ∩ closure (K.c '' B) = ∅) :
    CompactificationEquiv K (betaCompactification X hX) := by
  refine (compactificationEquiv_iff_disjoint_closure_images K (betaCompactification X hX)).2 ?_
  intro A B _ _
  constructor
  · intro hKd
    exact beta_closure_disjoint_of_completelySeparated hX A B
      (completelySeparated_of_disjoint_closure K A B hKd)
  · intro hβd
    exact hK A B (completelySeparated_of_disjoint_closure (betaCompactification X hX) A B hβd)

end Engelking

end I3_6_2

section I3_6_20

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the diagonal map of 3.6.20 (not a glossary construction)
/-- Engelking 3.6.20 (construction, LOCAL DEF). The diagonal map `F : D(𝔪) → ∏_{f ∈ 𝔉} D` of the family `𝔉` of all
maps `D(𝔪) → D`, where `D = {0,1}` is the two-point discrete space (`Bool`). Each coordinate is indexed by a map `f`
and takes the value `f(x)`. This is the book's diagonal `Δ_{f∈𝔉} f` (2.3.D.diagonal-of-mappings, `diagonalMap`). -/
def exampleDiagonal (m : Cardinal.{u}) : DiscreteSpace m → ∀ _f : (DiscreteSpace m → Bool), Bool :=
  diagonalMap (Y := fun _ : (DiscreteSpace m → Bool) => Bool) (fun f => f)

-- LOCAL DEF: the map F of 3.6.20 with codomain its closure (not a glossary construction)
/-- Engelking 3.6.20 (construction, LOCAL DEF). The map `F` of 3.6.20 regarded as a map into its closure
`closure (F(D(𝔪)))`, with the subspace topology. This is the candidate compactification of `D(𝔪)`. -/
def exampleDiagonalEmbedding (m : Cardinal.{u}) :
    DiscreteSpace m → closure (Set.range (exampleDiagonal m)) :=
  fun x => ⟨exampleDiagonal m x, subset_closure (Set.mem_range_self x)⟩

/-- Engelking 3.6.20 (claim a). For an infinite cardinal `𝔪`, the diagonal map `F` of all maps `D(𝔪) → D` is a
homeomorphic embedding (`IsEmbedding`) of `D(𝔪)` into the product `D^{2^𝔪}`. -/
theorem exampleDiagonal_isEmbedding (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsEmbedding (exampleDiagonal m) := by
  classical
  have _ := hm
  -- the family of all maps separates points and closed sets, so the diagonal is an embedding
  have hsep : FamilySeparatesPoints (Y := fun _ : (DiscreteSpace m → Bool) => Bool)
      (fun s : DiscreteSpace m → Bool => fun z : DiscreteSpace m => s z) := by
    intro x y hxy
    exact ⟨fun z => decide (z = x), by simp [Ne.symm hxy]⟩
  have hsepc : FamilySeparatesPointsAndClosedSets (Y := fun _ : (DiscreteSpace m → Bool) => Bool)
      (fun s : DiscreteSpace m → Bool => fun z : DiscreteSpace m => s z) := by
    intro x F hF hxF
    refine ⟨fun z => decide (z = x), fun hmem => ?_⟩
    have hsub : (fun z => decide (z = x)) '' F ⊆ {false} := by
      rintro _ ⟨z, hz, rfl⟩
      have hzx : z ≠ x := fun h => hxF (h ▸ hz)
      simp [hzx]
    have hcl := closure_minimal hsub (isClosed_discrete _)
    have h2 := hcl hmem
    simp at h2
  exact isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets
    (fun s : DiscreteSpace m → Bool => fun z : DiscreteSpace m => s z)
    (fun _ => _root_.continuous_of_discreteTopology) hsep hsepc

/-- Engelking 3.6.20 (claim b). The family `𝔉` of all maps `D(𝔪) → D` has cardinality `2^𝔪`. -/
theorem mk_exampleDiagonal_index (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    Cardinal.mk (DiscreteSpace m → Bool) = (2 : Cardinal.{u}) ^ m := by
  have _ := hm
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, mk_discreteSpace]
  simp

/-- Engelking 3.6.20 (claim c). The closure of `F(D(𝔪))` in the product `D^{2^𝔪}` is a compact Hausdorff space,
so it is a compactification of `D(𝔪)` via `F`. -/
theorem isCompactSpace_closure_range_exampleDiagonal (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    Engelking.IsCompactSpace (closure (Set.range (exampleDiagonal m))) := by
  have _ := hm
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isClosed_closure.isCompact⟩

/-- Engelking 3.6.20 (claim d). The map `D(𝔪) → closure (F(D(𝔪)))` is a homeomorphic embedding, so
`closure (F(D(𝔪)))` is a compactification of `D(𝔪)`: the embedding is dense in its closure. -/
theorem isEmbedding_exampleDiagonalEmbedding (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsEmbedding (exampleDiagonalEmbedding m) :=
  (exampleDiagonal_isEmbedding m hm).codRestrict _ (fun x => subset_closure (Set.mem_range_self x))

/-- Engelking 3.6.20 (claim d, density). The image of `D(𝔪)` under the embedding into `closure (F(D(𝔪)))` is dense. -/
theorem denseRange_exampleDiagonalEmbedding (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    DenseRange (exampleDiagonalEmbedding m) := by
  have _ := hm
  intro y
  rw [closure_subtype]
  have himg : Subtype.val '' Set.range (exampleDiagonalEmbedding m) = Set.range (exampleDiagonal m) := by
    ext w
    constructor
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      exact ⟨x, rfl⟩
    · rintro ⟨x, rfl⟩
      exact ⟨_, ⟨x, rfl⟩, rfl⟩
  rw [himg]
  exact y.2

/-- Engelking 3.6.20 (proof step). For disjoint closed sets `A`, `B` of `D(𝔪)`, the closures of the images of `A` and `B`
under the embedding in the compactification `closure (F(D(𝔪)))` are disjoint. (The book proves this with the function
that is `0` on `A` and `1` off `A`; the closures are taken in the subspace `closure (F(D(𝔪)))`.) -/
theorem disjoint_closure_image_exampleDiagonal (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (A B : Set (DiscreteSpace m)) (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (exampleDiagonalEmbedding m '' A)) (closure (exampleDiagonalEmbedding m '' B)) := by
  classical
  have _ := hm
  have _ := hA
  have _ := hB
  -- the book's function f: 0 on A, 1 off A (continuous, since the domain is discrete)
  let f : DiscreteSpace m → Bool := fun x => if x ∈ A then false else true
  have hf : Continuous f := _root_.continuous_of_discreteTopology
  -- the coordinate at f on the closure, and its two closed level sets
  let ev : closure (Set.range (exampleDiagonal m)) → Bool :=
    fun y => (y.1 : ∀ _g : (DiscreteSpace m → Bool), Bool) f
  have hev : Continuous ev := (continuous_apply f).comp continuous_subtypeVal
  have hC0 : IsClosed (ev ⁻¹' {false}) := (isClosed_discrete _).preimage hev
  have hC1 : IsClosed (ev ⁻¹' {true}) := (isClosed_discrete _).preimage hev
  have hA0 : closure (exampleDiagonalEmbedding m '' A) ⊆ ev ⁻¹' {false} := by
    refine closure_minimal ?_ hC0
    rintro _ ⟨a, ha, rfl⟩
    show f a ∈ ({false} : Set Bool)
    simp [f, ha]
  have hB1 : closure (exampleDiagonalEmbedding m '' B) ⊆ ev ⁻¹' {true} := by
    refine closure_minimal ?_ hC1
    rintro _ ⟨b, hb, rfl⟩
    have hbA : b ∉ A := fun hbA => Set.disjoint_left.1 hAB hbA hb
    show f b ∈ ({true} : Set Bool)
    simp [f, hbA]
  refine Set.disjoint_left.2 fun y hy1 hy2 => ?_
  have h1 : ev y = false := hA0 hy1
  have h2 : ev y = true := hB1 hy2
  exact Bool.false_ne_true (h1.symm.trans h2)

-- A private copy of the compactification-in-cube argument of 3.5.10 (the source copy is private to its file).
private theorem cube_embeds_of_card (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (κ : Cardinal.{u}) (hκ : Cardinal.aleph0 ≤ κ) (hC : Cardinal.mk C(Y, unitInterval) ≤ κ) :
    ∃ e : Y → TychonoffCube κ, IsEmbedding e := by
  classical
  have hS : Cardinal.mk (C(Y, unitInterval) ⊕ κ.out) = κ := by
    simp only [Cardinal.mk_sum, Cardinal.mk_out, Cardinal.lift_id]
    exact Cardinal.add_eq_right hκ hC
  obtain ⟨h⟩ := tychonoffCube_homeomorph hS
  let F : Y → (C(Y, unitInterval) ⊕ κ.out → unitInterval) :=
    fun y s => Sum.elim (fun f : C(Y, unitInterval) => f y) (fun _ => (0 : unitInterval)) s
  have hF : Continuous F := by
    refine continuous_pi fun s => ?_
    rcases s with f | r
    · exact f.continuous
    · exact continuous_const
  have hinj : Function.Injective F := by
    intro y y' hyy
    by_contra hne
    have hd : Disjoint ({y} : Set Y) {y'} := by
      rw [Set.disjoint_singleton]; exact hne
    obtain ⟨g, hg0, hg1, hgI⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton) (isClosed_singleton) hd
    let f : C(Y, unitInterval) :=
      ⟨fun z => Set.projIcc (0:ℝ) 1 zero_le_one (g z), continuous_projIcc.comp g.continuous⟩
    have h1 := congrFun hyy (Sum.inl f)
    have h2 : f y = f y' := h1
    have h3 : g y = 0 := hg0 rfl
    have h4 : g y' = 1 := hg1 rfl
    have h5 := congrArg Subtype.val h2
    simp only [f, ContinuousMap.coe_mk, h3, h4, Set.projIcc_left, Set.projIcc_right] at h5
    norm_num at h5
  have hemb : IsEmbedding (fun y => h.symm (F y)) :=
    h.symm.isEmbedding.comp (Continuous.isClosedEmbedding (hF) hinj).isEmbedding
  exact ⟨fun y => h.symm (F y), hemb⟩

private theorem cube_embeds_of_finite (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [Finite Y] (κ : Cardinal.{u}) (hκ : κ ≠ 0) : ∃ e : Y → TychonoffCube κ, IsEmbedding e := by
  have : DiscreteTopology Y := Finite.instDiscreteTopology
  have : Infinite unitInterval := Set.Icc.infinite (zero_lt_one : (0:ℝ) < 1)
  have hne : Nonempty κ.out := by
    rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_out]; exact hκ
  obtain ⟨φ⟩ : Nonempty (Y ↪ unitInterval) :=
    ⟨(Finite.equivFin Y).toEmbedding.trans (Fin.valEmbedding.trans (Infinite.natEmbedding unitInterval))⟩
  let F : Y → TychonoffCube κ := fun y _ => φ y
  have hF : Continuous F := continuous_pi fun _ => _root_.continuous_of_discreteTopology
  have hinj : Function.Injective F := by
    intro y y' hyy
    have := congrFun hyy hne.some
    exact φ.injective this
  exact ⟨F, (Continuous.isClosedEmbedding hF hinj).isEmbedding⟩

private theorem compactification_inTychonoffCube (X : Type u) [TopologicalSpace X]
    (K : Compactification X) : InTychonoffCube K := by
  classical
  unfold InTychonoffCube
  have h2 : (2 : Cardinal.{u}) < Cardinal.aleph0 := Cardinal.lt_aleph0.2 ⟨2, by norm_num⟩
  have hpos : (2 : Cardinal.{u}) ^ density X ≠ 0 :=
    (Cardinal.power_pos _ (by norm_num : (0 : Cardinal.{u}) < 2)).ne'
  rcases lt_or_ge (density X) Cardinal.aleph0 with hd | hd
  · have hd2 : (2 : Cardinal.{u}) ^ density X < Cardinal.aleph0 := Cardinal.power_lt_aleph0 h2 hd
    have hfin : Cardinal.mk K.Y < Cardinal.aleph0 :=
      lt_of_le_of_lt (compactification_mk_le_exp_exp_density X K) (Cardinal.power_lt_aleph0 h2 hd2)
    have : Finite K.Y := Cardinal.lt_aleph0_iff_finite.1 hfin
    exact cube_embeds_of_finite K.Y _ hpos
  · have hκ : Cardinal.aleph0 ≤ (2 : Cardinal.{u}) ^ density X := hd.trans (Cardinal.cantor _).le
    apply cube_embeds_of_card K.Y _ hκ
    obtain ⟨A, hAd, hAc⟩ := exists_dense_mk_eq_density (X := X)
    have hD : Dense (K.c '' A) := DenseRange.dense_image K.dense K.isEmbedding.continuous hAd
    have hinj : Function.Injective (fun f : C(K.Y, unitInterval) => fun a : A => f (K.c a)) := by
      intro f g hfg
      have hEq : ∀ y ∈ K.c '' A, f y = g y := by
        rintro _ ⟨a, ha, rfl⟩
        exact congrFun hfg ⟨a, ha⟩
      have := Continuous.ext_on hD f.continuous g.continuous hEq
      exact ContinuousMap.ext (fun y => congrFun this y)
    have hI : Cardinal.lift.{u} (Cardinal.mk unitInterval) ≤ (2 : Cardinal.{u}) ^ density X := by
      have h1 : Cardinal.mk unitInterval ≤ Cardinal.continuum := by
        rw [← Cardinal.mk_real]
        exact Cardinal.mk_subtype_le _
      have h3 : Cardinal.lift.{u} (Cardinal.mk unitInterval) ≤ Cardinal.lift.{u} Cardinal.continuum :=
        Cardinal.lift_le.2 h1
      rw [Cardinal.lift_continuum] at h3
      exact h3.trans (Cardinal.power_le_power_left two_ne_zero hd)
    have hcard : Cardinal.mk C(K.Y, unitInterval) ≤ (2 : Cardinal.{u}) ^ density X := by
      calc Cardinal.mk C(K.Y, unitInterval) ≤ Cardinal.mk (A → unitInterval) :=
            Cardinal.mk_le_of_injective hinj
        _ = Cardinal.lift.{u} (Cardinal.mk unitInterval) ^ Cardinal.lift.{0} (Cardinal.mk A) :=
            Cardinal.mk_arrow _ _
        _ ≤ ((2 : Cardinal.{u}) ^ density X) ^ Cardinal.lift.{0} (Cardinal.mk A) :=
            Cardinal.power_le_power_right hI
        _ = ((2 : Cardinal.{u}) ^ density X) ^ density X := by rw [hAc]; simp
        _ = (2 : Cardinal.{u}) ^ (density X * density X) := by rw [Cardinal.power_mul]
        _ = (2 : Cardinal.{u}) ^ density X := by rw [Cardinal.mul_eq_self hd]
    exact hcard

/-- Engelking 3.6.20 (helper). The Čech–Stone compactification `βX` is the top class of `C(X)`: every compactification
of `X` in the Tychonoff cube maps onto it, by the universal property of `StoneCech`. -/
private theorem isTop_betaCompactification (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X)
    (hB : InTychonoffCube (betaCompactification X hX)) :
    IsTop (classOf (betaCompactification X hX) hB) := by
  intro b
  refine Quotient.inductionOn b (fun K => ?_)
  refine (classOf_le_classOf_iff K.2 hB).2 ?_
  have hg : Continuous K.1.c := K.1.isEmbedding.continuous
  refine ⟨stoneCechExtend hg, continuous_stoneCechExtend hg, fun x => ?_⟩
  exact congrFun (stoneCechExtend_extends hg) x

/-- Engelking 3.6.20 (helper). The compactification `closure (F(D(𝔪)))` as a glossary `Compactification`. -/
private def closureCompactification_I3_6_20 (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    Compactification (DiscreteSpace m) :=
  haveI : CompactSpace (closure (Set.range (exampleDiagonal m))) :=
    (isCompactSpace_closure_range_exampleDiagonal m hm).2
  { Y := closure (Set.range (exampleDiagonal m))
    c := exampleDiagonalEmbedding m
    isEmbedding := isEmbedding_exampleDiagonalEmbedding m hm
    dense := denseRange_exampleDiagonalEmbedding m hm }

/-- Engelking 3.6.20 (conclusion). Given the Tychonoff hypothesis on `D(𝔪)` (needed to name `βD(𝔪)`, as in the sibling
items of 3.6.14), the compactification `closure (F(D(𝔪)))` of `D(𝔪)` is equivalent to the Čech–Stone compactification
`βD(𝔪)` (`betaCompactification`, 3.6.D.Cech-Stone). That is, there is a homeomorphism commuting with the embeddings. -/
theorem exists_homeomorph_closure_exampleDiagonal_betaCompactification (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) (hD : IsTychonoff (DiscreteSpace m)) :
    ∃ f : closure (Set.range (exampleDiagonal m)) ≃ₜ (betaCompactification (DiscreteSpace m) hD).Y,
      ∀ x : DiscreteSpace m, f (exampleDiagonalEmbedding m x) = (betaCompactification (DiscreteSpace m) hD).c x := by
  have hB : InTychonoffCube (betaCompactification (DiscreteSpace m) hD) :=
    compactification_inTychonoffCube _ _
  obtain ⟨h, hh⟩ := compactificationEquiv_beta_of_disjoint_closures hD (closureCompactification_I3_6_20 m hm)
    (fun A B hA hB' hAB => disjoint_closure_image_exampleDiagonal m hm A B hA hB' hAB)
    (betaCompactification (DiscreteSpace m) hD) hB (isTop_betaCompactification _ hD hB)
  exact ⟨h, hh⟩

end Engelking

end I3_6_20

section I3_6_8

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.8 (first part). Let `M` be a closed subspace of a normal space `X`. Then the closure of `M` in the
Čech–Stone compactification `βX` (with `X` identified with its image there) is a compactification of `M`: there is a
compactification `K` of `M` whose space is homeomorphic to that closure, compatibly with the embedding of `M`.
The hypothesis `hXT` is the Tychonoff property that the glossary requires for `βX` to be defined (it follows from
normality, but is stated explicitly so that `betaCompactification` applies), and `hMT` is the same for the subspace `M`
(a closed subspace of a normal space is normal, hence Tychonoff). -/
theorem closure_betaCompactification_closed_subspace_isCompactification
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) (hXT : IsTychonoff X)
    (M : Set X) (hM : IsClosed M) :
    ∃ K : Compactification ↥M,
      ∃ h : K.Y ≃ₜ ↥(closure ((betaCompactification X hXT).c '' M)),
        ∀ x : M, ((h (K.c x) : closure ((betaCompactification X hXT).c '' M)) : (betaCompactification X hXT).Y)
          = (betaCompactification X hXT).c (x : X) := by
  -- Tietze: every map `M → I` extends over `X`, which is what 3.6.7 needs.
  have hM' : ∀ f : M → unitInterval, Continuous f → IsContinuouslyExtendable M f :=
    fun f hf => isContinuouslyExtendable_unitInterval_of_isClosed hX hM f hf
  obtain ⟨K, hK, -⟩ := closure_betaCompactification_subspace_isCompactification_equiv hXT M hM'
  exact ⟨K, hK⟩

/-- Engelking 3.6.8 (second part). In the setting of the first part, let `K` be any compactification of the closed
subspace `M` whose space is the closure of `M` in `βX`, compatibly with the embedding of `M`. Then `K` is equivalent
to the Čech–Stone compactification `βM` of `M`. -/
theorem compactificationEquiv_betaCompactification_of_closure_closed_subspace
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) (hXT : IsTychonoff X)
    (M : Set X) (hM : IsClosed M) (hMT : IsTychonoff ↥M) (K : Compactification ↥M)
    (h : ∃ h : K.Y ≃ₜ ↥(closure ((betaCompactification X hXT).c '' M)),
        ∀ x : M, ((h (K.c x) : closure ((betaCompactification X hXT).c '' M)) : (betaCompactification X hXT).Y)
          = (betaCompactification X hXT).c (x : X)) :
    CompactificationEquiv K (betaCompactification ↥M hMT) := by
  have hM' : ∀ f : M → unitInterval, Continuous f → IsContinuouslyExtendable M f :=
    fun f hf => isContinuouslyExtendable_unitInterval_of_isClosed hX hM f hf
  -- The closure compactification `K0` of 3.6.7 is equivalent to `βM`; `K` is equivalent to `K0` because both
  -- are compatible with the embedding of `M` into the same space `closure (c(M))`.
  obtain ⟨K0, ⟨h0, hh0⟩, hequiv⟩ := closure_betaCompactification_subspace_isCompactification_equiv hXT M hM'
  obtain ⟨g, hg⟩ := h
  have step : CompactificationEquiv K K0 := by
    refine ⟨g.trans h0.symm, fun x => ?_⟩
    rw [Homeomorph.trans_apply, Homeomorph.symm_apply_eq]
    exact Subtype.ext ((hg x).trans (hh0 x).symm)
  exact step.trans hequiv

end Engelking

end I3_6_8

section I3_7_7

open Set Topology
namespace Engelking

/-- Engelking 3.7.7. Let `X` be a Hausdorff space covered by finitely many sets `A_1, …, A_k`, and
let `f_i : A_i → Y` be compatible mappings whose combination `f` is continuous. If every `f_i` is
perfect, then the combination `f` is perfect. -/
theorem isPerfectMapping_combination_of_finite_cover {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    (k : ℕ) (A : Fin k → Set X) (hA : IsCover A)
    (f : ∀ i, A i → Y) (hf : AreCompatible A f)
    (g : X → Y) (hg : IsCombination A f g) (hgc : Continuous g)
    (hfp : ∀ i, IsPerfectMapping (f i)) :
    IsPerfectMapping g := by
  -- Closedness of `g` comes from the gluing lemma for closed maps; the finite cover makes the
  -- family of ranges locally finite.
  have hclosed : IsClosedMapping g :=
    isClosedMapping_of_isCombination_of_forall_isClosedMapping_locallyFinite_range hA f hf
      (fun i => (hfp i).isAlmostPerfectMapping.1) (locallyFiniteFamily_of_finite _) hg hgc
  -- Each fibre of `g` is the finite union of the (compact) fibres of the `f i`.
  have hfib : ∀ y : Y, IsCompact (g ⁻¹' {y}) := by
    intro y
    have hset : g ⁻¹' {y} = ⋃ i, Subtype.val '' (f i ⁻¹' {y}) := by
      ext x
      constructor
      · intro hx
        obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hA x
        refine mem_iUnion.2 ⟨i, ⟨⟨x, hi⟩, ?_, rfl⟩⟩
        exact (hg i ⟨x, hi⟩).symm.trans hx
      · intro hx
        obtain ⟨i, p, hp, rfl⟩ := mem_iUnion.1 hx
        show g p.1 = y
        rw [hg i p]
        exact hp
    rw [hset]
    exact isCompact_iUnion fun i =>
      ((hfp i).isAlmostPerfectMapping.2 y).image continuous_subtypeVal
  exact ⟨inferInstance, hclosed, hfib⟩

end Engelking

end I3_7_7

section I3_7_8

open Set Topology
namespace Engelking

/-- Preimages under a combination of a finite family: `g⁻¹ V` is the union of the pieces
`f_i⁻¹ V` transported into `X`. -/
private theorem preimage_isCombination_eq_iUnion {k : ℕ} {X Y : Type*} {A : Fin k → Set X}
    (hA : IsCover A) {f : ∀ i, A i → Y} {g : X → Y} (hg : IsCombination A f g) (V : Set Y) :
    g ⁻¹' V = ⋃ i, Subtype.val '' (f i ⁻¹' V) := by
  ext x
  simp only [mem_preimage, mem_iUnion, mem_image]
  constructor
  · intro hx
    obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hA x
    refine ⟨i, ⟨x, hi⟩, ?_, rfl⟩
    show f i ⟨x, hi⟩ ∈ V
    rw [← hg i ⟨x, hi⟩]
    exact hx
  · rintro ⟨i, y, hy, rfl⟩
    rw [hg i y]
    exact hy

/-- Engelking 3.7.8. Let `X` be a Hausdorff space covered by finitely many closed sets `A i`, and
let `f i : A i → Y` be compatible perfect mappings. If `g : X → Y` is the combination of the `f i`,
then `g` is a perfect mapping. -/
theorem isPerfectMapping_combination_of_isClosedCover {k : ℕ} {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {A : Fin k → Set X} (hA : IsClosedCover A)
    (f : ∀ i, A i → Y) (hf : ∀ i, IsPerfectMapping (f i)) (hc : AreCompatible A f)
    (g : X → Y) (hg : IsCombination A f g) :
    IsPerfectMapping g := by
  have hlf : LocallyFiniteFamily A := locallyFiniteFamily_iff.2 (locallyFinite_of_finite A)
  have hlfr : LocallyFiniteFamily (fun i => Set.range (f i)) :=
    locallyFiniteFamily_iff.2 (locallyFinite_of_finite _)
  have hgc : Continuous g :=
    continuous_of_isCombination_of_locallyFinite_closedCover hA hlf f (fun i => (hf i).continuous)
      hc hg
  have hcl : IsClosedMapping g :=
    isClosedMapping_of_isCombination_of_forall_isClosedMapping_locallyFinite_range hA.1 f hc
      (fun i => (hf i).2.1) hlfr hg hgc
  have hfib : ∀ y : Y, IsCompact (g ⁻¹' {y}) := by
    intro y
    rw [preimage_isCombination_eq_iUnion hA.1 hg {y}]
    exact isCompact_iUnion fun i => ((hf i).2.2 y).image continuous_subtypeVal
  exact ⟨inferInstance, hcl, hfib⟩

/-- Engelking 3.7.8. Let `X` be a Hausdorff space covered by finitely many open sets `A i`, and
let `f i : A i → Y` be compatible perfect mappings. If `g : X → Y` is the combination of the `f i`,
then `g` is a perfect mapping. -/
theorem isPerfectMapping_combination_of_isOpenCover {k : ℕ} {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {A : Fin k → Set X} (hA : IsOpenCover A)
    (f : ∀ i, A i → Y) (hf : ∀ i, IsPerfectMapping (f i)) (hc : AreCompatible A f)
    (g : X → Y) (hg : IsCombination A f g) :
    IsPerfectMapping g := by
  have hlfr : LocallyFiniteFamily (fun i => Set.range (f i)) :=
    locallyFiniteFamily_iff.2 (locallyFinite_of_finite _)
  have hgc : Continuous g := by
    refine continuous_def.2 fun V hV => ?_
    rw [preimage_isCombination_eq_iUnion hA.1 hg V]
    exact isOpen_iUnion fun i =>
      (IsOpen.isOpenMap_subtypeVal (hA.2 i)) _ ((hf i).continuous.isOpen_preimage V hV)
  have hcl : IsClosedMapping g :=
    isClosedMapping_of_isCombination_of_forall_isClosedMapping_locallyFinite_range hA.1 f hc
      (fun i => (hf i).2.1) hlfr hg hgc
  have hfib : ∀ y : Y, IsCompact (g ⁻¹' {y}) := by
    intro y
    rw [preimage_isCombination_eq_iUnion hA.1 hg {y}]
    exact isCompact_iUnion fun i => ((hf i).2.2 y).image continuous_subtypeVal
  exact ⟨inferInstance, hcl, hfib⟩

end Engelking

end I3_7_8

section I3_8_13

open Set Topology
namespace Engelking

universe u

/-! Outline. `A(𝔪)` is compact (any open cover has a member containing the accumulation point, whose
complement is finite) and Hausdorff, hence regular, so it is Lindelöf. Every non-accumulation point
is isolated, so a dense set must contain all of the uncountably many such points. For the Niemytzki
plane, separability is already known; for the Lindelöf failure, the points of the line `L₁` are
relatively discrete, so a countable subcover would have to contain all of `L₁`, which is impossible. -/

/-- A point `x ≠ x₀` of `A(𝔪)` is isolated: the singleton is open. -/
private lemma aSpace_isOpen_singleton_of_ne_I3_8_13 {m : Cardinal.{u}} {z : ASpace m} (hz : z ≠ none) :
    IsOpen ({z} : Set (ASpace m)) :=
  (isOpen_aSpace_iff m _).2 (Or.inl fun h => hz (Set.mem_singleton_iff.1 h).symm)

/-- The complement of a singleton of `A(𝔪)` is open. -/
private lemma aSpace_isOpen_compl_singleton_I3_8_13 {m : Cardinal.{u}} (z : ASpace m) :
    IsOpen ({z}ᶜ : Set (ASpace m)) := by
  by_cases hz : z = none
  · subst hz
    exact (isOpen_aSpace_iff m _).2 (Or.inl fun h => h (Set.mem_singleton _))
  · exact (isOpen_aSpace_iff m _).2 (Or.inr (by rw [compl_compl]; exact Set.finite_singleton z))

/-- `A(𝔪)` is compact. -/
private lemma aSpace_compact_I3_8_13 (m : Cardinal.{u}) : CompactSpace (ASpace m) := by
  classical
  refine ⟨?_⟩
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  obtain ⟨i0, hi0⟩ := Set.mem_iUnion.1 (hcov (Set.mem_univ (none : ASpace m)))
  have hfin : (U i0)ᶜ.Finite :=
    ((isOpen_aSpace_iff m (U i0)).1 (hU i0)).resolve_left (fun h => h hi0)
  obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hU (fun x _ => hcov (Set.mem_univ x))
  refine ⟨insert i0 t, fun x _ => ?_⟩
  by_cases hx : x ∈ U i0
  · exact Set.mem_iUnion₂.2 ⟨i0, Finset.mem_insert_self _ _, hx⟩
  · obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.1 (ht hx)
    exact Set.mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- `A(𝔪)` is Hausdorff. -/
private lemma aSpace_t2_I3_8_13 (m : Cardinal.{u}) : T2Space (ASpace m) := by
  refine ⟨fun x y hxy => ?_⟩
  by_cases hx : x = none
  · subst hx
    have hy : y ≠ none := fun h => hxy h.symm
    exact ⟨{y}ᶜ, {y}, aSpace_isOpen_compl_singleton_I3_8_13 y, aSpace_isOpen_singleton_of_ne_I3_8_13 hy,
      fun h => hxy (Set.mem_singleton_iff.1 h), rfl, disjoint_compl_left⟩
  · by_cases hy : y = none
    · subst hy
      exact ⟨{x}, {x}ᶜ, aSpace_isOpen_singleton_of_ne_I3_8_13 hx, aSpace_isOpen_compl_singleton_I3_8_13 x,
        rfl, fun h => hxy (Set.mem_singleton_iff.1 h).symm, disjoint_compl_right⟩
    · exact ⟨{x}, {y}, aSpace_isOpen_singleton_of_ne_I3_8_13 hx, aSpace_isOpen_singleton_of_ne_I3_8_13 hy,
        rfl, rfl, Set.disjoint_singleton.2 hxy⟩

/-- Engelking 3.8.13. For an uncountable cardinal `m`, the space `A(m)` is a Lindelöf space. -/
theorem aSpace_isLindelofSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 < m) :
    IsLindelofSpace (ASpace m) := by
  -- the uncountability hypothesis is not needed for the Lindelöf property
  have _ := hm
  rw [isLindelofSpace_iff_mathlib]
  have := aSpace_compact_I3_8_13 m
  have := aSpace_t2_I3_8_13 m
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.8.13. For an uncountable cardinal `m`, the space `A(m)` is not separable. -/
theorem aSpace_not_separable (m : Cardinal.{u}) (hm : Cardinal.aleph0 < m) :
    ¬ Separable (ASpace m) := by
  rw [separable_iff]
  rintro ⟨D, hD, hdense⟩
  -- every isolated point (any point other than the accumulation point) lies in a dense set
  have hsub : ∀ d : DiscreteSpace m, (Option.some d : ASpace m) ∈ D := by
    intro d
    obtain ⟨y, hyD, hyU⟩ := hdense.exists_mem_open
      (aSpace_isOpen_singleton_of_ne_I3_8_13 (Option.some_ne_none d)) (Set.singleton_nonempty _)
    rw [Set.mem_singleton_iff.1 hyU] at hyD
    exact hyD
  have hinj : Function.Injective
      (fun d : DiscreteSpace m => (⟨Option.some d, hsub d⟩ : D)) := by
    intro a b hab
    exact Option.some_injective _ (congrArg Subtype.val hab)
  have : Countable D := hD.to_subtype
  have hc : Countable (DiscreteSpace m) := hinj.countable
  have hle : m ≤ Cardinal.aleph0 := by
    rw [← mk_discreteSpace m]
    exact Cardinal.mk_le_aleph0_iff.2 hc
  exact absurd hm (not_lt.2 hle)

/-- Engelking 3.8.13. The Niemytzki plane is separable. -/
theorem niemytzkiPlane_separable : Separable NiemytzkiPlane :=
  separable_niemytzkiPlane

/-- Engelking 3.8.13. The Niemytzki plane is not a Lindelöf space. -/
theorem niemytzkiPlane_not_isLindelofSpace : ¬ IsLindelofSpace NiemytzkiPlane := by
  intro h
  have hL : LindelofSpace NiemytzkiPlane := (isLindelofSpace_iff_mathlib.1 h).2
  -- the line `L₁` is closed, so its complement `L₂` is open
  have hL1 : IsClosed niemytzkiL1 := niemytzki_isClosed_of_subset_line subset_rfl
  have hL2 : IsOpen {z : NiemytzkiPlane | 0 < z.1.2} := by
    have heq : {z : NiemytzkiPlane | 0 < z.1.2} = niemytzkiL1ᶜ := by
      ext z
      show 0 < z.1.2 ↔ ¬ z.1.2 = 0
      exact ⟨fun h => h.ne', fun h => lt_of_le_of_ne z.2 (Ne.symm h)⟩
    rw [heq]
    exact hL1.isOpen_compl
  -- each point of `L₁` has an open neighbourhood meeting `L₁` only in itself
  choose W hWo hxW hWline using fun x : {x : NiemytzkiPlane // x.1.2 = 0} =>
    niemytzki_open_nbhd_line x.2
  let U : Option {x : NiemytzkiPlane // x.1.2 = 0} → Set NiemytzkiPlane :=
    fun o => Option.elim o {z : NiemytzkiPlane | 0 < z.1.2} W
  have hUo : ∀ o, IsOpen (U o) := by
    intro o
    cases o with
    | none => exact hL2
    | some x => exact hWo x
  have hcov : (Set.univ : Set NiemytzkiPlane) ⊆ ⋃ o, U o := by
    intro z _
    by_cases hz : z.1.2 = 0
    · exact Set.mem_iUnion.2 ⟨some ⟨z, hz⟩, hxW ⟨z, hz⟩⟩
    · exact Set.mem_iUnion.2 ⟨none, lt_of_le_of_ne z.2 (Ne.symm hz)⟩
  have hu : IsLindelof (Set.univ : Set NiemytzkiPlane) := by
    have := hL
    exact isLindelof_univ
  obtain ⟨r, hrc, hrcov⟩ := hu.elim_countable_subcover U hUo hcov
  -- every point of `L₁` is one of the chosen indices
  have hsurj : ∀ x : {x : NiemytzkiPlane // x.1.2 = 0}, some x ∈ r := by
    intro x
    obtain ⟨o, ho, hzo⟩ := Set.mem_iUnion₂.1 (hrcov (Set.mem_univ x.1))
    cases o with
    | none =>
      have h0 : (0 : ℝ) < x.1.1.2 := hzo
      have h1 : x.1.1.2 = 0 := x.2
      linarith
    | some y =>
      have hxy : x = y := Subtype.ext (hWline y x.1 hzo x.2)
      rw [hxy]
      exact ho
  -- so `L₁` is countable
  have hcountL1 : (Set.univ : Set {x : NiemytzkiPlane // x.1.2 = 0}).Countable :=
    (hrc.preimage (Option.some_injective _)).mono (fun x _ => hsurj x)
  have hcountL1' : Countable {x : NiemytzkiPlane // x.1.2 = 0} :=
    Set.countable_univ_iff.1 hcountL1
  -- but `L₁` is uncountable: the embedding `t ↦ (t, 0)` is injective
  let emb : ℝ → {x : NiemytzkiPlane // x.1.2 = 0} :=
    fun t => ⟨(Subtype.mk ((t, 0) : ℝ × ℝ) (le_refl (0 : ℝ)) : NiemytzkiPlane), rfl⟩
  have hemb : Function.Injective emb := by
    intro a b hab
    exact congrArg (fun x : {x : NiemytzkiPlane // x.1.2 = 0} => x.1.1.1) hab
  have hcountR : Countable ℝ := hemb.countable
  exact Cardinal.not_countable_real (Set.countable_univ_iff.2 hcountR)

end Engelking

end I3_8_13

section I3_8_2

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.2. A Lindelöf space is a normal space. -/
theorem isNormalSpace_of_isLindelofSpace (X : Type u) [TopologicalSpace X]
    (hX : IsLindelofSpace X) : IsNormalSpace X := by
  classical
  obtain ⟨hreg, hcount⟩ := hX
  -- Regularity in the form: a point of an open set has an open neighbourhood whose closure lies inside.
  have hloc : ∀ x : X, ∀ W : Set X, IsOpen W → x ∈ W →
      ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ closure U ⊆ W := by
    intro x W hW hxW
    obtain ⟨U₁, U₂, hU₁, hU₂, hxU₁, hWU₂, hdisj⟩ := hreg.2 x Wᶜ hW.isClosed_compl (fun h => h hxW)
    refine ⟨U₁, hU₁, hxU₁, ?_⟩
    have hsub : U₁ ⊆ U₂ᶜ := fun y hy hy2 =>
      Set.disjoint_left.1 (Set.disjoint_iff_inter_eq_empty.2 hdisj) hy hy2
    have h2 : U₂ᶜ ⊆ W := fun y hy => by_contra fun hyW => hy (hWU₂ hyW)
    exact (closure_minimal hsub hU₂.isClosed_compl).trans h2
  -- The sequence property of Lemma 1.5.15.
  refine isNormalSpace_of_forall_exists_seq_closure_subset hreg.1 ?_
  intro F W hF hW hFW
  choose! U hUo hxU hUW using fun x (hx : x ∈ W) => hloc x W hW hx
  -- The open cover `(X \ F) ∪ {U_x}_{x ∈ F}`, indexed by `X`.
  obtain ⟨V, hV⟩ : ∃ V : X → Set X, ∀ y, V y = if y ∈ F then U y else Fᶜ :=
    ⟨_, fun _ => rfl⟩
  have hVo : ∀ y, IsOpen (V y) := by
    intro y
    by_cases hy : y ∈ F
    · simp only [hV, hy, ↓reduceIte]; exact hUo y (hFW hy)
    · simp only [hV, hy, ↓reduceIte]; exact hF.isOpen_compl
  have hcov : ⋃ y, V y = univ := by
    refine eq_univ_of_forall fun z => Set.mem_iUnion.2 ?_
    by_cases hz : z ∈ F
    · exact ⟨z, by simp only [hV, hz, ↓reduceIte]; exact hxU z (hFW hz)⟩
    · exact ⟨z, by simp only [hV, hz, ↓reduceIte]; exact hz⟩
  obtain ⟨T, hTc, hTcov⟩ := hcount V ⟨hcov, hVo⟩
  -- Every point of `F` lies in some `U_s` with `s ∈ T ∩ F`.
  have hkey : ∀ z ∈ F, ∃ s, s ∈ T ∩ F ∧ z ∈ U s := by
    intro z hz
    have hz' : z ∈ ⋃ s ∈ T, V s := by rw [hTcov]; trivial
    obtain ⟨s, hsT, hzs⟩ := Set.mem_iUnion₂.1 hz'
    by_cases hsF : s ∈ F
    · refine ⟨s, ⟨hsT, hsF⟩, ?_⟩
      simp only [hV, hsF, ↓reduceIte] at hzs
      exact hzs
    · exfalso
      simp only [hV, hsF, ↓reduceIte] at hzs
      exact hzs hz
  have hC : (T ∩ F).Countable := hTc.mono Set.inter_subset_left
  by_cases hne : (T ∩ F).Nonempty
  · obtain ⟨f, hf⟩ := hC.exists_eq_range hne
    have hfF : ∀ n, f n ∈ F := by
      intro n
      have hmem : f n ∈ T ∩ F := by rw [hf]; exact ⟨n, rfl⟩
      exact hmem.2
    refine ⟨fun n => U (f n), fun n => hUo (f n) (hFW (hfF n)), ?_,
      fun n => hUW (f n) (hFW (hfF n))⟩
    intro z hz
    obtain ⟨s, hs, hzs⟩ := hkey z hz
    rw [hf] at hs
    obtain ⟨n, rfl⟩ := hs
    exact Set.mem_iUnion.2 ⟨n, hzs⟩
  · refine ⟨fun _ => ∅, fun _ => isOpen_empty, ?_, fun _ => by simp⟩
    intro z hz
    obtain ⟨s, hs, _⟩ := hkey z hz
    exact absurd ⟨s, hs⟩ hne

end Engelking

end I3_8_2

section I3_8_D_finite_powers_not_normal

open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.D.finite-powers-not-normal (cited to the historical notes, not proved here). There is a
space `X` all of whose finite powers `X^n` (`n ≥ 1`) are Lindelöf spaces, while the countable power
`X^ℵ₀`, realised as `ℕ → X`, is not normal. -/
def Cited.exists_finite_powers_lindelof_countable_power_not_normal : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X),
    (∀ n : ℕ, 0 < n → IsLindelofSpace (Fin n → X)) ∧ ¬ IsNormalSpace (ℕ → X)

/-- Engelking 3.8.D.finite-powers-not-normal (cited from Problem 5.5.4(c), not proved here). The limit of
an inverse sequence of Lindelöf spaces need not be a Lindelöf space. -/
def Cited.exists_inverse_sequence_lindelof_limit_not_lindelof : Prop :=
  ¬ ∀ (X : ℕ+ → Type u) [∀ i, TopologicalSpace (X i)] (S : InverseSequence X),
    (∀ i, IsLindelofSpace (X i)) → IsLindelofSpace S.Limit

/-- The inverse sequence of finite powers `X^1 ← X^2 ← ⋯`: the bonding map keeps the first `ρ`
coordinates (indices are read modulo `σ`, which does nothing below `ρ ≤ σ`). -/
private def finPowSystem (X : Type u) [TopologicalSpace X] :
    InverseSystem ℕ+ (fun i : ℕ+ => Fin (i : ℕ) → X) where
  bond σ ρ x := fun k : Fin (ρ : ℕ) => x ⟨(k : ℕ) % (σ : ℕ), Nat.mod_lt _ σ.pos⟩
  continuous_bond _ _ _ := continuous_pi fun _ => continuous_apply _
  bond_comp σ ρ τ hτρ hρσ := by
    funext x
    funext k
    have hk : (k : ℕ) < (τ : ℕ) := k.2
    have hτρ' : (τ : ℕ) ≤ (ρ : ℕ) := (PNat.coe_le_coe _ _).2 hτρ
    have hρσ' : (ρ : ℕ) ≤ (σ : ℕ) := (PNat.coe_le_coe _ _).2 hρσ
    have h1 : (k : ℕ) % (ρ : ℕ) = (k : ℕ) := Nat.mod_eq_of_lt (lt_of_lt_of_le hk hτρ')
    have h2 : (k : ℕ) % (σ : ℕ) = (k : ℕ) := Nat.mod_eq_of_lt (lt_of_lt_of_le hk (hτρ'.trans hρσ'))
    show x ⟨((k : ℕ) % (ρ : ℕ)) % (σ : ℕ), _⟩ = x ⟨(k : ℕ) % (σ : ℕ), _⟩
    congr 1
    exact Fin.ext (congrArg (· % (σ : ℕ)) h1)
  bond_self σ := by
    funext x
    funext k
    show x ⟨(k : ℕ) % (σ : ℕ), _⟩ = x k
    congr 1
    exact Fin.ext (Nat.mod_eq_of_lt k.2)
  directed := pnat_directed

/-- Two coordinates of a thread of `finPowSystem` agree whenever they carry the same index `k`. -/
private theorem finPow_coord_eq {X : Type u} [TopologicalSpace X] (y : (finPowSystem X).Limit)
    (a b : ℕ+) (k : ℕ) (ha : k < (a : ℕ)) (hb : k < (b : ℕ)) :
    y.1 a ⟨k, ha⟩ = y.1 b ⟨k, hb⟩ := by
  have hab : a ≤ max a b := le_max_left a b
  have hbb : b ≤ max a b := le_max_right a b
  have hab' : (a : ℕ) ≤ ((max a b : ℕ+) : ℕ) := (PNat.coe_le_coe _ _).2 hab
  have hbb' : (b : ℕ) ≤ ((max a b : ℕ+) : ℕ) := (PNat.coe_le_coe _ _).2 hbb
  have hkm : (k : ℕ) % ((max a b : ℕ+) : ℕ) = k := Nat.mod_eq_of_lt (lt_of_lt_of_le ha hab')
  have e1 := congrFun (y.2 (max a b) a hab) ⟨k, ha⟩
  have e2 := congrFun (y.2 (max a b) b hbb) ⟨k, hb⟩
  have e1' : y.1 (max a b) ⟨k, lt_of_lt_of_le ha hab'⟩ = y.1 a ⟨k, ha⟩ :=
    (congrArg (y.1 (max a b)) (Fin.ext hkm.symm)).trans e1
  have e2' : y.1 (max a b) ⟨k, lt_of_lt_of_le hb hbb'⟩ = y.1 b ⟨k, hb⟩ :=
    (congrArg (y.1 (max a b)) (Fin.ext (Nat.mod_eq_of_lt (lt_of_lt_of_le hb hbb')).symm)).trans e2
  exact e1'.symm.trans e2'

/-- The homeomorphism between `ℕ → X` and the limit of `finPowSystem X`: a sequence is the thread of its
initial segments, and a thread is read off by its coordinates of index `n + 1`. -/
private noncomputable def finPowHomeo (X : Type u) [TopologicalSpace X] :
    (ℕ → X) ≃ₜ (finPowSystem X).Limit where
  toFun z := ⟨fun i k => z k, fun σ ρ hρσ => by
    funext k
    have hσ : (ρ : ℕ) ≤ (σ : ℕ) := (PNat.coe_le_coe _ _).2 hρσ
    show z ((k : ℕ) % (σ : ℕ)) = z k
    rw [Nat.mod_eq_of_lt (lt_of_lt_of_le k.2 hσ)]⟩
  invFun y := fun n => y.1 (Nat.succPNat n) ⟨n, Nat.lt_succ_self n⟩
  left_inv _ := rfl
  right_inv y := by
    apply Subtype.ext
    funext i
    funext k
    exact finPow_coord_eq y _ _ _ (Nat.lt_succ_self _) k.2
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun _ => continuous_pi fun k => continuous_apply (k : ℕ)
  continuous_invFun :=
    continuous_pi fun n => (continuous_apply _).comp ((continuous_apply _).comp continuous_subtypeVal)

/-- Engelking 3.8.D.finite-powers-not-normal (consequence stated in the item): the existence of a space
with Lindelöf finite powers and a non-normal countable power implies that the limit of an inverse sequence of
Lindelöf spaces need not be Lindelöf. The item notes that this last fact also has an easier proof, cited in
Problem 5.5.4(c). -/
theorem inverseSequence_limit_not_lindelof_of_finite_powers
    (h : Cited.exists_finite_powers_lindelof_countable_power_not_normal.{u}) :
    Cited.exists_inverse_sequence_lindelof_limit_not_lindelof.{u} := by
  obtain ⟨X, hX, hfin, hnn⟩ := h
  unfold Cited.exists_inverse_sequence_lindelof_limit_not_lindelof
  intro H
  have hL : IsLindelofSpace (finPowSystem X).Limit :=
    H (fun i : ℕ+ => Fin (i : ℕ) → X) (finPowSystem X) fun i => hfin (i : ℕ) i.pos
  have hN : IsNormalSpace (finPowSystem X).Limit := isNormalSpace_of_isLindelofSpace _ hL
  apply hnn
  rw [isNormalSpace_iff_t4Space] at hN ⊢
  have : T4Space (finPowSystem X).Limit := hN
  exact (finPowHomeo X).symm.t4Space

end Engelking

end I3_8_D_finite_powers_not_normal

section I3_8_D_sigma_compact_lindelof_normal

open Set Topology
namespace Engelking

universe u

/-- A compact subspace (in Engelking's sense, so Hausdorff and quasi-compact) is Lindelöf. -/
private lemma isLindelofSpace_of_isCompactSpace_subtype {X : Type u} [TopologicalSpace X]
    {A : Set X} (hA : IsCompactSpace ↥A) : IsLindelofSpace ↥A := by
  obtain ⟨h2, hc⟩ := isCompactSpace_iff.1 hA
  have := h2
  have := hc
  rw [isLindelofSpace_iff_mathlib]
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.8.D.sigma-compact-lindelof-normal. A regular space which is a countable union of
compact subspaces has the Lindelöf property. Regularity is in Engelking's sense (includes `T₁`). -/
theorem isLindelofSpace_of_isRegularSpace_countable_union_compact
    {X : Type u} [TopologicalSpace X] {S : Type u} [Countable S]
    (hreg : IsRegularSpace X) (K : S → Set X)
    (hK : ∀ s, IsCompactSpace ↥(K s)) (hcov : ⋃ s, K s = univ) :
    IsLindelofSpace X :=
  isLindelofSpace_of_countable_cover_by_lindelof_subspaces hreg K hcov
    (fun s => isLindelofSpace_of_isCompactSpace_subtype (hK s))

/-- Engelking 3.8.D.sigma-compact-lindelof-normal. The same space, a regular space which is a
countable union of compact subspaces, is normal. -/
theorem isNormalSpace_of_isRegularSpace_countable_union_compact
    {X : Type u} [TopologicalSpace X] {S : Type u} [Countable S]
    (hreg : IsRegularSpace X) (K : S → Set X)
    (hK : ∀ s, IsCompactSpace ↥(K s)) (hcov : ⋃ s, K s = univ) :
    IsNormalSpace X :=
  isNormalSpace_of_isLindelofSpace X
    (isLindelofSpace_of_isRegularSpace_countable_union_compact hreg K hK hcov)

end Engelking

end I3_8_D_sigma_compact_lindelof_normal

section I3_8_D_sorgenfrey_properties

open Set Topology
namespace Engelking

universe u

/-- A point of an open set of the Sorgenfrey line has a right-half-open interval `[x, q[` inside
the set. -/
private theorem sorg_nbhd_I3_8_D_sorgenfrey_properties {U : Set SorgenfreyLine} (hU : IsOpen U) (x : ℝ)
    (hx : (show SorgenfreyLine from x) ∈ U) :
    ∃ q : ℚ, x < q ∧ ∀ y : ℝ, x ≤ y → y < (q : ℝ) → (show SorgenfreyLine from y) ∈ U := by
  obtain ⟨A, hA, hUA⟩ := (isOpen_sorgenfreyLine_iff U).1 hU
  have hx' : x ∈ ⋃₀ A := by
    rw [← hUA]
    exact hx
  obtain ⟨B, hBA, hxB⟩ := mem_sUnion.1 hx'
  obtain ⟨a, q, -, rfl⟩ := hA hBA
  refine ⟨q, hxB.2, fun y hxy hyq => ?_⟩
  have hmem : y ∈ ⋃₀ A := mem_sUnion.2 ⟨Ico a (q : ℝ), hBA, hxB.1.trans hxy, hyq⟩
  rw [← hUA] at hmem
  exact hmem

/-- The basic intervals `[x, q[` (`q` rational, `x < q`) form a countable neighbourhood base at `x`. -/
private theorem sorg_hasBasis (x : ℝ) :
    (𝓝 (show SorgenfreyLine from x)).HasBasis (fun q : ℚ => x < (q : ℝ))
      (fun q : ℚ => (Ico (α := ℝ) x (q : ℝ) : Set SorgenfreyLine)) := by
  refine Filter.hasBasis_iff.2 fun t => ⟨fun ht => ?_, fun ⟨q, hq, hsub⟩ => ?_⟩
  · obtain ⟨V, hVt, hVo, hxV⟩ := mem_nhds_iff.1 ht
    obtain ⟨q, hq, hsub⟩ := sorg_nbhd_I3_8_D_sorgenfrey_properties hVo x hxV
    exact ⟨q, hq, fun y hy => hVt (hsub y hy.1 hy.2)⟩
  · exact Filter.mem_of_superset
      ((sorgenfreyBase_isOpen_aux hq).mem_nhds ⟨le_refl _, hq⟩) hsub

/-- Engelking 3.8.D.sorgenfrey-properties. The Sorgenfrey line is separable. -/
theorem sorgenfreyLine_separable : Separable SorgenfreyLine :=
  separable_sorgenfreyLine

/-- Engelking 3.8.D.sorgenfrey-properties. The Sorgenfrey line is first-countable. -/
theorem sorgenfreyLine_firstCountable : FirstCountable SorgenfreyLine := by
  refine firstCountable_iff.2 ⟨fun x => ?_⟩
  exact (sorg_hasBasis x).isCountablyGenerated

/-- Every open cover of the Sorgenfrey line has a countable subcover. -/
private theorem sorg_countable_subcovers : HasCountableOpenSubcovers SorgenfreyLine := by
  intro S U hU
  have hex : ∀ z : ℝ, ∃ t : S, ∃ q : ℚ, z < q ∧
      ∀ y : ℝ, z ≤ y → y < (q : ℝ) → (show SorgenfreyLine from y) ∈ U t := by
    intro z
    have hcov : ⋃ t, U t = univ := hU.1
    have hz : (show SorgenfreyLine from z) ∈ ⋃ t, U t := by
      rw [hcov]
      exact mem_univ _
    obtain ⟨t, ht⟩ := mem_iUnion.1 hz
    obtain ⟨q, hq, hsub⟩ := sorg_nbhd_I3_8_D_sorgenfrey_properties (hU.2 t) z ht
    exact ⟨t, q, hq, hsub⟩
  choose s r hr hsub using hex
  -- Witnesses for the point at which a rational bound `q` is attained at the least possible point.
  have hW0 : ∀ q : ℚ, ∃ z : ℝ, (∃ y : ℝ, r y = q ∧ ∀ x : ℝ, r x = q → ¬ x < y) →
      (r z = q ∧ ∀ x : ℝ, r x = q → ¬ x < z) := by
    intro q
    by_cases h : ∃ y : ℝ, r y = q ∧ ∀ x : ℝ, r x = q → ¬ x < y
    · obtain ⟨y, hy⟩ := h
      exact ⟨y, fun _ => hy⟩
    · exact ⟨0, fun h' => absurd h' h⟩
  choose W0 hW0 using hW0
  -- Witnesses lying strictly to the left of a rational point, for a given bound `q`.
  have hW : ∀ q a : ℚ, ∃ x : ℝ, (∃ x' : ℝ, r x' = q ∧ x' < (a : ℝ)) →
      (r x = q ∧ x < (a : ℝ)) := by
    intro q a
    by_cases h : ∃ x' : ℝ, r x' = q ∧ x' < (a : ℝ)
    · obtain ⟨x', hx'⟩ := h
      exact ⟨x', fun _ => hx'⟩
    · exact ⟨0, fun h' => absurd h' h⟩
  choose W hW using hW
  have key : ∀ y : ℝ, ∃ e ∈ (Set.range W0 ∪ Set.range (fun p : ℚ × ℚ => W p.1 p.2)),
      e ≤ y ∧ y < (r e : ℝ) := by
    intro y
    by_cases hA : ∃ x' : ℝ, r x' = r y ∧ x' < y
    · obtain ⟨x', hx'q, hx'y⟩ := hA
      obtain ⟨a, hxa, hay⟩ := exists_rat_btwn hx'y
      have hWa := hW (r y) a ⟨x', hx'q, hxa⟩
      refine ⟨W (r y) a, Or.inr ⟨(r y, a), rfl⟩, le_of_lt (hWa.2.trans hay), ?_⟩
      rw [hWa.1]
      exact hr y
    · have hmin : ∃ y0 : ℝ, r y0 = r y ∧ ∀ x : ℝ, r x = r y → ¬ x < y0 :=
        ⟨y, rfl, fun x hx hxy => hA ⟨x, hx, hxy⟩⟩
      have hz := hW0 (r y) hmin
      refine ⟨W0 (r y), Or.inl ⟨r y, rfl⟩, ?_, ?_⟩
      · exact not_lt.1 (hz.2 y rfl)
      · rw [hz.1]
        exact hr y
  have hE : (Set.range W0 ∪ Set.range (fun p : ℚ × ℚ => W p.1 p.2)).Countable :=
    (Set.countable_range W0).union (Set.countable_range _)
  refine ⟨s '' (Set.range W0 ∪ Set.range (fun p : ℚ × ℚ => W p.1 p.2)), hE.image s, ?_⟩
  refine eq_univ_of_forall fun y => ?_
  obtain ⟨e, he, hle, hlt⟩ := key y
  exact mem_iUnion₂.2 ⟨s e, mem_image_of_mem s he, hsub e y hle hlt⟩

/-- Engelking 3.8.D.sorgenfrey-properties. The Sorgenfrey line has the Lindelöf property. -/
theorem sorgenfreyLine_isLindelofSpace : IsLindelofSpace SorgenfreyLine := by
  refine ⟨?_, sorg_countable_subcovers⟩
  have : T35Space SorgenfreyLine := isTychonoff_iff_t35Space.1 sorgenfreyLine_isTychonoff
  exact isRegularSpace_iff_t3Space.2 inferInstance

/-- Engelking 3.8.D.sorgenfrey-properties. The Sorgenfrey line is not second-countable. -/
theorem sorgenfreyLine_not_secondCountable : ¬ SecondCountable SorgenfreyLine := by
  intro h
  unfold SecondCountable at h
  rw [weight_sorgenfreyLine_eq_continuum] at h
  exact absurd h (not_le.2 Cardinal.aleph0_lt_continuum)

end Engelking

end I3_8_D_sorgenfrey_properties

section I3_11_3

open Set Topology

namespace Engelking

universe u

/-- Private helper: a Tychonoff space gives, for a point outside a closed set, a continuous real
function taking the value `0` at the point and `1` on the set. -/
private theorem i3113_exists_continuous_real {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {F : Set X} (hF : IsClosed F) {x : X} (hxF : x ∉ F) :
    ∃ g : X → ℝ, Continuous g ∧ g x = 0 ∧ ∀ y ∈ F, g y = 1 := by
  obtain ⟨φ, hφ, h0, h1⟩ := hX.2 x F hF hxF
  refine ⟨fun z => (φ z : ℝ), continuous_subtypeVal.comp hφ, ?_, fun y hy => ?_⟩
  · simp [h0]
  · simp [h1 y hy]

/-- Private helper: the family of all continuous real functions, indexed by `ι`, separates points
when `X` is Tychonoff. -/
private theorem i3113_familySeparatesPoints {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ι : Type u} (e : ι ≃ {g : X → ℝ // Continuous g}) :
    FamilySeparatesPoints (fun s : ι => fun x : X => (e s).1 x) := by
  have : T1Space X := hX.1
  intro x y hxy
  obtain ⟨g, hg, hg0, hg1⟩ :=
    i3113_exists_continuous_real hX (isClosed_singleton) (show x ∉ ({y} : Set X) from hxy)
  have hs : (e (e.symm ⟨g, hg⟩)).1 = g := congrArg Subtype.val (e.apply_symm_apply ⟨g, hg⟩)
  refine ⟨e.symm ⟨g, hg⟩, ?_⟩
  simp only [hs]
  rw [hg0, hg1 y (Set.mem_singleton y)]
  norm_num

/-- Private helper: the same family separates points and closed sets when `X` is Tychonoff. -/
private theorem i3113_familySeparatesPointsAndClosedSets {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ι : Type u} (e : ι ≃ {g : X → ℝ // Continuous g}) :
    FamilySeparatesPointsAndClosedSets (fun s : ι => fun x : X => (e s).1 x) := by
  intro x F hF hxF
  obtain ⟨g, hg, hg0, hg1⟩ := i3113_exists_continuous_real hX hF hxF
  have hs : (e (e.symm ⟨g, hg⟩)).1 = g := congrArg Subtype.val (e.apply_symm_apply ⟨g, hg⟩)
  refine ⟨e.symm ⟨g, hg⟩, ?_⟩
  simp only [hs]
  have hcl : closure (g '' F) ⊆ {1} :=
    closure_minimal (by rintro _ ⟨y, hy, rfl⟩; simp [hg1 y hy]) isClosed_singleton
  intro hmem
  have h1 := hcl hmem
  rw [Set.mem_singleton_iff, hg0] at h1
  norm_num at h1

/-- Private helper: the diagonal of all continuous real functions on a Tychonoff space is a
homeomorphic embedding into the power `ℝ^{𝔪}`, with `𝔪` the cardinality of the family. -/
private theorem i3113_isEmbedding_diagonal {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ι : Type u} (e : ι ≃ {g : X → ℝ // Continuous g}) :
    IsEmbedding (diagonalMap (fun s : ι => fun x : X => (e s).1 x)) :=
  isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets _ (fun s => (e s).2)
    (i3113_familySeparatesPoints hX e) (i3113_familySeparatesPointsAndClosedSets hX e)

/-- Private helper (the converse direction of the book's argument, with the Tychonoff space
`Y` playing the role of `X̃`): if every continuous real function on `X` is a coordinate of the
embedding `f`, and the range of `f` is not closed, then `X` is not realcompact. -/
private theorem i3113_isClosed_range_of_no_rc {X : Type u} [TopologicalSpace X]
    (hNo : ¬ ∃ (Y : Type u) (τ : TopologicalSpace Y) (r : X → Y),
      @IsTychonoff Y τ ∧ @IsRC1 X Y _ τ r ∧ @IsRC2 X Y _ τ r)
    {m : Cardinal.{u}} {f : X → RealPower m} (hf : IsEmbedding f)
    (hC : ∀ g : X → ℝ, Continuous g → ∃ s : m.out, ∀ x, f x s = g x) :
    IsClosed (Set.range f) := by
  by_contra hK
  -- the subspace `cl f(X)` of the power, and the map `r : X → cl f(X)` induced by `f`
  obtain ⟨r, hr⟩ : ∃ r : X → closure (Set.range f),
      ∀ x, (r x : RealPower m) = f x :=
    ⟨fun x => ⟨f x, subset_closure (Set.mem_range_self x)⟩, fun x => rfl⟩
  have hcomp : Subtype.val ∘ r = f := funext hr
  have hemb_r : IsEmbedding r :=
    Topology.IsEmbedding.subtypeVal.of_comp_iff.mp (by rw [hcomp]; exact hf)
  have hcl : closure (Set.range r) = Set.univ := by
    refine Set.eq_univ_of_forall fun y => ?_
    rw [closure_subtype]
    have himg : ((↑) : closure (Set.range f) → RealPower m) '' Set.range r = Set.range f := by
      ext z
      constructor
      · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
        exact ⟨x, (hr x).symm⟩
      · rintro ⟨x, rfl⟩
        exact ⟨r x, Set.mem_range_self x, hr x⟩
    rw [himg]
    exact y.2
  have hnot : ¬ closure (Set.range f) ⊆ Set.range f := fun h =>
    hK (closure_subset_iff_isClosed.mp h)
  obtain ⟨y, hyc, hyn⟩ := Set.not_subset.mp hnot
  have hne : Set.range r ≠ closure (Set.range r) := by
    rw [hcl]
    intro heq
    have hmem : (⟨y, hyc⟩ : closure (Set.range f)) ∈ Set.range r := by
      rw [heq]
      exact Set.mem_univ _
    obtain ⟨x, hx⟩ := hmem
    exact hyn ⟨x, (hr x).symm.trans (congrArg Subtype.val hx)⟩
  refine hNo ⟨closure (Set.range f), inferInstance, r, ?_, ?_, ?_⟩
  · exact isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
  · unfold IsRC1
    exact ⟨hemb_r, hne, hcl⟩
  · unfold IsRC2
    intro h hh
    obtain ⟨s, hs⟩ := hC h hh
    refine ⟨fun y => y.1 s, (continuous_apply s).comp continuous_subtypeVal, ?_⟩
    funext x
    show (r x).1 s = h x
    rw [hr x]
    exact hs x

/-- Private helper: a realcompact space has a closed embedding into a power of `ℝ`. -/
private theorem i3113_exists_isEmbedding_isClosed_of_realcompact {X : Type u}
    [TopologicalSpace X] (hR : IsRealcompactSpace X) :
    ∃ (m : Cardinal.{u}) (f : X → RealPower m), IsEmbedding f ∧ IsClosed (Set.range f) := by
  obtain ⟨hX, hNo⟩ := hR
  have hemb := i3113_isEmbedding_diagonal hX
    (Cardinal.outMkEquiv (α := {g : X → ℝ // Continuous g}))
  refine ⟨Cardinal.mk {g : X → ℝ // Continuous g}, _, hemb, ?_⟩
  refine i3113_isClosed_range_of_no_rc hNo hemb ?_
  intro g hg
  refine ⟨Cardinal.outMkEquiv.symm ⟨g, hg⟩, fun x => ?_⟩
  simp [diagonalMap]

/-- Private helper: a space admitting a closed embedding into a power of `ℝ` is realcompact. -/
private theorem i3113_isRealcompactSpace_of_embedding {X : Type u} [TopologicalSpace X]
    {m : Cardinal.{u}} {f : X → RealPower m} (hf : IsEmbedding f)
    (hclosed : IsClosed (Set.range f)) : IsRealcompactSpace X := by
  refine ⟨isTychonoff_iff.mpr ⟨hf.t1Space, hf.isInducing.completelyRegularSpace⟩, ?_⟩
  rintro ⟨Y, τ, r, hY, hRC1, hRC2⟩
  have hYT := isTychonoff_iff.mp hY
  have : T1Space Y := hYT.1
  have : CompletelyRegularSpace Y := hYT.2
  have : T2Space Y := inferInstance
  have hrc : Continuous r := hRC1.1.continuous
  -- extend each coordinate of `f` over `Y`
  have hcont : ∀ s : m.out, Continuous (fun x => f x s) :=
    fun s => (continuous_apply s).comp hf.continuous
  choose g hg hgr using fun s : m.out => (show @IsRC2 X Y _ τ r from hRC2) (fun x => f x s) (hcont s)
  obtain ⟨G, hGc, hGr⟩ : ∃ G : Y → RealPower m, Continuous G ∧ ∀ x, G (r x) = f x :=
    ⟨fun y s => g s y, continuous_pi hg, fun x => funext fun s => congrFun (hgr s) x⟩
  -- `G` maps `Y` into the closed set `f(X)`
  have hGrange : ∀ y, G y ∈ Set.range f := by
    intro y
    have hy : y ∈ closure (Set.range r) := by
      rw [hRC1.2.2]
      exact Set.mem_univ y
    have hsub : G '' closure (Set.range r) ⊆ closure (G '' Set.range r) :=
      image_closure_subset_closure_image hGc
    have hy' := hsub (Set.mem_image_of_mem G hy)
    have him : G '' Set.range r = Set.range f := by
      ext z
      constructor
      · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
        exact ⟨x, (hGr x).symm⟩
      · rintro ⟨x, rfl⟩
        exact ⟨r x, Set.mem_range_self x, hGr x⟩
    rw [him, hclosed.closure_eq] at hy'
    exact hy'
  -- the inverse of `f` gives a continuous retraction `φ : Y → X` with `φ ∘ r = id`
  have hφr : ∀ x, hf.toHomeomorph.symm ⟨G (r x), hGrange (r x)⟩ = x := fun x => by
    have heq : (⟨G (r x), hGrange (r x)⟩ : Set.range f) = ⟨f x, Set.mem_range_self x⟩ :=
      Subtype.ext (hGr x)
    rw [heq]
    exact hf.toHomeomorph_symm_apply x
  obtain ⟨φ, hφc, hφ⟩ : ∃ φ : Y → X, Continuous φ ∧ ∀ x, φ (r x) = x :=
    ⟨fun y => hf.toHomeomorph.symm ⟨G y, hGrange y⟩,
      hf.toHomeomorph.symm.continuous.comp (hGc.subtype_mk hGrange), hφr⟩
  -- `r ∘ φ` and the identity agree on the dense set `r(X)`, hence everywhere
  have hEq := isClosed_eq_set_of_continuous_of_t2Space
    (f := fun y => r (φ y)) (g := id) (hrc.comp hφc) continuous_id
  have hall : ∀ y, r (φ y) = y := by
    have hsub : closure (Set.range r) ⊆ {x | (fun y => r (φ y)) x = id x} :=
      closure_minimal (by rintro _ ⟨x, rfl⟩; simp [hφ x]) hEq
    rw [hRC1.2.2] at hsub
    intro y
    exact hsub (Set.mem_univ y)
  have hrange : Set.range r = Set.univ := Set.eq_univ_of_forall fun y => ⟨φ y, hall y⟩
  exact hRC1.2.1 (hrange.trans hRC1.2.2.symm)

/-- Engelking 3.11.3. A topological space is realcompact exactly when it is homeomorphic to a
closed subspace of a power `ℝ^m` of the real line, for some cardinal `m`. Homeomorphic to a closed
subspace means: there is an embedding into `RealPower m` whose range is closed. -/
theorem isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower
    {X : Type u} [TopologicalSpace X] :
    IsRealcompactSpace X ↔
      ∃ (m : Cardinal.{u}) (f : X → RealPower m), IsEmbedding f ∧ IsClosed (Set.range f) := by
  constructor
  · exact i3113_exists_isEmbedding_isClosed_of_realcompact
  · rintro ⟨m, f, hf, hclosed⟩
    exact i3113_isRealcompactSpace_of_embedding hf hclosed

end Engelking

end I3_11_3

section I3_11_4

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.4. A closed subspace of a realcompact space is realcompact, with the
subspace topology. -/
theorem isRealcompactSpace_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : IsRealcompactSpace X) {F : Set X} (hF : IsClosed F) :
    IsRealcompactSpace F := by
  -- By 3.11.3, `X` embeds as a closed subset of some power of the real line.
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  -- A closed embedding maps closed sets to closed sets.
  have hfcl : IsClosedEmbedding f := ⟨hf, hfc⟩
  -- The restriction of `f` to `F` is an embedding into the same power.
  have hg : IsEmbedding (fun x : F => f x) := hf.comp IsEmbedding.subtypeVal
  -- Its range is the image `f '' F`, which is closed.
  have hgc : IsClosed (Set.range (fun x : F => f x)) := by
    rw [← Set.image_eq_range f F]
    exact hfcl.isClosedMap F hF
  -- Hence `F` is realcompact by 3.11.3.
  exact (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨m, fun x : F => f x, hg, hgc⟩

end Engelking

end I3_11_4

section I3_11_16

open Set Topology
namespace Engelking

universe u

/-- Private helper: for a Tychonoff space, a point outside a closed set has a continuous real function
vanishing at the point and equal to `1` on the set. -/
private theorem i31116_exists_continuous_real {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {F : Set X} (hF : IsClosed F) {x : X} (hxF : x ∉ F) :
    ∃ g : X → ℝ, Continuous g ∧ g x = 0 ∧ ∀ y ∈ F, g y = 1 := by
  obtain ⟨φ, hφ, h0, h1⟩ := hX.2 x F hF hxF
  refine ⟨fun z => (φ z : ℝ), continuous_subtypeVal.comp hφ, ?_, fun y hy => ?_⟩
  · simp [h0]
  · simp [h1 y hy]

/-- Private helper: the family of all continuous real functions separates points of a Tychonoff space. -/
private theorem i31116_familySeparatesPoints {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ι : Type u} (e : ι ≃ {g : X → ℝ // Continuous g}) :
    FamilySeparatesPoints (fun s : ι => fun x : X => (e s).1 x) := by
  have : T1Space X := hX.1
  intro x y hxy
  obtain ⟨g, hg, hg0, hg1⟩ :=
    i31116_exists_continuous_real hX (isClosed_singleton) (show x ∉ ({y} : Set X) from hxy)
  have hs : (e (e.symm ⟨g, hg⟩)).1 = g := congrArg Subtype.val (e.apply_symm_apply ⟨g, hg⟩)
  refine ⟨e.symm ⟨g, hg⟩, ?_⟩
  simp only [hs]
  rw [hg0, hg1 y (Set.mem_singleton y)]
  norm_num

/-- Private helper: the same family separates points and closed sets of a Tychonoff space. -/
private theorem i31116_familySeparatesPointsAndClosedSets {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ι : Type u} (e : ι ≃ {g : X → ℝ // Continuous g}) :
    FamilySeparatesPointsAndClosedSets (fun s : ι => fun x : X => (e s).1 x) := by
  intro x F hF hxF
  obtain ⟨g, hg, hg0, hg1⟩ := i31116_exists_continuous_real hX hF hxF
  have hs : (e (e.symm ⟨g, hg⟩)).1 = g := congrArg Subtype.val (e.apply_symm_apply ⟨g, hg⟩)
  refine ⟨e.symm ⟨g, hg⟩, ?_⟩
  simp only [hs]
  have hcl : closure (g '' F) ⊆ {1} :=
    closure_minimal (by rintro _ ⟨y, hy, rfl⟩; simp [hg1 y hy]) isClosed_singleton
  intro hmem
  have h1 := hcl hmem
  rw [Set.mem_singleton_iff, hg0] at h1
  norm_num at h1

/-- Private helper: the diagonal of all continuous real functions is an embedding of a Tychonoff space
into a power of `ℝ`. -/
private theorem i31116_isEmbedding_diagonal {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ι : Type u} (e : ι ≃ {g : X → ℝ // Continuous g}) :
    IsEmbedding (diagonalMap (fun s : ι => fun x : X => (e s).1 x)) :=
  isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets _ (fun s => (e s).2)
    (i31116_familySeparatesPoints hX e) (i31116_familySeparatesPointsAndClosedSets hX e)

/-- Private helper: a Tychonoff space admits an embedding into a power of `ℝ` such that every continuous
real function on the space is a coordinate of the embedding. -/
private theorem i31116_exists_embedding {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    ∃ (m : Cardinal.{u}) (f : X → RealPower m), IsEmbedding f ∧
      ∀ g : X → ℝ, Continuous g → ∃ s : m.out, ∀ x, f x s = g x := by
  refine ⟨Cardinal.mk {g : X → ℝ // Continuous g}, _,
    i31116_isEmbedding_diagonal hX (Cardinal.outMkEquiv (α := {g : X → ℝ // Continuous g})), ?_⟩
  intro g hg
  refine ⟨Cardinal.outMkEquiv.symm ⟨g, hg⟩, fun x => ?_⟩
  simp [diagonalMap]

/-- Private helper: a Tychonoff space is `T₂`. -/
private theorem i31116_t2 {Z : Type u} [TopologicalSpace Z] (hZ : IsTychonoff Z) : T2Space Z := by
  obtain ⟨h1, h2⟩ := isTychonoff_iff.mp hZ
  have : T1Space Z := h1
  have : CompletelyRegularSpace Z := h2
  exact inferInstance

/-- Engelking 3.11.16. For a Tychonoff space `X` there is a Hewitt realcompactification, i.e. a realcompact
space containing `X` as a dense embedded copy with the extension property for real-valued functions. -/
theorem nonempty_hewittRealcompactification {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    Nonempty (HewittRealcompactification X) := by
  obtain ⟨m, f, hf, hC⟩ := i31116_exists_embedding hX
  -- the realcompactification is the closure of the image of `X` in the power `ℝ^m`
  have hrc : IsRealcompactSpace ↥(closure (Set.range f)) :=
    isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower.mpr
      ⟨m, Subtype.val, IsEmbedding.subtypeVal, by rw [Subtype.range_coe]; exact isClosed_closure⟩
  let c : X → ↥(closure (Set.range f)) := fun x => ⟨f x, subset_closure (Set.mem_range_self x)⟩
  have hc : IsEmbedding c := IsEmbedding.subtypeVal.of_comp_iff.mp hf
  have himg : (Subtype.val '' Set.range c) = Set.range f := by
    ext z
    constructor
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      exact ⟨x, rfl⟩
    · rintro ⟨x, rfl⟩
      exact ⟨c x, ⟨x, rfl⟩, rfl⟩
  have hdense : closure (Set.range c) = Set.univ := by
    refine Set.eq_univ_of_forall fun y => ?_
    rw [closure_subtype, himg]
    exact y.2
  have hext : ∀ g : X → ℝ, Continuous g →
      ∃ G : ↥(closure (Set.range f)) → ℝ, Continuous G ∧ G ∘ c = g := by
    intro g hg
    obtain ⟨s, hs⟩ := hC g hg
    exact ⟨fun y => y.1 s, (continuous_apply s).comp continuous_subtypeVal, funext fun x => hs x⟩
  exact ⟨{
    Y := ↥(closure (Set.range f))
    realcompact := hrc
    c := c
    isEmbedding := hc
    dense := hdense
    extendsReal := hext }⟩

/-- Engelking 3.11.16, property (iii): for a Hewitt realcompactification `H` of `X`, every continuous map
from `X` into a realcompact space `Y` extends continuously over `H.Y` through the embedding `H.c`. -/
theorem hewittRealcompactification_extends_maps {X : Type u} [TopologicalSpace X]
    (H : HewittRealcompactification X) :
    ∀ (Y : Type u) [TopologicalSpace Y], IsRealcompactSpace Y →
      ∀ f : X → Y, Continuous f → ∃ g : H.Y → Y, Continuous g ∧ g ∘ H.c = f := by
  intro Y _ hY f hf
  -- realcompact `Y` is a closed subspace of a power of `ℝ`
  obtain ⟨m, e, he, hclosed⟩ :=
    isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower.mp hY
  have hcont : ∀ s : m.out, Continuous (fun x => e (f x) s) :=
    fun s => (continuous_apply s).comp (he.continuous.comp hf)
  -- extend each coordinate of `e ∘ f` over `H.Y` and glue
  choose g hg hgc using fun s : m.out => H.extendsReal (fun x => e (f x) s) (hcont s)
  have hG : Continuous (fun y : H.Y => fun s : m.out => g s y) := continuous_pi hg
  have hGc : ∀ x, (fun s : m.out => g s (H.c x)) = e (f x) :=
    fun x => funext fun s => congrFun (hgc s) x
  -- the glued map takes values in the closed set `range e`, since `H.c(X)` is dense
  have hGrange : ∀ y : H.Y, (fun s : m.out => g s y) ∈ Set.range e := by
    have hcl : closure (Set.range H.c) ⊆
        (fun y : H.Y => fun s : m.out => g s y) ⁻¹' Set.range e :=
      closure_minimal
        (by rintro _ ⟨x, rfl⟩; exact Set.mem_range.mpr ⟨f x, (hGc x).symm⟩)
        (hclosed.preimage hG)
    intro y
    have hy : y ∈ closure (Set.range H.c) := by
      rw [H.dense]
      exact Set.mem_univ y
    exact hcl hy
  have hφ : ∀ x, he.toHomeomorph.symm ⟨(fun s : m.out => g s (H.c x)), hGrange (H.c x)⟩ = f x := by
    intro x
    have heq : (⟨(fun s : m.out => g s (H.c x)), hGrange (H.c x)⟩ : Set.range e) =
        ⟨e (f x), Set.mem_range_self (f x)⟩ := Subtype.ext (hGc x)
    rw [heq]
    exact he.toHomeomorph_symm_apply (f x)
  refine ⟨fun y => he.toHomeomorph.symm ⟨fun s : m.out => g s y, hGrange y⟩, ?_, ?_⟩
  · exact he.toHomeomorph.symm.continuous.comp (hG.subtype_mk hGrange)
  · funext x
    exact hφ x

/-- Engelking 3.11.16, uniqueness: for a Tychonoff space `X`, any two Hewitt realcompactifications are
homeomorphic by a homeomorphism that respects the two embeddings (`h ∘ H₁.c = H₂.c`). The homeomorphism
is required to commute with the embeddings because conditions (i) and (ii) refer to the embedding. -/
theorem hewittRealcompactification_homeomorph {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (H₁ H₂ : HewittRealcompactification X) :
    ∃ h : H₁.Y ≃ₜ H₂.Y, ⇑h ∘ H₁.c = H₂.c := by
  -- the Tychonoff hypothesis is not used below: the realcompactifications carry the needed separation
  have _ : IsTychonoff X := hX
  -- each realcompactification maps into the other, extending the embedding
  obtain ⟨h, hh, hhc⟩ :=
    hewittRealcompactification_extends_maps H₁ H₂.Y H₂.realcompact H₂.c H₂.isEmbedding.continuous
  obtain ⟨k, hk, hkc⟩ :=
    hewittRealcompactification_extends_maps H₂ H₁.Y H₁.realcompact H₁.c H₁.isEmbedding.continuous
  have : T2Space H₁.Y := i31116_t2 H₁.realcompact.isTychonoff
  have : T2Space H₂.Y := i31116_t2 H₂.realcompact.isTychonoff
  -- the composites are identities, since they fix the dense images of the embeddings
  have e1 : (fun y => k (h y)) = id :=
    Continuous.ext_on (dense_iff_closure_eq.mpr H₁.dense) (hk.comp hh) continuous_id
      (by
        rintro _ ⟨x, rfl⟩
        show k (h (H₁.c x)) = H₁.c x
        rw [show h (H₁.c x) = H₂.c x from congrFun hhc x,
          show k (H₂.c x) = H₁.c x from congrFun hkc x])
  have e2 : (fun y => h (k y)) = id :=
    Continuous.ext_on (dense_iff_closure_eq.mpr H₂.dense) (hh.comp hk) continuous_id
      (by
        rintro _ ⟨x, rfl⟩
        show h (k (H₂.c x)) = H₂.c x
        rw [show k (H₂.c x) = H₁.c x from congrFun hkc x,
          show h (H₁.c x) = H₂.c x from congrFun hhc x])
  refine ⟨{
    toFun := h
    invFun := k
    left_inv := fun y => congrFun e1 y
    right_inv := fun y => congrFun e2 y
    continuous_toFun := hh
    continuous_invFun := hk }, ?_⟩
  exact hhc

end Engelking

end I3_11_16

section I3_11_D_other_construction

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 3.11.D.other-construction (local definition, LOCAL DEF). The diagonal map
`F = Δ_{f ∈ 𝓕} f : X → ∏_{f ∈ 𝓕} ℝ`, where the index family `𝓕` is the family `C(X, ℝ)` of all continuous
real-valued functions on `X`, and each factor is a copy of `ℝ`. The point `F x` has coordinate `f x` at `f`. -/
def realcompactDiagonal (X : Type u) [TopologicalSpace X] : X → (C(X, ℝ) → ℝ) :=
  fun x f => f x

-- LOCAL DEF
/-- Engelking 3.11.D.other-construction (local definition, LOCAL DEF). The diagonal map `F` corestricted to the
closure `cl F(X)` of its image in the product, as a map into the subspace. -/
def realcompactDiagonalEmb (X : Type u) [TopologicalSpace X] :
    X → ↥(closure (range (realcompactDiagonal X))) :=
  fun x => ⟨realcompactDiagonal X x, subset_closure (mem_range_self x)⟩

/-- Private helper: for a Tychonoff space, a point outside a closed set is separated from that set
by a continuous real function (value `0` at the point, value `1` on the set). -/
private theorem realcompactDiagonal_exists_cont (X : Type u) [TopologicalSpace X]
    (hX : IsTychonoff X) {F : Set X} (hF : IsClosed F) {x : X} (hxF : x ∉ F) :
    ∃ g : C(X, ℝ), g x = 0 ∧ ∀ y ∈ F, g y = 1 := by
  obtain ⟨φ, hφ, h0, h1⟩ := hX.2 x F hF hxF
  exact ⟨⟨fun z => (φ z : ℝ), continuous_subtypeVal.comp hφ⟩, by simp [h0],
    fun y hy => by simp [h1 y hy]⟩

/-- Private helper: the family of all continuous real functions separates points of a Tychonoff
space. -/
private theorem realcompactDiagonal_separatesPoints (X : Type u) [TopologicalSpace X]
    (hX : IsTychonoff X) :
    FamilySeparatesPoints (fun s : C(X, ℝ) => fun x : X => s x) := by
  have : T1Space X := hX.1
  intro x y hxy
  obtain ⟨g, hg0, hg1⟩ :=
    realcompactDiagonal_exists_cont X hX (isClosed_singleton) (show x ∉ ({y} : Set X) from hxy)
  refine ⟨g, ?_⟩
  show g x ≠ g y
  rw [hg0, hg1 y (Set.mem_singleton y)]
  norm_num

/-- Private helper: the family of all continuous real functions separates points and closed sets of
a Tychonoff space. -/
private theorem realcompactDiagonal_separatesClosed (X : Type u) [TopologicalSpace X]
    (hX : IsTychonoff X) :
    FamilySeparatesPointsAndClosedSets (fun s : C(X, ℝ) => fun x : X => s x) := by
  intro x F hF hxF
  obtain ⟨g, hg0, hg1⟩ := realcompactDiagonal_exists_cont X hX hF hxF
  refine ⟨g, ?_⟩
  have hcl : closure ((fun z => g z) '' F) ⊆ {1} :=
    closure_minimal (by rintro _ ⟨y, hy, rfl⟩; simp [hg1 y hy]) isClosed_singleton
  intro hmem
  have h1 : g x ∈ ({1} : Set ℝ) := hcl hmem
  rw [Set.mem_singleton_iff, hg0] at h1
  norm_num at h1

/-- Engelking 3.11.D.other-construction. For a Tychonoff space `X`, the closure of the image of `X` under the
diagonal map into the product of copies of `ℝ` indexed by all continuous real-valued functions on `X` is a
realcompact space. -/
theorem realcompactDiagonal_closure_isRealcompactSpace (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X) :
    IsRealcompactSpace ↥(closure (range (realcompactDiagonal X))) := by
  -- the argument only needs the ambient power, so the Tychonoff hypothesis is not used here
  have _hXused := hX
  -- the power `ℝ^{C(X,ℝ)}` is homeomorphic to `ℝ^𝔪` with `𝔪` the cardinality of the index family
  have H : (C(X, ℝ) → ℝ) ≃ₜ RealPower (Cardinal.mk C(X, ℝ)) :=
    (Homeomorph.piCongrLeft (Y := fun _ : C(X, ℝ) => ℝ)
      (Cardinal.outMkEquiv (α := C(X, ℝ)))).symm
  refine isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower.mpr
    ⟨Cardinal.mk C(X, ℝ), H ∘ Subtype.val, H.isEmbedding.comp Topology.IsEmbedding.subtypeVal, ?_⟩
  rw [Set.range_comp, Subtype.range_val]
  exact H.isClosed_image.mpr isClosed_closure

/-- Engelking 3.11.D.other-construction. For a Tychonoff space `X`, the diagonal map `X → cl F(X)` is a
homeomorphic embedding. -/
theorem realcompactDiagonalEmb_isEmbedding (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X) :
    IsEmbedding (realcompactDiagonalEmb X) := by
  have hF : IsEmbedding (realcompactDiagonal X) :=
    isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets
      (Y := fun _ : C(X, ℝ) => ℝ) (fun s : C(X, ℝ) => fun x : X => s x)
      (fun s => s.continuous) (realcompactDiagonal_separatesPoints X hX)
      (realcompactDiagonal_separatesClosed X hX)
  exact Topology.IsEmbedding.subtypeVal.of_comp_iff.mp
    (show IsEmbedding (Subtype.val ∘ realcompactDiagonalEmb X) from hF)

/-- Engelking 3.11.D.other-construction. The image of `X` under the diagonal map is dense in its closure
`cl F(X)` in the product, so the closure of the image of `X` is the whole closure. -/
theorem realcompactDiagonalEmb_closure_range (X : Type u) [TopologicalSpace X] :
    closure (range (realcompactDiagonalEmb X)) = univ := by
  refine Set.eq_univ_of_forall fun y => ?_
  rw [closure_subtype]
  have himg : ((↑) : closure (range (realcompactDiagonal X)) → (C(X, ℝ) → ℝ)) ''
      range (realcompactDiagonalEmb X) = range (realcompactDiagonal X) := by
    ext z
    constructor
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      exact ⟨x, rfl⟩
    · rintro ⟨x, rfl⟩
      exact ⟨realcompactDiagonalEmb X x, mem_range_self x, rfl⟩
  rw [himg]
  exact y.2

/-- Engelking 3.11.D.other-construction. Every continuous real-valued function on `X` extends continuously over
the closure `cl F(X)` through the diagonal map: each `f` is a coordinate of the product, restricted to the closure. -/
theorem realcompactDiagonalEmb_extends (X : Type u) [TopologicalSpace X] :
    ∀ f : X → ℝ, Continuous f →
      ∃ g : ↥(closure (range (realcompactDiagonal X))) → ℝ,
        Continuous g ∧ g ∘ realcompactDiagonalEmb X = f := by
  intro f hf
  refine ⟨fun y => y.1 ⟨f, hf⟩, (continuous_apply _).comp continuous_subtypeVal, ?_⟩
  funext x
  rfl

end Engelking

end I3_11_D_other_construction
