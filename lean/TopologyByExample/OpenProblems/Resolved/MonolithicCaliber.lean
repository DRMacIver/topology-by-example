/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Tactic.Choose

/-!
# Caliber from small projections of a binary cube

An ω₁-indexed family of basic open sets tests at most ℵ₁ coordinates
altogether. A countable sample dense on those coordinates meets every
test. Some single member of the sample must therefore meet uncountably
many of the original open sets.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.MonolithicCube

private abbrev I := OrdinalCombinatorics.OmegaOne

private theorem size_I : #I = ℵ₁ := by
  simp [I, OrdinalCombinatorics.OmegaOne, RudinDowker.Index]

private theorem test {X A : Type} [TopologicalSpace X] {r : X → A → Bool}
    (hi : IsInducing r) (U : Set X) (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ (x : X) (s : Finset A), ∀ y : X, (∀ a ∈ s, r y a = r x a) → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp ho
  obtain ⟨x, hx⟩ := hn
  obtain ⟨s, u, hs, hsub⟩ := isOpen_pi_iff.mp hv (r x) hx
  refine ⟨x, s, fun y he => hsub fun a ha => ?_⟩
  rw [he a ha]
  exact (hs a ha).2

/-- Countable samples for all projections to at most ℵ₁ coordinates
suffice for caliber ℵ₁. -/
public theorem caliber {X A : Type} [TopologicalSpace X] (r : X → A → Bool)
    (hi : IsInducing r) (h : ∀ S : Set A, #S ≤ ℵ₁ → ∃ D : Set X, D.Countable ∧
      Dense ((fun x (a : S) ↦ r x a.val) '' D)) :
    HasCaliber X OrdinalCombinatorics.OmegaOne := by
  intro U hu
  choose x s hs using fun i => test hi (U i) (hu i).1 (hu i).2
  let S := ⋃ i, (s i : Set A)
  have hS : #S ≤ ℵ₁ := by
    refine (mk_iUnion_le _).trans (mul_le_of_le aleph0_lt_aleph_one.le size_I.le ?_)
    exact ciSup_le' fun i => (mk_le_aleph0_iff.mpr
      (s i).finite_toSet.countable).trans aleph0_lt_aleph_one.le
  obtain ⟨D, hd, hdense⟩ := h S hS
  have hit (i : I) : ∃ y ∈ D, y ∈ U i := by
    let f (y : X) (a : S) := r y a.val
    let F : Set S := Subtype.val ⁻¹' (s i : Set A)
    have hf : F.Finite := (s i).finite_toSet.preimage Subtype.val_injective.injOn
    let V : Set (S → Bool) := ⋂ a ∈ F, {g | g a = f (x i) a}
    have hv : IsOpen V := by
      refine hf.isOpen_biInter fun a _ => ?_
      change IsOpen ((fun g : S → Bool => g a) ⁻¹' {f (x i) a})
      exact (isOpen_discrete _).preimage (continuous_apply a)
    obtain ⟨_, hg, y, hy, rfl⟩ := dense_iff_inter_open.mp hdense V hv
      ⟨f (x i), mem_iInter₂.mpr fun _ _ => rfl⟩
    refine ⟨y, hy, hs i y fun a ha => ?_⟩
    exact mem_iInter₂.mp hg ⟨a, mem_iUnion.mpr ⟨i, ha⟩⟩ ha
  let B (y : X) := {i : I | y ∈ U i}
  have big : ∃ y ∈ D, ¬ (B y).Countable := by
    by_contra! hall
    have hc : (univ : Set I).Countable := by
      refine (hd.biUnion hall).mono fun i _ => ?_
      obtain ⟨y, hy, hy'⟩ := hit i
      exact mem_biUnion hy hy'
    exact aleph0_lt_aleph_one.not_ge
      (size_I.ge.trans (mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)))
  obtain ⟨y, _, hy⟩ := big
  refine ⟨B y, le_antisymm (mk_set_le _) ?_, y, mem_iInter₂.mpr fun _ hmem => hmem⟩
  rw [show #OrdinalCombinatorics.OmegaOne = ℵ₁ from size_I, aleph_one_le_iff,
    ← not_le, mk_le_aleph0_iff]
  exact hy

end TopologyByExample.OpenProblems.Resolved.MonolithicCube
