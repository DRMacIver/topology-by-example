/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Mix
import TopologyByExample.Forcing.LabelCovers.Definable

/-!
# Countable cofinal families after adjoining a real

A product of countable cofinal families gives a countable cofinal family for
each cut on an extension by one element.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A B x : ZFSet.{u}}

/-- The elements of `B` are exactly the choices between two members of `A`,
using membership in `x` for the choice. -/
def Expanded (x A B : ZFSet.{u}) : Prop :=
  ∀ u, u ∈ B ↔ ∃ a ∈ A, ∃ b ∈ A, u = mix x a b

theorem Expanded.cuts (h : Expanded x A B) (hs : A ⊆ subsets V)
    (hc : Cuts V A (subsets V)) (hx : x ∈ subsets V) : Cuts V B (subsets V) := by
  intro y hy
  obtain ⟨C, hm, hC, hCc, hCy, hco⟩ := hc _ (join_mem hy (compl_mem hx))
  obtain ⟨D, hn, hD, hDc, hDy, hdo⟩ := hc _ (join_mem hy hx)
  let E (i u : ZFSet.{u}) := ∃ a ∈ C, ∃ b ∈ D, i = ZFSet.pair a b ∧ u = mix x a b
  have hxm := (mem_subsets.mp hx).1
  have hd : Definable2 V E := by
    unfold E mix
    zfdef
    exact LabelCovers.term_sdiff (.var 0) (.const hxm)
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (prod_mem hm hn) subsets_mem hd
    (fun i hi ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hi
      exact ⟨_, mix_mem hx (hs (hC ha)) (hs (hD hb)), a, ha, b, hb, rfl, rfl⟩)
  refine ⟨_, ran_mem hf, fun u hu ↦ ?_, countable_ran hf (prod_mem hm hn) hff
    (isCountableIn_prod hm hn hCc hDc), fun u hu ↦ ?_, fun u hu huy ↦ ?_⟩
  · obtain ⟨i, hi, rfl⟩ := (mem_ran_iff (isFunction_of_isFunc hff)).mp hu
    rw [dom_eq_of_isFunc hff] at hi
    obtain ⟨a, ha, b, hb, -, he⟩ := hfs i hi
    exact (h _).mpr ⟨a, hC ha, b, hD hb, he⟩
  · obtain ⟨i, hi, rfl⟩ := (mem_ran_iff (isFunction_of_isFunc hff)).mp hu
    rw [dom_eq_of_isFunc hff] at hi
    obtain ⟨a, ha, b, hb, -, he⟩ := hfs i hi
    rw [he]
    exact (mix_cut (mem_subsets.mp (hs (hC ha))).2 (mem_subsets.mp (hs (hD hb))).2).mpr
      ⟨hCy a ha, hDy b hb⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := (h _).mp hu
  have has := (mem_subsets.mp (hs ha)).2
  have hbs := (mem_subsets.mp (hs hb)).2
  obtain ⟨hya, hyb⟩ := (mix_cut has hbs).mp huy
  obtain ⟨c, hcm, hac⟩ := hco a ha hya
  obtain ⟨d, hdm, hbd⟩ := hdo b hb hyb
  have hi := ZFSet.pair_mem_prod.mpr ⟨hcm, hdm⟩
  obtain ⟨c', -, d', -, he, he'⟩ := hfs _ hi
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨_, apply_mem_ran_of_isFunc hff hi, he'.symm ▸ mix_mono has hbs hac hbd⟩

end TopologyByExample.Forcing.TraceAut
