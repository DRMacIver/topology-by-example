/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Cardinals.GchConsistency
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# GCH, Suslin Tree, and CH Consistency Resolutions (Batch 6)

This module proves eleven S-tier and A-tier consistent resolutions (half-awards) using
`Cardinals.gchConsistentWithZFC`, `Forcing.binarySouslinTreeIndependentOfZFC`, and
`Forcing.chIndependentOfZFC`:

1. `TBE-OP-0060` (`WeissCompactScatteredCountableWidthHeightLtOmegaThree`, `consistent` under GCH)
   and `TBE-OP-0092` (`LcsSpaceCountableWidthHeightOmegaThree`, `consistent_not` under GCH):
   in any scattered Hausdorff space `X` of countable width, the isolated points form a countable
   dense subset `I`, so `#X ≤ 2 ^ 2 ^ ℵ₀ = ℵ₂` under GCH; hence `X` cannot have nonempty derived
   sets at all ordinals `< ω₃`.
2. `TBE-OP-0034` (`StrongLimitAlephOmegaPowerLessThanAlephOmegaOne`, `consistent` under GCH):
   under GCH, `2 ^ ℵ_ω = Order.succ ℵ_ω = ℵ_{ω + 1} < ℵ_{ω₁}`.
3. `TBE-OP-0093` (`GeneralizedSuslinHypothesisConsistent`, `consistent_not` under
   `ExistsBinarySouslinTree`): a normal binary `ω₁`-Suslin tree witnesses an `ℵ₁`-Suslin tree
   under `IsKappaSuslinTree (Cardinal.aleph 1)`.
4. `TBE-OP-0014` (`NoPPointAndNoQPoint`), `TBE-OP-0943` (`QPointWithoutPPointConsistent`),
   `TBE-OP-0386` (`SmallCharacterUltrafilterWithoutPPoints`), `TBE-OP-0346`
   (`NoPPointConsistentWithContinuumAtLeastAlephThree`) — all `consistent_not` under CH via
   `SetTheory.existsPPointUltrafilter_of_ch` (W. Rudin, 1956).
5. `TBE-OP-0071` (`BoundingAndSplittingAlephOneImpliesAlmostDisjointAlephOne`, `consistent`),
   `TBE-OP-0106` (`UltrafilterAlephOneLessThanAlmostDisjoint`, `consistent_not`), and
   `TBE-OP-0144` (`AlmostDisjointNumberCanBeSingular`, `consistent_not`) — all under CH via
   `almostDisjointNumber_eq_aleph_one_of_ch`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryGchSuslin

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.OpenProblems.BetaNatAndUltrafilters
open TopologyByExample.OpenProblems.SelectionAndReals
open TopologyByExample.CardinalCharacteristics
open TopologyByExample.Cardinals

/-! ### 1. Scattered spaces of countable width under GCH (TBE-OP-0060, TBE-OP-0092) -/

private theorem antitone_iteratedDerivedSet_univ {X : Type} [TopologicalSpace X]
    {α β : Ordinal.{0}} (h : α ≤ β) :
    iteratedDerivedSet (univ : Set X) β ⊆ iteratedDerivedSet (univ : Set X) α := by
  induction β using Ordinal.limitRecOn generalizing α with
  | zero =>
    rw [nonpos_iff_eq_zero.mp h]
  | add_one β ih =>
    rcases eq_or_lt_of_le h with rfl | hlt
    · exact Subset.rfl
    · rw [iteratedDerivedSet_succ]
      exact Subset.trans (fun _ hx => hx.2) (ih (Order.le_of_lt_succ hlt))
  | limit β hβ ih =>
    rcases eq_or_lt_of_le h with rfl | hlt
    · exact Subset.rfl
    · rw [iteratedDerivedSet_limit hβ]
      exact iInter₂_subset α hlt

