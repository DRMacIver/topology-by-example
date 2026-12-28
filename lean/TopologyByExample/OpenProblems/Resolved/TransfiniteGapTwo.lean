/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapRank
public import TopologyByExample.OpenProblems.Resolved.WeakPairs
import Mathlib.Tactic

/-!
# The binary covering bounds and the weak dimension gap

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open Opit2Ch57To70
open scoped Ordinal

variable {Y : Type} [TopologicalSpace Y] [CompletelyNormalSpace Y]

/-- Binary open covers give disjoint closed pairs by taking complements. -/
theorem dim_two (h : Step (univ : Set Y) Limit) : TransfiniteDimMLe 2 (ω + 1) Y := by
  apply rank_pairs (A := fun U ↦ (U 1)ᶜ) (B := fun U ↦ (U 0)ᶜ) h
  rintro s ⟨-,-,ho,he⟩
  constructor
  · intro U hu
    obtain ⟨hv,hc⟩ := ho U hu
    refine ⟨(hv _).isClosed_compl,(hv _).isClosed_compl,disjoint_left.mpr ?_⟩
    intro x hx hy
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hc x
    fin_cases i
    · exact hy hi
    · exact hx hi
  · rintro ⟨P,Q,hp,hq⟩
    refine he ⟨fun i ↦ {P i.val,Q i.val}, ?_, iUnion_eq_univ_iff.mpr ?_⟩
    · rintro ⟨U,hu⟩
      obtain ⟨ho,hv,ha,hb,hd⟩ := hp U hu
      constructor
      · rintro _ (rfl|rfl)
        · exact ⟨ho,_,⟨0,rfl⟩,fun _ hx ↦ by_contra fun hn ↦ disjoint_left.mp hd hx (hb hn)⟩
        · exact ⟨hv,_,⟨1,rfl⟩,fun _ hx ↦ by_contra fun hn ↦ disjoint_left.mp hd (ha hn) hx⟩
      · rintro _ (rfl|rfl) _ (rfl|rfl) hne
        · exact (hne rfl).elim
        · exact hd
        · exact hd.symm
        · exact (hne rfl).elim
    · intro x
      obtain ⟨U,hu,hm⟩ := hq x (mem_univ x)
      exact ⟨⟨U,hu⟩,by simpa using hm⟩

/-- Disjoint open expansions work for weak pairs, including repeated empty entries. -/
theorem weak_two (h : Step (univ : Set Y) Limit) : TransfiniteDimWmLe 2 (ω + 1) Y := by
  classical
  apply rank_pairs (A := fun U ↦ U 0) (B := fun U ↦ U 1) h
  rintro s ⟨-,-,ho,-,he⟩
  constructor
  · intro U hu
    obtain ⟨hc,hd⟩ := ho U hu
    exact ⟨hc _,hc _,hd (by decide)⟩
  · rintro ⟨P,Q,hp,hq⟩
    let O := fun i : s ↦ fun F : Set Y ↦
      (if F = i.val 0 then P i.val else ∅) ∪ (if F = i.val 1 then Q i.val else ∅)
    have hm (i : s) (F : Set Y) (x : Y) : x ∈ O i F ↔
        (F = i.val 0 ∧ x ∈ P i.val) ∨ (F = i.val 1 ∧ x ∈ Q i.val) := by
      simp [O, Set.mem_ite_empty_right]
    refine he ⟨O,?_,iUnion_eq_univ_iff.mpr ?_⟩
    · intro i
      obtain ⟨ha,hb,ha',hb',hd⟩ := hp _ i.property
      constructor
      · intro F hf
        constructor
        · unfold O
          exact IsOpen.union (by split <;> first | assumption | exact isOpen_empty)
            (by split <;> first | assumption | exact isOpen_empty)
        · intro x hx
          rw [hm]
          obtain ⟨j,rfl⟩ := hf
          fin_cases j
          · exact .inl ⟨rfl,ha' hx⟩
          · exact .inr ⟨rfl,hb' hx⟩
      · intro F _ G _ hne
        apply disjoint_left.mpr
        intro x hx hy
        rcases (hm i F x).mp hx with ⟨hf,hf'⟩|⟨hf,hf'⟩ <;>
          rcases (hm i G x).mp hy with ⟨hg,hg'⟩|⟨hg,hg'⟩
        · exact hne (hf.trans hg.symm)
        · exact disjoint_left.mp hd hf' hg'
        · exact disjoint_left.mp hd hg' hf'
        · exact hne (hf.trans hg.symm)
    · intro x
      obtain ⟨U,hu,ha|ha⟩ := hq x (mem_univ x)
      · exact ⟨⟨U,hu⟩,mem_iUnion₂.mpr ⟨_,⟨0,rfl⟩,(hm _ _ _).mpr (.inl ⟨rfl,ha⟩)⟩⟩
      · exact ⟨⟨U,hu⟩,mem_iUnion₂.mpr ⟨_,⟨1,rfl⟩,(hm _ _ _).mpr (.inr ⟨rfl,ha⟩)⟩⟩

/-- The binary covering rank can be strictly smaller than the ternary rank. -/
theorem op4223 : ¬ FedorchukTransfiniteDimMStability := by
  intro h
  obtain ⟨Y,t,hc,hm,hu,hl⟩ := compactum
  let _ := metrizableSpaceMetric Y
  exact hl.dim le_rfl ((h 2 le_rfl Y hc hm _).mp (dim_two hu))

/-- Weak and ordinary ternary covering dimensions can differ on a compactum. -/
theorem op4596 : FedorchukTransfiniteDimWmLtDimM := by
  obtain ⟨Y,t,hc,hm,hu,hl⟩ := compactum
  let _ := metrizableSpaceMetric Y
  exact ⟨Y,t,ω + 1,hc,hm,.inl ⟨3,le_rfl,(WeakPairs.op4597 2 le_rfl Y hc hm _).mp
    (weak_two hu),hl.dim le_rfl⟩⟩

end TopologyByExample.OpenProblems.Resolved.Gap
