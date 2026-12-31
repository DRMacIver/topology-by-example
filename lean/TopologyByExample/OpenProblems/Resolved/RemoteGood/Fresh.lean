/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RemoteGood.Bad
import Mathlib.Tactic

/-!
# One fresh column per requirement

At each stage keep the rows realizing a given target for each finite
list of earlier requirements. There are fewer lists than columns in the
current block. The bound for bad columns lets a single choice work for
all lists whose sets of realizing rows are still rich.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.RemoteGood

open Cardinal hiding univ

variable {J B L : Type} [Infinite J] {μ : Cardinal.{0}} {v : J → L × Set J → B}

theorem earlier_lists [LinearOrder L] (a : L) (ha : #(Iio a) < #(Set J)) :
    #{s : Finset L // ∀ b ∈ s, b < a} < #(Set J) := by
  classical
  let k (s : {s : Finset L // ∀ b ∈ s, b < a}) := s.val.subtype (· < a)
  have hk : Function.Injective k := by
    intro s t h
    have he := congrArg (Finset.map (Function.Embedding.subtype (· < a))) h
    unfold k at he
    rwa [Finset.subtype_map_of_mem s.property, Finset.subtype_map_of_mem t.property,
      Subtype.val_inj] at he
  have hf : #(Finset (Iio a)) ≤ #(List (Iio a)) :=
    mk_le_of_surjective (f := List.toFinset) fun s ↦ ⟨s.toList, Finset.toList_toFinset s⟩
  apply (mk_le_of_injective hk).trans_lt
  refine (hf.trans (mk_list_le_max _)).trans_lt (max_lt ?_ ha)
  rw [mk_set]
  exact (aleph0_le_mk J).trans_lt (cantor _)

theorem fresh [LinearOrder L] (hm : ℵ₀ ≤ μ) (hb : #B ≤ μ) (hj : μ ≤ #J)
    (a : L) (ha : #(Iio a) < #(Set J))
    (S : Finset L → Set J) (g : Finset L → J → B) :
    ∃ c : Set J, ∀ s : Finset L, (∀ b ∈ s, b < a) → Rich μ v s (S s) →
      Rich μ v (insert a (s : Set L)) (S s ∩ {j | v j (a, c) = g s j}) := by
  classical
  let D := {s : Finset L // ∀ b ∈ s, b < a}
  let F (s : D) := {c | Rich μ v s.val (S s.val) ∧
    c ∈ bad μ v s.val (S s.val) a (g s.val)}
  have hF (s : D) : #(F s) ≤ #J := by
    by_cases hr : Rich μ v s.val (S s.val)
    · have hao : a ∉ (s.val : Set L) := fun h ↦ lt_irrefl _ (s.property a h)
      have hsub : F s ⊆ bad μ v s.val (S s.val) a (g s.val) := fun _ hc ↦ hc.2
      exact (mk_le_mk_of_subset hsub).trans (small_bad hm hb hj hr hao _)
    have : F s = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun _ h ↦ hr h.1
    simp [this]
  have hk : #J < #(Set J) := by rw [mk_set]; exact cantor _
  have hlt : #(⋃ s, F s) < #(Set J) :=
    (mk_iUnion_le _).trans_lt (mul_lt_of_lt ((aleph0_le_mk J).trans hk.le)
      (earlier_lists a ha) ((ciSup_le' hF).trans_lt hk))
  obtain ⟨c, hc⟩ : ∃ c, c ∉ ⋃ s, F s := by
    by_contra! h
    rw [Set.eq_univ_iff_forall.mpr h, mk_univ] at hlt
    exact lt_irrefl _ hlt
  exact ⟨c, fun s hs hr ↦ by
    by_contra hn
    exact hc (mem_iUnion.mpr ⟨⟨s, hs⟩, hr, hn⟩)⟩

end TopologyByExample.OpenProblems.Resolved.RemoteGood
