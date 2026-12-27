/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.CoherentTree.Thin
public import TopologyByExample.Forcing.Preservation.ProductCCC
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Names.Pools
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# The chain condition for products and extensions

Let `T` be a ccc poset. The product of a poset `Q` with `T` is ccc if and only if `Q` has no
uncountable antichain in any extension by a generic filter for `T`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : CTM.{u}} {Q T : ForcingPoset M.carrier}

/-- If `Q` has no uncountable antichain in the extensions by the ccc poset `T`, then the product
of the two is ccc. -/
theorem prod_hasCCC_of_thinIn (hT : HasCCC M.carrier T)
    (h : ∀ H (hH : IsGeneric T H), ThinIn (M.extend T hH).carrier Q) :
    HasCCC M.carrier (prodPoset Q T) := by
  intro A hA hanti
  by_contra hu
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  have h1 := aleph1In_mem (M := M.carrier)
  have hfn := isFunction_of_isFunc hfi.1
  let S (ξ t : ZFSet.{u}) := ∃ q ∈ Q.P, ∃ a ∈ A, a = ZFSet.pair q t ∧ ZFSet.pair ξ a ∈ f
  have hS : Definable2 M.carrier S := ((Delta0Pred.bex_const trans Q.P_mem
    (Delta0Pred.bex_const trans hA ((Delta0Pred.isPair trans nonempty 1 3 0).and
      (Delta0Pred.pair_mem_const trans nonempty hf 2 0)))).toDefinable).of_iff fun _ _ ↦ Iff.rfl
  have hg (ξ t) : ZFSet.pair ξ t ∈ ZFSet.pairSep S (aleph1In M.carrier) T.P ↔
      ξ ∈ aleph1In M.carrier ∧ t ∈ T.P ∧ S ξ t := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨_, ha, _, hb, rfl, h⟩⟩
  refine fsIter_prod_succ_contra M T hT (pairSep_mem hS h1 T.P_mem) (fun ξ hξ ↦ ?_)
    fun H hH ↦ ?_
  · obtain ⟨a, ha, -⟩ := hfi.1.2 ξ hξ
    have haA := (ZFSet.pair_mem_prod.mp (hfi.1.1 ha)).2
    obtain ⟨q, hq, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 haA)
    exact ⟨t, ht, (hg ξ t).mpr ⟨hξ, ht, q, hq, _, haA, rfl, ha⟩⟩
  let K := (M.extend T hH).carrier
  have hMK : M.carrier ⊆ K := subset_genericExtension _ hH.one_mem
  have h1K : aleph1In K = aleph1In M.carrier := ccc_aleph1In_eq M T hT hH
  have hHK : genericSet T H ∈ K := genericSet_mem_genericExtension _ hH.toIsFilter
  have hHm {t} : t ∈ genericSet T H ↔ t ∈ H := mem_genericSet hH.subset
  let W (ξ q : ZFSet.{u}) := ∃ t ∈ genericSet T H, ∃ a ∈ A, a = ZFSet.pair q t ∧ ZFSet.pair ξ a ∈ f
  have hW : Definable2 K W := ((Delta0Pred.bex_const trans hHK
    (Delta0Pred.bex_const trans (hMK hA) ((Delta0Pred.isPair trans nonempty 3 1 0).and
      (Delta0Pred.pair_mem_const trans nonempty (hMK hf) 2 0)))).toDefinable).of_iff
        fun _ _ ↦ Iff.rfl
  let I := ZFSet.sep (fun ξ ↦ ∃ q ∈ Q.P, W ξ q) (aleph1In M.carrier)
  let B := ZFSet.sep (fun q ↦ ∃ ξ ∈ aleph1In M.carrier, W ξ q) Q.P
  have hI : I ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans (hMK Q.P_mem)
    (hW.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) (hMK h1)
  have hB : B ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans (hMK h1)
    (hW.reindex (fun | 0 => 0 | _ => 1))).of_iff fun _ _ ↦ Iff.rfl) (hMK Q.P_mem)
  -- compatible first coordinates give equal indices
  have key {ξ η q q'} (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) (hq : W ξ q)
      (hq' : W η q') (hc : Q.Compat q q') : ξ = η := by
    obtain ⟨t, ht, a, ha, rfl, hξa⟩ := hq
    obtain ⟨t', ht', a', ha', rfl, hηa⟩ := hq'
    have hp := ZFSet.pair_mem_prod.mp (hanti.1 ha)
    have hp' := ZFSet.pair_mem_prod.mp (hanti.1 ha')
    have he : ZFSet.pair q t = ZFSet.pair q' t' := by
      by_contra hne
      exact hanti.2 _ ha _ ha' hne ((prodPoset_compat_iff hp.1 hp.2 hp'.1 hp'.2).mpr
        ⟨hc, hH.compat (hHm.mp ht) (hHm.mp ht')⟩)
    exact hfi.2 ξ hξ η hη _ ha hξa (he ▸ hηa)
  have hr {q} (hq : q ∈ Q.P) : Q.Compat q q := ⟨q, hq, Q.le_refl q hq, Q.le_refl q hq⟩
  have hBc : IsCountableIn K B := h H hH B hB ZFSet.sep_subset fun p hp q hq hne hc ↦ hne (by
    obtain ⟨-, ξ, hξ, hp⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, η, hη, hq⟩ := ZFSet.mem_sep.mp hq
    obtain rfl := key hξ hη hp hq hc
    obtain ⟨t, -, a, -, rfl, h⟩ := hp
    obtain ⟨t', -, a', -, rfl, h'⟩ := hq
    exact (ZFSet.pair_inj.mp (hfn.2 _ _ _ h h')).1)
  have hIc : IsCountableIn K I := SouslinPair.countable_of_relation hI hB hBc hW
    (fun ξ hξ ↦ by
      obtain ⟨hξ, q, hq, h⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, ξ, hξ, h⟩, h⟩)
    fun ξ hξ η hη q hq h h' ↦ key (ZFSet.mem_sep.mp hξ).1 (ZFSet.mem_sep.mp hη).1 h h'
      (hr (ZFSet.mem_sep.mp hq).1)
  obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hI (h1K.symm ▸ ZFSet.sep_subset) hIc
  refine ⟨γ, h1K ▸ hγ, fun ξ hξ hγξ t ht hξt htH ↦ ?_⟩
  obtain ⟨-, -, q, hq, a, ha, he, haf⟩ := (hg ξ t).mp hξt
  exact ZFSet.mem_asymm hγξ (hb ξ (ZFSet.mem_sep.mpr ⟨hξ, q, hq, t, hHm.mpr htH, a, ha, he, haf⟩))

end TopologyByExample.Forcing
