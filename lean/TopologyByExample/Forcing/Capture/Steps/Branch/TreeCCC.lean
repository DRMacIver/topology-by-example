/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Ancestors
public import TopologyByExample.Forcing.Capture.Steps.Branch.High
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Chain condition for the regions of a numbered Souslin tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {π α β k l n B S p q x y f L A g d u : ZFSet.{u}}

namespace Numbered

variable (H : Numbered V S L π)
include H

/-- The numbered regions have no uncountable antichain. -/
theorem tall : Tall V (aleph1In V) π := by
  refine ⟨H.levels, rfl, ?_⟩
  intro A ha hA
  by_contra hu
  have hl := H.mem
  have hs := H.tree
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hw : ZFSet.omega ∈ V := omega_mem
  let Seen (p x n : ZFSet.{u}) := ∃ α ∈ aleph1In V, ∃ k ∈ ZFSet.omega, ZFSet.pair α k ∈ p ∧
    nameOf L α k = ZFSet.pair x n
  have hd : Definable3 V Seen := by
    unfold Seen nameOf
    zfdef
  have hd' : Definable2 V fun p n ↦ ∃ x ∈ S, Seen p x n := by zfdef [hd]
  obtain ⟨f, hf, hff, hf'⟩ := exists_selector_of_definable ha omega_mem hd' (by
    intro p hp
    obtain ⟨-, -, α, ha, ⟨k, hk, he⟩, -⟩ := (mem_order H.levels).mp (hA.1 hp)
    obtain ⟨x, hx, -, n, hn, hh⟩ := (H.level _ ha).1 _ hk
    exact ⟨_, hn, _, hx, _, ha, _, hk, he, hh⟩)
  obtain ⟨n, hn, hu'⟩ := pigeonhole_uncountable_to_countable ha omega_mem hf hu
    isCountableIn_omega hff
  have hn' : n ∈ V := trans omega_mem hn
  have hb : ZFSet.sep (fun p ↦ ZFSet.pair p n ∈ f) A ∈ V := sep_mem_of_definable (by zfdef) ha
  have d : Definable2 V fun p x ↦ Seen p x n := by zfdef [hd]
  obtain ⟨g, hg, hgg, hg'⟩ := exists_selector_of_definable hb hs d (by
    intro p hp
    obtain ⟨hp, he⟩ := ZFSet.mem_sep.mp hp
    rw [← apply_eq_of_mem (isFunction_of_isFunc hff) he]
    exact hf' _ hp)
  let B := ZFSet.sep (fun p ↦ ZFSet.pair p n ∈ f) A
  have hm : B ⊆ A := ZFSet.sep_subset
  have eq (p) (hp : p ∈ B) (q) (hq : q ∈ B) (h : apply g p ⊆ apply g q) : p = q := by
    obtain ⟨α, ha, k, hk, hk', hex⟩ := hg' _ hp
    obtain ⟨β, hb, l, hl, hl', hey⟩ := hg' _ hq
    by_contra hn
    exact hA.2 p (hm hp) q (hm hq) hn (H.compat (hA.1 (hm hp)) (hA.1 (hm hq)) ha hb
      hk hl hk' hl' (apply_mem_codomain hgg hq) hex hey h)
  have hr := ran_mem hg
  have hc : IsCountableIn V (ran g) := by
    refine H.souslin.2.2.2.2.2 _ hr ?_ ?_
    · intro x hx
      obtain ⟨p, hp⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (hgg.1 hp)).2
    intro x hx y hy hn hxy
    obtain ⟨p, hp⟩ := mem_ran.mp hx
    obtain ⟨q, hq⟩ := mem_ran.mp hy
    have hgf := isFunction_of_isFunc hgg
    rw [← apply_eq_of_mem hgf hp, ← apply_eq_of_mem hgf hq] at hxy
    obtain rfl := eq p (ZFSet.pair_mem_prod.mp (hgg.1 hp)).1 q
      (ZFSet.pair_mem_prod.mp (hgg.1 hq)).1 hxy
    exact hn (hgf.2 _ _ _ hp hq)
  have hgf := CaptureVertices.codomain hgg fun _ hp ↦
    mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hgg hp⟩
  refine hu' (isCountableIn_of_hasInjectionIn hb hr
    ⟨_, hg, isInjection_of_apply_inj hgf ?_⟩ hc)
  exact fun p hp q hq h ↦ eq p hp q hq h.subset

end Numbered

end TopologyByExample.Forcing.CaptureBranch
