/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Cost
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Finite readings on the words

At a word of length n allow any subset of n. The same countable set of possible values
works for all words, and the width indexed by a word's rate plus one gives the bound
required for a prediction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PartitionPromise

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {A H R s t x X γ n : ZFSet.{u}}

/-- The pool at a word consists of all subsets of its domain. -/
@[expose] noncomputable def pools (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) :=
  ZFSet.pairSep (fun t x ↦ x ⊆ dom t) (finSeqs A) (finSubsetsIn V ZFSet.omega)

theorem pools_mem (hA : A ∈ V) : pools V A ∈ V :=
  pairSep_mem (by zfdef) (finSeqs_mem_of_mem hA) (finSubsetsIn_mem omega_mem)

theorem mem_pool : ZFSet.pair t x ∈ pools V A ↔ t ∈ finSeqs A ∧ x ⊆ dom t := by
  constructor
  · intro h
    obtain ⟨a, ha, y, _, e, hs⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨ha, hs⟩
  rintro ⟨ht, hx⟩
  have hd := dom_seq ht
  obtain ⟨l, hl⟩ := mem_omega_iff.mp hd
  have hx' := (mem_finSubsetsIn_iff (M := V) omega_mem).mpr
    (show x ⊆ ZFSet.omega ∧ {z | z ∈ x}.Finite from
      ⟨fun y hy ↦ isOrdinal_omega.isTransitive _ hd (hx hy),
        (finite_zfNat l).subset fun y hy ↦ hl ▸ hx hy⟩)
  exact ZFSet.mem_pairSep.mpr ⟨t, ht, x, hx', rfl, hx⟩

theorem pool_finite (V : Set ZFSet.{u}) [TransitiveModel V] (A t : ZFSet.{u}) :
    {x | ZFSet.pair t x ∈ pools V A}.Finite := by
  by_cases ht : t ∈ finSeqs A
  · obtain ⟨l, hl⟩ := mem_omega_iff.mp (dom_seq ht)
    have hi : Function.Injective fun y : ZFSet.{u} ↦ {x | x ∈ y} :=
      fun _ _ e ↦ ZFSet.ext (Set.ext_iff.mp e)
    exact ((finite_zfNat l).powerset.preimage hi.injOn).subset fun y hy z hz ↦
      hl ▸ (mem_pool.mp hy).2 hz
  simp [mem_pool, ht]

/-- Use maximal rates and the pools of finite readings to apply the guide theorem. -/
theorem growth_of_rates (hA : A ∈ V) (hne : ∃ a, a ∈ A)
    (hf : ZFSet.IsFunc A (omegaFunsIn V) H) (hr : R ∈ omegaFunsIn V)
    (hg : γ ∈ V) (hγ : ZFSet.IsFunc (finSeqs A) ZFSet.omega γ)
    (hm : ∀ t ∈ finSeqs A, Maximal H R t (apply γ t)) :
    Growth V A (finSubsetsIn V ZFSet.omega) γ (pools V A) := by
  refine ⟨hA, finSubsetsIn_mem omega_mem, hg, hγ, ?_, ?_, pools_mem hA, pool_finite V A⟩
  · intro s t a b hst ha hb
    have hs := (ZFSet.pair_mem_prod.mp (hγ.1 ha)).1
    have ht := (ZFSet.pair_mem_prod.mp (hγ.1 hb)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hγ) ha,
      ← apply_eq_of_mem (isFunction_of_isFunc hγ) hb]
    exact rate_mono hγ hm hs ht hst
  intro s hs n hn
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨t, ht, hst, hd⟩ := exists_delay hf hr hne hs (j + 1)
  exact ⟨t, ht, hst, _, pair_apply_mem_of_isFunc hγ ht,
    (hm t ht).2 _ (zfNat_mem_omega _) hd (ZFSet.mem_insert _ _)⟩

/-- A width indexed by the successor of the rate gives exactly the predicted bound. -/
theorem few_of_width {D Λ : ZFSet.{u}} (h : Growth V A D γ Λ)
    (ht : t ∈ finSeqs A) (hw : ZFSet.pair (insert (apply γ t) (apply γ t))
      (ZFSet.pair t X) ∈ widthSet V A D γ Λ) : Few V X (apply γ t) := by
  obtain ⟨-, j, -, t', -, X', _, e, _, c, _, hc, hi⟩ := ZFSet.mem_sep.mp hw
  obtain ⟨rfl, e'⟩ := ZFSet.pair_inj.mp e
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
  obtain rfl := h.unique (pair_apply_mem_of_isFunc h.func ht) hc
  exact hi

/-- Singleton readings in any extension are uniformly narrow. -/
theorem reading_width (h : Growth V A (finSubsetsIn V ZFSet.omega) γ (pools V A))
    {Φ : ZFSet.{u}} (hr : Reading W A Φ) (ht : t ∈ finSeqs A) :
    ZFSet.pair (zfNat 0) (ZFSet.pair t (apply Φ t)) ∈
      widthSet V A (finSubsetsIn V ZFSet.omega) γ (pools V A) := by
  obtain ⟨x, _, hx, he⟩ := hr.2 t ht
  obtain ⟨c, hc⟩ := h.value ht
  have hp : ZFSet.pair t x ∈ pools V A := mem_pool.mpr ⟨ht, hx⟩
  have hX := (ZFSet.pair_mem_prod.mp (show ZFSet.pair t x ∈
      ZFSet.prod (finSeqs A) (finSubsetsIn V ZFSet.omega) from by
    obtain ⟨a, ha, y, hy, e, -⟩ := ZFSet.mem_pairSep.mp hp
    exact e.symm ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hy⟩)).2
  rw [he, h.mem_widthSet hc]
  refine ⟨fun y hy ↦ (ZFSet.mem_singleton.mp hy).symm ▸ hX,
    fun y hy ↦ (ZFSet.mem_singleton.mp hy).symm ▸ hp, ?_⟩
  simp [size]

end TopologyByExample.Forcing.FanIteration
