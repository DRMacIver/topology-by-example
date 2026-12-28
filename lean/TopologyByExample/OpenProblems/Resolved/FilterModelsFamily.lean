/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsPoset
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Uncountable almost disjoint families are promises

Every uncountable almost disjoint family of infinite sets of a model gives a condition of the
forcing with big families and promises. We also show that a family belongs to each model that
contains an enumeration of its members by a set of pairs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {𝒜 κ R : ZFSet.{u}}

omit [TransitiveModel V] in
/-- Numbers in an unbounded subset of `ω`. -/
theorem infinite_rd {a : ZFSet.{u}} (h : IsInfiniteSubOmega a) : (rd ℕ a).Infinite := by
  refine Set.infinite_of_not_bddAbove fun ⟨m, hm⟩ ↦ ?_
  obtain ⟨n, hn, hmn⟩ := h.2 _ (zfNat_mem_omega m)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (h.1 hn)
  exact absurd (zfNat_mem_iff.mp hmn) (not_lt.mpr (hm (show n ∈ rd ℕ a from hn)))

/-- A finite set of infinite sets that are pairwise almost disjoint does not cover any further
member. -/
theorem wide_fam (h𝒜 : 𝒜 ∈ V) (hc : ¬ IsCountableIn V 𝒜) (hi : ∀ a ∈ 𝒜, IsInfiniteSubOmega a)
    (ht : ∀ a ∈ 𝒜, ∀ b ∈ 𝒜, a = b ∨ Thin a b) : Wide (fam 𝒜) topPre.Z := by
  intro F hF hfin
  obtain ⟨a, ha, haF⟩ : ∃ a ∈ 𝒜, rd ℕ a ∉ F := by
    by_contra! h
    refine hc (isCountableIn_of_isFiniteIn h𝒜 (isFiniteIn_of_finite h𝒜 ?_))
    exact (hfin.image st).subset fun a ha ↦ ⟨_, h a ha, st_rd (hi a ha).1⟩
  have hd : (rd ℕ a ∩ ⋃₀ F).Finite := by
    rw [Set.sUnion_eq_biUnion, Set.inter_iUnion₂]
    refine hfin.biUnion fun B hB ↦ Thin.finite ?_
    rw [st_rd (hi a ha).1]
    refine (ht a ha _ (hF hB)).resolve_left fun h ↦ haF ?_
    rwa [h, rd_st]
  intro k c _ m
  obtain ⟨n, ⟨hn, hn'⟩, hmn⟩ := ((infinite_rd (hi a ha)).sdiff hd).exists_gt m
  refine ⟨{n}, ⟨Finset.singleton_nonempty n, ?_⟩, Finset.singleton_nonempty n, ?_, c n, ?_⟩
  · simpa using fun B hB h ↦ hn' ⟨hn, B, hB, h⟩
  · simpa using hmn.le
  · simp

/-- **Families as promises.** An uncountable almost disjoint family of infinite sets, together
with the family of all nonempty finite sets, is a condition. -/
theorem code'_mem_conds_of_family (h𝒜 : 𝒜 ∈ V) (hc : ¬ IsCountableIn V 𝒜)
    (hi : ∀ a ∈ 𝒜, IsInfiniteSubOmega a) (ht : ∀ a ∈ 𝒜, ∀ b ∈ 𝒜, a = b ∨ Thin a b) :
    code' topPre 𝒜 ∈ conds V :=
  code'_mem_conds.mpr ⟨⟨realP_top, rows_of_thin h𝒜 (fun a ha ↦ (hi a ha).1) ht,
    wide_fam h𝒜 hc hi ht, fun _ h ↦ h⟩, ∅, cond_top⟩

/-- The set `a` is the row with index `i`, and this row is not empty. -/
private def Row (R i a : ZFSet.{u}) : Prop :=
  (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ R) ∧
    ∀ n ∈ ZFSet.omega.{u}, n ∈ a ↔ ZFSet.pair i n ∈ R

