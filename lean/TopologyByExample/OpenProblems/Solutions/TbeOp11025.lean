/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.GridProperties
import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Topology.LocallyConstant.Basic

/-!
# Pseudocompact zero-dimensional spaces are Baire spaces (TBE-OP-11025)

Let `X` be pseudocompact with a basis of clopen sets, let `f n` be dense open sets and `U` a
nonempty open set. Choose nonempty clopen sets `C 0 ⊇ C 1 ⊇ ⋯` with `C 0 ⊆ U ∩ f 0` and
`C (n + 1) ⊆ C n ∩ f (n + 1)`. If the `C n` had empty intersection, the function sending `x` to
the least `n` with `x ∉ C n` would be locally constant, hence continuous, and unbounded, which is
impossible. So `U` meets `⋂ n, f n`. No separation axiom is assumed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11025

variable {X : Type*} [TopologicalSpace X]

/-- In a pseudocompact space, a decreasing sequence of nonempty clopen sets has nonempty
intersection. -/
theorem iInter_nonempty_of_antitone [PseudocompactSpace X] (C : ℕ → Set X)
    (hC : ∀ n, IsClopen (C n)) (hne : ∀ n, (C n).Nonempty) (hanti : Antitone C) :
    (⋂ n, C n).Nonempty := by
  by_contra hempty
  have hex : ∀ x, ∃ n, x ∉ C n := by
    intro x
    by_contra h
    push Not at h
    exact hempty ⟨x, mem_iInter.2 h⟩
  classical
  let F : X → ℕ := fun x ↦ Nat.find (hex x)
  have hfiber : ∀ k, F ⁻¹' {k} = (⋂ j ∈ {j | j < k}, C j) ∩ (C k)ᶜ := by
    intro k
    ext x
    simp only [mem_preimage, mem_singleton_iff, F, Nat.find_eq_iff, mem_inter_iff, mem_iInter,
      mem_compl_iff, not_not]
    tauto
  have hF : Continuous F := by
    refine (IsLocallyConstant.iff_isOpen_fiber.2 fun k ↦ ?_).continuous
    rw [hfiber]
    exact ((finite_lt_nat k).isOpen_biInter fun j _ ↦ (hC j).isOpen).inter
      (hC k).isClosed.isOpen_compl
  let f : C(X, ℝ) := ⟨fun x ↦ (F x : ℝ), continuous_of_discreteTopology.comp hF⟩
  obtain ⟨M, hM⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range f).1
  obtain ⟨x, hx⟩ := hne (⌈M⌉₊)
  have hle : ⌈M⌉₊ < F x := by
    by_contra h
    push Not at h
    exact Nat.find_spec (hex x) (hanti h hx)
  have : (F x : ℝ) ≤ M := hM ⟨x, rfl⟩
  have h2 : (⌈M⌉₊ : ℝ) < F x := by exact_mod_cast hle
  linarith [Nat.le_ceil M]

/-- A pseudocompact zero-dimensional space is a Baire space. -/
theorem baireSpace [PseudocompactSpace X] [ZeroDimensionalSpace X] : BaireSpace X := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro U hU hUne
  let S := {V : Set X // IsClopen V ∧ V.Nonempty}
  have step : ∀ (n : ℕ) (V : Set X), IsOpen V → V.Nonempty →
      ∃ c : S, c.val ⊆ V ∩ f n := by
    intro n V hV hVne
    obtain ⟨x, hxV, hxf⟩ := (hfd n).inter_open_nonempty V hV hVne
    obtain ⟨c, hc, hxc, hcV⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      (show x ∈ V ∩ f n from ⟨hxV, hxf⟩) (hV.inter (hfo n))
    exact ⟨⟨c, hc, x, hxc⟩, hcV⟩
  choose g hg using step
  let C : ℕ → S := fun n ↦ Nat.rec (g 0 U hU hUne)
    (fun n c ↦ g (n + 1) c.val c.property.1.isOpen c.property.2) n
  have hC0 : (C 0).val ⊆ U ∩ f 0 := hg 0 U hU hUne
  have hCs : ∀ n, (C (n + 1)).val ⊆ (C n).val ∩ f (n + 1) := fun n ↦
    hg (n + 1) (C n).val (C n).property.1.isOpen (C n).property.2
  have hanti : Antitone fun n ↦ (C n).val :=
    antitone_nat_of_succ_le fun n ↦ (hCs n).trans inter_subset_left
  obtain ⟨y, hy⟩ := iInter_nonempty_of_antitone (fun n ↦ (C n).val) (fun n ↦ (C n).property.1)
    (fun n ↦ (C n).property.2) hanti
  rw [mem_iInter] at hy
  refine ⟨y, (hC0 (hy 0)).1, mem_iInter.2 fun n ↦ ?_⟩
  cases n with
  | zero => exact (hC0 (hy 0)).2
  | succ n => exact (hCs n (hy (n + 1))).2

/-- `TBE-OP-11025` has a negative answer: every pseudocompact zero-dimensional space is a Baire
space. -/
theorem not_curated100Frontier11025 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11025 := by
  rintro ⟨X, _, hp, hz, hb⟩
  exact hb baireSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp11025
