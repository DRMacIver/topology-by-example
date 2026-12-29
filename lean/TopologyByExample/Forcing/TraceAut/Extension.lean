/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Expanded
public import TopologyByExample.Forcing.TraceAut.Iso
import TopologyByExample.Forcing.LabelCovers.Definable

/-!
# Extending a partial automorphism by a matching pair

The two cuts at a real and its complement determine all comparisons between
members of the extended algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {F x y a b : ZFSet.{u}}

private def extended (V : Set ZFSet.{u}) [TransitiveModel V] (F x y : ZFSet.{u}) :=
  ZFSet.pairSep (fun u v ↦ ∃ a ∈ subsets V, ∃ b ∈ subsets V, ∃ c ∈ subsets V, ∃ d ∈ subsets V,
    ZFSet.pair a b ∈ F ∧ ZFSet.pair c d ∈ F ∧ u = mix x a c ∧ v = mix y b d)
    (subsets V) (subsets V)

variable (h : Iso V F) (hx : x ∈ subsets V) (hy : y ∈ subsets V)

private theorem extended_mem (hf : F ∈ V) (hx : x ∈ subsets V) (hy : y ∈ subsets V) :
    extended V F x y ∈ V := by
  have hxm := (mem_subsets.mp hx).1
  have hym := (mem_subsets.mp hy).1
  have hs := subsets_mem (V := V)
  refine pairSep_mem ?_ hs hs
  unfold mix
  zfdef
  · exact LabelCovers.term_sdiff (.var 1) (.const hxm)
  · exact LabelCovers.term_sdiff (.var 0) (.const hym)

include h hx hy

private theorem mem_extended :
    ZFSet.pair a b ∈ extended V F x y ↔
      ∃ r s t u, ZFSet.pair r s ∈ F ∧ ZFSet.pair t u ∈ F ∧ a = mix x r t ∧ b = mix y s u := by
  rw [extended, pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, r, -, s, -, t, -, u, -, h₁, h₂, rfl, rfl⟩
    exact ⟨r, s, t, u, h₁, h₂, rfl, rfl⟩
  rintro ⟨r, s, t, u, h₁, h₂, rfl, rfl⟩
  exact ⟨mix_mem hx (h.left h₁) (h.left h₂), mix_mem hy (h.right h₁) (h.right h₂),
    _, h.left h₁, _, h.right h₁, _, h.left h₂, _, h.right h₂, h₁, h₂, rfl, rfl⟩

private theorem extended_sub : F ⊆ extended V F x y := by
  intro p hp
  obtain ⟨r, -, s, -, rfl⟩ := ZFSet.mem_prod.mp (h.sub hp)
  exact (mem_extended h hx hy).mpr ⟨r, s, r, s, hp, hp, (mix_self _ _).symm, (mix_self _ _).symm⟩

private theorem extended_iso (hm : Matches F x y) : Iso V (extended V F x y) := by
  refine ⟨fun p hp ↦ ?_, extended_sub h hx hy h.zero, fun {a b} ha ↦ ?_,
    fun {a b c d} ha hc ↦ ?_, fun {a b c d} ha hc ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨r, s, t, u, h₁, h₂, rfl, rfl⟩ := (mem_extended h hx hy).mp ha
    exact (mem_extended h hx hy).mpr ⟨_, _, _, _, h.compl h₁, h.compl h₂,
      (mix_compl _ _ _).symm, (mix_compl _ _ _).symm⟩
  · obtain ⟨r, s, t, u, h₁, h₂, rfl, rfl⟩ := (mem_extended h hx hy).mp ha
    obtain ⟨r', s', t', u', h₃, h₄, rfl, rfl⟩ := (mem_extended h hx hy).mp hc
    exact (mem_extended h hx hy).mpr ⟨_, _, _, _, h.join h₁ h₃, h.join h₂ h₄,
      (mix_join _ _ _ _ _).symm, (mix_join _ _ _ _ _).symm⟩
  obtain ⟨r, s, t, u, h₁, h₂, rfl, rfl⟩ := (mem_extended h hx hy).mp ha
  obtain ⟨r', s', t', u', h₃, h₄, rfl, rfl⟩ := (mem_extended h hx hy).mp hc
  rw [mix_compare (mem_subsets.mp (h.left h₁)).2 (mem_subsets.mp (h.left h₂)).2,
    mix_compare (mem_subsets.mp (h.right h₁)).2 (mem_subsets.mp (h.right h₂)).2,
    (hm (h.diff h₁ h₃)).2, (hm (h.diff h₂ h₄)).1]

private theorem expanded_dom : Expanded x (dom F) (dom (extended V F x y)) := by
  intro u
  rw [mem_dom]
  constructor
  · rintro ⟨v, hv⟩
    obtain ⟨a, b, c, d, hab, hcd, rfl, rfl⟩ := (mem_extended h hx hy).mp hv
    exact ⟨_, mem_dom.mpr ⟨_, hab⟩, _, mem_dom.mpr ⟨_, hcd⟩, rfl⟩
  rintro ⟨a, ha, c, hc, rfl⟩
  obtain ⟨b, hab⟩ := mem_dom.mp ha
  obtain ⟨d, hcd⟩ := mem_dom.mp hc
  exact ⟨_, (mem_extended h hx hy).mpr ⟨_, _, _, _, hab, hcd, rfl, rfl⟩⟩

private theorem expanded_ran : Expanded y (ran F) (ran (extended V F x y)) := by
  intro u
  rw [mem_ran]
  constructor
  · rintro ⟨v, hv⟩
    obtain ⟨a, b, c, d, hab, hcd, rfl, rfl⟩ := (mem_extended h hx hy).mp hv
    exact ⟨_, mem_ran.mpr ⟨_, hab⟩, _, mem_ran.mpr ⟨_, hcd⟩, rfl⟩
  rintro ⟨b, hb, d, hd, rfl⟩
  obtain ⟨a, hab⟩ := mem_ran.mp hb
  obtain ⟨c, hcd⟩ := mem_ran.mp hd
  exact ⟨_, (mem_extended h hx hy).mpr ⟨_, _, _, _, hab, hcd, rfl, rfl⟩⟩

omit h

/-- Adjoin a pair matching the cuts, and close under Boolean operations. -/
theorem Ready.extend (hf : F ∈ V) (ha : Ready V F) (hm : Matches F x y) :
    ∃ G ∈ V, Ready V G ∧ F ⊆ G ∧ ZFSet.pair x y ∈ G ∧
      Expanded x (dom F) (dom G) ∧ Expanded y (ran F) (ran G) := by
  have hd := expanded_dom ha.1 hx hy
  have hr := expanded_ran ha.1 hx hy
  exact ⟨_, extended_mem hf hx hy, ⟨extended_iso ha.1 hx hy hm, hd.cuts ha.1.dom ha.2.1 hx,
    hr.cuts ha.1.ran ha.2.2 hy⟩, extended_sub ha.1 hx hy,
    (mem_extended ha.1 hx hy).mpr ⟨_, _, _, _, ha.1.top, ha.1.zero,
      (mix_self_of_sub (mem_subsets.mp hx).2).symm, (mix_self_of_sub (mem_subsets.mp hy).2).symm⟩,
    hd, hr⟩

end TopologyByExample.Forcing.TraceAut
