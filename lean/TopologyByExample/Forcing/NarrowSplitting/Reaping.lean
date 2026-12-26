/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Narrow
public import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinExtension.Sequences
import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.Sacks.Tree

/-!
# Preserving simultaneous splitting through a Souslin tree

The tree adds no real. Although it may add new families of ℵ₂ reals,
a name for an enumeration has only countably many possible values at
each coordinate. Split the union of all those countable sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Simultaneous splitting of ℵ₂ reals is preserved by forcing with a Souslin tree. -/
theorem Tall.SplitsSmall.souslinTree (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) (hs : Tall.SplitsSmall M.carrier) :
    Tall.SplitsSmall (M.extend _ hG).carrier := by
  let P := b3SouslinTreePoset S hS hT
  let N := (M.extend P hG).carrier
  have hc := b3SouslinTreePoset_hasCCC S hS hT
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have he := souslinTree_powersetIn_omega_eq M hS hT hG
  intro F hF hi hω
  rw [he]
  by_cases hn : ∃ f, f ∈ F
  swap
  · exact ⟨∅, (mem_powersetIn hw).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩,
      fun f hf ↦ (hn ⟨f, hf⟩).elim⟩
  obtain ⟨f, hf⟩ := hn
  rw [ccc_aleph2In_eq M P hc hG] at hi
  obtain ⟨g, hg, hgF, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hF (hsub h2) hf hi
  have hgR : ZFSet.IsFunc (aleph2In M.carrier) (powersetIn M.carrier ZFSet.omega) g := by
    rw [← he]
    refine ⟨fun z hz ↦ ?_, hgF.2⟩
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hgF.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, (mem_powersetIn omega_mem).mpr ⟨trans hF hx, hω x hx⟩⟩
  obtain ⟨B, hB, hbf, hbd, hbc, hb⟩ :=
    ccc_countable_approx M P hc hG h2 (powersetIn_mem hw) hg hgR
  have hsize := hasInjectionIn_sUnion_of_indexed_countable h2
    (hasInjectionIn_infinite_ord_prod_omega h2 isOrdinal_aleph2In omega_subset_aleph2In)
    hB hbf hbd fun i hi ↦ (hbc i hi).2
  have homega : ∀ x ∈ ZFSet.sUnion (ran B), x ⊆ ZFSet.omega := by
    intro x hx
    obtain ⟨b, hb, hxb⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨i, hi⟩ := mem_ran.mp hb
    have hid : i ∈ aleph2In M.carrier := hbd ▸ mem_dom.mpr ⟨b, hi⟩
    exact ((mem_powersetIn hw).mp ((hbc i hid).1 ((apply_eq_of_mem hbf hi).symm ▸ hxb))).2
  obtain ⟨X, hX, hsplit⟩ := hs _ (sUnion_mem (ran_mem hB)) hsize homega
  refine ⟨X, hX, fun x hx ↦ hsplit x ?_⟩
  obtain ⟨i, hi, hix⟩ := hgs x hx
  exact ZFSet.mem_sUnion.mpr ⟨apply B i, mem_ran.mpr ⟨i, pair_apply_mem hbf (hbd.symm ▸ hi)⟩,
    apply_eq_of_mem (isFunction_of_isFunc hgF) hix ▸ hb i hi⟩

end TopologyByExample.Forcing
