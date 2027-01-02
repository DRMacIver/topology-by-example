/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rows.Permute
public import TopologyByExample.Forcing.Symmetric.Values
import TopologyByExample.Forcing.Extension.Model

/-!
# Moving a row outside a support

Swapping with a fresh coordinate fixes the support and preserves
compatibility with the starting condition. The permutation acts on the
canonical names themselves, so it is available before interpreting them
in a generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.RowForcing

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {G : Set ZFSet.{u}}
  {i j n p : ZFSet.{u}}
  {a : ZFSet.{u}} (R : RowForcing M)

/-- The order automorphism arising from a row swap acts on the names by that swap. -/
theorem swap_row {π : PosetAutomorphism R.poset}
    (hs : ∀ p ∈ R.poset.P, apply π.fn p = permute i j p)
    {k : ZFSet.{u}} (hk : k ∈ R.I) :
    π.autName (R.row k) = R.row (exchange i j k) := by
  have he (n : ZFSet.{u}) (hn : n ∈ R.J) :
      π.autName (check R.poset.one n) = check R.poset.one n ∧
      apply π.fn (bit k n) = bit (exchange i j k) n :=
    ⟨π.autName_check n, (hs _ (R.bit_mem hk hn)).trans (permute_bit i j k n)⟩
  ext z
  rw [π.mem_autName, R.mem_row]
  constructor
  · rintro ⟨t, q, h, _, rfl⟩
    obtain ⟨n, hn, heq⟩ := R.mem_row.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨n, hn, congrArg₂ ZFSet.pair (he n hn).1 (he n hn).2⟩
  · rintro ⟨n, hn, rfl⟩
    exact ⟨_, _, R.mem_row.mpr ⟨n, hn, rfl⟩, R.bit_mem hk hn,
      (congrArg₂ ZFSet.pair (he n hn).1 (he n hn).2).symm⟩

theorem swap_preserves {π : PosetAutomorphism R.poset}
    (hs : ∀ p ∈ R.poset.P, apply π.fn p = permute i j p)
    (hi : i ∈ R.I) (hj : j ∈ R.I) : R.system.Preserves π := by
  constructor
  · intro x hx
    obtain ⟨k, hk, rfl⟩ := R.mem_names.mp hx
    exact R.mem_names.mpr ⟨_, exchange_mem hi hj hk, R.swap_row hs hk⟩
  · intro x hx
    obtain ⟨k, hk, rfl⟩ := R.mem_names.mp hx
    have hl := exchange_mem hi hj hk
    refine ⟨_, R.mem_names.mpr ⟨_, hl, rfl⟩, ?_⟩
    rw [R.swap_row hs hl, exchange_twice]

