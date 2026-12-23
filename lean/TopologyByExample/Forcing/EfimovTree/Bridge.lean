/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Principle
public import TopologyByExample.Forcing.EfimovTree.Internal
import all TopologyByExample.Forcing.SplittingCompacta.Bridge
import all TopologyByExample.Forcing.FanGuessing.Bridge
import TopologyByExample.Forcing.Layer011
import TopologyByExample.Forcing.Layer013
import TopologyByExample.Forcing.Layer014

/-!
# Tree splittings in the universe

If the internal form of the tree splitting principle holds in the universe of all sets, then the
principle holds. Countable ordinals and natural numbers are coded by sets, a node by the set of the
codes of the places where it has the value `1`, and a sequence of branches by a set of pairs.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Set Filter Runs
open _root_.TopologyByExample.Forcing.SplittingCompacta
open _root_.TopologyByExample.SplittingCompacta
open _root_.TopologyByExample.SplittingCompacta.System
open _root_.TopologyByExample.EfimovTree (hood TreeSplitting)
open OrdinalCombinatorics (OmegaOne)

local notation "ov" => SplittingCompacta.val

/-! ### Codes -/

private theorem ov_mem (a : OmegaOne) : ov a ∈ aleph1In U := (mem_aleph1 _).mpr ⟨a, rfl⟩

/-- The code of the restriction of a branch. -/
private def node (x : Branch) (a : OmegaOne) : ZFSet.{0} := enc ov {ξ | ξ < a ∧ x ξ = true}

private theorem mem_node {x : Branch} {a ξ : OmegaOne} : ov ξ ∈ node x a ↔ ξ < a ∧ x ξ = true :=
  code_mem_enc val_injective

private theorem node_subset (x : Branch) (a : OmegaOne) : node x a ⊆ ov a := fun z hz ↦ by
  obtain ⟨ξ, hξ, rfl⟩ := mem_enc.mp hz
  exact val_mem_val.mpr hξ.1

private theorem node_congr {x y : Branch} {a : OmegaOne} (h : AgreeBelow x y a) :
    node x a = node y a := by
  have he : {ξ | ξ < a ∧ x ξ = true} = {ξ | ξ < a ∧ y ξ = true} := by
    ext ξ
    exact and_congr_right fun hξ ↦ by rw [h ξ hξ]
  rw [node, he, node]

/-- A subset of `a` with the right members is the code of the restriction. -/
private theorem eq_node {x : Branch} {a : OmegaOne} {s : ZFSet.{0}} (hs : s ⊆ ov a)
    (h : ∀ ξ < a, ov ξ ∈ s ↔ x ξ = true) : s = node x a := by
  ext z
  refine ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨ξ, hξ, rfl⟩ := SplittingCompacta.mem_val.mp (hs hz)
    exact mem_node.mpr ⟨hξ, (h ξ hξ).mp hz⟩
  · obtain ⟨ξ, ⟨hξ, hx⟩, rfl⟩ := mem_enc.mp hz
    exact (h ξ hξ).mpr hx

/-- The code of a sequence of branches. -/
private def rows (z : OmegaOne → Branch) : ZFSet.{0} := enc pr {p | z p.1 p.2 = true}

private theorem mem_rows {z : OmegaOne → Branch} {i ξ : OmegaOne} :
    ZFSet.pair (ov i) (ov ξ) ∈ rows z ↔ z i ξ = true := pair_mem_enc

private theorem sameAt_iff {z w : OmegaOne → Branch} {i j ξ : OmegaOne} :
    SameAt (rows z) (rows w) (ov i) (ov j) (ov ξ) ↔ z i ξ = w j ξ := by
  rw [SameAt, mem_rows, mem_rows]
  exact Bool.eq_iff_iff.symm

private theorem agree_iff {z w : OmegaOne → Branch} {i j a : OmegaOne} :
    (∀ ξ ∈ ov a, SameAt (rows z) (rows w) (ov i) (ov j) ξ) ↔ AgreeBelow (z i) (w j) a := by
  refine ⟨fun h ξ hξ ↦ sameAt_iff.mp (h _ (val_mem_val.mpr hξ)), fun h ξ hξ ↦ ?_⟩
  obtain ⟨ξ, hlt, rfl⟩ := SplittingCompacta.mem_val.mp hξ
  exact sameAt_iff.mpr (h ξ hlt)

/-! ### The system -/

variable {I R C : ZFSet.{0}}

