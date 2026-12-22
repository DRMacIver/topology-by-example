/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Decision
import all TopologyByExample.Forcing.Proper.LaverDecision

/-!
# Fusion through predense families of Laver trees

A tree is supported by a family N if the trees in N below it are predense
there. This condition survives joining subtrees along immediate successors.
Thus pure decisions can be made successively, even when the joins no longer
belong to the original family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

variable {M : Set ZFSet.{u}} [TransitiveModel M] {N A T s E t : ZFSet.{u}}

/-- Trees from N below T are predense below T. -/
def Supported (M : Set ZFSet.{u}) [TransitiveModel M] (N T : ZFSet.{u}) : Prop :=
  ∀ R, (laverPoset M).Le R T →
    ∃ W ∈ N, (laverPoset M).Le W T ∧ (laverPoset M).Compat R W

theorem definable_supported (hN : N ∈ M) : Definable1 M (Supported M N) := by
  let Q := laverPoset M
  have ht := TransitiveModel.trans (M := M)
  refine (Delta0Pred.ball_const ht Q.P_mem ((Q.delta0_le 0 1).imp
    (Delta0Pred.bex_const ht hN ((Q.delta0_le 0 2).and
      (Q.delta0_compat 1 0))))).toDefinable.of_iff fun _ _ ↦ ?_
  exact ⟨fun h R hr ↦ h R hr.mem_left hr, fun h R _ hr ↦ h R hr⟩

theorem Supported.of_mem (h : T ∈ N) : Supported M N T :=
  fun _ hr ↦ ⟨T, h, .refl hr.mem_right, .of_le hr⟩

theorem Supported.mono (h : Supported M A T) (ha : A ⊆ N) : Supported M N T := by
  intro R hr
  obtain ⟨W, hw, hwt, hc⟩ := h R hr
  exact ⟨W, ha hw, hwt, hc⟩

theorem Supported.predense (h : Supported M A T)
    (ha : ∀ W ∈ A, IsPredenseBelow (laverPoset M) E W) :
    IsPredenseBelow (laverPoset M) E T := by
  intro R hr
  obtain ⟨W, hw, _, V, _, hvr, hvw⟩ := h R hr
  obtain ⟨a, he, S, hs, hsv, hsa⟩ := ha W hw V hvw
  exact ⟨a, he, S, hs, hsv.trans hvr, hsa⟩

theorem Supported.of_cover {ι : Type*} {F : ι → ZFSet.{u}}
    (hc : ∀ R, (laverPoset M).Le R T → ∃ i, (laverPoset M).Compat R (F i))
    (hl : ∀ i, (laverPoset M).Le (F i) T) (hs : ∀ i, Supported M N (F i)) :
    Supported M N T := by
  intro R hr
  obtain ⟨i, V, _, hvr, hv⟩ := hc R hr
  obtain ⟨W, hw, hwf, S, hS, hsv, hsw⟩ := hs i V hv
  exact ⟨W, hw, hwf.trans (hl i), S, hS, hsv.trans hvr, hsw⟩

private theorem mem_of_le_stem {S : ZFSet.{u}} (h : (laverPoset M).Le S T)
    (ht : IsLaverStem T t) : t ∈ S := by
  obtain ⟨hS, hT, hsub⟩ := laverPoset_le_iff.mp h
  obtain ⟨s, hs⟩ := hS.2.2.2
  exact hS.prefix_mem hs.1 (hT.2.1 ht.1) (hs.subset_of_tree_subset hT.2.1 hsub ht)

