/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.ProperModels.Cohen
public import TopologyByExample.Forcing.ProperModels.NarrowPoset
import TopologyByExample.Forcing.DiamondModels.SouslinColumns
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperModels.Stem

/-!
# Posets with countably many linked parts preserve Souslin trees

Suppose that a poset is the union of countably many parts such that any two conditions of the same
part are compatible. Then the poset preserves Souslin trees. If `E` names a dense upward closed
subset of the tree, then above some countable level each node decides for each part whether a
condition of this part puts the node into the set. This level bounds the named set. The theorem
applies to Cohen forcing and to the forcing with narrow sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel PartitionForcing PartitionForcing.Different DiamondModels Hechler

/-- **Proper posets with countably many linked parts preserve Souslin trees.** The relation `C`
assigns to each condition the index of a part. -/
theorem preservesSouslin_of_linked {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : IsProperIn N.carrier Q) {I C : ZFSet.{u}} (hI : I ∈ N.carrier)
    (hIc : IsCountableIn N.carrier I) (hC : C ∈ N.carrier)
    (htot : ∀ x ∈ Q.P, ∃ i ∈ I, ZFSet.pair x i ∈ C)
    (hlink : ∀ i ∈ I, ∀ x ∈ Q.P, ∀ y ∈ Q.P, ZFSet.pair x i ∈ C → ZFSet.pair y i ∈ C →
      Q.Compat x y) : PreservesSouslin N Q := by
  intro H hH T hT hTS
  refine souslin_of_bounded N hH hT hTS (proper_preserves_aleph1 N Q hQ hH) fun p E hE hp ↦ ?_
  have hP := Q.P_mem
  have hEm := hE.mem
  have h0 : (∅ : ZFSet.{u}) ∈ N.carrier := empty_mem N.carrier
  let D := ZFSet.pairSep (fun x z ↦ ∃ i ∈ I, z = ZFSet.pair ∅ i ∧ ∃ t ∈ Q.P, ZFSet.pair t i ∈ C ∧
    ZFSet.pair t x ∈ E) T (ZFSet.prod {∅} I)
  have hD : D ∈ N.carrier := pairSep_mem (by zfdef) hT (prod_mem (singleton_mem h0) hI)
  have hDi {x i : ZFSet.{u}} : ZFSet.pair x (ZFSet.pair ∅ i) ∈ D ↔ x ∈ T ∧ i ∈ I ∧
      ∃ t ∈ Q.P, ZFSet.pair t i ∈ C ∧ ZFSet.pair t x ∈ E := by
    refine Filling.pair_mem_pairSep.trans (and_congr_right fun _ ↦ ⟨?_, fun ⟨hi, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hi⟩, i, hi, rfl, h⟩⟩)
    rintro ⟨-, j, hj, he, h⟩
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hj, h⟩
  obtain ⟨γ, hγ, h⟩ := exists_settled_level hT hTS hD (fun y _ z hz i hyz hy ↦ by
    obtain ⟨-, _, j, hj, rfl, h⟩ := Filling.pair_mem_pairSep.mp hy
    obtain ⟨t, ht, htj, hty⟩ := h
    exact hDi.mpr ⟨hz, hj, t, ht, htj, hE.up t y z hz hty hyz⟩) hI hIc h0
  refine ⟨p, .refl hp, γ, hγ, fun x hx hγx s hs ↦ ?_⟩
  obtain ⟨t, hts, y, hy, hxy, hty⟩ := hE.dense s hs x hx
  obtain ⟨i, hi, hti⟩ := htot t hts.mem_left
  rcases h x hx hγx i hi with h | h
  · obtain ⟨-, -, t', ht', hti', htx⟩ := hDi.mp h
    obtain ⟨r, hr, hrt, hrt'⟩ := hlink i hi t hts.mem_left t' ht' hti hti'
    exact ⟨r, hrt.trans hts, hE.down _ _ _ htx hrt'⟩
  · exact (h y hy hxy (hDi.mpr ⟨hy, hi, t, hts.mem_left, hti, hty⟩)).elim