private theorem exists_index (h : IsSystem U ZFSet.omega (aleph1In U) I R C) (a : OmegaOne) :
    ∃ f : OmegaOne → ℕ, ∀ b < a, ∀ n, Tr I (ov a) (ov b) (zfNat n) ↔ f b = n := by
  have key (b : OmegaOne) : ∃ n, b < a → ∀ n', Tr I (ov a) (ov b) (zfNat n') ↔ n = n' := by
    by_cases hb : b < a
    · obtain ⟨n, hn, h₁, h₂⟩ := h.index _ (ov_mem a) _ (val_mem_val.mpr hb)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, fun _ n' ↦ ⟨fun h ↦ (zfNat_injective (h₂ _ (zfNat_mem_omega n') h)).symm,
        fun h ↦ h ▸ h₁⟩⟩
    · exact ⟨0, fun h ↦ (hb h).elim⟩
  choose f hf using key
  exact ⟨f, fun b hb ↦ hf b hb⟩

/-- The system `S` is the one given by the sets. -/
private structure Codes (I R C : ZFSet.{0}) (S : System) : Prop where
  index : ∀ a, ∀ b < a, ∀ n, Tr I (ov a) (ov b) (zfNat n) ↔ S.index a b = n
  real : ∀ a x n, Tr R (ov a) (node x a) (zfNat n) ↔ S.real a x n = true

