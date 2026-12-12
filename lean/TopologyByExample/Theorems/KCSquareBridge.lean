/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KCSquareAttachments
public import TopologyByExample.Spaces.DoubledBridgePoint
public import TopologyByExample.Theorems.BridgeClassical
import all TopologyByExample.Theorems.BridgeClassical

/-!
# The doubled root of the bridge tree has KC square

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace DoubledBridgePoint

open BiconnectedBridge BiconnectedBridgeTree UltrafilterCorkscrew

attribute [local instance] BridgeProfiles.Point.t2Space

private abbrev r : BridgeProfiles.Point := .base ()

private theorem cut_bridge {K : Set Space} (hk : IsCompact K) : IsClosed (K \ {neg}) := by
  have : AnticompactSpace UltrafilterNat :=
    (Homeomorph.anticompactSpace_iff spMap).mp SingleUltrafilter.anticompactSpace
  let g : Space → UltrafilterNat := fun x ↦ x.val.2
  have hg : Continuous g := continuous_snd.comp continuous_subtypeVal
  have hf := AnticompactSpace.finite_of_isCompact _ (hk.image hg)
  have he : K \ {neg} = K ∩ g ⁻¹' ((g '' K) \ {.infty}) := by
    ext x
    constructor
    · rintro ⟨hx,hn⟩
      exact ⟨hx,⟨x,hx,rfl⟩,fun h ↦ hn (Subtype.ext (Prod.ext (x.property h) h))⟩
    · rintro ⟨hx,_,hn⟩
      exact ⟨hx,fun h ↦ hn (congrArg g (show x = neg from h))⟩
  rw [he]
  exact hk.isClosed.inter ((hf.sdiff (t := {UltrafilterNat.infty})).isClosed.preimage hg)

private theorem cut_root {K : Set BridgeProfiles.Point} (hk : IsCompact K) :
    IsClosed (K \ {r}) := by
  refine BiconnectedBridgeTree.isClosed_iff.mpr ⟨(Set.toFinite _).isClosed, fun w ↦ ?_⟩
  rw [preimage_sdiff]
  by_cases hw : w = r
  · subst w
    have he : copy r ⁻¹' {r} = {neg} := by
      ext x
      change copy r x = r ↔ x = neg
      exact ⟨fun h ↦ injective_copy_base () (h.trans (copy_neg r).symm),
        fun h ↦ h.symm ▸ copy_neg r⟩
    rw [he]
    exact cut_bridge ((isClosedEmbedding_copy_base ()).isCompact_preimage hk)
  · have he : copy w ⁻¹' {r} = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro x
      change copy w x ≠ r
      rcases bridge_cases x with rfl|⟨n,rfl⟩|⟨u,rfl⟩
      · rwa [copy_neg]
      · rw [copy_topPt]; nofun
      · rw [copy_ord]; nofun
    rw [he,sdiff_empty]
    exact hk.isClosed.preimage (continuous_copy w)

/-- The root is isolated in each compact subspace containing it, so its two copies
do not obstruct closedness of compact diagonals. -/
theorem kcSquare : KCSquare DoubledBridgePoint := by
  apply KCSquareAttachments.of_closed_diag
  intro K hk
  let R : Set DoubledBridgePoint := {extra,original r}
  let C := (fold '' K) \ {r}
  have hc : IsClosed C := cut_root (hk.image continuous_fold)
  have hdiag : IsClosed (Function.diag '' C) := by
    have he : Function.diag '' C = (Prod.fst ⁻¹' C) ∩ diagonal _ := by
      ext ⟨x,y⟩
      constructor
      · rintro ⟨z,hz,he⟩
        cases he
        exact ⟨hz,rfl⟩
      · rintro ⟨hx,hxy⟩
        exact ⟨x,hx,Prod.ext rfl hxy⟩
    rw [he]
    exact (hc.preimage continuous_fst).inter isClosed_diagonal
  have hf {x y : DoubledBridgePoint} (h : fold x = fold y) (hn : fold x ≠ r) : x = y := by
    cases x with
    | extra => exact (hn rfl).elim
    | original a =>
      cases y with
      | extra => exact (hn h).elim
      | original b => exact congrArg original h
  have he : Function.diag '' K =
      (Prod.map fold fold ⁻¹' (Function.diag '' C)) ∪ Function.diag '' (K ∩ R) := by
    ext ⟨x,y⟩
    constructor
    · rintro ⟨z,hz,h⟩
      have hx : z = x := congrArg Prod.fst h
      have hy : z = y := congrArg Prod.snd h
      subst x y
      by_cases hr : fold z = r
      · refine Or.inr ⟨z,⟨hz,?_⟩,rfl⟩
        cases z with
        | extra => exact Or.inl rfl
        | original a => exact Or.inr (congrArg original hr)
      exact Or.inl ⟨_,⟨⟨z,hz,rfl⟩,hr⟩,rfl⟩
    · rintro (⟨_,⟨⟨z,hz,rfl⟩,hn⟩,h⟩|⟨z,hz,h⟩)
      · exact ⟨z,hz,Prod.ext (hf (congrArg Prod.fst h) hn) (hf (congrArg Prod.snd h) hn)⟩
      · exact ⟨z,hz.1,h⟩
  rw [he]
  have hfin : R.Finite := (finite_singleton _).insert _
  exact (hdiag.preimage (continuous_fold.prodMap continuous_fold)).union
    (((hfin.subset inter_subset_right).image _).isClosed)

end DoubledBridgePoint

end TopologyByExample