/-- Cone restrictions preserve support if N is closed under them. -/
theorem Supported.cone (h : Supported M N T) (hT : IsLaverTree M T)
    (hs : IsLaverStem T s) (ht : t ∈ T) (hst : s ⊆ t)
    (hN : ∀ W ∈ N, IsLaverTree M W → ∀ v ∈ W, laverSubtree W v ∈ N) :
    Supported M N (laverSubtree T t) := by
  obtain ⟨hU, hut⟩ := isLaverTree_laverSubtree hT hs ht hst
  intro R hr
  obtain ⟨W, hw, hwt, V, hv, hvr, hvw⟩ := h R
    (hr.trans (laverPoset_le_iff.mpr ⟨hU, hT, laverSubtree_subset _ _⟩))
  obtain ⟨hW, _, hsub⟩ := laverPoset_le_iff.mp hwt
  obtain ⟨w, hw'⟩ := hW.2.2.2
  have hvu := hvr.trans hr
  have htW := (laverPoset_le_iff.mp hvw).2.2 (mem_of_le_stem hvu hut)
  rcases hw'.2.1 t htW with htw | hwt'
  · refine ⟨W, hw, laverPoset_le_iff.mpr ⟨hW, hU, ?_⟩, V, hv, hvr, hvw⟩
    intro v hv'
    refine ZFSet.mem_sep.mpr ⟨hsub hv', ?_⟩
    rcases hw'.2.1 v hv' with hvw' | hwv
    · exact finSeqs_prefix_linear (hW.2.1 hv') (hW.2.1 htW) (hW.2.1 hw'.1) hvw' htw
    exact .inr fun _ hx ↦ hwv (htw hx)
  have hS := (isLaverTree_laverSubtree hW hw' htW hwt').1
  refine ⟨_, hN W hw hW t htW, laverPoset_le_iff.mpr ⟨hS, hU, ?_⟩, V, hv, hvr,
    laverPoset_le_iff.mpr ⟨mem_laverP.mp hv, hS, ?_⟩⟩
  · exact fun _ hx ↦ ZFSet.mem_sep.mpr ⟨hsub (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2⟩
  exact fun _ hx ↦ ZFSet.mem_sep.mpr ⟨(laverPoset_le_iff.mp hvw).2.2 hx,
    (ZFSet.mem_sep.mp ((laverPoset_le_iff.mp hvu).2.2 hx)).2⟩

/-- There is a supported tree below T with stem t. -/
def Good (M : Set ZFSet.{u}) [TransitiveModel M] (N T t : ZFSet.{u}) : Prop :=
  ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S t ∧ Supported M N S

private theorem definable_witness (hT : IsLaverTree M T) (hN : N ∈ M) :
    Definable2 M (fun t S ↦ (laverPoset M).Le S T ∧ IsLaverStem S t ∧ Supported M N S) := by
  refine ((definable2_laver_le_stem hT).and
    ((definable_supported hN).reindex fun _ ↦ 1)).of_iff fun _ _ ↦ ?_
  exact and_assoc

theorem definable_good (hT : IsLaverTree M T) (hN : N ∈ M) : Definable1 M (Good M N T) := by
  refine (DefinablePred.ex ((definable_witness hT hN).reindex
    (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ ?_
  exact ⟨fun ⟨S, _, h⟩ ↦ ⟨S, h⟩, fun ⟨S, h, h'⟩ ↦
    ⟨S, (laverPoset_le_iff.mp h).1.1, h, h'⟩⟩

/-- Join supported pure extensions along unboundedly many children. -/
theorem Good.of_succ (hT : IsLaverTree M T) (hN : N ∈ M) (ht : t ∈ T)
    (hi : ∀ b ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, b ∈ k ∧ snoc t k ∈ T ∧
      Good M N T (snoc t k)) : Good M N T t := by
  let I := ZFSet.sep (fun u ↦ (∃ k ∈ ZFSet.omega, u = snoc t k) ∧ Good M N T u) T
  have hI : I ∈ M :=
    TransitiveModel.sep_mem_of_definable
      (((definable1_laver_child hT ht).and (definable_good hT hN)).of_iff fun _ _ ↦ Iff.rfl) hT.1
  obtain ⟨F, hF, hf, hw⟩ := exists_selector_of_definable hI laverP_mem
    (definable_witness hT hN) fun u hu ↦ by
      obtain ⟨S, hS, hw⟩ := (ZFSet.mem_sep.mp hu).2.2
      exact ⟨S, hS.mem_left, hS, hw⟩
  obtain ⟨hle, hs, hc⟩ := laver_join_succ hT ht
    (fun _ hu ↦ (ZFSet.mem_sep.mp hu).2.1) (fun b hb ↦ by
      obtain ⟨k, hk, hbk, ht', hg⟩ := hi b hb
      exact ⟨k, hk, hbk, ZFSet.mem_sep.mpr ⟨ht', ⟨k, hk, rfl⟩, hg⟩⟩)
    hF hf (fun u hu ↦ ⟨(hw u hu).1, (hw u hu).2.1⟩)
  refine ⟨_, hle, hs, Supported.of_cover (F := fun u : {x // x ∈ I} ↦ apply F u.val)
    ?_ ?_ (fun u ↦ (hw u.val u.property).2.2)⟩
  · intro R hr
    obtain ⟨u, hu, h⟩ := hc R hr
    exact ⟨⟨u, hu⟩, h⟩
  intro u
  refine laverPoset_le_iff.mpr ⟨(laverPoset_le_iff.mp (hw u.val u.property).1).1,
    (laverPoset_le_iff.mp hle).1, fun _ hx ↦ ?_⟩
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨u.val, pair_apply_mem
    (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ u.property)⟩, hx⟩

/-- A pure refinement available on each tree in N extends to trees supported by N. -/
theorem Good.of_support (hT : IsLaverTree M T) (hs : IsLaverStem T s) (ha : A ∈ M)
    (h : Supported M N T)
    (hgood : ∀ W ∈ N, IsLaverTree M W → ∀ w, IsLaverStem W w → Good M A W w) :
    Good M A T s := by
  by_contra hbad
  obtain ⟨R, hr, -, hpr⟩ := laver_prune hT hs (P := fun t ↦ ¬ Good M A T t)
    (definable_good hT ha).not hbad
    (fun t ht hst hb b hb' ↦ by
      have hnt := mt (Good.of_succ hT ha ht) hb
      push Not at hnt
      obtain ⟨c, hc, hc'⟩ := hnt
      obtain ⟨k, hk, hbc, hu⟩ := hs.2.2 t ht hst (b ∪ c)
        (union_mem_of_isOrdinal isOrdinal_omega hb' hc)
      obtain ⟨hbk, hck⟩ := mem_of_union_mem_omega hb' hc hk hbc
      exact ⟨k, hk, hbk, hu, hc' k hk hck hu⟩)
  obtain ⟨W, hw, hwt, V, _, hvr, hvw⟩ := h R hr
  obtain ⟨hW, _, hsub⟩ := laverPoset_le_iff.mp hwt
  obtain ⟨w, hw'⟩ := hW.2.2.2
  have hwr := (laverPoset_le_iff.mp hvr).2.2 (mem_of_le_stem hvw hw')
  obtain ⟨S, hS, hs', hsupp⟩ := hgood W hw hW w hw'
  exact hpr w hwr (hw'.subset_of_tree_subset hT.2.1 hsub hs) ⟨S, hS.trans hwt, hs', hsupp⟩

/-- The portion of N which makes E predense. -/
def ready (M : Set ZFSet.{u}) [TransitiveModel M] (N E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsPredenseBelow (laverPoset M) E) N

theorem ready_mem (hN : N ∈ M) (hE : E ∈ M) : ready M N E ∈ M :=
  TransitiveModel.sep_mem_of_definable (definable1_isPredenseBelow (laverPoset M) hE) hN

/-- If pure witnesses at individual indices can be chosen in N, the hitting
tests give a pure extension supported by those trees of N which make a hit predense. -/
theorem Good.of_hits {D H : ZFSet.{u}} (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    (hN : N ∈ M) (hD : D ∈ M) (hH : H ∈ M)
    (hunb : ∀ R, (laverPoset M).Le R T → ∀ m ∈ ZFSet.omega,
      ∃ i ∈ ZFSet.omega, m ∈ i ∧
        ∃ a ∈ column (laverPoset M) D i, (laverPoset M).Compat R a)
    (hstem : HitsTest H (fun i ↦ LaverHasColor M T (column (laverPoset M) D i) s))
    (htests : ∀ t ∈ T, s ⊆ t → ∀ b ∈ ZFSet.omega,
      HitsTest H (ChildTest M T (column (laverPoset M) D) t b))
    (href : ∀ t ∈ T, s ⊆ t → ∀ i ∈ ZFSet.omega,
      LaverHasColor M T (column (laverPoset M) D i) t →
      ∃ S ∈ N, (laverPoset M).Le S T ∧ IsLaverStem S t ∧
        IsPredenseBelow (laverPoset M) (column (laverPoset M) D i) S) :
    Good M (ready M N (choices (laverPoset M) D H)) T s := by
  have hc := ready_mem hN (choices_mem (laverPoset M) hD hH)
  refine LaverHitting.of_hits hT hs (fun _ hi ↦ column_mem _ hD
    (TransitiveModel.trans TransitiveModel.omega_mem hi)) (definable2_color hT hD) hunb
    hstem htests (definable_good hT hc) ?_ (fun _ ht _ ↦ Good.of_succ hT hc ht)
  intro t ht hst i hi hiH h
  obtain ⟨S, hSN, hS, hs', hp⟩ := href t ht hst i hi h
  refine ⟨S, hS, hs', Supported.of_mem (ZFSet.mem_sep.mpr ⟨hSN, fun R hr ↦ ?_⟩)⟩
  obtain ⟨a, ha, hh⟩ := hp R hr
  exact ⟨a, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp ha).1, i, hiH, (ZFSet.mem_sep.mp ha).2⟩, hh⟩

end TopologyByExample.Forcing.LaverHitting