private theorem exists_codes (h : IsSystem U ZFSet.omega (aleph1In U) I R C) :
    ∃ S, Codes I R C S := by
  classical
  choose f hf using exists_index h
  refine ⟨⟨f, fun a b hb b' hb' he ↦ val_injective ?_,
    fun a x n ↦ decide (Tr R (ov a) (node x a) (zfNat n)), fun h ↦ ?_⟩, hf, fun a x n ↦ ?_⟩
  · exact h.injective _ (ov_mem a) _ (val_mem_val.mpr hb) _ (val_mem_val.mpr hb') _
      (zfNat_mem_omega (f a b)) ((hf a b hb _).mpr rfl) ((hf a b' hb' _).mpr he.symm)
  · simp only [node_congr h]
  · exact decide_eq_true_iff.symm

/-- The set `C` consists of the sides of the system. -/
private theorem Codes.side {S : System} (hS : Codes I R C S)
    (h : IsSystem U ZFSet.omega (aleph1In U) I R C) (x : Branch) {a d : OmegaOne} (hd : d < a) :
    Tr C (ov a) (node x a) (ov d) ↔ S.real a x (S.level x a d) = true := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    have leaves (b : OmegaOne) (hb : b < a) : Leaves U C (node x a) (ov d) (ov b) ↔
        b = d ∨ d < b ∧ S.real b x (S.level x b d) ≠ x b := by
      refine or_congr val_injective.eq_iff ?_
      rw [val_mem_val]
      refine and_congr_right fun hdb ↦ ?_
      have hc (t : ZFSet.{0}) : Cut (node x a) (ov b) t ↔ t = node x b := by
        constructor
        · rintro ⟨ht, h⟩
          refine eq_node ht fun ξ hξ ↦ (h _ (val_mem_val.mpr hξ)).trans (mem_node.trans ?_)
          exact and_iff_right (hξ.trans hb)
        · rintro rfl
          refine ⟨node_subset x b, fun ξ hξ ↦ ?_⟩
          obtain ⟨ξ, hlt, rfl⟩ := SplittingCompacta.mem_val.mp hξ
          rw [mem_node, mem_node]
          exact and_congr_left fun _ ↦ ⟨fun h ↦ h.trans hb, fun _ ↦ hlt⟩
      have hx : ov b ∈ node x a ↔ x b = true := mem_node.trans (and_iff_right hb)
      have he : (Tr C (ov b) (node x b) (ov d) ↔ ov b ∈ node x a) ↔
          S.real b x (S.level x b d) = x b := by
        rw [ih b hb hdb, hx]
        exact Bool.eq_iff_iff.symm
      refine ⟨fun ⟨t, _, ht, hn⟩ ↦ ?_, fun hn ↦ ⟨_, mem_univ _, (hc _).mpr rfl, he.not.mpr hn⟩⟩
      obtain rfl := (hc t).mp ht
      exact he.not.mp hn
    obtain ⟨n, hn, ⟨b', hb', hbn, hl, hmin⟩, hside⟩ := h.side _ (ov_mem a) _ (mem_univ _)
      (node_subset x a) _ (val_mem_val.mpr hd)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨b, hb, rfl⟩ := SplittingCompacta.mem_val.mp hb'
    have hlevel : S.level x a d = n := by
      rw [level_def]
      refine IsLeast.csInf_eq ⟨⟨b, hb, (hS.index a b hb n).mp hbn, (leaves b hb).mp hl⟩, ?_⟩
      rintro m ⟨c, hc, hcm, hcl⟩
      by_contra hmn
      exact hmin _ (zfNat_mem_iff.mpr (not_le.mp hmn)) _ (val_mem_val.mpr hc)
        ((hS.index a c hc m).mpr hcm) ((leaves c hc).mpr hcl)
    rw [hside, hS.real, hlevel]

private theorem Codes.keepsAt {S : System} (hS : Codes I R C S)
    (h : IsSystem U ZFSet.omega (aleph1In U) I R C) {z w : OmegaOne → Branch} {i j a : OmegaOne} :
    KeepsAt U C (rows z) (rows w) (ov i) (ov j) (ov a) ↔ w j ∈ nb S (z i) a := by
  have hs (s : ZFSet.{0}) : RowCut (rows z) (ov i) (ov a) s ↔ s = node (z i) a := by
    constructor
    · rintro ⟨hs, h⟩
      exact eq_node hs fun ξ hξ ↦ (h _ (val_mem_val.mpr hξ)).trans mem_rows
    · rintro rfl
      refine ⟨node_subset _ a, fun ξ hξ ↦ ?_⟩
      obtain ⟨ξ, hlt, rfl⟩ := SplittingCompacta.mem_val.mp hξ
      rw [mem_node, mem_rows]
      exact and_iff_right hlt
  have hside {d : OmegaOne} (hd : d < a) : (Tr C (ov a) (node (z i) a) (ov d) ↔
      ZFSet.pair (ov i) (ov a) ∈ rows z) ↔ S.real a (z i) (S.level (z i) a d) = z i a := by
    rw [hS.side h _ hd, mem_rows]
    exact Bool.eq_iff_iff.symm
  refine Iff.trans ?_ mem_nb.symm
  constructor
  · rintro (⟨h₁, h₂⟩ | ⟨d, hd, h₁, h₂, s, -, hs', h₃⟩)
    · rw [side_of_agree (agree_iff.mp h₁)]
      exact (sameAt_iff.mp h₂).symm
    · obtain ⟨d, hlt, rfl⟩ := SplittingCompacta.mem_val.mp hd
      obtain rfl := (hs s).mp hs'
      rw [side_of_isDiff ⟨agree_iff.mp h₁, sameAt_iff.not.mp h₂⟩ hlt]
      exact (hside hlt).mp h₃
  · intro hn
    by_cases hz : AgreeBelow (z i) (w j) a
    · rw [side_of_agree hz] at hn
      exact .inl ⟨agree_iff.mpr hz, sameAt_iff.mpr hn.symm⟩
    · obtain ⟨d, hd, hdiff⟩ := not_agreeBelow_iff.mp hz
      rw [side_of_isDiff hdiff hd] at hn
      exact .inr ⟨_, val_mem_val.mpr hd, agree_iff.mpr hdiff.1, sameAt_iff.not.mpr hdiff.2, _,
        mem_univ _, (hs _).mpr rfl, (hside hd).mpr hn⟩

/-! ### Finite sets -/

private def family (F : OmegaOne → Finset OmegaOne) : ZFSet.{0} := enc pr {p | p.2 ∈ F p.1}

private theorem mem_family {F : OmegaOne → Finset OmegaOne} {i a : OmegaOne} :
    ZFSet.pair (ov i) (ov a) ∈ family F ↔ a ∈ F i := pair_mem_enc

private theorem hasFiniteRows (F : OmegaOne → Finset OmegaOne) :
    HasFiniteRows U ZFSet.omega (aleph1In U) (family F) := by
  intro i hi
  obtain ⟨i, rfl⟩ := (mem_aleph1 i).mp hi
  refine ⟨enc ov (F i : Set OmegaOne), mem_univ _, fun a ha ↦ ?_, _, zfNat_mem_omega (F i).card, ?_⟩
  · obtain ⟨a, rfl⟩ := (mem_aleph1 a).mp ha
    exact (code_mem_enc val_injective).trans mem_family.symm
  · have hc : ZFSet.card (enc ov (F i : Set OmegaOne)) = (F i).card := by
      rw [Capturing.card_of_code (α := F i) (g := fun a ↦ ov a)
        (val_injective.comp Subtype.val_injective) fun x ↦ ?_, Cardinal.mk_coe_finset]
      exact mem_enc.trans ⟨fun ⟨a, ha, h⟩ ↦ ⟨⟨a, ha⟩, h⟩, fun ⟨a, h⟩ ↦ ⟨a, a.property, h⟩⟩
    rw [hasInjectionIn_univ_iff, hc, zfNat_eq_toZFSet, Ordinal.card_toZFSet, Ordinal.card_nat]

private theorem Codes.inHood {S : System} (hS : Codes I R C S)
    (h : IsSystem U ZFSet.omega (aleph1In U) I R C) {z w : OmegaOne → Branch} {i j : OmegaOne}
    {F : OmegaOne → Finset OmegaOne}
    (hF : InHood U (aleph1In U) C (family F) (rows z) (rows w) (ov i) (ov j)) :
    w j ∈ hood S (z i) (F i) := fun a ha ↦
  (hS.keepsAt h).mp (hF _ (ov_mem a) (mem_family.mpr ha))

/-! ### The principle -/

/-- **If the internal form of the tree splitting principle holds in the universe, then the
principle holds.** -/
theorem TreeSplittingIn.treeSplitting (h : TreeSplittingIn (Set.univ : Set ZFSet.{0})) :
    TreeSplitting := by
  obtain ⟨I, -, R, -, C, -, h, hC⟩ := h
  obtain ⟨S, hS⟩ := exists_codes h
  refine ⟨S, fun z w F hzw hw ↦ ?_, fun z F ⟨d, hd⟩ ↦ ?_, fun x y hy ↦ ?_⟩
  · obtain ⟨i, hi, j, hj, hij⟩ := hC.earlier (rows z) (mem_univ _) (rows w) (mem_univ _) (family F)
      (mem_univ _) (hasFiniteRows F) (fun i hi ↦ by
        obtain ⟨i, rfl⟩ := (mem_aleph1 i).mp hi
        exact agree_iff.mpr (hzw i)) fun x _ ↦ by
          classical
          obtain ⟨b, hb⟩ := hw fun ξ ↦ decide (ov ξ ∈ x)
          refine ⟨_, ov_mem b, fun j hj hjb ↦ ?_⟩
          obtain ⟨j, rfl⟩ := (mem_aleph1 j).mp hj
          obtain ⟨ξ, hξ⟩ := Function.ne_iff.mp (hb j (not_lt.mp (val_mem_val.not.mp hjb)))
          refine ⟨_, ov_mem ξ, fun he ↦ hξ ?_⟩
          rw [Bool.eq_iff_iff, ← mem_rows, he, decide_eq_true_iff]
    obtain ⟨i, rfl⟩ := (mem_aleph1 i).mp hi
    obtain ⟨j, hlt, rfl⟩ := SplittingCompacta.mem_val.mp hj
    exact ⟨i, j, hlt, hS.inHood h hij⟩
  · obtain ⟨j, hj, i, hi, hij⟩ := hC.later (rows z) (mem_univ _) (family F) (mem_univ _)
      (hasFiniteRows F) ⟨_, ov_mem d, fun i hi a ha hia ↦ by
        obtain ⟨i, rfl⟩ := (mem_aleph1 i).mp hi
        obtain ⟨a, rfl⟩ := (mem_aleph1 a).mp ha
        exact val_mem_val.mpr (hd i a (mem_family.mp hia))⟩
    obtain ⟨j, rfl⟩ := (mem_aleph1 j).mp hj
    obtain ⟨i, hlt, rfl⟩ := SplittingCompacta.mem_val.mp hi
    exact ⟨j, i, hlt, hS.inHood h hij⟩
  · classical
    let y' (i : OmegaOne) : Branch := if h : ∃ n, num n = i then y h.choose else x
    have hy' (n : ℕ) : y' (num n) = y n := by
      have hex : ∃ m, num m = num n := ⟨n, rfl⟩
      exact (dite_eq_left hex).trans (congrArg y (num_injective hex.choose_spec))
    obtain ⟨a, ha, hsep⟩ := hC.separate (rows fun _ ↦ x) (mem_univ _) (rows y') (mem_univ _)
      _ (ov_mem (num 0)) fun n hn ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨ξ, hξ⟩ := Function.ne_iff.mp (hy n)
        refine ⟨_, ov_mem ξ, ?_⟩
        rw [← val_num, sameAt_iff, hy']
        exact hξ.symm
    obtain ⟨a, rfl⟩ := (mem_aleph1 a).mp ha
    refine ⟨a, frequently_atTop.mpr fun m ↦ ?_⟩
    obtain ⟨n, hn, hmn, hk⟩ := hsep _ (zfNat_mem_omega m)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨n, (zfNat_mem_iff.mp hmn).le, fun hyn ↦ hk ?_⟩
    rw [← val_num, hS.keepsAt h, hy']
    exact hyn

end TopologyByExample.Forcing.EfimovTree
