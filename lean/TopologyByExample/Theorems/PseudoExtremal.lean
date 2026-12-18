/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalExtremal
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Countable extremally disconnected pseudocompact spaces

The first-exit argument is adapted from the proof of pseudocompact Baire
in FrontierMinedCurated100Shard08Part02. We obtain local connectedness
by thinning families of disjoint open sets by countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Nested nonempty clopen sets in a pseudocompact space have nonempty intersection. -/
theorem PseudocompactSpace.clopen_intersection [PseudocompactSpace X]
    (C : ℕ → Set X) (hc : ∀ n, IsClopen (C n)) (hn : ∀ n, (C n).Nonempty)
    (ha : Antitone C) : (⋂ n, C n).Nonempty := by
  classical
  by_contra he
  have hex (x : X) : ∃ n, x ∉ C n := by
    by_contra! h
    exact he ⟨x, mem_iInter.mpr h⟩
  let F (x : X) := Nat.find (hex x)
  have hF : Continuous F := by
    refine (IsLocallyConstant.iff_isOpen_fiber.mpr fun k ↦ ?_).continuous
    have hf : F ⁻¹' {k} = (⋂ j ∈ Iio k, C j) ∩ (C k)ᶜ := by
      ext x
      simp only [mem_preimage, mem_singleton_iff, F, Nat.find_eq_iff, mem_inter_iff,
        mem_iInter, mem_Iio, mem_compl_iff, not_not, and_comm]
    rw [hf]
    exact ((finite_Iio k).isOpen_biInter fun j _ ↦ (hc j).isOpen).inter
      (hc k).isClosed.isOpen_compl
  let f : C(X, ℝ) := ⟨fun x ↦ (F x : ℝ), continuous_of_discreteTopology.comp hF⟩
  obtain ⟨M, hM⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range f).1
  obtain ⟨n, hnM⟩ := exists_nat_gt M
  obtain ⟨x, hx⟩ := hn n
  have hlt : (F x : ℝ) < n := lt_of_le_of_lt (hM ⟨x, rfl⟩) hnM
  exact Nat.find_spec (hex x) (ha (Nat.cast_lt.mp hlt).le hx)

private def rich (V : Set X) : Prop :=
  ∃ D : ℕ → Set X, (∀ n, IsOpen (D n) ∧ (D n).Nonempty ∧ D n ⊆ V) ∧
    Pairwise (fun i j ↦ Disjoint (D i) (D j))

variable [ExtremallyDisconnected X]

private theorem thin {V : Set X} (hc : IsClopen V) (hr : rich V) (x : X) :
    ∃ U : Set X, IsClopen U ∧ rich U ∧ U ⊆ V ∧ x ∉ U := by
  obtain ⟨D, hd, hp⟩ := hr
  let W (b : ℕ) := ⋃ i, D (2 * i + b)
  have ho (b) : IsOpen (W b) := isOpen_iUnion fun _ ↦ (hd _).1
  have heo : Disjoint (W 0) (W 1) := by
    refine disjoint_iUnion_left.mpr fun i ↦ disjoint_iUnion_right.mpr fun j ↦ ?_
    exact hp (show 2 * i + 0 ≠ 2 * j + 1 by omega)
  have hdj := ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen heo (ho 0) (ho 1)
  have h : ∃ b, x ∉ closure (W b) := by
    by_cases hx : x ∈ closure (W 0)
    · exact ⟨1, disjoint_left.mp hdj hx⟩
    exact ⟨0, hx⟩
  obtain ⟨b, hb⟩ := h
  refine ⟨closure (W b), ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ (ho b)⟩,
    ⟨fun i ↦ D (2 * i + b), fun i ↦ ⟨(hd _).1, (hd _).2.1, ?_⟩, ?_⟩,
    closure_minimal (iUnion_subset fun _ ↦ (hd _).2.2) hc.isClosed, hb⟩
  · exact (subset_iUnion (fun j ↦ D (2 * j + b)) i).trans subset_closure
  intro i j hij
  exact hp (show 2 * i + b ≠ 2 * j + b by omega)

variable [Countable X] [PseudocompactSpace X]

private theorem not_rich (x : X) : ¬ rich (univ : Set X) := by
  intro h
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let S := {V : Set X // IsClopen V ∧ rich V}
  have step (n : ℕ) (V : S) : ∃ U : S, U.val ⊆ V.val ∧ e n ∉ U.val := by
    obtain ⟨U, hu, hr, hsub, hn⟩ := thin V.property.1 V.property.2 (e n)
    exact ⟨⟨U, hu, hr⟩, hsub, hn⟩
  choose F hF using step
  let C : ℕ → S := Nat.rec ⟨univ, isClopen_univ, h⟩ F
  have hn (n : ℕ) : (C n).val.Nonempty := by
    obtain ⟨D, hd, -⟩ := (C n).property.2
    exact (hd 0).2.1.mono (hd 0).2.2
  obtain ⟨y, hy⟩ := PseudocompactSpace.clopen_intersection (fun n ↦ (C n).val)
    (fun n ↦ (C n).property.1) hn (antitone_nat_of_succ_le fun n ↦ (hF n (C n)).1)
  obtain ⟨n, rfl⟩ := he y
  exact (hF n (C n)).2 (mem_iInter.mp hy (n + 1))

/-- Every countable extremally disconnected pseudocompact space is locally connected. -/
theorem countable_extremallyDisconnected_pseudocompact_locallyConnected :
    LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x N hN
  refine connected_basis_of_no_disjoint_sequence ?_ univ_mem hN
  intro V ho hd hm
  exact not_rich x ⟨V, fun i ↦ ⟨ho i, (hm i).mono inter_subset_left, subset_univ _⟩, hd⟩

end TopologyByExample
