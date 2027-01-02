/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rows.Swap
public import TopologyByExample.Forcing.Cardinals.InfiniteSubsets

/-!
# Finite supports prevent countable choice

The support bound alone gives the obstruction. The conditions can be
finite partial functions or can have much larger domains, and the rows
can index subsets of an arbitrary set of columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Symmetric.RowForcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {G : Set ZFSet.{u}}
  {D f B : ZFSet.{u}} {R : RowForcing M}

/-- A finite support for every symmetric name suffices. -/
@[expose] def FiniteSupports (R : RowForcing M) : Prop :=
  ∀ a ∈ R.system.basis.sets, {t | t ∈ a}.Finite

theorem finiteSupports_of_finite (h : R.supports = .finite M) : R.FiniteSupports := by
  intro a ha
  obtain ⟨-, -, ht⟩ := (R.supports.mem_subsets R.names_mem).mp ha
  rw [h] at ht
  exact IsFiniteIn.finite ht

namespace FiniteSupports

variable (h : R.FiniteSupports) (hM : M.Countable) (hG : IsGeneric R.poset G)

include h hM hG

theorem hits_finite (hf : f ∈ R.system.extension G) (hg : IsFunction f) :
    {y | y ∈ R.family G ∧ ∃ x ∈ M, ZFSet.pair x y ∈ f}.Finite := by
  obtain ⟨a, ha, hs⟩ := R.hits_supported hM hG hf hg
  refine ((h a ha).image (val G)).subset fun y hy ↦ ?_
  obtain ⟨x, hx, he⟩ := hy.2
  obtain ⟨i, hi, rfl⟩ := R.mem_family.mp hy.1
  exact ⟨R.row i, hs i hi x hx he, rfl⟩

theorem range_finite (hd : D ∈ M) (hf : f ∈ R.system.extension G)
    (hfn : ZFSet.IsFunc D (R.family G) f) : {y | y ∈ ran f}.Finite := by
  refine (h.hits_finite hM hG hf (isFunction_of_isFunc hfn)).subset fun y hy ↦ ?_
  obtain ⟨x, hx⟩ := mem_ran.mp hy
  obtain ⟨hxd, hyr⟩ := ZFSet.pair_mem_prod.mp (hfn.1 hx)
  exact ⟨hyr, x, trans hd hxd, hx⟩

theorem countable_finite (hb : B ∈ R.system.extension G) (hs : B ⊆ R.family G)
    (hc : IsCountableIn (R.system.extension G) B) : {y | y ∈ B}.Finite := by
  let inst := R.system.model hG
  rcases (isCountableIn_iff_empty_or_surj hb).mp hc with rfl | ⟨f, hf, hfn, hon⟩
  · simp
  refine (h.range_finite hM hG omega_mem hf (isFunc_mono hfn hs)).subset fun y hy ↦ ?_
  obtain ⟨n, _, he⟩ := hon y hy
  exact mem_ran.mpr ⟨n, he⟩

theorem not_countableChoice : ¬ CountableChoiceIn (R.system.extension G) := by
  let inst := R.system.model hG
  intro hc
  have hr := R.family_mem hG
  have hi : ¬ IsFiniteIn (R.system.extension G) (R.family G) :=
    fun hf ↦ R.not_wellOrderable hM hG ((isCountableIn_of_isFiniteIn hr hf).wellOrderable hr)
  obtain ⟨B, hb, hs, ht, hn⟩ := hc.infinite_subset hr hi
  exact hn (isFiniteIn_of_finite hb (h.countable_finite hM hG hb hs ht))

end FiniteSupports

end TopologyByExample.Forcing.Symmetric.RowForcing