/-- The index set of the support is small in the ground. -/
theorem small_indices (hG : IsGeneric R.poset G) (ha : a ∈ R.system.basis.sets) :
    let D := ZFSet.sep (fun k ↦ R.row k ∈ a) R.I
    D ∈ M ∧ R.supports.small D := by
  intro D
  obtain ⟨ha, _, hc⟩ := (R.supports.mem_subsets R.names_mem).mp ha
  have h₁ := R.poset.one_mem
  have hJ := R.cols_mem
  have hd : D ∈ M := sep_mem_of_definable (by unfold row bit; zfdef) R.rows_mem
  refine ⟨hd, R.supports.transfer hd ha hc (R := fun k t ↦ t = R.row k)
    (by unfold row bit; zfdef) (fun k hk ↦ ⟨_, (ZFSet.mem_sep.mp hk).2, rfl⟩) ?_⟩
  intro k hk l hl t _ h k'
  exact R.row_inj hG (ZFSet.mem_sep.mp hk).1 (ZFSet.mem_sep.mp hl).1 (h.symm.trans k')

/-- Avoid both the rows of a condition and those in a support. -/
theorem fresh (hG : IsGeneric R.poset G) (ha : a ∈ R.system.basis.sets)
    (hp : p ∈ R.poset.P) (hi : i ∈ R.I) :
    ∃ j ∈ R.I, i ≠ j ∧ R.row j ∉ a ∧ j ∉ dom (dom p) := by
  obtain ⟨hm, _, _, hc⟩ := R.mem_iff.mp hp
  obtain ⟨hd, hds⟩ := R.small_indices hG ha
  have he := dom_mem (dom_mem hm)
  have hi' := trans R.rows_mem hi
  obtain ⟨j, hj, h, hnew⟩ := R.unused (insert_mem hi' hd) he
    (R.supports.insert hi' hd hds) (R.conditions.dom (dom_mem hm) hc)
  rw [ZFSet.mem_insert_iff, ZFSet.mem_sep] at h
  exact ⟨j, hj, fun e ↦ h (.inl e.symm), fun m ↦ h (.inr ⟨hj, m⟩), hnew⟩

/-- Every unsupported row can be moved without losing compatibility. -/
theorem move_row (hG : IsGeneric R.poset G) (ha : a ∈ R.system.basis.sets)
    (hi : i ∈ R.I) (hia : R.row i ∉ a) (hp : p ∈ R.poset.P) :
    ∃ π : PosetAutomorphism R.poset, R.system.Preserves π ∧ System.Fixes π a ∧
      R.poset.Compat (apply π.fn p) p ∧
      ∀ K, IsGeneric R.poset K → val K (π.autName (R.row i)) ≠ val K (R.row i) := by
  obtain ⟨j, hj, hne, hja, hnew⟩ := R.fresh hG ha hp hi
  obtain ⟨π, hs⟩ := R.exists_swap hi hj
  refine ⟨π, R.swap_preserves hs hi hj, ?_, ?_, ?_⟩
  · intro t ht
    obtain ⟨k, hk, rfl⟩ := R.mem_names.mp (R.system.basis.subset ha ht)
    have hki : k ≠ i := fun h ↦ hia (h ▸ ht)
    have hkj : k ≠ j := fun h ↦ hja (h ▸ ht)
    rw [R.swap_row hs hk]
    simp [exchange, hki, hkj]
  · rw [hs p hp]
    exact R.swap_compat hi hj hp hnew
  · intro K hk
    rw [R.swap_row hs hi, exchange_left]
    exact R.row_ne hk hj hi hne.symm

/-- A symmetric function evaluated at ground arguments hits only rows
whose canonical names already belong to one support of the function. -/
theorem hits_supported {f : ZFSet.{u}} (hM : M.Countable) (hG : IsGeneric R.poset G)
    (hf : f ∈ R.system.extension G) (hg : IsFunction f) :
    ∃ a ∈ R.system.basis.sets, ∀ i ∈ R.I, ∀ x ∈ M,
      ZFSet.pair x (val G (R.row i)) ∈ f → R.row i ∈ a := by
  obtain ⟨τ, ht, rfl⟩ := System.mem_extension.mp hf
  obtain ⟨a, ha, hs⟩ := ht.supported
  refine ⟨a, ha, fun i hi x hx he ↦ ?_⟩
  by_contra hia
  obtain ⟨p, hp, hu⟩ := ht.agree_at_ground hM hG hx (R.row_hs hi) hg he
  obtain ⟨π, hπ, hfix, hc, hne⟩ := R.move_row hG ha hi hia (hG.subset hp)
  obtain ⟨K, hk, heq⟩ := hu π hπ (hs π hπ hfix) hc
  exact hne K hk heq

/-- No ordinal enumerates the family in the symmetric extension. -/
theorem not_wellOrderable (hM : M.Countable) (hG : IsGeneric R.poset G) :
    ¬ WellOrderableIn (R.system.extension G) (R.family G) := by
  rintro ⟨α, hα, ho, f, hf, hfn, hon⟩
  have hm := (isOrdinal_mem_genericExtension_iff hG ho).mp (R.system.subset_generic G hα)
  obtain ⟨a, ha, h⟩ := R.hits_supported hM hG hf (isFunction_of_isFunc hfn)
  obtain ⟨hd, hc⟩ := R.small_indices hG ha
  refine R.many (R.supports.of_subset R.rows_mem hd (fun i hi ↦ ?_) hc)
  obtain ⟨x, hx, he⟩ := hon _ (R.mem_family.mpr ⟨i, hi, rfl⟩)
  exact ZFSet.mem_sep.mpr ⟨hi, h i hi x (trans hm hx) he⟩

theorem no_choice (hM : M.Countable) (hG : IsGeneric R.poset G) :
    ¬ ChoiceIn (R.system.extension G) :=
  fun hc ↦ R.not_wellOrderable hM hG (hc (R.family_mem hG))

end TopologyByExample.Forcing.Symmetric.RowForcing
