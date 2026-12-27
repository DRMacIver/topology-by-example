/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests
public import Mathlib.Order.Filter.Cocardinal

/-!
# A convergence obstruction to small diagonals

Convergence along the cocountable filter can only occur on a
countable range. In particular, in a nonempty product only
countably many factors can be nontrivial.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- A net converging along the cocountable filter has countable range. -/
theorem countable_range_of_tendsto (h : SmallDiagonal X) {f : ι → X} {x : X}
    (hf : Tendsto f cocountable (𝓝 x)) : (range f).Countable := by
  let g := fun i ↦ (f i, x)
  have hg : Tendsto g cocountable (𝓝 (x, x)) := hf.prodMk_nhds tendsto_const_nhds
  have hc : (range g ∩ (diagonal X)ᶜ).Countable := by
    by_contra hu
    obtain ⟨T, ht, htu, ho⟩ := iff_on.mp h _ inter_subset_right hu
    have hn : (x, x) ∉ closure T := fun hp ↦ ho hp rfl
    have hh := mem_cocountable.mp (hg (isClosed_closure.isOpen_compl.mem_nhds hn))
    refine htu ((hh.image g).mono ?_)
    intro p hp
    obtain ⟨i, rfl⟩ := (ht hp).1
    exact ⟨i, fun hn ↦ hn (subset_closure hp), rfl⟩
  refine ((hc.image Prod.fst).insert x).mono ?_
  rintro _ ⟨i, rfl⟩
  by_cases he : f i = x
  · exact .inl he
  exact .inr ⟨g i, ⟨mem_range_self i, he⟩, rfl⟩

/-- An injective net converging along the cocountable filter has
countably many indices. -/
theorem countable_of_tendsto (h : SmallDiagonal X) {f : ι → X} {x : X}
    (hf : Tendsto f cocountable (𝓝 x)) (hi : Injective f) : Countable ι :=
  countable_univ_iff.mp (((countable_range_of_tendsto h hf).preimage hi).mono
    fun i _ ↦ (show f i ∈ range f from mem_range_self i))

/-- A point with only cocountable neighbourhoods forces countability. -/
theorem countable_of_cocountable (h : SmallDiagonal X) {x : X}
    (hx : ∀ U : Set X, x ∈ U → IsOpen U → Uᶜ.Countable) : Countable X :=
  countable_of_tendsto h (f := id)
    ((nhds_basis_opens x).tendsto_right_iff.mpr fun U hh ↦
      mem_cocountable.mpr (hx U hh.1 hh.2)) injective_id

/-- Changing one coordinate at a time gives a convergent net. -/
theorem tendsto_update {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    [DecidableEq ι] {κ : Type*} {j : κ → ι} (hj : Injective j)
    (b : ∀ i, A i) (c : ∀ i, A (j i)) :
    Tendsto (fun i ↦ Function.update b (j i) (c i)) cocountable (𝓝 b) := by
  refine tendsto_pi_nhds.mpr fun k ↦ tendsto_const_nhds.congr' (mem_cocountable.mpr ?_)
  refine ((countable_singleton k).preimage hj).mono ?_
  intro i hi
  by_contra hn
  exact hi (Function.update_of_ne (Ne.symm hn) _ _).symm

/-- A nonempty product with small diagonal has only countably many
nontrivial factors. -/
theorem countable_nontrivial {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
    [Nonempty (∀ i, A i)] (h : SmallDiagonal (∀ i, A i)) :
    {i | Nontrivial (A i)}.Countable := by
  classical
  let b := Classical.arbitrary (∀ i, A i)
  let J := {i | Nontrivial (A i)}
  choose c hc using fun i : J ↦ by
    have : Nontrivial (A i.val) := i.property
    exact exists_ne (b i.val)
  refine countable_coe_iff.mp (countable_of_tendsto h
    (tendsto_update Subtype.val_injective b c) ?_)
  intro i j he
  by_contra hn
  have hne : i.val ≠ j.val := fun hh ↦ hn (Subtype.ext hh)
  have he' : (update b i.val (c i)) i.val = (update b j.val (c j)) i.val := congrFun he i.val
  rw [Function.update_self, Function.update_of_ne hne] at he'
  exact hc i he'

end TopologyByExample.SmallDiagonal
