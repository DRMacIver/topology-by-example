/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceForest.DomOrder
public import TopologyByExample.Forcing.TraceForest.Lift
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Combinatorics.Club

/-!
# Choosing a dominating function in the extension

The union of the conditions in the generic filter has a value at every
countable ordinal and eventually stays above each ground function.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

namespace Dom

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {p z a f : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In V

private theorem add (hp : p ∈ (poset V).P) (hz : z ∈ records V) :
    insert z p ∈ (poset V).P := by
  obtain ⟨hm, hs, hc⟩ := mem.mp hp
  have hzm := trans records_mem hz
  exact mem.mpr ⟨insert_mem hzm hm, fun _ h ↦
    (ZFSet.mem_insert_iff.mp h).elim (fun e ↦ e.symm ▸ hz) (fun h ↦ hs h),
    isCountableIn_insert hzm hm hc⟩

private theorem suggest (hg : IsGeneric (poset V) G) (ha : a ∈ W) :
    ∃ p ∈ G, ∃ b ∈ W, ZFSet.pair a b ∈ p := by
  have hw : W ∈ V := aleph1In_mem
  have hF := funsIn_mem hw hw
  have ham := trans hw ha
  refine hg.meets_of_refinements (by zfdef) fun p hp ↦ ?_
  have hp' := hg.subset hp
  obtain ⟨hm, -, hc⟩ := mem.mp hp'
  obtain ⟨b, hb, h⟩ := exists_countable_bound hm hc
    (R := fun z x ↦ ∀ f ∈ funsIn V W W, z = ZFSet.pair W f → ZFSet.pair a x ∈ f)
    (by zfdef) fun z _ ↦ by
      by_cases he : ∃ f ∈ funsIn V W W, z = ZFSet.pair W f
      · obtain ⟨f, hf, rfl⟩ := he
        have hf' := ((mem_funsIn hw hw).mp hf).2
        exact ⟨_, apply_mem_codomain hf' ha, fun g _ e ↦
          (ZFSet.pair_inj.mp e).2 ▸ pair_apply_mem_of_isFunc hf' ha⟩
      exact ⟨a, ha, fun f hf heq ↦ (he ⟨_, hf, heq⟩).elim⟩
  have hq := add hp' (z := ZFSet.pair a b)
    (ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)))
  refine ⟨_, hq, le.mpr ⟨hq, hp', fun _ h ↦ ZFSet.mem_insert_of_mem _ h, ?_⟩, b, hb,
    ZFSet.mem_insert _ _⟩
  intro a' _ b' _ hz hn f hf hf' y _ hy
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((ZFSet.mem_insert_iff.mp hz).resolve_right hn)
  obtain ⟨x, hx, hx'⟩ := h _ hf'
  have hff := isFunction_of_isFunc ((mem_funsIn hw hw).mp hf).2
  rwa [← apply_eq_of_mem hff hy, apply_eq_of_mem hff (hx' f hf rfl)]

private theorem commit (hg : IsGeneric (poset V) G) (hf : f ∈ funsIn V W W) :
    ∃ p ∈ G, ZFSet.pair W f ∈ p := by
  have hw : W ∈ V := aleph1In_mem
  have hm := trans (funsIn_mem hw hw) hf
  refine hg.meets_of_refinements (by zfdef) fun p hp ↦ ?_
  have hp' := hg.subset hp
  have hq := add hp' (z := ZFSet.pair W f) (ZFSet.mem_union.mpr
    (.inr (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hf⟩)))
  refine ⟨_, hq, le.mpr ⟨hq, hp', fun _ h ↦ ZFSet.mem_insert_of_mem _ h, ?_⟩,
    ZFSet.mem_insert _ _⟩
  intro a ha b _ hz hn
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp ((ZFSet.mem_insert_iff.mp hz).resolve_right hn)
  exact (ZFSet.mem_irrefl _ ha).elim

private theorem cutoff (hp : p ∈ (poset V).P) : ∃ δ ∈ W, ∀ a ∈ W, ∀ b ∈ W,
    ZFSet.pair a b ∈ p → a ∈ δ := by
  have hw : W ∈ V := aleph1In_mem
  obtain ⟨hm, hs, hc⟩ := mem.mp hp
  obtain ⟨δ, hδ, hh⟩ := exists_countable_bound hm hc
    (R := fun z x ↦ ∀ a ∈ W, ∀ b ∈ W, z = ZFSet.pair a b → a = x)
    (by zfdef) fun z hz ↦ by
      rcases ZFSet.mem_union.mp (hs hz) with h | h
      · obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.mp h
        exact ⟨a, ha, fun _ _ _ _ e ↦ (ZFSet.pair_inj.mp e).1.symm⟩
      obtain ⟨x, hx, f, -, rfl⟩ := ZFSet.mem_prod.mp h
      obtain rfl := ZFSet.mem_singleton.mp hx
      refine ⟨ZFSet.omega, omega_mem_aleph1In, fun a ha _ _ he ↦ ?_⟩
      exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp he).1 ▸ ha : a ∈ a)).elim
  refine ⟨δ, hδ, fun a ha b hb hz ↦ ?_⟩
  obtain ⟨x, hx, he⟩ := hh _ hz
  rwa [he a ha b hb rfl]

variable {M : CTM.{u}}

/-- Every generic filter gives a function eventually strictly above every ground function. -/
theorem faster (hg : IsGeneric (poset M.carrier) G) :
    ∃ F ∈ (M.extend _ hg).carrier, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) F ∧
      ∀ f ∈ funsIn M.carrier (aleph1In M.carrier) (aleph1In M.carrier),
        Faster (aleph1In M.carrier) F f := by
  have hw : aleph1In M.carrier ∈ (M.extend _ hg).carrier :=
    subset_genericExtension _ hg.one_mem aleph1In_mem
  have hs : genericSet (poset M.carrier) G ∈ (M.extend _ hg).carrier :=
    genericSet_mem_genericExtension _ hg.toIsFilter
  obtain ⟨F, hF, hff, hh⟩ := exists_selector_of_definable hw hw
    (P := fun a b ↦ ∃ p ∈ genericSet (poset M.carrier) G, ZFSet.pair a b ∈ p)
    (by zfdef) fun a ha ↦ by
      obtain ⟨p, hp, b, hb, he⟩ := suggest hg ha
      exact ⟨b, hb, p, (mem_genericSet hg.subset).mpr hp, he⟩
  refine ⟨F, hF, hff, fun f hf ↦ ?_⟩
  obtain ⟨p, hp, hpf⟩ := commit hg hf
  obtain ⟨δ, hδ, h⟩ := cutoff (hg.subset hp)
  refine ⟨δ, hδ, fun a ha hd ↦ ?_⟩
  obtain ⟨q, hq, hq'⟩ := hh a ha
  obtain ⟨r, -, hrp, hrq⟩ := hg.directed hp ((mem_genericSet hg.subset).mp hq)
  have hfg := ((mem_funsIn aleph1In_mem aleph1In_mem).mp hf).2
  have hb := apply_mem_codomain hff ha
  exact (le.mp hrp).2.2.2 a ha _ hb ((le.mp hrq).2.2.1 hq')
    (fun hx ↦ ZFSet.mem_asymm hd (h _ ha _ hb hx)) f hf hpf _
    (apply_mem_codomain hfg ha) (pair_apply_mem_of_isFunc hfg ha)

end Dom

end TopologyByExample.Forcing.TraceForest
