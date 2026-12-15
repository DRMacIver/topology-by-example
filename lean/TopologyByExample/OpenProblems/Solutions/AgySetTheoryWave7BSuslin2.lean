/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Cardinals.GchConsistency
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# Wave 7B + 8A: `ℵ₂`-Suslin Tree Consequences under `GCH ∧ ExistsHigherSouslinTrees123`

This module formalizes three non-vacuous consistency resolutions (one S-tier and two A-tier)
using the certified Bucket B model `Cardinals.gchAndHigherSouslinTrees123ConsistentWithZFC`
(`Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123`, where GCH holds and a normal binary
`ℵ₂`-Suslin tree exists):

1. `TBE-OP-0061` (`OmegaTwoSuslinHypothesisConsistentWithGCH`, S-tier, `consistent_not`):
   the certified normal binary `ℵ₂`-Suslin tree `T` has height `ω₂`, levels of cardinality
   `≤ ℵ₁ < ℵ₂`, no chains of cardinality `ℵ₂` (every chain produces an off-chain antichain via
   binary splitting), and no antichains of cardinality `ℵ₂`, refuting `SH(ω₂)` while GCH holds.
2. `TBE-OP-0255` (`GchImpliesNotSuslinHypothesisAlephTwo`, A-tier, `consistent`):
   under `GCH ∧ ExistsHigherSouslinTrees123`, `GCH` holds and `T` directly witnesses
   `IsKappaSuslinTree (Cardinal.aleph 2)`.
3. `TBE-OP-0129` (`GCHWithEveryOmegaTwoAronszajnTreeSpecial`, A-tier, `consistent_not`):
   `T` is an `ℵ₂`-Aronszajn tree which cannot be special (any `≤ ℵ₁`-coloring with antichain
   fibers would bound `#T ≤ ℵ₁ * ℵ₁ = ℵ₁ < ℵ₂`, contradicting that every level `< ω₂` is nonempty).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave7BSuslin2

open TopologyByExample.Cardinals
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

private theorem succ_aleph1_eq_aleph2 :
    Order.succ (Cardinal.aleph.{0} 1) = Cardinal.aleph.{0} 2 := by
  rw [Cardinal.succ_aleph]
  norm_num

/-- Order isomorphism `SuccOrdIdx (Cardinal.aleph 1) ≃o (Cardinal.aleph 2).ord.ToType`. -/
private def idxEquiv : SuccOrdIdx (Cardinal.aleph.{0} 1) ≃o (Cardinal.aleph.{0} 2).ord.ToType :=
  (Ordinal.ToType.mk :
    Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord ≃o SuccOrdIdx (Cardinal.aleph.{0} 1)).symm.trans
  ((Set.orderIsoOfEq (Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord)
      (Set.Iio (Cardinal.aleph.{0} 2).ord) (by rw [succ_aleph1_eq_aleph2])).trans
    (Ordinal.ToType.mk :
      Set.Iio (Cardinal.aleph.{0} 2).ord ≃o (Cardinal.aleph.{0} 2).ord.ToType))

/-- Wrapper around `T.Node` equipped with the prefix tree partial order (avoiding clash with the
lexicographic order on `Lex (SuccOrdIdx κ → ℤ)`). -/
private structure TreeNode {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ) where
  val : T.Node

private theorem treeNode_ext {κ : Cardinal.{0}} {T : HigherBinarySouslinTree κ}
    {x y : TreeNode T} (h : x.val = y.val) : x = y := by
  cases x; cases y; congr

private theorem treeNode_val_injective {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ) :
    Injective (TreeNode.val : TreeNode T → T.Node) := fun _ _ h => treeNode_ext h

