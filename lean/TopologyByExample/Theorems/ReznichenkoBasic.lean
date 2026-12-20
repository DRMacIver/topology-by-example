/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Reznichenko
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Sequences

/-!
# The Reznichenko property and closure

The Reznichenko property forces T₁. On T₁ spaces the Fréchet–Urysohn property
suffices by taking singleton blocks from an injective sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ReznichenkoSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Equivalent formulation using sets of points and eventual intersection. -/
theorem iff_sets : ReznichenkoSpace X ↔
    ∀ (A : Set X) (x : X), x ∈ closure A → x ∉ A →
    ∃ B : ℕ → Set X, (∀ n, (B n).Finite ∧ B n ⊆ A) ∧
      Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
      ∀ U : Set X, IsOpen U → x ∈ U → ∀ᶠ n in atTop, (B n ∩ U).Nonempty := by
  classical
  constructor
  · intro h A x hx ho
    obtain ⟨F, hf, hd, he⟩ := h A x hx ho
    refine ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hf n⟩,
      fun _ _ hn ↦ Finset.disjoint_coe.mpr (hd hn), fun U hu hxu ↦ ?_⟩
    rw [← Nat.cofinite_eq_atTop]
    filter_upwards [(he U hu hxu).compl_mem_cofinite] with n hn
    exact Set.ne_empty_iff_nonempty.mp hn
  intro h A x hx ho
  obtain ⟨B, hb, hd, he⟩ := h A x hx ho
  let F (n : ℕ) := (hb n).1.toFinset
  have hF (n) : (F n : Set X) = B n := (hb n).1.coe_toFinset
  refine ⟨F, fun n ↦ ?_, fun i j hn ↦ ?_, fun U hu hxu ↦ ?_⟩
  · rw [hF]
    exact (hb n).2
  · apply Finset.disjoint_coe.mp
    rw [hF, hF]
    exact hd hn
  have hm := he U hu hxu
  rw [← Nat.cofinite_eq_atTop] at hm
  refine (mem_cofinite.mp hm).subset fun n hn ↦ ?_
  change (F n : Set X) ∩ U = ∅ at hn
  rw [hF] at hn
  exact fun hh ↦ Set.ne_empty_iff_nonempty.mpr hh hn

/-- The union of the blocks gives countable tightness. -/
theorem countablyTight (h : ReznichenkoSpace X) : CountablyTightSpace X := by
  constructor
  intro A x hx
  by_cases hm : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.mpr hm, countable_singleton _, subset_closure rfl⟩
  obtain ⟨B, hb, -, he⟩ := iff_sets.mp h A x hx hm
  refine ⟨_, iUnion_subset fun n ↦ (hb n).2, countable_iUnion fun n ↦ (hb n).1.countable,
    mem_closure_iff.mpr fun U hu hxu ↦ ?_⟩
  obtain ⟨n, y, hy, hyu⟩ := (he U hu hxu).exists
  exact ⟨y, hyu, mem_iUnion.mpr ⟨n, hy⟩⟩

/-- If a singleton had another point in its closure, disjoint blocks could not
meet even the whole space eventually. -/
theorem t1 (h : ReznichenkoSpace X) : T1Space X := by
  constructor
  intro y
  refine isClosed_of_closure_subset fun x hx ↦ by_contra fun hne ↦ ?_
  obtain ⟨B, hb, hd, he⟩ := iff_sets.mp h _ _ hx hne
  obtain ⟨N, hn⟩ := eventually_atTop.mp (he univ isOpen_univ (mem_univ _))
  have hy (n : ℕ) (hm : n ≥ N) : y ∈ B n := by
    obtain ⟨z, hz, -⟩ := hn n hm
    rwa [← show z = y from (hb n).2 hz]
  exact Set.disjoint_left.mp (hd (Nat.ne_of_lt (Nat.lt_succ_self N))) (hy N le_rfl)
    (hy _ (Nat.le_succ N))

/-- A convergent sequence approaching a limit outside its range in a T₁ space
contains infinitely many distinct points converging as a set. -/
theorem of_frechet [FrechetUrysohnSpace X] [T1Space X] : ReznichenkoSpace X := by
  refine iff_sets.mpr fun A x hx hm ↦ ?_
  obtain ⟨f, hf, ht⟩ := mem_closure_iff_seq_limit.mp hx
  have hi : (range f).Infinite := by
    intro hfin
    exact hm (range_subset_iff.mpr hf (hfin.isClosed.mem_of_tendsto ht
      (Eventually.of_forall mem_range_self)))
  let g : ℕ → range f := hi.natEmbedding _
  have hg : Function.Injective g := (hi.natEmbedding _).injective
  refine ⟨fun n ↦ {(g n).val}, fun n ↦ ⟨finite_singleton _,
    singleton_subset_iff.mpr (range_subset_iff.mpr hf (g n).property)⟩,
    fun _ _ hne ↦ disjoint_singleton.mpr (fun he ↦ hne (hg (Subtype.ext he))),
    fun U hu hxU ↦ ?_⟩
  rw [← Nat.cofinite_eq_atTop] at ht ⊢
  have hfin : (range f \ U).Finite := ((mem_cofinite.mp (ht (hu.mem_nhds hxU))).image f).subset
    (by rintro _ ⟨⟨i, rfl⟩, hi⟩; exact ⟨i, hi, rfl⟩)
  have hi' : Function.Injective (Subtype.val ∘ g) := Subtype.val_injective.comp hg
  filter_upwards [(hfin.preimage hi'.injOn).compl_mem_cofinite] with n hn
  exact ⟨_, rfl, by_contra fun h ↦ hn ⟨(g n).property, h⟩⟩

end TopologyByExample.ReznichenkoSpace
