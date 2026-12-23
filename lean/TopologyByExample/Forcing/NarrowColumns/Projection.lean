/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.Shadows
public import TopologyByExample.Forcing.LargeMASplitting.Preserve
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Compatibility traces of conditions with a common tail

Consider a family of conditions in an iteration that have the same tail beyond
an earlier stage. To test compatibility with one condition, project all possible
common extensions to the earlier stage. A maximal antichain among the projections
suffices. Countably many tests now reduce to countably many tests at the earlier
stage. In particular a bound on its compatibility traces also bounds the number
of different traces within the family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel LargeMASplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Q P : ForcingPoset N} {A T : ZFSet.{u}}

/-- No two elements of `T` have the same compatibility trace on `A`. -/
@[expose] def DistinctOn (Q : ForcingPoset N) (A T : ZFSet.{u}) : Prop :=
  ∀ p ∈ T, ∀ q ∈ T, (∀ a ∈ A, Q.Compat a p ↔ Q.Compat a q) → p = q

/-- To bound the number of traces it suffices to bound sets with distinct traces. -/
theorem fewTraces_of_distinct
    (h : ∀ A ∈ N, A ⊆ Q.P → IsCountableIn N A →
      ∀ T ∈ N, T ⊆ Q.P → DistinctOn Q A T → IsSmall N T) :
    FewTraces N Q := by
  intro A hA hAQ hc
  have hP := Q.P_mem
  have hle := Q.le_mem
  let R (E p : ZFSet.{u}) := ∀ a ∈ A, a ∈ E ↔ Q.Compat a p
  have hR : Definable2 N R := by
    unfold R ForcingPoset.Compat ForcingPoset.Le
    zfdef
  let X := ZFSet.sep (fun E ↦ ∃ p ∈ Q.P, R E p) (powersetIn N A)
  have hX : X ∈ N := sep_mem_of_definable (by zfdef [hR]) (powersetIn_mem hA)
  obtain ⟨d, hd, hdf, hds⟩ := exists_selector_of_definable hX hP hR
    fun E hE ↦ (ZFSet.mem_sep.mp hE).2
  have hm {E p} (hp : ZFSet.pair E p ∈ d) : E ∈ X ∧ p ∈ Q.P := ZFSet.pair_mem_prod.mp (hdf.1 hp)
  have hsub : ran d ⊆ Q.P := fun _ hp ↦ let ⟨_, he⟩ := mem_ran.mp hp; (hm he).2
  refine ⟨ran d, ran_mem hd, hsub, h A hA hAQ hc _ (ran_mem hd) hsub ?_, fun p hp ↦ ?_⟩
  · intro p hp q hq he
    obtain ⟨E, hE⟩ := mem_ran.mp hp
    obtain ⟨D, hD⟩ := mem_ran.mp hq
    have hs {Y} (hy : Y ∈ X) := ((mem_powersetIn hA).mp (ZFSet.mem_sep.mp hy).1).2
    have hf := isFunction_of_isFunc hdf
    have heq : E = D := by
      have hp' : R E p := apply_eq_of_mem hf hE ▸ hds _ (hm hE).1
      have hq' : R D q := apply_eq_of_mem hf hD ▸ hds _ (hm hD).1
      ext a
      exact ⟨fun ha ↦ let h := hs (hm hE).1 ha
                      (hq' a h).mpr ((he a h).mp ((hp' a h).mp ha)),
        fun ha ↦ let h := hs (hm hD).1 ha
                 (hp' a h).mpr ((he a h).mpr ((hq' a h).mp ha))⟩
    exact hf.2 _ _ _ (heq ▸ hE) hD
  · let E := ZFSet.sep (fun a ↦ Q.Compat a p) A
    have hpm := trans hP hp
    have hm : E ∈ N := sep_mem_of_definable (by
      unfold ForcingPoset.Compat ForcingPoset.Le
      zfdef) hA
    have hp' : R E p := fun a ha ↦ ZFSet.mem_sep.trans (and_iff_right ha)
    have hE : E ∈ X := ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hA).mpr ⟨hm, ZFSet.sep_subset⟩, p, hp, hp'⟩
    exact ⟨_, mem_ran.mpr ⟨E, pair_apply_mem (isFunction_of_isFunc hdf)
      ((dom_eq_of_isFunc hdf).symm ▸ hE)⟩, fun a ha ↦ (hp' a ha).symm.trans (hds E hE a ha)⟩

/-- A projection to a ccc order with few traces bounds the size of any family
of distinguishable conditions for which compatibility reflects along the projection. -/
theorem DistinctOn.small_of_projection (ht : DistinctOn Q A T)
    (hA : A ∈ N) (hc : IsCountableIn N A) (hT : T ∈ N) (hTQ : T ⊆ Q.P)
    (hcc : HasCCC N P) (hf : FewTraces N P)
    {β : ZFSet.{u}} (hβ : β ∈ N) (hres : ∀ p ∈ Q.P, restrict p β ∈ P.P)
    (hmono : ∀ r ∈ Q.P, ∀ p ∈ T, Q.Le r p → P.Le (restrict r β) (restrict p β))
    (hback : ∀ a ∈ A, ∀ p ∈ T, ∀ q ∈ T, ∀ r ∈ Q.P, Q.Le r a → Q.Le r p →
      P.Compat (restrict r β) (restrict q β) → Q.Compat a q) :
    IsSmall N T := by
  have hP := P.P_mem
  have hQ := Q.P_mem
  have hQl := Q.le_mem
  have hPl := P.le_mem
  let R (a s : ZFSet.{u}) := ∃ r ∈ Q.P, restrict r β = s ∧ Q.Le r a ∧ ∃ p ∈ T, Q.Le r p
  have hR : Definable2 N R := by unfold R ForcingPoset.Le; zfdef
  obtain ⟨f, hFM, hff, hfs⟩ := exists_selector_of_definable hA (antichainsIn_mem P)
    (P := fun a D ↦ (∀ s ∈ D, R a s) ∧ ∀ s ∈ P.P, R a s → ∃ t ∈ D, P.Compat s t)
    (by unfold ForcingPoset.Compat ForcingPoset.Le; zfdef [hR]) fun a ha ↦ by
      have ham := trans hA ha
      have hS : ZFSet.sep (R a) P.P ∈ N := sep_mem_of_definable (by zfdef [hR]) hP
      obtain ⟨D, hD, hDS, hDm⟩ := exists_max_antichain_in_subset P hS ZFSet.sep_subset
      exact ⟨D, hD, fun s hs ↦ (ZFSet.mem_sep.mp (hDS hs)).2,
        fun s hs h ↦ hDm s (ZFSet.mem_sep.mpr ⟨hs, h⟩)⟩
  let B := ZFSet.sUnion (ran f)
  have hB : B ∈ N := sUnion_mem (ran_mem hFM)
  have hmem {D} (hD : D ∈ ran f) : D ∈ N ∧ P.IsAntichain D := by
    obtain ⟨a, ha⟩ := mem_ran.mp hD
    exact (mem_antichainsIn P).mp (ZFSet.pair_mem_prod.mp (hff.1 ha)).2
  have hBP : B ⊆ P.P := fun _ h ↦ by
    obtain ⟨D, hD, hs⟩ := ZFSet.mem_sUnion.mp h
    exact (hmem hD).2.1 hs
  have hBc : IsCountableIn N B := by
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hFM)
      (SouslinPair.countable_of_relation (ran_mem hFM) hA hc
        (R := fun D a ↦ ZFSet.pair a D ∈ f) (by zfdef) (fun D hD ↦ ?_)
        fun _ _ _ _ _ _ h h' ↦ (isFunction_of_isFunc hff).2 _ _ _ h h')
      fun D hD ↦ hcc D (hmem hD).1 (hmem hD).2
    obtain ⟨a, ha⟩ := mem_ran.mp hD
    exact ⟨a, (ZFSet.pair_mem_prod.mp (hff.1 ha)).1, ha⟩
  obtain ⟨L, hL, -, hLs, hLt⟩ := hf B hB hBP hBc
  let Test (q t : ZFSet.{u}) := ∀ s ∈ B, P.Compat s (restrict q β) ↔ P.Compat s t
  have htest : Definable2 N Test := by
    unfold Test ForcingPoset.Compat ForcingPoset.Le
    zfdef
  obtain ⟨e, he, hef, het⟩ := exists_selector_of_definable hT hL htest
    fun q hq ↦ hLt _ (hres _ (hTQ hq))
  have htest' {p q t a} (hp : p ∈ T) (hq : q ∈ T) (ha : a ∈ A)
      (hpt : Test p t) (hqt : Test q t) (h : Q.Compat a p) : Q.Compat a q := by
    obtain ⟨r, hr, hra, hrp⟩ := h
    obtain ⟨s, hs, u, hu, hur, hus⟩ := (hfs _ ha).2 _ (hres _ hr) ⟨r, hr, rfl, hra, p, hp, hrp⟩
    have hsB : s ∈ B := ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨a, pair_apply_mem
      (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ ha)⟩, hs⟩
    have hsQ := (hqt s hsB).mpr ((hpt s hsB).mp ⟨u, hu, hus, hur.trans (hmono _ hr _ hp hrp)⟩)
    obtain ⟨v, hv, rfl, hva, w, hw, hvw⟩ := (hfs _ ha).1 s hs
    exact hback _ ha _ hw _ hq _ hv hva hvw hsQ
  refine hasInjectionIn_trans hT hL aleph1In_mem ⟨e, he, hef, ?_⟩ hLs
  intro p hp q hq t _ hpt hqt
  have hp' : Test p t := apply_eq_of_mem (isFunction_of_isFunc hef) hpt ▸ het _ hp
  have hq' : Test q t := apply_eq_of_mem (isFunction_of_isFunc hef) hqt ▸ het _ hq
  exact ht p hp q hq fun a ha ↦ ⟨htest' hp hq ha hp' hq', htest' hq hp ha hq' hp'⟩

end TopologyByExample.Forcing.SplittingColumns
