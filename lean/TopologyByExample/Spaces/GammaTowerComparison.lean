/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerRecover
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN

/-!
# Comparison with the NSV tower presentation

The two descriptions use the same initial traces. Compact open
lifts therefore give a homeomorphism preserving both labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Topology CompactTraces GammaNSpace OrdinalCombinatorics

variable (C : Chain)

theorem increasing : IsIncreasingOmega1Tower C.part :=
  ⟨C.infinite, fun _ _ h ↦ ⟨C.mono h.le, C.strict h⟩⟩

theorem indices_closed : IsClosedMap (idx : OmegaOne → GammaN C.part) := by
  intro F hf
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
  intro y hy
  cases y with
  | nat n =>
    exact mem_of_superset ((isOpen_singleton_nat C.increasing n).mem_nhds rfl)
      (singleton_subset_iff.mpr hy)
  | idx i =>
    have hh : Fᶜ ∈ 𝓝 i := hf.isOpen_compl.mem_nhds fun hx ↦ hy (mem_image_of_mem idx hx)
    obtain ⟨g, hg, hs⟩ : ∃ g : WithBot OmegaOne, g < i ∧
        ∀ x : OmegaOne, g < x → x ≤ i → x ∉ F := by
      by_cases h : ∃ b, b < i
      · obtain ⟨b, hb, hu⟩ := exists_Ioc_subset_of_mem_nhds hh h
        exact ⟨b, WithBot.coe_lt_coe.mpr hb, fun _ hx hi ↦ hu ⟨WithBot.coe_lt_coe.mp hx, hi⟩⟩
      refine ⟨⊥, WithBot.bot_lt_coe _, fun x _ hx ↦ ?_⟩
      have he : x = i := hx.antisymm (le_of_not_gt fun he ↦ h ⟨x, he⟩)
      exact he.symm ▸ (show i ∉ F from mem_of_mem_nhds hh)
    refine mem_of_superset ((hasBasis_nhds_idx C.increasing i).mem_of_mem
      (i := (g, ∅)) hg) ?_
    rintro y h ⟨x, hx, rfl⟩
    exact hs _ (idx_mem_basic.mp h).1 (idx_mem_basic.mp h).2 hx

/-- The integer and ordinal labels of the ordinary NSV tower space. -/
def nsvPresentation : Presentation OmegaOne (GammaN C.part) where
  old := idx
  added := nat
  embedding := .of_continuous_injective_isClosedMap (continuous_idx C.increasing)
    idx_injective C.indices_closed
  inj := nat_injective
  apart i n := idx_ne_nat n i
  covers y := by
    cases y with
    | nat n => exact Or.inr (mem_range_self n)
    | idx i => exact Or.inl (mem_range_self i)
  isolated := isOpen_singleton_nat C.increasing
  dense := dense_range_nat C.increasing

/-- Use the actual downsets for the compact open lifts. -/
def nsvLifts : Lifts C.nsvPresentation where
  part := downSet C.part
  compact := isCompact_downSet C.increasing
  isOpen := isOpen_downSet C.increasing
  ord i := by
    ext j
    change idx j ∈ basic C.part ⊥ i ∅ ↔ j ≤ i
    rw [idx_mem_basic, and_iff_right (WithBot.bot_lt_coe j)]

theorem nsv_homeomorph :
    ∃ e : C.Space ≃ₜ GammaN C.part, (∀ x, e (C.marked.old x) = idx x) ∧
      ∀ n, e (C.marked.added n) = nat n := by
  have := t2Space C.increasing
  have he : C.nsvLifts.chain = C := by
    have hp : C.nsvLifts.chain.part = C.part := by
      ext i n
      change nat n ∈ basic C.part ⊥ i ∅ ↔ n ∈ C.part i
      simp only [nat_mem_basic, lowA_bot, notMem_empty, Finset.notMem_empty, not_false_eq_true,
        and_self, and_true]
    exact (show ∀ A B : Chain, A.part = B.part → A = B by
      rintro ⟨_, _, _, _⟩ ⟨_, _, _, _⟩ he
      cases he
      rfl) _ _ hp
  have ht := C.nsvLifts.recover
  rw [he] at ht
  exact ht

end TopologyByExample.GammaTowers.Chain
