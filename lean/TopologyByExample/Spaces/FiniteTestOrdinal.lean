/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestExamples
public import TopologyByExample.Spaces.FiniteTestTailPartition
public import TopologyByExample.Spaces.FiniteTestTraces

/-!
# Two stabilising systems on the countable ordinals

Bounded tests see every countable cut. Both systems stabilise in
every individual column, giving the cofinal obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set

theorem equalities_stabilise : (equalities OmegaOne).Stabilises
    (Function.Embedding.refl OmegaOne) := by
  intro i
  change OmegaOne at i
  refine ⟨i, fun y z hy hz ↦ ?_⟩
  change bit ({i} : Set OmegaOne) y = bit {i} z
  simp [bit, hy.ne', hz.ne']

theorem bounded_stabilises : bounded.Stabilises (Function.Embedding.refl OmegaOne) := by
  intro i
  change OmegaOne at i
  refine ⟨i, fun y z hy hz ↦ ?_⟩
  change (if y < i then some y else none) = (if z < i then some z else none)
  rw [ite_eq_right hy.not_gt, ite_eq_right hz.not_gt]

theorem bounded_small : bounded.SmallColumns := by
  intro i
  let j : OmegaOne := i
  apply (((OmegaOne.countable_Iio j).image some).insert none).mono
  rintro _ ⟨y, rfl⟩
  let z : OmegaOne := y
  change (if z < j then some z else none) ∈ _
  split
  · rename_i hy
    exact Or.inr ⟨z, hy, rfl⟩
  exact Or.inl rfl

theorem bounded_reads (A : Set OmegaOne) (ha : A.Countable) :
    ∃ i, bounded.Reads A i := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ha
  obtain ⟨i, hi⟩ := exists_gt b
  refine ⟨i, ?_⟩
  intro y hy z hz
  change OmegaOne at y z
  have he := (hb hy).trans_lt hi
  change (if (y : OmegaOne) < i then some y else none) ≠
    (if (z : OmegaOne) < i then some z else none)
  rw [ite_eq_left he]
  split
  · exact fun h ↦ hz (Option.some.inj h ▸ hy)
  exact Option.some_ne_none _

theorem bounded_cut (A : Set OmegaOne) (ha : A.Countable) : bounded.LocalCut A :=
  bounded.local_of_reads (bounded_reads A ha).choose_spec

theorem bounded_pseudo : PseudonormalSpace bounded.Space :=
  bounded.pseudo_iff.mpr bounded_cut

theorem Data.LocalCut.compl {D : Data} {A : Set D.Y} (h : D.LocalCut A) :
    D.LocalCut Aᶜ := by
  obtain ⟨f, hf⟩ := h
  refine ⟨f, fun x hx z hz ↦ ?_⟩
  obtain ⟨i, hi, hj, hne⟩ := hf z (not_not.mp hz) x hx
  exact ⟨i, hj, hi, hne.symm⟩

theorem bounded_iff (A : Set OmegaOne) :
    bounded.LocalCut A ↔ A.Countable ∨ Aᶜ.Countable := by
  constructor
  · intro h
    by_contra! hn
    refine bounded_stabilises.no_cut ?_ ?_ h
    · rintro ⟨b, hb⟩
      exact hn.1 ((OmegaOne.countable_Iic b).mono fun _ hx ↦ hb hx)
    rintro ⟨b, hb⟩
    exact hn.2 ((OmegaOne.countable_Iic b).mono fun _ hx ↦ hb hx)
  rintro (ha | ha)
  · exact bounded_cut A ha
  have h := (bounded_cut _ ha).compl
  change bounded.LocalCut (Aᶜᶜ : Set OmegaOne) at h
  rwa [compl_compl] at h

end TopologyByExample.FiniteTests