private instance instPartialOrderTreeNode {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ) :
    PartialOrder (TreeNode T) where
  le x y := T.Prefix x.val y.val
  lt x y := T.Prefix x.val y.val ∧ ¬ T.Prefix y.val x.val
  le_refl x := T.prefix_refl x.val
  le_trans _ _ _ := T.prefix_trans
  lt_iff_le_not_ge _ _ := Iff.rfl
  le_antisymm x y hxy hyx := by
    apply treeNode_ext
    apply Subtype.ext
    have hh : T.height x.val = T.height y.val := le_antisymm hxy.1 hyx.1
    funext a
    by_cases ha : a < T.height x.val
    · exact hxy.2 a ha
    · have h1 : x.val.val a = 0 := T.zero x.val a (le_of_not_gt ha)
      have h2 : y.val.val a = 0 := T.zero y.val a (hh ▸ le_of_not_gt ha)
      exact h1.trans h2.symm

private theorem treeNode_lt_height {κ : Cardinal.{0}} {T : HigherBinarySouslinTree κ}
    {x y : TreeNode T} (hlt : x < y) : T.height x.val < T.height y.val := by
  rcases lt_or_eq_of_le hlt.1.1 with h | heq
  · exact h
  · exfalso
    exact hlt.2 ⟨heq.symm.le, fun a ha => (hlt.1.2 a (heq.symm ▸ ha)).symm⟩

private theorem treeNode_comparable_below {κ : Cardinal.{0}} {T : HigherBinarySouslinTree κ}
    {x y z : TreeNode T} (hy : y ≤ x) (hz : z ≤ x) : y ≤ z ∨ z ≤ y := by
  rcases le_total (T.height y.val) (T.height z.val) with h | h
  · exact Or.inl ⟨h, fun a ha => (hy.2 a ha).trans (hz.2 a (ha.trans_le h)).symm⟩
  · exact Or.inr ⟨h, fun a ha => (hz.2 a ha).trans (hy.2 a (ha.trans_le h)).symm⟩

private theorem treeNode_eq_of_le_same_height {κ : Cardinal.{0}} {T : HigherBinarySouslinTree κ}
    {x y z : TreeNode T} (hy : y ≤ x) (hz : z ≤ x) (hh : T.height y.val = T.height z.val) :
    y = z := by
  have hyz : y ≤ z := ⟨hh.le, fun a ha => (hy.2 a ha).trans (hz.2 a (hh ▸ ha)).symm⟩
  have hzy : z ≤ y := ⟨hh.symm.le, fun a ha => (hz.2 a ha).trans (hy.2 a (hh.symm ▸ ha)).symm⟩
  exact le_antisymm hyz hzy

private theorem treeNode_level_nonempty {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)
    (a : SuccOrdIdx κ) : ∃ x : TreeNode T, T.height x.val = a := by
  obtain ⟨t₀, ht₀⟩ := T.nonempty
  rcases le_total (T.height ⟨t₀, ht₀⟩) a with hle | hge
  · obtain ⟨s, hs, -⟩ := T.normal ⟨t₀, ht₀⟩ a hle
    exact ⟨⟨s⟩, hs⟩
  · obtain ⟨s, hs, -⟩ := T.initial ⟨t₀, ht₀⟩ a hge
    exact ⟨⟨s⟩, hs⟩

private theorem treeNode_antichains {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)
    (A : Set (TreeNode T)) (hA : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ (x ≤ y)) : #A ≤ κ := by
  have himg : ∀ s ∈ TreeNode.val '' A, ∀ t ∈ TreeNode.val '' A, s ≠ t → ¬ T.Prefix s t := by
    rintro _ ⟨x, hxA, rfl⟩ _ ⟨y, hyA, rfl⟩ hne
    exact hA x hxA y hyA fun h => hne (congrArg TreeNode.val h)
  calc #A = #(TreeNode.val '' A) :=
        (Cardinal.mk_image_eq_of_injOn _ _ (treeNode_val_injective T).injOn).symm
    _ ≤ κ := T.antichains (TreeNode.val '' A) himg

