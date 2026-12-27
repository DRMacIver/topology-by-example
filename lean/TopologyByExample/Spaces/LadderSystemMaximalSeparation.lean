/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemMaximal
public import TopologyByExample.Spaces.LadderSystemScreens
public import TopologyByExample.Spaces.LadderSystemDevelopment
public import TopologyByExample.Spaces.LadderSystemCountable

/-!
# Limitations of maximal ladder systems

On uncountably many nodes maximality prevents grading. On infinitely
many tips it prevents pseudonormality, since a screen for a countable
family of tips would yield an infinite set escaping every ladder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Data

open Set Space

variable {I N : Type} {A : Data I N}

theorem Maximal.not_graded (h : A.Maximal) (hn : ¬ Countable N) : ¬ A.Graded := by
  rintro ⟨r, hr⟩
  have aux (l : ℕ) : {u | r u = l}.Finite := by
    by_contra hi
    obtain ⟨i, hi⟩ := h _ hi
    obtain ⟨m, hm⟩ := hr i (l + 1)
    refine hi (((finite_lt_nat m).image (A.s i)).subset ?_)
    rintro _ ⟨he, n, rfl⟩
    refine ⟨n, show n < m from lt_of_not_ge fun hle ↦ ?_, rfl⟩
    exact Nat.not_succ_le_self l ((hm n hle).trans_eq he)
  apply hn
  exact countable_univ_iff.mp ((countable_iUnion fun n ↦ (aux n).countable).mono
    fun x _ ↦ mem_iUnion.mpr ⟨r x, rfl⟩)

theorem Maximal.not_pseudonormal [Infinite I] (h : A.Maximal) :
    ¬ PseudonormalSpace A.Space := by
  intro hp
  let e := Infinite.natEmbedding I
  obtain ⟨f, hf⟩ := A.separated_countable (countable_range e)
  obtain ⟨g, hg⟩ := A.pseudonormal_iff.mp hp _ (countable_range e)
  let k (i : I) := max (f i) (g i)
  let u (n : ℕ) := A.s (e n) (k (e n))
  have hf' : A.Cuts (range e) k := hf.increase fun _ ↦ le_max_left _ _
  have hu : Function.Injective u := by
    intro n m he
    exact e.injective (hf' _ (mem_range_self n) _ (mem_range_self m) _ le_rfl _ le_rfl he)
  obtain ⟨i, hi⟩ := h (range u) (infinite_range_of_injective hu)
  let b := k i + 1
  obtain ⟨_, ⟨⟨n, rfl⟩, m, he⟩, hn⟩ :=
    hi.exists_notMem_finite ((finite_lt_nat b).image (A.s i))
  have hm : k i < m := Nat.succ_le_iff.mp (le_of_not_gt fun hlt ↦ hn ⟨m, hlt, he⟩)
  by_cases he' : i ∈ range e
  · have h' := hf' i he' _ (mem_range_self n) m hm.le _ le_rfl he
    have hu' : A.s i (k i) = u n := by rw [h']
    exact hm.ne (A.inj i (hu'.trans he.symm))
  exact disjoint_left.mp (hg _ (mem_range_self n) _ he')
    (show node (u n) ∈ A.basic (e n) (g (e n)) from
      node_mem_basic.mpr ⟨_, le_max_right _ _, rfl⟩)
    (node_mem_basic.mpr ⟨m, (le_max_right _ _).trans hm.le, he⟩)

theorem Graded.not_pseudocompact (h : A.Graded) (hn : ¬ Countable N) :
    ¬ PseudocompactSpace A.Space :=
  fun hp ↦ (A.pseudocompact_iff.mp hp).not_graded hn h

end TopologyByExample.LadderSystems.Data
