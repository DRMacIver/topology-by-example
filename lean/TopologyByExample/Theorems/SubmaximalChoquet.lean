/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalFiltered
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.PointGames
import Mathlib.Tactic.TypeStar

/-!
# The strong Choquet game on weakly compact-bounded submaximal spaces

At the frontier of the nonisolated part preserve just one point of the
frontier. Elsewhere one response meets each compact set at most finitely.
A compact set meeting infinitely many moves then gives a common point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

private theorem intersection (hw : WeaklyCompactBoundedSpace X)
    {x : ℕ → X} {U : ℕ → Set X} (hu : ∀ n, U n ∈ 𝓝 (x n)) (ha : Antitone U)
    {m : ℕ} (hf : ∀ K, IsCompact K → (K ∩ U m).Finite) :
    ∃ y, ∀ n, y ∈ U n := by
  obtain ⟨K, hk, hh⟩ := hw (fun n ↦ interior (U n)) (fun _ ↦ isOpen_interior)
    (fun n ↦ ⟨_, mem_interior_iff_mem_nhds.mpr (hu n)⟩)
  have he : ∃ᶠ n in atTop, ∃ y ∈ K ∩ U m, y ∈ U n := by
    refine (hh.and_eventually (eventually_ge_atTop m)).mono ?_
    rintro n ⟨⟨y, hy, hy'⟩, hmn⟩
    exact ⟨y, ⟨hy', ha hmn (interior_subset hy)⟩, interior_subset hy⟩
  obtain ⟨y, -, hy⟩ := (hf K hk).frequently_exists.mp he
  refine ⟨y, fun n ↦ ?_⟩
  obtain ⟨k, hk, hmk⟩ := frequently_atTop.mp hy n
  exact ha hk hmk

/-- A tactic wins the strong Choquet game in every weakly compact-bounded
submaximal space. -/
theorem stronglyChoquet_of_weaklyCompactBounded (h : SubmaximalSpace X)
    (hw : WeaklyCompactBoundedSpace X) : StronglyChoquetSpace X := by
  let E := {x : X | ¬ IsOpen ({x} : Set X)}
  have hc : IsClosed E := by
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨{x}, singleton_subset_iff.mpr hx, ?_, rfl⟩)
    exact not_not.mp hx
  have hd : IsDiscrete (frontier E) := NodecSpace.iff_discrete.mp h.nodec _
    (isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hc))
  apply StronglyChoquetSpace.tactic
    (fun _ x _ V ↦ (∀ K, IsCompact K → (K ∩ V).Finite) ∨
      x ∈ frontier E ∧ V ∩ frontier E ⊆ {x})
  · intro _ x U hu
    by_cases hx : x ∈ E
    · by_cases hi : x ∈ interior E
      · exact ⟨U ∩ E, inter_mem hu (mem_interior_iff_mem_nhds.mp hi), inter_subset_left,
          .inl fun _ hk ↦ h.finite_nonisolated hk inter_subset_left fun _ hy ↦ hy.2.2⟩
      have hf : x ∈ frontier E := ⟨subset_closure hx, hi⟩
      obtain ⟨V, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hf
      have hxV : x ∈ V := (he.ge (mem_singleton _)).1
      exact ⟨U ∩ V, inter_mem hu (ho.mem_nhds hxV), inter_subset_left,
        .inr ⟨hf, fun _ hy ↦ he.le ⟨hy.1.2, hy.2⟩⟩⟩
    have ho : IsOpen ({x} : Set X) := not_not.mp hx
    exact ⟨{x}, ho.mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hu),
      .inl fun _ _ ↦ (finite_singleton _).subset inter_subset_right⟩
  intro x U hu ha hs
  choose V _ _ hr hn using hs
  by_cases he : ∃ n, ∀ K, IsCompact K → (K ∩ V n).Finite
  · obtain ⟨n, hf⟩ := he
    exact intersection hw hu ha (m := n + 1) fun K hk ↦
      (hf K hk).subset (inter_subset_inter_right _ (hn n))
  have hb (n) := (hr n).resolve_left fun h ↦ he ⟨n, h⟩
  refine ⟨x 0, fun n ↦ ?_⟩
  cases n with
  | zero => exact mem_of_mem_nhds (hu 0)
  | succ n =>
    have hm := mem_of_mem_nhds (hu (n + 1))
    have heq : x (n + 1) = x 0 :=
      (hb 0).2 ⟨hn 0 (ha (Nat.succ_le_succ (Nat.zero_le n)) hm), (hb _).1⟩
    exact heq ▸ hm

end TopologyByExample.SubmaximalSpace