private theorem treeNode_level_card_le {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)
    (a : SuccOrdIdx κ) : #{x : TreeNode T | T.height x.val = a} ≤ κ := by
  refine treeNode_antichains T {x : TreeNode T | T.height x.val = a} ?_
  intro x hx y hy hne hxy
  have hh : T.height x.val = T.height y.val := hx.trans hy.symm
  exact hne (le_antisymm hxy ⟨hh.symm.le, fun b hb => (hxy.2 b (hh.symm ▸ hb)).symm⟩)

/-- Every chain in `TreeNode T` has cardinality `≤ κ`, because each node in the chain has an
off-chain binary immediate successor and these form an antichain. -/
private theorem treeNode_chain_card_le {κ : Cardinal.{0}} (T : HigherBinarySouslinTree κ)
    (C : Set (TreeNode T)) (hC : ∀ x ∈ C, ∀ y ∈ C, x ≤ y ∨ y ≤ x) : #C ≤ κ := by
  classical
  have hoff_ex : ∀ x : C, ∃ s : TreeNode T,
      T.height s.val = Order.succ (T.height x.val.val) ∧ x.val < s ∧
      ∀ y ∈ C, ¬ (s ≤ y) := by
    intro x
    obtain ⟨sNeg, hsNeg_h, hsNeg_p, hsNeg_v⟩ := T.split x.val.val (-1) (Or.inl rfl)
    obtain ⟨sPos, hsPos_h, hsPos_p, hsPos_v⟩ := T.split x.val.val 1 (Or.inr rfl)
    have hNeg_ne : (⟨sNeg⟩ : TreeNode T) ≠ x.val := fun heq => by
      have h0 : x.val.val.val (T.height x.val.val) = 0 := T.zero x.val.val _ le_rfl
      have hval : sNeg = x.val.val := congrArg TreeNode.val heq
      have h1 : sNeg.val (T.height x.val.val) = 0 := hval ▸ h0
      omega
    have hPos_ne : (⟨sPos⟩ : TreeNode T) ≠ x.val := fun heq => by
      have h0 : x.val.val.val (T.height x.val.val) = 0 := T.zero x.val.val _ le_rfl
      have hval : sPos = x.val.val := congrArg TreeNode.val heq
      have h1 : sPos.val (T.height x.val.val) = 0 := hval ▸ h0
      omega
    have hNeg_lt : x.val < ⟨sNeg⟩ := lt_of_le_of_ne hsNeg_p hNeg_ne.symm
    have hPos_lt : x.val < ⟨sPos⟩ := lt_of_le_of_ne hsPos_p hPos_ne.symm
    by_cases hNeg : ∀ y ∈ C, ¬ ((⟨sNeg⟩ : TreeNode T) ≤ y)
    · exact ⟨⟨sNeg⟩, hsNeg_h, hNeg_lt, hNeg⟩
    · push Not at hNeg
      obtain ⟨y₀, hy₀C, hy₀⟩ := hNeg
      refine ⟨⟨sPos⟩, hsPos_h, hPos_lt, fun y hyC hy => ?_⟩
      have hlt_Neg : T.height x.val.val < T.height sNeg := treeNode_lt_height hNeg_lt
      have hlt_Pos : T.height x.val.val < T.height sPos := treeNode_lt_height hPos_lt
      have hv1 : y₀.val.val (T.height x.val.val) = -1 := by
        rw [← hy₀.2 (T.height x.val.val) hlt_Neg, hsNeg_v]
      have hv2 : y.val.val (T.height x.val.val) = 1 := by
        rw [← hy.2 (T.height x.val.val) hlt_Pos, hsPos_v]
      rcases hC y₀ hy₀C y hyC with h1 | h2
      · have := h1.2 (T.height x.val.val) (lt_of_lt_of_le hlt_Neg hy₀.1)
        omega
      · have := h2.2 (T.height x.val.val) (lt_of_lt_of_le hlt_Pos hy.1)
        omega
  choose off hoff_h hoff_lt hoff_not using hoff_ex
  have hoff_inj : Injective off := by
    intro x₁ x₂ heq
    have hneq_lt : ∀ a b : C, T.height a.val.val < T.height b.val.val → off a ≠ off b := by
      intro a b hab hEq
      have hle_succ : Order.succ (T.height a.val.val) ≤ T.height b.val.val :=
        Order.succ_le_of_lt hab
      have hpre_oa : off a ≤ b.val := by
        have h1 : off a ≤ off b := hEq ▸ le_rfl
        exact ⟨hoff_h a ▸ hle_succ, fun c hc =>
          (h1.2 c hc).trans ((hoff_lt b).1.2 c (lt_of_lt_of_le hc (hoff_h a ▸ hle_succ))).symm⟩
      exact hoff_not a b.val b.property hpre_oa
    apply Subtype.ext
    rcases lt_trichotomy (T.height x₁.val.val) (T.height x₂.val.val) with hlt | heq_h | hgt
    · exact (hneq_lt x₁ x₂ hlt heq).elim
    · exact treeNode_eq_of_le_same_height (hoff_lt x₁).1 (heq ▸ (hoff_lt x₂).1) heq_h
    · exact (hneq_lt x₂ x₁ hgt heq.symm).elim
  have hoff_anti : ∀ s ∈ range off, ∀ t ∈ range off, s ≠ t → ¬ (s ≤ t) := by
    rintro _ ⟨x₁, rfl⟩ _ ⟨x₂, rfl⟩ hne hpre
    have hx_ne : x₁ ≠ x₂ := fun h => hne (congrArg off h)
    have hlt1 : T.height x₁.val.val < T.height (off x₁).val := treeNode_lt_height (hoff_lt x₁)
    have hle_h : T.height x₁.val.val < T.height x₂.val.val := by
      rcases lt_trichotomy (T.height x₁.val.val) (T.height x₂.val.val) with hlt | heq_h | hgt
      · exact hlt
      · exfalso
        have : x₁.val = x₂.val :=
          treeNode_eq_of_le_same_height (T.prefix_trans (hoff_lt x₁).1 hpre) (hoff_lt x₂).1 heq_h
        exact hx_ne (Subtype.ext this)
      · exfalso
        have hsucc : Order.succ (T.height x₂.val.val) ≤ T.height x₁.val.val :=
          Order.succ_le_of_lt hgt
        have hle1 : T.height (off x₁).val ≤ T.height (off x₂).val := hpre.1
        rw [hoff_h x₁, hoff_h x₂] at hle1
        exact not_lt_of_ge (hle1.trans hsucc) (hoff_h x₁ ▸ hlt1)
    have hsucc : Order.succ (T.height x₁.val.val) ≤ T.height x₂.val.val :=
      Order.succ_le_of_lt hle_h
    have hpre_x2 : off x₁ ≤ x₂.val :=
      ⟨hoff_h x₁ ▸ hsucc, fun c hc =>
        (hpre.2 c hc).trans ((hoff_lt x₂).1.2 c (lt_of_lt_of_le hc (hoff_h x₁ ▸ hsucc))).symm⟩
    exact hoff_not x₁ x₂.val x₂.property hpre_x2
  calc #C = #(range off) := (Cardinal.mk_range_eq off hoff_inj).symm
    _ ≤ κ := treeNode_antichains T (range off) hoff_anti