/-- A family of subsets of `ω` belongs to a model if its members are the nonempty rows of a set of
pairs in the model. -/
private theorem mem_of_rows (hκ : κ ∈ V) (hR : R ∈ V) (hs : ∀ a ∈ 𝒜, a ⊆ ZFSet.omega)
    (h1 : ∀ a ∈ 𝒜, ∃ i ∈ κ, Row R i a)
    (h2 : ∀ i ∈ κ, (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ R) → ∃ a ∈ 𝒜, Row R i a) :
    𝒜 ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have he {i a b : ZFSet.{u}} (ha : a ⊆ ZFSet.omega) (hb : b ⊆ ZFSet.omega) (h : Row R i a)
      (h' : Row R i b) : a = b :=
    ZFSet.ext fun n ↦ ⟨fun hn ↦ (h'.2 n (ha hn)).mpr ((h.2 n (ha hn)).mp hn),
      fun hn ↦ (h.2 n (hb hn)).mpr ((h'.2 n (hb hn)).mp hn)⟩
  have hm : ZFSet.sep (fun a ↦ ∃ i ∈ κ, Row R i a) (powersetIn V ZFSet.omega) ∈ V := by
    unfold Row
    exact sep_mem_of_definable (by zfdef) (powersetIn_mem hw)
  convert hm using 1
  ext a
  rw [ZFSet.mem_sep, mem_powersetIn hw]
  constructor
  · intro ha
    obtain ⟨i, hi, h⟩ := h1 a ha
    refine ⟨⟨?_, hs a ha⟩, i, hi, h⟩
    have hr : ZFSet.sep (fun n ↦ ZFSet.pair i n ∈ R) ZFSet.omega ∈ V := by
      have hiV := trans hκ hi
      exact sep_mem_of_definable (by zfdef) hw
    exact he (hs a ha) ZFSet.sep_subset h ⟨h.1, fun n hn ↦ ZFSet.mem_sep.trans
      (and_iff_right hn)⟩ ▸ hr
  · rintro ⟨⟨-, ha⟩, i, hi, h⟩
    obtain ⟨b, hb, h'⟩ := h2 i hi h.1
    exact he ha (hs b hb) h h' ▸ hb

/-- A family of nonempty subsets of `ω` injected into `κ` is coded by a set `R` of pairs. Each
model that contains `κ` and `R` contains the family. -/
theorem exists_code {W : Set ZFSet.{u}} [TransitiveModel W] (hκ : κ ∈ W) (h𝒜 : 𝒜 ∈ W)
    (hj : HasInjectionIn W 𝒜 κ) (hi : ∀ a ∈ 𝒜, IsInfiniteSubOmega a) :
    ∃ R ∈ W, R ⊆ ZFSet.prod κ ZFSet.omega ∧
      ∀ N : Set ZFSet.{u}, ∀ [TransitiveModel N], κ ∈ N → R ∈ N → 𝒜 ∈ N := by
  obtain ⟨f, hf, hfun, hinj⟩ := hj
  let R := ZFSet.pairSep (fun i n ↦ ∃ a ∈ 𝒜, ZFSet.pair a i ∈ f ∧ n ∈ a) κ ZFSet.omega.{u}
  have hR : R ∈ W := pairSep_mem (by zfdef) hκ omega_mem
  have hm {i n} (hi : i ∈ κ) (hn : n ∈ ZFSet.omega.{u}) :
      ZFSet.pair i n ∈ R ↔ ∃ a ∈ 𝒜, ZFSet.pair a i ∈ f ∧ n ∈ a := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, -, _, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ⟨i, hi, n, hn, rfl, h⟩
  have key {i a} (hiκ : i ∈ κ) (ha : a ∈ 𝒜) (h : ZFSet.pair a i ∈ f) : Row R i a := by
    have hr (n) (hn : n ∈ ZFSet.omega.{u}) : n ∈ a ↔ ZFSet.pair i n ∈ R := by
      rw [hm hiκ hn]
      refine ⟨fun hna ↦ ⟨a, ha, h, hna⟩, fun ⟨b, hb, hbi, hnb⟩ ↦ ?_⟩
      exact hinj a ha b hb i hiκ h hbi ▸ hnb
    obtain ⟨n, hn, -⟩ := (hi a ha).2 _ (zfNat_mem_omega 0)
    exact ⟨⟨n, (hi a ha).1 hn, (hr n ((hi a ha).1 hn)).mp hn⟩, hr⟩
  refine ⟨R, hR, fun x hx ↦ ?_, fun N _ hκN hRN ↦ mem_of_rows hκN hRN (fun a ha ↦ (hi a ha).1)
    (fun a ha ↦ ?_) fun i hi ⟨n, hn, h⟩ ↦ ?_⟩
  · obtain ⟨i, hi, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
  · obtain ⟨i, h, -⟩ := hfun.2 a ha
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hfun.1 h)).2, key (ZFSet.pair_mem_prod.mp (hfun.1 h)).2
      ha h⟩
  · obtain ⟨a, ha, h, -⟩ := (hm hi hn).mp h
    exact ⟨a, ha, key hi ha h⟩

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
