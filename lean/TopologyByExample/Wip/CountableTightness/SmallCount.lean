/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.SizeBound
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
import all TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The number of small sets in an extension

A set is small if its transitive closure has size at most `ℵ₁`. Let a poset have the `ℵ₂`-chain
condition and small conditions, and let it preserve `ω₁`. Then in the extension there are at most
as many small sets as there are small sets in the ground model. There is no hypothesis on the
cardinal `2^ℵ₁`.

* `hasInjectionIn_small_codes`: each small set is coded by two sets of size at most `ℵ₁`.
* `hasInjectionIn_small_extend`: the statement above.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel PartitionForcing

/-- Each small set is coded by a relation on `ω₁` and a subset of `ω₁`. -/
theorem hasInjectionIn_small_codes {V : Set ZFSet.{u}} [TransitiveModel V] :
    HasInjectionIn V (PartitionForcing.Small V) (ZFSet.prod
      (powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V))) (powersetIn V (aleph1In V))) := by
  have h1 := aleph1In_mem (M := V)
  have h11 := prod_mem h1 h1
  have htc := PartitionForcing.definable_tc (V := V)
  have htm : ∀ x ∈ V, tc x ∈ V := fun _ ↦ tc_mem
  have hinj := PartitionForcing.definable_isInjection (V := V)
  have hA := powersetIn_mem h11
  have hB := powersetIn_mem h1
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (P := PartitionForcing.Code V) small_mem
    (prod_mem hA hB) (by unfold Code; zfdef [htc, htm, hinj]) (fun x hx ↦ by
      obtain ⟨e, he, hei⟩ := small_size hx
      have hxV := TransitiveModel.trans small_mem hx
      have htx := tc_mem hxV
      have hr : ZFSet.pairSep (fun ξ η ↦ ∃ y ∈ tc x, ∃ z ∈ y, ZFSet.pair z ξ ∈ e ∧
          ZFSet.pair y η ∈ e) (aleph1In V) (aleph1In V) ∈ V := pairSep_mem (by zfdef) h1 h1
      have hm : ZFSet.sep (fun ξ ↦ ∃ y ∈ x, ZFSet.pair y ξ ∈ e) (aleph1In V) ∈ V :=
        sep_mem_of_definable (by zfdef) h1
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn h11).mpr ⟨hr, ?_⟩,
        (mem_powersetIn h1).mpr ⟨hm, ZFSet.sep_subset⟩⟩, e, he, hei, _, hr, _, hm, rfl, ?_, ?_⟩
      · intro z hz
        obtain ⟨ξ, hξ, η, hη, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩
      · intro ξ hξ η hη
        rw [ZFSet.mem_pairSep]
        constructor
        · rintro ⟨_, -, _, -, h, h'⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
          exact h'
        · exact fun h ↦ ⟨ξ, hξ, η, hη, rfl, h⟩
      · exact fun ξ hξ ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hξ, h⟩⟩)
  refine ⟨F, hF, hFf, fun x hx x' hx' c hc h h' ↦ ?_⟩
  have hn := isFunction_of_isFunc hFf
  have hs := hFs x hx
  have hs' := hFs x' hx'
  rw [apply_eq_of_mem hn h] at hs
  rw [apply_eq_of_mem hn h'] at hs'
  exact ZFSet.ext fun _ ↦ ⟨fun h ↦ hs.subset hs' h, fun h ↦ hs'.subset hs h⟩

/-- The set `ω₁` is small. -/
theorem aleph1_small {V : Set ZFSet.{u}} [TransitiveModel V] :
    aleph1In V ∈ PartitionForcing.Small V :=
  ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In aleph1In_mem_aleph2In

/-- Products of small sets are small. -/
theorem small_prod {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (ha : a ∈ PartitionForcing.Small V) (hb : b ∈ PartitionForcing.Small V) :
    ZFSet.prod a b ∈ PartitionForcing.Small V :=
  prod_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 ha hb

/-- Small sets have at most `ℵ₁` elements. -/
theorem small_card_le {V : Set ZFSet.{u}} [TransitiveModel V] {a : ZFSet.{u}}
    (ha : a ∈ PartitionForcing.Small V) :
    HasInjectionIn V a (aleph1In V) := by
  have haV := TransitiveModel.trans small_mem ha
  exact hasInjectionIn_trans haV (tc_mem haV) aleph1In_mem
    (hasInjectionIn_of_subset haV (subset_tc a)) (small_size ha)

variable {M : CTM.{u}} (P : ForcingPoset M.carrier)

/-- Functions on a small set whose values are antichains are small. -/
theorem funsIn_antichains_small (hcc : HasAleph2CC M.carrier P)
    (hs : P.P ⊆ PartitionForcing.Small M.carrier) {a : ZFSet.{u}}
    (ha : a ∈ PartitionForcing.Small M.carrier) :
    funsIn M.carrier a (antichainsIn M.carrier P) ⊆ PartitionForcing.Small M.carrier := by
  intro f hf
  have hA := antichainsIn_mem P
  have haM := TransitiveModel.trans small_mem ha
  obtain ⟨hfM, hff⟩ := (mem_funsIn haM hA).mp hf
  have hv {A} (h : A ∈ antichainsIn M.carrier P) : A ∈ PartitionForcing.Small M.carrier := by
    obtain ⟨h1, h2⟩ := (mem_antichainsIn P).mp h
    exact small_of_subset h1 (fun p hp ↦ hs (h2.1 hp)) (hcc A h1 h2)
  have hfun := isFunction_of_isFunc hff
  refine small_of_subset hfM (fun z hz ↦ ?_) ?_
  · obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact small_pair (small_trans ha hx) (hv hA)
  · refine hasInjectionIn_trans hfM haM aleph1In_mem ?_ (small_card_le ha)
    refine ⟨ZFSet.pairSep (fun z x ↦ ∃ A ∈ antichainsIn M.carrier P, z = ZFSet.pair x A) f a,
      pairSep_mem (by zfdef) hfM haM, ⟨fun z hz ↦ ?_, fun z hz ↦ ?_⟩, ?_⟩
    · obtain ⟨c, hc, d, hd, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩
    · obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      refine ⟨x, ZFSet.mem_pairSep.mpr ⟨_, hz, x, hx, rfl, A, hA, rfl⟩, fun y hy ↦ ?_⟩
      obtain ⟨_, -, _, -, he, B, -, h⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (ZFSet.pair_inj.mp h).1.symm
    · intro z hz z' hz' x _ h h'
      obtain ⟨_, -, _, -, he, B, -, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨_, -, _, -, he, B', -, h'⟩ := ZFSet.mem_pairSep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      subst h h'
      rw [hfun.2 _ _ _ hz hz']

/-- **The number of small sets in an extension.** -/
theorem hasInjectionIn_small_extend (hcc : HasAleph2CC M.carrier P)
    (hs : P.P ⊆ PartitionForcing.Small M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    HasInjectionIn (M.extend P hG).carrier (PartitionForcing.Small (M.extend P hG).carrier)
      (PartitionForcing.Small M.carrier) := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hS := small_mem (V := M.carrier)
  have hA := antichainsIn_mem P
  have key {a : ZFSet.{u}} (ha : a ∈ PartitionForcing.Small M.carrier) :
      HasInjectionIn (M.extend P hG).carrier
      (powersetIn (M.extend P hG).carrier a) (PartitionForcing.Small M.carrier) := by
    have haM := TransitiveModel.trans hS ha
    have hF := funsIn_mem haM hA
    exact hasInjectionIn_trans (powersetIn_mem (hsub haM)) (hsub hF) (hsub hS)
      (ccc_powersetIn_injects_funsIn_antichains M P hG haM)
      (hasInjectionIn_of_subset (hsub hF) (funsIn_antichains_small P hcc hs ha))
  have ho := aleph1_small (V := M.carrier)
  have hoM := aleph1In_mem (M := M.carrier)
  have hp1 := powersetIn_mem (hsub (prod_mem hoM hoM))
  have hp2 := powersetIn_mem (hsub hoM)
  have h := hasInjectionIn_small_codes (V := (M.extend P hG).carrier)
  rw [h1] at h
  have hSS := hsub (prod_mem hS hS)
  refine hasInjectionIn_trans small_mem (prod_mem hp1 hp2) (hsub hS) h
    (hasInjectionIn_trans (prod_mem hp1 hp2) hSS (hsub hS)
      (hasInjectionIn_prod_map hp1 hp2 (hsub hS) (hsub hS) (key (small_prod ho ho)) (key ho))
        (hasInjectionIn_of_subset hSS fun z hz ↦ ?_))
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
  exact small_pair ha hb

end TopologyByExample.Forcing.SpacePromise
