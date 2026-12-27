/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Souslin.Antichains
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# Meeting countably many requirements at one node of a Souslin tree

A Souslin tree is ω-distributive: countably many upward closed dense properties hold at
a common node above any given one. So a node can be chosen which settles whether each of
countably many upward closed properties holds above it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S I x₀ : ZFSet.{u}}

/-- Countably many countable ordinals with definable properties can be chosen below one
countable ordinal. -/
theorem exists_countable_bound (hI : I ∈ N) (hc : IsCountableIn N I)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (h : ∀ i ∈ I, ∃ γ ∈ aleph1In N, R i γ) :
    ∃ α ∈ aleph1In N, ∀ i ∈ I, ∃ γ ∈ α, R i γ := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨f, hf, hfun, hfs⟩ := exists_selector_of_definable hI aleph1In_mem hR h
  have hi := isFunction_of_isFunc hfun
  have hs : ran f ⊆ aleph1In N := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hfun.1 hx)).2
  obtain ⟨α, hα, hb⟩ := exists_bound_lt_of_regular aleph1In_mem
    (isRegularCardinalIn_cardSuccIn hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)).1
    omega_mem_aleph1In (ran_mem hf) hs ⟨_, omega_mem_aleph1In,
      countable_ran_of_isFunction hf hi ((dom_eq_of_isFunc hfun).symm ▸ hc)⟩
  refine ⟨α, hα, fun i hiI ↦ ?_⟩
  have hp := pair_apply_mem hi ((dom_eq_of_isFunc hfun).symm ▸ hiI)
  exact ⟨_, hb _ (mem_ran.mpr ⟨_, hp⟩), hfs i hiI⟩

theorem IsBinarySouslinTreeIn.isOrdinal_dom (hT : IsBinarySouslinTreeIn N S) {x : ZFSet.{u}}
    (hx : x ∈ S) : dom x ∈ aleph1In N := by
  obtain ⟨α, hα, hf⟩ := hT.1 x hx
  exact (dom_eq_of_isFunc hf).symm ▸ hα

/-- A dense upward closed set of nodes of a Souslin tree contains all nodes above some
countable level. -/
theorem IsBinarySouslinTreeIn.exists_level (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S)
    {P : ZFSet.{u} → Prop} (hP : Definable1 N P)
    (hm : ∀ y ∈ S, ∀ z ∈ S, y ⊆ z → P y → P z) (hd : ∀ x ∈ S, ∃ y ∈ S, x ⊆ y ∧ P y) :
    ∃ γ ∈ aleph1In N, ∀ x ∈ S, γ ⊆ dom x → P x := by
  have hW := sep_mem_of_definable hP hS
  obtain ⟨A, hA, hAW, hanti, hmax⟩ := exists_maxAntichain_in_dense hS hT hW ZFSet.sep_subset
    fun x hx ↦ let ⟨y, hy, hxy, h⟩ := hd x hx
      ⟨y, ZFSet.mem_sep.mpr ⟨hy, h⟩, hxy⟩
  have hAS : A ⊆ S := fun a h ↦ ZFSet.sep_subset (hAW h)
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound hA (hT.2.2.2.2.2 A hA hAS hanti)
    (R := fun a α ↦ dom a = α)
    ((pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    fun a ha ↦ ⟨_, hT.isOrdinal_dom (hAS ha), rfl⟩
  refine ⟨γ, hγ, fun x hx hγx ↦ ?_⟩
  obtain ⟨a, ha, h⟩ := hmax x hx
  obtain ⟨-, hPa⟩ := ZFSet.mem_sep.mp (hAW ha)
  rcases h with h | h
  · exact hm a (hAS ha) x hx h hPa
  obtain ⟨_, hd, rfl⟩ := hb a ha
  obtain ⟨b, hb⟩ := mem_dom.mp (hγx hd)
  exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨b, h hb⟩)).elim

/-- Countably many dense upward closed requirements hold at a common node. -/
theorem IsBinarySouslinTreeIn.exists_common (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S)
    (hI : I ∈ N) (hc : IsCountableIn N I) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : Definable2 N P) (hm : ∀ i ∈ I, ∀ y ∈ S, ∀ z ∈ S, y ⊆ z → P i y → P i z)
    (hd : ∀ i ∈ I, ∀ x ∈ S, ∃ y ∈ S, x ⊆ y ∧ P i y) (hx : x₀ ∈ S) :
    ∃ x ∈ S, x₀ ⊆ x ∧ ∀ i ∈ I, P i x := by
  have hR : Definable2 N (fun i γ ↦ ∀ x ∈ S, γ ⊆ dom x → P i x) :=
    (DefinablePred.ball_const trans hS
      ((PureDelta0.ball 2 (PureDelta0.mem_dom 0 1)).toDefinablePred.imp
        (hP.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨α, hα, hb⟩ := exists_countable_bound hI hc hR fun i hi ↦
    hT.exists_level hS ((hP.spec (trans hI hi)).of_iff fun _ _ ↦ Iff.rfl)
      (hm i hi) (hd i hi)
  have hd₀ := hT.isOrdinal_dom hx
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨x, hxS, hdx, h0⟩ := hT.2.2.2.2.1 x₀ hx (α ∪ dom x₀)
    (union_mem_of_isOrdinal ho hα hd₀) (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  refine ⟨x, hxS, h0, fun i hi ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := hb i hi
  exact h x hxS fun η hη ↦ hdx.symm ▸ ZFSet.mem_union.mpr
    (.inl ((ho.mem hα).isTransitive _ hγ hη))

/-- Above any node there is one which settles, for each of countably many upward closed
properties, whether the property holds anywhere above it. -/
theorem IsBinarySouslinTreeIn.exists_settling (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S)
    (hI : I ∈ N) (hc : IsCountableIn N I) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : Definable2 N P) (hm : ∀ i ∈ I, ∀ y ∈ S, ∀ z ∈ S, y ⊆ z → P i y → P i z)
    (hx : x₀ ∈ S) :
    ∃ x ∈ S, x₀ ⊆ x ∧ ∀ i ∈ I, P i x ∨ ∀ y ∈ S, x ⊆ y → ¬ P i y := by
  refine hT.exists_common hS hI hc (P := fun i x ↦ P i x ∨ ∀ y ∈ S, x ⊆ y → ¬ P i y) ?_ ?_ ?_ hx
  · exact (hP.or (DefinablePred.ball_const trans hS
      ((PureDelta0.subset 2 0).toDefinablePred.imp
        (hP.reindex (fun | 0 => 1 | _ => 0)).not))).of_iff fun _ _ ↦ Iff.rfl
  · rintro i hi y hy z hz hyz (h | h)
    · exact .inl (hm i hi y hy z hz hyz h)
    · exact .inr fun w hw hzw ↦ h w hw fun _ hx ↦ hzw (hyz hx)
  · intro i _ x hx
    by_cases h : ∃ y ∈ S, x ⊆ y ∧ P i y
    · obtain ⟨y, hy, hxy, h⟩ := h
      exact ⟨y, hy, hxy, .inl h⟩
    push Not at h
    exact ⟨x, hx, fun _ h ↦ h, .inr h⟩

end TopologyByExample.Forcing
