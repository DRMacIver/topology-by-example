/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.SmallHitting
public import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Width
import all TopologyByExample.Forcing.SouslinExtension.Cardinals

/-!
# Small `ω`-hitting families after forcing with a Souslin tree

Forcing with a Souslin tree does not change whether every `ω`-hitting family of infinite subsets of
`ω` has an `ω`-hitting subfamily of size `ℵ₁`.

Let `H` be an `ω`-hitting family in the extension. For each node `t` of the tree let `H t` be the
family, in the ground model, of the infinite sets which some extension of `t` puts into `H`. If the
principle holds in the ground model, choose there an `ω`-hitting subfamily of size `ℵ₁` of each
`H t` which is `ω`-hitting. The union of these subfamilies has size `ℵ₁`. By genericity its
intersection with `H` is `ω`-hitting.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing

variable (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
  (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)

/-- Every sequence of infinite subsets of `ω` in the extension, coded by a relation, agrees on `ω`
with one in the ground model. -/
private theorem exists_ground_sequence {D : ZFSet.{u}}
    (hD : D ∈ (M.extend (b3SouslinTreePoset S hS hT) hG).carrier) :
    ∃ D' ∈ M.carrier, D' ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      ∀ n ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, ZFSet.pair n i ∈ D' ↔ ZFSet.pair n i ∈ D := by
  have hW : ZFSet.prod ZFSet.omega ZFSet.omega.{u} ∈ M.carrier := prod_mem omega_mem omega_mem
  refine ⟨ZFSet.sep (fun z ↦ z ∈ D) (ZFSet.prod ZFSet.omega ZFSet.omega),
    souslinTree_subset_mem M hS hT hG (sep_mem_of_definable (by zfdef) (ground_mem M hS hT hG hW))
      hW hasInjectionIn_omega_prod_omega ZFSet.sep_subset, ZFSet.sep_subset, fun n hn i hi ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩)]

private theorem smallHittingIn_up (h : SmallHittingIn M.carrier) :
    SmallHittingIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier := by
  let P := b3SouslinTreePoset S hS hT
  let N := (M.extend P hG).carrier
  let κ := aleph1In M.carrier
  let R := ZFSet.sep IsInfiniteSubOmega (powersetIn M.carrier ZFSet.omega)
  let Q := powersetIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hκ : κ ∈ M.carrier := aleph1In_mem
  have hR : R ∈ M.carrier := infiniteSubs_mem
  have hQ : Q ∈ M.carrier := powersetIn_mem (prod_mem hω hω)
  have hPR : powersetIn M.carrier R ∈ M.carrier := powersetIn_mem hR
  have hle := @souslinTreePoset_le_iff M S hS hT
  have up {b : ZFSet.{u}} (hb : b ∈ M.carrier) : b ∈ N := ground_mem M hS hT hG hb
  intro H hH hHi hHh
  have hHR : H ⊆ R := fun B hB ↦ ZFSet.mem_sep.mpr ⟨souslinTree_powersetIn_omega_eq M hS hT hG ▸
    (mem_powersetIn omega_mem).mpr ⟨trans hH hB, (hHi B hB).1⟩, hHi B hB⟩
  obtain ⟨E, hE, hmono, hHE⟩ := exists_decisions M P hG hH hR
  -- The nodes for which the family in the ground model is `ω`-hitting.
  let T := ZFSet.sep (fun t ↦ ∀ D ∈ Q, (∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D) →
    ∃ B ∈ R, (∃ s ∈ S, t ⊆ s ∧ ZFSet.pair s B ∈ E) ∧ ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D ∧ i ∈ B) S
  have hTM : T ∈ M.carrier := sep_mem_of_definable (by zfdef) hS
  have hGT {t : ZFSet.{u}} (ht : t ∈ G) : t ∈ T := by
    refine ZFSet.mem_sep.mpr ⟨hG.subset ht, fun D hD hDi ↦ ?_⟩
    obtain ⟨B, hB, hBD⟩ := hHh D (up (trans hQ hD)) hDi
    obtain ⟨p, hp, hpE⟩ := (hHE B (hHR hB)).mp hB
    obtain ⟨r, -, hrt, hrp⟩ := hG.directed ht hp
    exact ⟨B, hHR hB, ⟨r, (hle.mp hrt).1, (hle.mp hrt).2.2, hmono p r _ hrp hpE⟩, hBD⟩
  -- For each of these nodes, choose a small `ω`-hitting subfamily.
  obtain ⟨F, hF, hFf, hFv⟩ := exists_selector_of_definable
    (P := fun t C ↦ (∀ B ∈ C, ∃ s ∈ S, t ⊆ s ∧ ZFSet.pair s B ∈ E) ∧
      HasInjectionIn M.carrier C κ ∧ ∀ D ∈ Q, (∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
        ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D) →
      ∃ B ∈ C, ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
        ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D ∧ i ∈ B) hTM hPR
    (by zfdef [definable_hasInjectionIn]) fun t ht ↦ by
      obtain ⟨htS, htH⟩ := ZFSet.mem_sep.mp ht
      have htM := trans hS htS
      have hm : ZFSet.sep (fun B ↦ ∃ s ∈ S, t ⊆ s ∧ ZFSet.pair s B ∈ E) R ∈ M.carrier :=
        sep_mem_of_definable (by zfdef) hR
      obtain ⟨C, hC, hCs, hC1, hCh⟩ := h _ hm
        (fun B hB ↦ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hB).1).2) fun D hD hDi ↦ by
          obtain ⟨B, hB, hs, hBD⟩ := htH (ZFSet.sep (fun z ↦ z ∈ D)
              (ZFSet.prod ZFSet.omega ZFSet.omega))
            ((mem_powersetIn (prod_mem hω hω)).mpr
              ⟨sep_mem_of_definable (by zfdef) (prod_mem hω hω), ZFSet.sep_subset⟩)
            fun n hn m hm ↦ by
              obtain ⟨i, hi, hmi, hiD⟩ := hDi n hn m hm
              exact ⟨i, hi, hmi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩, hiD⟩⟩
          refine ⟨B, ZFSet.mem_sep.mpr ⟨hB, hs⟩, fun n hn m hm ↦ ?_⟩
          obtain ⟨i, hi, hmi, hiD, hiB⟩ := hBD n hn m hm
          exact ⟨i, hi, hmi, (ZFSet.mem_sep.mp hiD).2, hiB⟩
      exact ⟨C, (mem_powersetIn hR).mpr ⟨hC, fun B hB ↦ (ZFSet.mem_sep.mp (hCs hB)).1⟩,
        fun B hB ↦ (ZFSet.mem_sep.mp (hCs hB)).2, hC1, fun D hD ↦ hCh D (trans hQ hD)⟩
  have hFn := isFunction_of_isFunc hFf
  have hFd := dom_eq_of_isFunc hFf
  let C := ZFSet.sUnion (ran F)
  have hC : C ∈ M.carrier := sUnion_mem (ran_mem hF)
  have hC1 : HasInjectionIn M.carrier C κ :=
    hasInjectionIn_sUnion_of_indexed_card hκ isCardinalIn_aleph1In omega_subset_aleph1In hTM
      (hasInjectionIn_trans hTM hS hκ (hasInjectionIn_of_subset hTM ZFSet.sep_subset)
        (souslinTree_empty_and_inj hS hT).2) hF hFn hFd fun t ht ↦ (hFv t ht).2.1
  have hCN : C ∈ N := up hC
  have hK : ZFSet.sep (fun B ↦ B ∈ C) H ∈ N := sep_mem_of_definable (by zfdef) hH
  refine ⟨_, hK, ZFSet.sep_subset, ?_, fun D hD hDi ↦ ?_⟩
  · refine hasInjectionIn_trans hK hCN aleph1In_mem
      (hasInjectionIn_of_subset hK fun B hB ↦ (ZFSet.mem_sep.mp hB).2)
      (small_up M hS hT hG hC hC1)
  obtain ⟨D', hD', hDs, hDD⟩ := exists_ground_sequence M hS hT hG hD
  have hDQ : D' ∈ Q := (mem_powersetIn (prod_mem hω hω)).mpr ⟨hD', hDs⟩
  obtain ⟨t, htG, ht, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun s ↦ ¬ s ∈ T ∨ ∃ B ∈ C, ZFSet.pair s B ∈ E ∧ ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D' ∧ i ∈ B) (by zfdef) fun q hq _ ↦ by
    by_cases hqT : q ∈ T
    swap
    · exact ⟨q, hq, P.le_refl q hq, Or.inl hqT⟩
    obtain ⟨hs, -, hh⟩ := hFv q hqT
    obtain ⟨B, hB, hBD⟩ := hh D' hDQ fun n hn m hm ↦ by
      obtain ⟨i, hi, hmi, hiD⟩ := hDi n hn m hm
      exact ⟨i, hi, hmi, (hDD n hn i hi).mpr hiD⟩
    obtain ⟨s, hsS, hqs, hsE⟩ := hs B hB
    exact ⟨s, hsS, hle.mpr ⟨hsS, hq, hqs⟩, Or.inr ⟨B, ZFSet.mem_sUnion.mpr
      ⟨_, mem_ran.mpr ⟨q, pair_apply_mem hFn (hFd.symm ▸ hqT)⟩, hB⟩, hsE, hBD⟩⟩
  obtain ⟨B, hB, hBE, hBD⟩ := ht.resolve_left (not_not_intro (hGT htG))
  have hBR : B ∈ R := by
    obtain ⟨K, hK, hBK⟩ := ZFSet.mem_sUnion.mp hB
    obtain ⟨x, hx⟩ := mem_ran.mp hK
    exact ((mem_powersetIn hR).mp (ZFSet.pair_mem_prod.mp (hFf.1 hx)).2).2 hBK
  refine ⟨B, ZFSet.mem_sep.mpr ⟨(hHE B hBR).mpr ⟨t, htG, hBE⟩, hB⟩, fun n hn m hm ↦ ?_⟩
  obtain ⟨i, hi, hmi, hiD, hiB⟩ := hBD n hn m hm
  exact ⟨i, hi, hmi, (hDD n hn i hi).mp hiD, hiB⟩

/-- Forcing with a Souslin tree does not change whether every `ω`-hitting family has an `ω`-hitting
subfamily of size at most `ℵ₁`. -/
theorem souslinTree_smallHittingIn_iff :
    SmallHittingIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ↔
      SmallHittingIn M.carrier := by
  refine ⟨fun h H hH hHi hHh ↦ ?_, smallHittingIn_up M hS hT hG⟩
  obtain ⟨K, hK, hKH, hK1, hKh⟩ := h H (ground_mem M hS hT hG hH) hHi fun D hD hDi ↦ by
    obtain ⟨D', hD', -, hDD⟩ := exists_ground_sequence M hS hT hG hD
    obtain ⟨B, hB, hBD⟩ := hHh D' hD' fun n hn m hm ↦ by
      obtain ⟨i, hi, hmi, hiD⟩ := hDi n hn m hm
      exact ⟨i, hi, hmi, (hDD n hn i hi).mpr hiD⟩
    refine ⟨B, hB, fun n hn m hm ↦ ?_⟩
    obtain ⟨i, hi, hmi, hiD, hiB⟩ := hBD n hn m hm
    exact ⟨i, hi, hmi, (hDD n hn i hi).mp hiD, hiB⟩
  obtain ⟨C, hC, hC1, hCH, hKC⟩ := cover M hS hT hG hK hH hKH hK1
  refine ⟨C, hC, hCH, hC1, fun D hD hDi ↦ ?_⟩
  obtain ⟨B, hB, hBD⟩ := hKh D (ground_mem M hS hT hG hD) hDi
  exact ⟨B, hKC hB, hBD⟩

end TopologyByExample.Forcing