/-- Under GCH, every scattered Hausdorff space of countable width has empty `β`-th derived set
for some `β < ω₃`. -/
private theorem exists_lt_omega3_iteratedDerivedSet_empty_of_gch (hGCH : Cardinals.GCH.{0})
    (X : Type) [TopologicalSpace X] [T2Space X] [ScatteredSpace X]
    (hwidth : ∀ α : Ordinal.{0},
      #(iteratedDerivedSet (univ : Set X) α \
        iteratedDerivedSet (univ : Set X) (α + 1) : Set X) ≤ ℵ₀) :
    ∃ β < (Ordinal.omega 3 : Ordinal.{0}), iteratedDerivedSet (univ : Set X) β = ∅ := by
  classical
  -- Step 1: The set `I` of isolated points is dense in `X` and has cardinality `≤ ℵ₀`.
  let I : Set X :=
    iteratedDerivedSet (univ : Set X) 0 \ iteratedDerivedSet (univ : Set X) (0 + 1)
  have hIcard : #I ≤ ℵ₀ := hwidth 0
  have hIdense : Dense I := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨x, hxU, V, hVnhds, hVsub⟩ := ScatteredSpace.exists_isolated hUne
    obtain ⟨W, hWsub, hWo, hxW⟩ := mem_nhds_iff.mp hVnhds
    have hsing_open : IsOpen ({x} : Set X) := by
      have heq : ({x} : Set X) = U ∩ W := by
        ext y
        simp only [mem_singleton_iff, mem_inter_iff]
        constructor
        · rintro rfl; exact ⟨hxU, hxW⟩
        · rintro ⟨hyU, hyW⟩
          exact mem_singleton_iff.mp (hVsub ⟨hWsub hyW, hyU⟩)
      rw [heq]
      exact hUo.inter hWo
    refine ⟨x, hxU, ?_, ?_⟩
    · rw [iteratedDerivedSet_zero]; trivial
    · rw [iteratedDerivedSet_succ, iteratedDerivedSet_zero]
      intro hx1
      have hacc : AccPt x (𝓟 (univ : Set X)) := hx1.1
      rw [accPt_iff_nhds] at hacc
      obtain ⟨y, ⟨hy1, _⟩, hy2⟩ := hacc {x} (hsing_open.mem_nhds rfl)
      exact hy2 (mem_singleton_iff.mp hy1)
  -- Step 2: In a `T₂` space with dense subset `I`, `#X ≤ 2 ^ 2 ^ #I ≤ ℵ₂` under GCH.
  let φ : X → Set (Set I) := fun x =>
    {A : Set I | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ A = Subtype.val ⁻¹' U}
  have hφinj : Function.Injective φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hne
    have hmemx : (Subtype.val ⁻¹' U : Set I) ∈ φ x := ⟨U, hUo, hxU, rfl⟩
    have hmemy : (Subtype.val ⁻¹' U : Set I) ∈ φ y := hxy ▸ hmemx
    obtain ⟨W, hWo, hyW, hWU⟩ := hmemy
    obtain ⟨z, ⟨hzV, hzW⟩, hzI⟩ :=
      dense_iff_inter_open.mp hIdense (V ∩ W) (hVo.inter hWo) ⟨y, hyV, hyW⟩
    have hzU : z ∈ U := by
      have : (⟨z, hzI⟩ : I) ∈ Subtype.val ⁻¹' W := hzW
      rw [← hWU] at this
      exact this
    exact disjoint_left.mp hUV hzU hzV
  have hXle : #X ≤ Cardinal.aleph 2 := by
    have h1 : (2 : Cardinal.{0}) ^ ℵ₀ = ℵ₁ := by
      rw [hGCH ℵ₀ le_rfl, ← Cardinal.aleph_zero, Cardinal.succ_aleph]
      norm_num
    have h2 : (2 : Cardinal.{0}) ^ ℵ₁ = Cardinal.aleph 2 := by
      rw [hGCH ℵ₁ (Cardinal.aleph0_le_aleph 1), Cardinal.succ_aleph]
      norm_num
    calc #X ≤ #(Set (Set I)) := Cardinal.mk_le_of_injective hφinj
      _ = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ #I := by
          rw [Cardinal.mk_set, Cardinal.mk_set]
      _ ≤ (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ ℵ₀ :=
          Cardinal.power_le_power_left two_ne_zero
            (Cardinal.power_le_power_left two_ne_zero hIcard)
      _ = Cardinal.aleph 2 := by rw [h1, h2]
  -- Step 3: If all derived sets below `ω₃` were nonempty, choosing an isolated point in each
  -- would inject `ω₃` into `X`, contradicting `#X ≤ ℵ₂`.
  by_contra hall
  push Not at hall
  let Idx : Type := (Ordinal.omega (3 : Ordinal.{0})).ToType
  let ordOf : Idx → Ordinal.{0} := fun a => (Ordinal.ToType.mk.symm a).val
  have hordLt : ∀ a : Idx, ordOf a < Ordinal.omega 3 := fun a =>
    (Ordinal.ToType.mk.symm a).property
  have hpick : ∀ a : Idx, ∃ x ∈ iteratedDerivedSet (univ : Set X) (ordOf a),
      x ∉ iteratedDerivedSet (univ : Set X) (ordOf a + 1) := by
    intro a
    obtain ⟨x, hx, V, hVnhds, hVsub⟩ := ScatteredSpace.exists_isolated (hall (ordOf a) (hordLt a))
    refine ⟨x, hx, fun hxsucc => ?_⟩
    rw [iteratedDerivedSet_succ] at hxsucc
    have hacc : AccPt x (𝓟 (iteratedDerivedSet (univ : Set X) (ordOf a))) := hxsucc.1
    rw [accPt_iff_nhds] at hacc
    obtain ⟨y, ⟨hyV, hyD⟩, hyne⟩ := hacc V hVnhds
    exact hyne (mem_singleton_iff.mp (hVsub ⟨hyV, hyD⟩))
  choose p hp_mem hp_not using hpick
  have hpinj : Function.Injective p := by
    intro a b hab
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hord_lt : ordOf a < ordOf b := Ordinal.ToType.mk.symm.strictMono hlt
      have hle : ordOf a + 1 ≤ ordOf b := Order.succ_le_of_lt hord_lt
      have hbin : p b ∈ iteratedDerivedSet (univ : Set X) (ordOf a + 1) :=
        antitone_iteratedDerivedSet_univ hle (hp_mem b)
      exact hp_not a (hab ▸ hbin)
    · have hord_lt : ordOf b < ordOf a := Ordinal.ToType.mk.symm.strictMono hgt
      have hle : ordOf b + 1 ≤ ordOf a := Order.succ_le_of_lt hord_lt
      have hain : p a ∈ iteratedDerivedSet (univ : Set X) (ordOf b + 1) :=
        antitone_iteratedDerivedSet_univ hle (hp_mem a)
      exact hp_not b (hab.symm ▸ hain)
  have h3le : Cardinal.aleph (3 : Ordinal.{0}) ≤ #X := by
    have hmk : #Idx = Cardinal.aleph (3 : Ordinal.{0}) := by
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [← hmk]
    exact Cardinal.mk_le_of_injective hpinj
  have hlt23 : (Cardinal.aleph (2 : Ordinal.{0}) : Cardinal.{0}) <
      Cardinal.aleph (3 : Ordinal.{0}) :=
    Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast (show (2 : ℕ) < 3 by omega))
  exact hlt23.not_ge (h3le.trans hXle)

/-- Under GCH, every compact scattered Hausdorff space of countable width has height `< ω₃`
(`TBE-OP-0060`). -/
theorem weissCompactScatteredCountableWidthHeightLtOmegaThree_of_gch (hGCH : Cardinals.GCH.{0}) :
    WeissCompactScatteredCountableWidthHeightLtOmegaThree := by
  intro X _ _ _ _ hwidth
  obtain ⟨β, hβlt, hβempty⟩ := exists_lt_omega3_iteratedDerivedSet_empty_of_gch hGCH X hwidth
  exact subset_empty_iff.mp ((antitone_iteratedDerivedSet_univ hβlt.le).trans hβempty.subset)

/-- Under GCH, no locally compact scattered Hausdorff space of countable width has height `ω₃`
(`TBE-OP-0092`). -/
theorem not_lcsSpaceCountableWidthHeightOmegaThree_of_gch (hGCH : Cardinals.GCH.{0}) :
    ¬ LcsSpaceCountableWidthHeightOmegaThree := by
  rintro ⟨X, _, _, _, _, hwidth, _, hnonempty⟩
  obtain ⟨β, hβlt, hβempty⟩ := exists_lt_omega3_iteratedDerivedSet_empty_of_gch hGCH X hwidth
  exact (hnonempty β hβlt).ne_empty hβempty

/-! ### 2. `2^{ℵ_ω} < ℵ_{ω₁}` under GCH (TBE-OP-0034) -/

/-- Under GCH, `2^{ℵ_ω} = ℵ_{ω + 1} < ℵ_{ω₁}` (`TBE-OP-0034`). -/
theorem strongLimitAlephOmegaPowerLessThanAlephOmegaOne_of_gch (hGCH : Cardinals.GCH.{0}) :
    StrongLimitAlephOmegaPowerLessThanAlephOmegaOne := by
  intro _
  have hge : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph Ordinal.omega0 :=
    Cardinal.aleph_zero ▸ Cardinal.aleph_le_aleph.mpr zero_le
  rw [hGCH (Cardinal.aleph Ordinal.omega0) hge, Cardinal.succ_aleph]
  refine Cardinal.aleph_lt_aleph.mpr ?_
  have hlt : Ordinal.omega0 < (Cardinal.aleph (1 : Ordinal.{0}) : Cardinal.{0}).ord := by
    rw [Cardinal.lt_ord, Ordinal.card_omega0]
    exact Cardinal.aleph0_lt_aleph_one
  have hlim : Order.IsSuccLimit (Cardinal.aleph (1 : Ordinal.{0}) : Cardinal.{0}).ord :=
    Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)
  exact hlim.succ_lt hlt

/-! ### 3. Refutation of GSH via a normal binary `ω₁`-Suslin tree (TBE-OP-0093) -/

/-- Under `SuslinLine.ExistsBinarySouslinTree`, the binary Suslin tree refutes the Generalized
Suslin Hypothesis at `κ = ℵ₁` (`TBE-OP-0093`). -/
theorem not_generalizedSuslinHypothesisConsistent_of_binarySouslinTree
    (h : SuslinLine.ExistsBinarySouslinTree) : ¬ GeneralizedSuslinHypothesisConsistent := by
  classical
  intro hGSH
  obtain ⟨T⟩ := h
  refine hGSH (Cardinal.aleph 1) Cardinal.aleph0_lt_aleph_one Cardinal.isRegular_aleph_one ?_
  -- Equip `T.Node` with the tree prefix partial order.
  let po : PartialOrder T.Node :=
    { le := T.Prefix
      lt := fun a b => T.Prefix a b ∧ ¬ T.Prefix b a
      le_refl := T.prefix_refl
      le_trans := fun _ _ _ => T.prefix_trans
      lt_iff_le_not_ge := fun _ _ => Iff.rfl
      le_antisymm := fun s t hst hts => by
        apply Subtype.ext
        funext a
        have hheq : T.height s = T.height t := le_antisymm hst.1 hts.1
        by_cases ha : a < T.height s
        · exact hst.2 a ha
        · rw [T.zero s a (not_lt.mp ha), T.zero t a (hheq ▸ not_lt.mp ha)] }
  -- Identify `TopologyByExample.OmegaOne` with `(Cardinal.aleph.{0} 1).ord.ToType`.
  let eOrd : TopologyByExample.OmegaOne ≃o (Cardinal.aleph.{0} 1).ord.ToType :=
    OmegaOne.mk.symm.trans
      ((Set.orderIsoOfEq (Set.Iio (Ordinal.omega 1 : Ordinal.{0}))
        (Set.Iio (Cardinal.aleph (1 : Ordinal.{0}) : Cardinal.{0}).ord)
        (by rw [Cardinal.ord_aleph 1])).trans Ordinal.ToType.mk)
  let ht : T.Node → (Cardinal.aleph.{0} 1).ord.ToType := fun x => eOrd (T.height x)
  have hlt_iff : ∀ x y : T.Node, po.lt x y ↔ T.Prefix x y ∧ T.height x < T.height y := by
    intro x y
    constructor
    · rintro ⟨hxy, hnot⟩
      refine ⟨hxy, lt_of_le_of_ne hxy.1 fun heq => hnot ?_⟩
      exact ⟨heq.ge, fun a ha => (hxy.2 a (heq ▸ ha)).symm⟩
    · rintro ⟨hxy, hlt⟩
      exact ⟨hxy, fun hyx => hlt.not_ge hyx.1⟩
  refine ⟨T.Node, po, ht, ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · -- Strict monotonicity of height.
    intro x y hyx
    exact eOrd.strictMono ((hlt_iff y x).mp hyx).2
  · -- Unique strict predecessor at each smaller height.
    intro x β hβ
    have hβ' : eOrd.symm β < T.height x := by
      simpa [ht] using eOrd.symm.strictMono hβ
    obtain ⟨y, hyh, hypre⟩ := T.initial x (eOrd.symm β) hβ'.le
    have hyht : ht y = β := by simp [ht, hyh]
    refine ⟨y, ⟨(hlt_iff y x).mpr ⟨hypre, hyh ▸ hβ'⟩, hyht⟩, ?_⟩
    rintro z ⟨hzlt, hzh⟩
    have hzpre := ((hlt_iff z x).mp hzlt).1
    have hzh' : T.height z = eOrd.symm β := by
      simpa [ht] using congrArg eOrd.symm hzh
    apply Subtype.ext
    funext a
    by_cases ha : a < eOrd.symm β
    · exact (hzpre.2 a (hzh'.symm ▸ ha)).trans (hypre.2 a (hyh.symm ▸ ha)).symm
    · rw [T.zero z a (hzh'.symm ▸ not_lt.mp ha), T.zero y a (hyh.symm ▸ not_lt.mp ha)]
  · -- Nonempty countable levels.
    intro α
    obtain ⟨t₀⟩ := (inferInstance : Nonempty T.Node)
    have hne : ∃ x : T.Node, ht x = α := by
      rcases le_total (T.height t₀) (eOrd.symm α) with hle | hle
      · obtain ⟨x, hx, _⟩ := T.normal t₀ (eOrd.symm α) hle
        exact ⟨x, by simp [ht, hx]⟩
      · obtain ⟨x, hx, _⟩ := T.initial t₀ (eOrd.symm α) hle
        exact ⟨x, by simp [ht, hx]⟩
    have hcnt : ({x : T.Node | ht x = α}).Countable := by
      refine T.antichains _ fun s hs t ht' hst hpre => hst ?_
      have heq : T.height s = T.height t := eOrd.injective (hs.trans ht'.symm)
      exact po.le_antisymm s t hpre ⟨heq.ge, fun a ha => (hpre.2 a (heq ▸ ha)).symm⟩
    exact ⟨hne, Cardinal.lt_aleph_one_iff.mpr (Cardinal.le_aleph0_iff_set_countable.mpr hcnt)⟩
  · -- Every chain has cardinality `< ℵ₁`.
    intro C hC
    rw [Cardinal.lt_aleph_one_iff, Cardinal.le_aleph0_iff_set_countable]
    by_contra hCuncount
    -- Every `x ∈ C` has a strict successor `y ∈ C` above it (if not, `C` has a top element `m`,
    -- making `C` inject into `Iic (T.height m)`, which is countable!).
    have hsucc : ∀ x ∈ C, ∃ y ∈ C, T.Prefix x y ∧ T.height x < T.height y := by
      intro x hx
      by_contra hno
      push Not at hno
      have hsub : C ⊆ {z : T.Node | T.height z ≤ T.height x} := by
        intro z hz
        rcases hC x hx z hz with hxz | hzx
        · exact hno z hz hxz
        · exact hzx.1
      have hinj : InjOn T.height C := by
        intro a ha b hb heq
        rcases hC a ha b hb with hab | hba
        · exact po.le_antisymm a b hab ⟨heq.ge, fun i hi => (hab.2 i (heq ▸ hi)).symm⟩
        · exact (po.le_antisymm b a hba ⟨heq.le, fun i hi => (hba.2 i (heq ▸ hi)).symm⟩).symm
      have hIic : (Iic (T.height x)).Countable := OmegaOne.countable_Iic (T.height x)
      have hinj' : Function.Injective (fun z : C => T.height z.val) :=
        fun a b hab => Subtype.ext (hinj a.property b.property hab)
      have : Countable C := countable_univ_iff.mp
        ((hIic.preimage hinj').mono fun z _ => hsub z.property)
      exact hCuncount (countable_coe_iff.mp inferInstance)
    -- For each `x ∈ C`, choose the binary child (`left x` or `right x`) NOT lying below the chain.
    have hoff : ∀ x ∈ C, ∃ c : T.Node, T.height c = Order.succ (T.height x) ∧
        T.Prefix x c ∧ ∀ y ∈ C, ¬ T.Prefix c y := by
      intro x hx
      obtain ⟨y, hyC, hxy, hlt⟩ := hsucc x hx
      rcases T.binary y (T.height x) hlt with hneg | hpos
      · refine ⟨T.right x, T.height_right x, T.prefix_right x, fun z hzC hrz => ?_⟩
        have hzval : z.val (T.height x) = 1 := by
          have hh : T.height x < T.height (T.right x) := by
            rw [T.height_right]; exact Order.lt_succ _
          rw [← hrz.2 _ hh, T.right_value]
        rcases hC y hyC z hzC with hyz | hzy
        · have := hyz.2 (T.height x) hlt
          rw [hneg, hzval] at this; norm_num at this
        · have hxltz : T.height x < T.height z := by
            have hh : T.height x < T.height (T.right x) := by
              rw [T.height_right]; exact Order.lt_succ _
            exact hh.trans_le hrz.1
          have := hzy.2 (T.height x) hxltz
          rw [hzval, hneg] at this; norm_num at this
      · refine ⟨T.left x, T.height_left x, T.prefix_left x, fun z hzC hlz => ?_⟩
        have hzval : z.val (T.height x) = -1 := by
          have hh : T.height x < T.height (T.left x) := by
            rw [T.height_left]; exact Order.lt_succ _
          rw [← hlz.2 _ hh, T.left_value]
        rcases hC y hyC z hzC with hyz | hzy
        · have := hyz.2 (T.height x) hlt
          rw [hpos, hzval] at this; norm_num at this
        · have hxltz : T.height x < T.height z := by
            have hh : T.height x < T.height (T.left x) := by
              rw [T.height_left]; exact Order.lt_succ _
            exact hh.trans_le hlz.1
          have := hzy.2 (T.height x) hxltz
          rw [hzval, hpos] at this; norm_num at this
    choose off hoff_ht hoff_pre hoff_miss using hoff
    let A : Set T.Node := range fun x : C => off x.val x.property
    have hAanti : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ T.Prefix s t := by
      rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne hpre
      rcases hC x.val x.property y.val y.property with hxy | hyx
      · have hlt : T.height x.val < T.height y.val := by
          rcases eq_or_lt_of_le hxy.1 with heq | hlt
          · exfalso
            have hxyeq : x = y := Subtype.ext (po.le_antisymm x.val y.val hxy
              ⟨heq.ge, fun a ha => (hxy.2 a (heq ▸ ha)).symm⟩)
            exact hne (by subst hxyeq; rfl)
          · exact hlt
        -- `off x ≤ off y` and `y ≤ off y`, with `height (off x) = succ (height x) ≤ height y`,
        -- implies `off x ≤ y`, contradicting `hoff_miss`.
        have hle : T.height (off x.val x.property) ≤ T.height y.val := by
          rw [hoff_ht x.val x.property]; exact Order.succ_le_of_lt hlt
        have hofy : T.Prefix (off x.val x.property) y.val := by
          refine ⟨hle, fun a ha => ?_⟩
          have h1 := hpre.2 a ha
          have h2 := (hoff_pre y.val y.property).2 a (ha.trans_le hle)
          exact h1.trans h2.symm
        exact hoff_miss x.val x.property y.val y.property hofy
      · have hle : T.height (off y.val y.property) ≤ T.height (off x.val x.property) := by
          rw [hoff_ht y.val y.property, hoff_ht x.val x.property]
          exact Order.succ_le_succ hyx.1
        have heq : off x.val x.property = off y.val y.property :=
          po.le_antisymm (off x.val x.property) (off y.val y.property) hpre
            ⟨hle, fun a ha => (hpre.2 a (ha.trans_le hle)).symm⟩
        exact hne heq
    have hAcount : A.Countable := T.antichains A hAanti
    have hoff_inj : Function.Injective (fun x : C => off x.val x.property) := by
      intro x y heq
      have hheq : T.height x.val = T.height y.val := by
        have h1 := congrArg T.height heq
        rw [hoff_ht x.val x.property, hoff_ht y.val y.property] at h1
        exact Order.succ_injective h1
      rcases hC x.val x.property y.val y.property with hxy | hyx
      · exact Subtype.ext (po.le_antisymm x.val y.val hxy
          ⟨hheq.ge, fun a ha => (hxy.2 a (hheq ▸ ha)).symm⟩)
      · exact Subtype.ext (po.le_antisymm y.val x.val hyx
          ⟨hheq.le, fun a ha => (hyx.2 a (hheq ▸ ha)).symm⟩).symm
    have : Countable C := countable_univ_iff.mp
      ((hAcount.preimage hoff_inj).mono (show univ ⊆ (fun x : C => off x.val x.property) ⁻¹' A
        from fun x _ => ⟨x, rfl⟩))
    exact hCuncount (countable_coe_iff.mp inferInstance)
  · -- Every antichain has cardinality `< ℵ₁`.
    intro A hA
    rw [Cardinal.lt_aleph_one_iff, Cardinal.le_aleph0_iff_set_countable]
    exact T.antichains A fun s hs t ht hst => (hA s hs t ht hst).1

/-! ### 4. P-point refutations under CH (TBE-OP-0014, 0943, 0386, 0346) -/

/-- Under CH, a P-point exists, refuting `NoPPointAndNoQPoint` (`TBE-OP-0014`, W. Rudin 1956). -/
theorem not_noPPointAndNoQPoint_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ NoPPointAndNoQPoint := by
  rintro ⟨hnoP, _⟩
  obtain ⟨U, hU⟩ := SetTheory.existsPPointUltrafilter_of_ch hCH
  exact hnoP U hU

/-- Under CH, a P-point exists, refuting `QPointWithoutPPointConsistent` (`TBE-OP-0943`). -/
theorem not_qPointWithoutPPointConsistent_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ QPointWithoutPPointConsistent := by
  rintro ⟨_, hnoP⟩
  exact hnoP (SetTheory.existsPPointUltrafilter_of_ch hCH)

/-- Under CH, a P-point exists, refuting `SmallCharacterUltrafilterWithoutPPoints`
(`TBE-OP-0386`). -/
theorem not_smallCharacterUltrafilterWithoutPPoints_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ SmallCharacterUltrafilterWithoutPPoints := by
  rintro ⟨hnoP, _⟩
  obtain ⟨U, hU⟩ := SetTheory.existsPPointUltrafilter_of_ch hCH
  exact hnoP U hU

/-- Under CH, a P-point exists, refuting `NoPPointConsistentWithContinuumAtLeastAlephThree`
(`TBE-OP-0346`). -/
theorem not_noPPointConsistentWithContinuumAtLeastAlephThree_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ NoPPointConsistentWithContinuumAtLeastAlephThree := by
  rintro ⟨_, hnoP⟩
  exact hnoP (SetTheory.existsPPointUltrafilter_of_ch hCH)

/-! ### 5. Almost-disjointness cardinals under CH (TBE-OP-0071, 0106, 0144) -/

/-- Under CH, `𝔞 = ℵ₁`, witnessing `BoundingAndSplittingAlephOneImpliesAlmostDisjointAlephOne`
(`TBE-OP-0071`). -/
theorem boundingAndSplittingAlephOneImpliesAlmostDisjointAlephOne_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BoundingAndSplittingAlephOneImpliesAlmostDisjointAlephOne :=
  fun _ => almostDisjointNumber_eq_aleph_one_of_ch hCH

/-- Under CH, `𝔞 = ℵ₁`, refuting `UltrafilterAlephOneLessThanAlmostDisjoint` (`TBE-OP-0106`). -/
theorem not_ultrafilterAlephOneLessThanAlmostDisjoint_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ UltrafilterAlephOneLessThanAlmostDisjoint := by
  rintro ⟨_, hlt⟩
  rw [almostDisjointNumber_eq_aleph_one_of_ch hCH] at hlt
  exact lt_irrefl _ hlt

/-- Under CH, `𝔞 = ℵ₁` is regular, refuting `AlmostDisjointNumberCanBeSingular`
(`TBE-OP-0144`). -/
theorem not_almostDisjointNumberCanBeSingular_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ AlmostDisjointNumberCanBeSingular := by
  intro hsing
  change ¬ Cardinal.IsRegular almostDisjointNumber at hsing
  rw [almostDisjointNumber_eq_aleph_one_of_ch hCH] at hsing
  exact hsing Cardinal.isRegular_aleph_one

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryGchSuslin
