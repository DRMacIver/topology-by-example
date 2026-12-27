/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Choices.Amalgam
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Reducing a Borel family of dense requirements to a countable one

Over the initial model, a Borel assignment of a dense set
of finite approximations to each configuration admits a countable
family of dense sets sufficient for meeting the entire assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e t : ZFSet.{u}}

variable {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {U W M : ZFSet.{u}}

open CaptureTraces
open CohenSymmetry (range_iff)

/-- A dense subset of the approximation set. -/
def Rich (P Y : ZFSet.{u}) :=
  ∀ p ∈ P, ∃ q ∈ Y, p ⊆ q

/-- A dense set of approximations meeting a requirement. -/
def Serves (P A t Y : ZFSet.{u}) := Rich P Y ∧ ∀ q ∈ Y, Hit P A t q

/-- A countable collection of dense sets can cover a whole family
of requirements. -/
def Services (S P A K : ZFSet.{u}) := ∀ t ∈ S, ∃ Y ∈ K, Serves P A t Y

/-- The approximations meeting the requirements of an entire group. -/
def solutions (S P A F T L M : ZFSet.{u}) :=
  ZFSet.sep (fun q ↦ ∀ t ∈ group S F T L M, Hit P A t q) P

theorem solutions_iff {R : ZFSet.{u}} (hr : R ⊆ P) :
    R = solutions S P A F T L M ↔
      ∀ q ∈ P, q ∈ R ↔ ∀ t ∈ S, apply F t ⊆ L → apply T t ⊆ M → Hit P A t q := by
  have h q (hq : q ∈ P) : q ∈ solutions S P A F T L M ↔
      ∀ t ∈ S, apply F t ⊆ L → apply T t ⊆ M → Hit P A t q := by
    simp [solutions, group, hq]
  refine ⟨by rintro rfl; exact h, fun hh ↦ ZFSet.ext fun q ↦ ?_⟩
  by_cases hq : q ∈ P
  · exact (hh q hq).trans (h q hq).symm
  exact iff_of_false (fun e ↦ hq (hr e)) (fun e ↦ hq (ZFSet.mem_sep.mp e).1)

theorem solutions_mem (hs : S ∈ V) (hp : P ∈ V) (ha : A ∈ V) (hf : F ∈ V)
    (ht : T ∈ V) (hl : L ∈ V) (hm : M ∈ V) :
    solutions S P A F T L M ∈ V := by
  have hg : group S F T L M ∈ V := sep_mem_of_definable (by zfdef) hs
  exact sep_mem_of_definable (by unfold Hit row; zfdef) hp

theorem by_list (hs : S ∈ V) (hp : P ∈ V) (ha : A ∈ V)
    (h : Responses V S ZFSet.omega F K G) (hu : Summaries V S W D F T U)
    (hd : Contours V L D) (hl : L ∈ V) (he : Numbering B P e) (hg : Answers S A e G) :
    ∃ C ∈ V, C ⊆ powersetIn V P ∧ IsCountableIn V C ∧
      ∀ t ∈ S, apply F t ⊆ L → ∃ Y ∈ C, Serves P A t Y := by
  let R (M Y : ZFSet.{u}) := ∀ q ∈ P, q ∈ Y ↔ ∀ t ∈ S, apply F t ⊆ L → apply T t ⊆ M → Hit P A t q
  have hf := h.mem
  have ht := hu.mem
  have hr : Definable2 V R := by unfold R Hit row; zfdef
  obtain ⟨f, hfv, hff, hfr⟩ := exists_selector_of_definable hu.lists (powersetIn_mem hp) hr
    fun M hm ↦ ⟨_, (mem_powersetIn hp).mpr
      ⟨solutions_mem hs hp ha hf ht hl (trans hu.lists hm), ZFSet.sep_subset⟩,
      (solutions_iff ZFSet.sep_subset).mp rfl⟩
  refine ⟨_, ran_mem hfv, ?_, isCountableIn_ran hu.lists hu.count hfv hff, ?_⟩
  · intro Y hy
    obtain ⟨M, hm, rfl⟩ := (range_iff hff).mp hy
    exact apply_mem_codomain hff hm
  intro t ht hl
  obtain ⟨M, hm, hsub⟩ := hu.hits ht
  refine ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hm⟩, ?_⟩
  rw [(solutions_iff ((mem_powersetIn hp).mp (apply_mem_codomain hff hm)).2).mpr (hfr _ hm)]
  refine ⟨fun p hp ↦ ?_, fun _ hq ↦
    (ZFSet.mem_sep.mp hq).2 t (ZFSet.mem_sep.mpr ⟨ht, hl, hsub⟩)⟩
  obtain ⟨q, hq, hs, hh⟩ := group_solvable h hu hd he hg hm p hp
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, hh⟩, hs⟩

theorem services (b : Base V c.X S) (f : Frame V S c.X (tests V c.X S))
    (hs : Stored V S (tests V c.X S)) (hp : P ∈ tests V c.X S)
    (hc : IsCountableIn V P) (h0 : p ∈ P) (ha : A ∈ tests V c.X S) (h : Dense S P A) :
    ∃ C ∈ V, C ⊆ powersetIn V P ∧ IsCountableIn V C ∧ Services S P A C := by
  obtain ⟨e, he⟩ := numbering f.alg hs hp hc h0
  obtain ⟨G, hg, hG⟩ := first_answer f.alg f.naturals he ha h
  obtain ⟨F, K, hF⟩ := responses (c := c) b omega_mem isCountableIn_omega hg
  have hS := hs.domain
  have hP := trans hs.tests hp
  have hA := trans hs.tests ha
  have hf := hF.mem
  let R (L C : ZFSet.{u}) := ∀ t ∈ S, apply F t ⊆ L → ∃ Y ∈ C, Serves P A t Y
  have hr : Definable2 V R := by
    unfold R Serves Rich Hit row
    zfdef
  obtain ⟨C, hC, hsub, hc, hh⟩ := witness_union hF.lists hF.count
    (powersetIn_mem hP) hr fun L hl ↦ by
      obtain ⟨D, hd⟩ := contours (hF.slim hl)
      obtain ⟨T, U, hu⟩ := summaries (c := c) b f hs hg hF hd
      exact by_list hS hP hA hF hu hd (trans hF.lists hl) he hG
  refine ⟨_, hC, hsub, hc, fun t ht ↦ ?_⟩
  obtain ⟨L, hl, h⟩ := hF.hits ht
  obtain ⟨D, -, hd, hD⟩ := hh L hl
  obtain ⟨Y, hy, he⟩ := hD _ ht h
  exact ⟨_, hd hy, he⟩

end Origin

end TopologyByExample.Forcing.CaptureSmall