/-- Countable proper posets preserve Souslin trees. -/
theorem preservesSouslin_of_countable {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : IsProperIn N.carrier Q) (hc : IsCountableIn N.carrier Q.P) : PreservesSouslin N Q := by
  have hP := Q.P_mem
  let C := ZFSet.pairSep (fun x y ↦ x = y) Q.P Q.P
  have hC : C ∈ N.carrier := pairSep_mem (by zfdef) hP hP
  refine preservesSouslin_of_linked hQ hP hc hC
    (fun x hx ↦ ⟨x, hx, Filling.pair_mem_pairSep.mpr ⟨hx, hx, rfl⟩⟩) fun i _ x hx y _ hxi hyi ↦ ?_
  obtain ⟨-, -, rfl⟩ := Filling.pair_mem_pairSep.mp hxi
  obtain ⟨-, -, rfl⟩ := Filling.pair_mem_pairSep.mp hyi
  exact ⟨_, hx, .refl hx, .refl hx⟩

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- The iterands of the iteration of Cohen forcing preserve Souslin trees. -/
theorem supplies_cohen_preservesSouslin : Supplies (cohenSpec M hκ ho) PreservesSouslin :=
  (cohenBounded M).supplies hκ ho fun _ hN ↦
    preservesSouslin_of_countable (isPicIn_cohenBounded hN).proper
      ((cohenBounded_P (hV := hN)).symm ▸ isCountableIn_rndBinSeqs)

/-- The iterands with narrow sets preserve Souslin trees. -/
theorem supplies_narrow_preservesSouslin : Supplies (narrowSpec M hκ ho) PreservesSouslin :=
  (narrowBounded M (levels_binCode_mem M)).supplies hκ ho fun N hN ↦ by
    have hL := levels_binCode_mem M
    have hF : FS.{u} ∈ N.carrier := FS_mem
    have hP := ((narrowBounded M hL).poset hN).P_mem
    let C := ZFSet.pairSep (fun x s ↦ HasStem s x) ((narrowBounded M hL).poset hN).P FS
    have hC : C ∈ N.carrier := pairSep_mem (by
      unfold Definable2 HasStem
      definable_terms) hP hF
    refine preservesSouslin_of_linked (isPicIn_narrow hL hN).proper hF isCountableIn_finSeqs_omega
      hC (fun x hx ↦ ?_) fun r hr x hx y hy hrx hry ↦ ?_
    · obtain ⟨s, hs, Y, -, hY, rfl⟩ := exists_narrow hL hN hx
      exact ⟨s, hs, Filling.pair_mem_pairSep.mpr ⟨hx, hs, hasStem_union hY.1⟩⟩
    · obtain ⟨s, hs, Y, hYV, hY, rfl⟩ := exists_narrow hL hN hx
      obtain ⟨t, ht, Z, hZV, hZ, rfl⟩ := exists_narrow hL hN hy
      obtain rfl := HasStem.unique hr hs (Filling.pair_mem_pairSep.mp hrx).2.2 (hasStem_union hY.1)
      obtain rfl := HasStem.unique hs ht (Filling.pair_mem_pairSep.mp hry).2.2 (hasStem_union hZ.1)
      have hU := union_mem hYV hZV
      exact ⟨_, narrow_mem hL hN hs hU (hY.union hZ),
        (narrow_le hL hN hs hs hU hYV (hY.union hZ) hY).mpr ⟨fun _ h ↦ h,
          fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ _ _ _ h ↦ h⟩,
        (narrow_le hL hN hs hs hU hZV (hY.union hZ) hZ).mpr ⟨fun _ h ↦ h,
          fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ _ _ _ h ↦ h⟩⟩

end TopologyByExample.Forcing.ProperIteration
