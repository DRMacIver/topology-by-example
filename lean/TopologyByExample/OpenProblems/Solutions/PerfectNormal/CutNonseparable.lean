/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Cuts
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.TreeGap
import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Cofinal

/-!
# Nonseparability of the Souslin interval

An internally countable family of cuts has an internally countable union of
cofinal subsets. A tree interval avoiding that union gives a nonempty basic open
set which misses the family of cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {L X T a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

private def CountableCofinal (M : Set ZFSet.{0}) (r : ZFSet.{0} → ZFSet.{0} → Prop)
    (d C : ZFSet.{0}) : Prop :=
  C ⊆ d ∧ IsCountableIn M C ∧ ∀ x ∈ d, ∃ y ∈ C, ¬ r y x

private theorem definable_countableCofinal (hr : Definable2 M r) :
    Definable2 M (CountableCofinal M r) :=
  (Delta0Pred.subset trans nonempty 1 0).toDefinable.and
    ((DefinablePred.reindex (definable1_isCountableIn (M := M)) (fun _ ↦ 1)).and
      (DefinablePred.ball trans 0 (DefinablePred.bex trans 2 (DefinablePred.not hr))))

private theorem countable_cofinal_union {D : ZFSet.{0}} (hl : L ∈ M) (hr : Definable2 M r)
    (hD : D ∈ M) (hDc : IsCountableIn M D)
    (h : ∀ d ∈ D, ∃ C ∈ M, C ⊆ L ∧ CountableCofinal M r d C) :
    ∃ E ∈ M, E ⊆ L ∧ IsCountableIn M E ∧ ∀ d ∈ D, ∃ C, C ⊆ E ∧ CountableCofinal M r d C := by
  obtain ⟨F, hf, hfS, hfC, hhit, hsmall⟩ :=
    selectCountable hD (powersetIn_mem hl) hDc (definable_countableCofinal hr) (by
      intro d hd
      obtain ⟨C, hc, hcL, hdC⟩ := h d hd
      exact ⟨C, (mem_powersetIn hl).mpr ⟨hc, hcL⟩, hdC⟩)
  refine ⟨ZFSet.sUnion F, sUnion_mem hf, ?_,
    isCountableIn_sUnion_of_isCountableIn hf hfC ?_, ?_⟩
  · intro x hx
    obtain ⟨C, hc, hxC⟩ := ZFSet.mem_sUnion.mp hx
    exact ((mem_powersetIn hl).mp (hfS hc)).2 hxC
  · intro C hc
    obtain ⟨_, _, hC⟩ := hsmall C hc
    exact hC.2.1
  · intro d hd
    obtain ⟨C, hc, hC⟩ := hhit d hd
    exact ⟨C, fun _ hy ↦ ZFSet.mem_sUnion.mpr ⟨C, hc, hy⟩, hC⟩

/-- Internally countable sets of cuts fail to meet some nonempty basic open set. -/
theorem CutSystem.nonseparable (s : CutSystem M L X T a b r) (hs : IsBinarySouslinTreeIn M L)
    (inside : ∀ a ∈ L, ∀ b ∈ L, r a b → ∃ t ∈ L, ∀ u ∈ L, t ⊆ u → r a u ∧ r u b)
    (around : ∀ t ∈ L, ∃ a ∈ L, ∃ b ∈ L, r a b ∧ ∀ u ∈ L, r a u → r u b → t ⊆ u) :
    ¬ SeparableIn M X T := by
  rintro ⟨D, hdM, hdX, hdCount, hDense⟩
  obtain ⟨E, he, heL, heC, hE⟩ := countable_cofinal_union s.hl s.hr hdM hdCount (by
    intro d hd
    obtain ⟨hdm, hdL, _⟩ := (s.cut _).mp (hdX hd)
    obtain ⟨C, hc, hcD, hcC, hcd⟩ := tree_cofinal s.hl hs s.hr s.irr s.tr inside hdm hdL
    exact ⟨C, hc, hcD.trans hdL, hcD, hcC, hcd⟩)
  obtain ⟨i, hi, j, hj, hai, hij, hjb, hgap⟩ :=
    tree_gap s.hl hs s.ha s.hb s.hab s.tr inside around he heL heC
  obtain ⟨k, hk, hkCone⟩ := inside i hi j hj hij
  obtain ⟨hik, hkj⟩ := hkCone k hk (fun _ h ↦ h)
  let Q := ZFSet.sep (fun x ↦ r x j) L
  have hdef : Definable1 M (fun x ↦ r x j) :=
    (DefinablePred.reindex s.hr (fun | 0 => 1 | _ => 0)).spec (trans s.hl hj)
  have hQ : Q ∈ X := by
    refine (s.cut _).mpr ⟨sep_mem_of_definable hdef s.hl, fun _ hx ↦ (ZFSet.mem_sep.mp hx).1,
      ZFSet.mem_sep.mpr ⟨s.ha, s.tr a s.ha i hi j hj hai hij⟩, ?_, ?_⟩
    · intro hb
      exact s.irr j hj (s.tr j hj b s.hb j hj hjb (ZFSet.mem_sep.mp hb).2)
    · intro x hx y hy hxy
      obtain ⟨hyL, hyj⟩ := ZFSet.mem_sep.mp hy
      exact ZFSet.mem_sep.mpr ⟨hx, s.tr x hx y hyL j hj hxy hyj⟩
  obtain ⟨U, hu, hU⟩ := s.top.2.2.1 _ (s.neg j hj) _ (s.pos k hk)
  have hQU : Q ∈ U := (hU Q hQ).mpr ⟨ZFSet.mem_sep.mpr ⟨hQ, ZFSet.mem_sep.mpr ⟨hk, hkj⟩⟩,
    ZFSet.mem_sep.mpr ⟨hQ, fun h ↦ s.irr j hj (ZFSet.mem_sep.mp h).2⟩⟩
  obtain ⟨d, hd, hdU⟩ := hDense U hu ⟨Q, hQU, trivial⟩
  have hdX' := hdX hd
  obtain ⟨hdpos, hdneg⟩ := (hU d hdX').mp hdU
  have hkd := (ZFSet.mem_sep.mp hdpos).2
  have hjd := (ZFSet.mem_sep.mp hdneg).2
  obtain ⟨C, hcE, hcD, _, hcd⟩ := hE d hd
  obtain ⟨y, hy, hyk⟩ := hcd k hkd
  have hyE := hcE hy
  have hyL := heL hyE
  have hiy : r i y := by
    by_cases hky : k = y
    · exact hky ▸ hik
    rcases s.total k hk y hyL hky with hky | hyk'
    · exact s.tr i hi k hk y hyL hik hky
    · exact (hyk hyk').elim
  have hyj : r y j := by
    rcases s.total y hyL j hj (fun hyj ↦ hjd (hyj ▸ hcD hy)) with hyj | hjy
    · exact hyj
    · exact (hjd (((s.cut d).mp hdX').2.2.2.2 j hj y (hcD hy) hjy)).elim
  exact hgap y hyE hiy hyj

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