private theorem ordOf_lt_iff {κ : Cardinal.{0}} {a b : SuccOrdIdx κ} :
    ordOf a < ordOf b ↔ a < b := by
  dsimp only [ordOf]
  exact (Ordinal.ToType.mk : Set.Iio (Order.succ κ).ord ≃o SuccOrdIdx κ).symm.lt_iff_lt

private theorem ordOf_ofOrd {κ : Cardinal.{0}} (α : Ordinal.{0})
    (hα : α < (Order.succ κ).ord) : ordOf (ofOrd α hα) = α := by
  dsimp only [ordOf, ofOrd]
  rw [OrderIso.symm_apply_apply]

/-- Under `Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123`, `TBE-OP-0255`
(`GchImpliesNotSuslinHypothesisAlephTwo`) holds non-vacuously. -/
theorem gchImpliesNotSuslinHypothesisAlephTwo_of_higherSouslinGCH
    (h : Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123) :
    GchImpliesNotSuslinHypothesisAlephTwo := by
  intro _
  obtain ⟨T⟩ := h.2.1
  let ht : TreeNode T → (Cardinal.aleph.{0} 2).ord.ToType := fun x => idxEquiv (T.height x.val)
  have hlt12 : (Cardinal.aleph.{0} 1 : Cardinal.{0}) < Cardinal.aleph.{0} 2 := by
    rw [← succ_aleph1_eq_aleph2]; exact Order.lt_succ _
  refine ⟨TreeNode T, instPartialOrderTreeNode T, ht, ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · intro x y hlt
    exact idxEquiv.strictMono (treeNode_lt_height hlt)
  · intro x β hβ
    let β₀ := idxEquiv.symm β
    have hβ₀ : β₀ < T.height x.val := by
      have := idxEquiv.symm.strictMono hβ
      simpa [ht, β₀] using this
    obtain ⟨y, hyh, hyp⟩ := T.initial x.val β₀ hβ₀.le
    refine ⟨⟨y⟩, ⟨lt_of_le_of_ne hyp (fun heq =>
      (ne_of_lt hβ₀) (hyh ▸ congrArg (fun z : TreeNode T => T.height z.val) heq)),
      by simp [ht, hyh, β₀]⟩, ?_⟩
    rintro z ⟨hzlt, hzh⟩
    have hzh' : T.height z.val = β₀ := by
      have := congrArg idxEquiv.symm hzh
      simpa [ht, β₀] using this
    exact treeNode_eq_of_le_same_height hzlt.1 hyp (hzh'.trans hyh.symm)
  · intro α
    obtain ⟨x, hx⟩ := treeNode_level_nonempty T (idxEquiv.symm α)
    refine ⟨⟨x, by simp [ht, hx]⟩, ?_⟩
    have heq : {x : TreeNode T | ht x = α} = {x : TreeNode T | T.height x.val = idxEquiv.symm α} :=
      by ext y; exact idxEquiv.eq_symm_apply.symm
    rw [heq]
    exact (treeNode_level_card_le T (idxEquiv.symm α)).trans_lt hlt12
  · intro C hC
    exact (treeNode_chain_card_le T C hC).trans_lt hlt12
  · intro A hA
    exact (treeNode_antichains T A fun x hx y hy hne => (hA x hx y hy hne).1).trans_lt hlt12

/-- Under `Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123`, `TBE-OP-0061`
(`OmegaTwoSuslinHypothesisConsistentWithGCH`) fails (non-vacuously, since GCH holds). -/
theorem omegaTwoSuslinHypothesisConsistentWithGCH_not_of_higherSouslinGCH
    (h : Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123) :
    ¬ OmegaTwoSuslinHypothesisConsistentWithGCH := by
  intro hSH
  obtain ⟨T⟩ := h.2.1
  let ht : TreeNode T → Ordinal.{0} := fun x => ordOf (T.height x.val)
  have hlt12 : (Cardinal.aleph.{0} 1 : Cardinal.{0}) < Cardinal.aleph.{0} 2 := by
    rw [← succ_aleph1_eq_aleph2]; exact Order.lt_succ _
  have hres := hSH.2 (TreeNode T) ht
    (fun _ _ _ hy hz => treeNode_comparable_below hy.le hz.le)
    (fun _ _ hxy => ordOf_lt_iff.mpr (treeNode_lt_height hxy))
    (fun α hα => by
      have hα' : α < (Order.succ (Cardinal.aleph.{0} 1)).ord := by rwa [succ_aleph1_eq_aleph2]
      obtain ⟨x, hx⟩ := treeNode_level_nonempty T (ofOrd α hα')
      exact ⟨x, by dsimp only [ht]; rw [hx, ordOf_ofOrd]⟩)
    (fun α => by
      by_cases hα : α < (Order.succ (Cardinal.aleph.{0} 1)).ord
      · have heq : {x : TreeNode T // ht x = α} ≃
            {x : TreeNode T | T.height x.val = ofOrd α hα} :=
          Equiv.subtypeEquivRight fun x => by
            dsimp only [ht]
            constructor
            · intro hx
              have hsub : (Ordinal.ToType.mk :
                  Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord ≃o _).symm (T.height x.val) =
                  ⟨α, hα⟩ := Subtype.ext hx
              exact (OrderIso.symm_apply_eq _).mp hsub
            · intro hx; rw [hx, ordOf_ofOrd]
        rw [Cardinal.mk_congr heq]
        exact (treeNode_level_card_le T (ofOrd α hα)).trans_lt hlt12
      · have hempty : IsEmpty {x : TreeNode T // ht x = α} := ⟨fun x => by
          have hlt : ht x.val < (Order.succ (Cardinal.aleph.{0} 1)).ord :=
            ((Ordinal.ToType.mk :
              Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord ≃o _).symm
                (T.height x.val.val)).property
          exact hα (x.property ▸ hlt)⟩
        rw [Cardinal.mk_eq_zero]
        exact Cardinal.aleph_pos 2)
  rcases hres with ⟨B, hB, hBcard⟩ | ⟨A, hA, hAcard⟩
  · exact not_lt_of_ge hBcard.ge ((treeNode_chain_card_le T B hB).trans_lt hlt12)
  · exact not_lt_of_ge hAcard.ge
      ((treeNode_antichains T A fun x hx y hy hne => (hA x hx y hy hne).1).trans_lt hlt12)

/-- Under `Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123`, `TBE-OP-0129`
(`GCHWithEveryOmegaTwoAronszajnTreeSpecial`) fails (non-vacuously, since GCH holds). -/
theorem gchWithEveryOmegaTwoAronszajnTreeSpecial_not_of_higherSouslinGCH
    (h : Cardinals.GCH.{0} ∧ ExistsHigherSouslinTrees123) :
    ¬ GCHWithEveryOmegaTwoAronszajnTreeSpecial := by
  intro hSp
  obtain ⟨T⟩ := h.2.1
  let ht : TreeNode T → Ordinal.{0} := fun x => ordOf (T.height x.val)
  have hlt12 : (Cardinal.aleph.{0} 1 : Cardinal.{0}) < Cardinal.aleph.{0} 2 := by
    rw [← succ_aleph1_eq_aleph2]; exact Order.lt_succ _
  obtain ⟨I, f, hIcard, hf⟩ := hSp.2 (TreeNode T) ht
    (fun _ _ _ hy hz => treeNode_comparable_below hy.le hz.le)
    (fun _ _ hxy => ordOf_lt_iff.mpr (treeNode_lt_height hxy))
    (fun x β hβ => by
      have hxlt : ht x < (Order.succ (Cardinal.aleph.{0} 1)).ord :=
        ((Ordinal.ToType.mk :
          Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord ≃o _).symm (T.height x.val)).property
      have hβ' : β < (Order.succ (Cardinal.aleph.{0} 1)).ord := hβ.trans hxlt
      have hβidx : ofOrd β hβ' < T.height x.val := by
        rw [← ordOf_lt_iff, ordOf_ofOrd]
        exact hβ
      obtain ⟨y, hyh, hyp⟩ := T.initial x.val (ofOrd β hβ') hβidx.le
      refine ⟨⟨y⟩, lt_of_le_of_ne hyp fun heq =>
        (ne_of_lt hβidx) (hyh ▸ congrArg (fun z : TreeNode T => T.height z.val) heq),
        by dsimp only [ht]; rw [hyh, ordOf_ofOrd]⟩)
    (fun α hα => by
      have hα' : α < (Order.succ (Cardinal.aleph.{0} 1)).ord := by rwa [succ_aleph1_eq_aleph2]
      obtain ⟨x, hx⟩ := treeNode_level_nonempty T (ofOrd α hα')
      exact ⟨x, by dsimp only [ht]; rw [hx, ordOf_ofOrd]⟩)
    (fun α => by
      by_cases hα : α < (Order.succ (Cardinal.aleph.{0} 1)).ord
      · have heq : {x : TreeNode T // ht x = α} ≃
            {x : TreeNode T | T.height x.val = ofOrd α hα} :=
          Equiv.subtypeEquivRight fun x => by
            dsimp only [ht]
            constructor
            · intro hx
              have hsub : (Ordinal.ToType.mk :
                  Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord ≃o _).symm (T.height x.val) =
                  ⟨α, hα⟩ := Subtype.ext hx
              exact (OrderIso.symm_apply_eq _).mp hsub
            · intro hx; rw [hx, ordOf_ofOrd]
        rw [Cardinal.mk_congr heq]
        exact (treeNode_level_card_le T (ofOrd α hα)).trans_lt hlt12
      · have hempty : IsEmpty {x : TreeNode T // ht x = α} := ⟨fun x => by
          have hlt : ht x.val < (Order.succ (Cardinal.aleph.{0} 1)).ord :=
            ((Ordinal.ToType.mk :
              Set.Iio (Order.succ (Cardinal.aleph.{0} 1)).ord ≃o _).symm
                (T.height x.val.val)).property
          exact hα (x.property ▸ hlt)⟩
        rw [Cardinal.mk_eq_zero]
        exact Cardinal.aleph_pos 2)
    (fun B hB => (treeNode_chain_card_le T B hB).trans_lt hlt12)
  have hfib : ∀ i : I, #(f ⁻¹' {i} : Set (TreeNode T)) ≤ ℵ₁ := fun i =>
    treeNode_antichains T (f ⁻¹' {i}) fun x hx y hy hne hle =>
      hf x y (lt_of_le_of_ne hle hne) (hx.trans hy.symm)
  have hT_le : #(TreeNode T) ≤ ℵ₁ := by
    have heq : #(TreeNode T) = Cardinal.sum fun i : I => #(f ⁻¹' {i} : Set (TreeNode T)) := by
      rw [← Cardinal.mk_sigma]
      exact Cardinal.mk_congr
        { toFun := fun x => ⟨f x, ⟨x, rfl⟩⟩
          invFun := fun p => p.2.val
          left_inv := fun _ => rfl
          right_inv := fun ⟨i, ⟨x, hx⟩⟩ => by subst hx; rfl }
    calc #(TreeNode T) = Cardinal.sum fun i : I => #(f ⁻¹' {i} : Set (TreeNode T)) := heq
      _ ≤ Cardinal.sum (fun _ : I => (ℵ₁ : Cardinal.{0})) := Cardinal.sum_le_sum _ _ hfib
      _ = #I * ℵ₁ := by simp [Cardinal.sum_const]
      _ ≤ ℵ₁ * ℵ₁ := mul_le_mul' hIcard le_rfl
      _ = ℵ₁ := Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le
  have hT_ge : (Cardinal.aleph.{0} 2 : Cardinal.{0}) ≤ #(TreeNode T) := by
    have hsurj : Surjective (fun x : TreeNode T => T.height x.val) :=
      fun a => treeNode_level_nonempty T a
    have hidx : #(SuccOrdIdx (Cardinal.aleph.{0} 1)) = Cardinal.aleph.{0} 2 := by
      rw [Cardinal.mk_congr idxEquiv.toEquiv, Cardinal.mk_toType, Cardinal.card_ord]
    rw [← hidx]
    exact Cardinal.mk_le_of_surjective hsurj
  exact not_lt_of_ge (hT_ge.trans hT_le) hlt12

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave7BSuslin2
