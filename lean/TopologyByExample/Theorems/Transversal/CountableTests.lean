/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Character
public import TopologyByExample.Theorems.Transversal.KNetwork
import TopologyByExample.Theorems.NetworkExtensions
import TopologyByExample.Theorems.IdealPointCompact
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaCsNetwork

/-!
# Countably many tests for convergence on a countable set

Test that a converging set is almost contained in a member of each
of countably many lists. Finite intersections with finite corrections
then give a network. In an almost discrete space they suffice for
compact sets, too.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal

variable {X I : Type*} [TopologicalSpace X] [Countable X] [Countable I]
  {x : X} {E : I → ℕ → Set X}

/-- Each test must supply one set almost containing the proposed converging set. -/
def TestsConvergence (x : X) (E : I → ℕ → Set X) : Prop :=
  ∀ A, Converges x A ↔ ∀ i, ∃ n, (A \ E i n).Finite

private def piece (E : I → ℕ → Set X) (J : Set (I × ℕ)) : Set X :=
  {a | ∀ p ∈ J, a ∈ E p.1 p.2}

private theorem approximate (h : TestsConvergence x E) {A U : Set X} (ha : Converges x A)
    (hu : U ∈ 𝓝 x) :
    ∃ J : Set (I × ℕ), J.Finite ∧ (A \ piece E J).Finite ∧ (piece E J \ U).Finite := by
  classical
  choose n hn using (h A).mp ha
  have left (F : Set I) (hf : F.Finite) :
      (A \ piece E ((fun i ↦ (i, n i)) '' F)).Finite := by
    refine (hf.biUnion fun i _ ↦ hn i).subset fun a ha ↦ ?_
    by_contra he
    apply ha.2
    rintro _ ⟨i, hi, rfl⟩
    exact not_not.mp fun hb ↦ he (mem_iUnion₂.mpr ⟨i, hi, ha.1, hb⟩)
  by_contra he
  obtain ⟨e, he'⟩ := Countable.exists_injective_nat I
  obtain ⟨u, hu'⟩ := Countable.exists_injective_nat X
  let F (k : ℕ) := e ⁻¹' Iic k
  have hf (k) : (F k).Finite := (finite_Iic k).preimage he'.injOn
  let J (k) := (fun i ↦ (i, n i)) '' F k
  have hs (k) : (piece E (J k) \ U).Infinite :=
    fun ht ↦ he ⟨J k, (hf k).image _, left _ (hf k), ht⟩
  choose a ha using fun k ↦ ((hs k).sdiff ((finite_Iic k).preimage hu'.injOn)).nonempty
  have hc : Converges x (range a) := by
    apply (h _).mpr
    intro i
    refine ⟨n i, ((finite_Iio (e i)).image a).subset ?_⟩
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    refine ⟨k, ?_, rfl⟩
    change k < e i
    exact lt_of_not_ge fun hl ↦ hk ((ha k).1.1 (i, n i) ⟨i, hl, rfl⟩)
  obtain ⟨k, hk⟩ := ((hc U hu).image u).bddAbove
  exact (ha k).2 (hk ⟨a k, ⟨mem_range_self _, (ha k).1.2⟩, rfl⟩)

/-- Finite intersections of tests with finite corrections interpolate
between converging sets and neighbourhoods. -/
theorem TestsConvergence.interpolate (h : TestsConvergence x E) :
    ∃ L : Set (Set X), L.Countable ∧ ∀ A, Converges x A →
      ∀ U ∈ 𝓝 x, A ⊆ U → ∃ W ∈ L, A ⊆ W ∧ W ⊆ U := by
  let g (d : Finset (I × ℕ) × Finset X × Finset X) :=
    (piece E d.1 \ d.2.1) ∪ (d.2.2 : Set X)
  refine ⟨range g, countable_range _, fun A ha U hu hs ↦ ?_⟩
  obtain ⟨J, hj, hl, hr⟩ := approximate h ha hu
  refine ⟨_, mem_range_self (f := g) (hj.toFinset, hr.toFinset, hl.toFinset), ?_⟩
  simp only [g, hj.coe_toFinset, hr.coe_toFinset, hl.coe_toFinset]
  constructor
  · intro y hy
    by_cases he : y ∈ piece E J
    · exact .inl ⟨he, fun hz ↦ hz.2 (hs hy)⟩
    exact .inr ⟨hy, he⟩
  exact union_subset (fun _ hy ↦ not_not.mp fun hn ↦ hy.2 ⟨hy.1, hn⟩) (sdiff_subset.trans hs)

/-- A countable family of bounds at each point gives countable cs*-character. -/
theorem csStar_of_tests (h : ∀ x : X, ∃ E : I → ℕ → Set X, TestsConvergence x E) :
    CountableCsStar X := by
  intro y
  obtain ⟨F, ht⟩ := h y
  obtain ⟨L, hl, hw⟩ := ht.interpolate
  refine ⟨L, hl, fun U hu hy A hi ha ↦ ?_⟩
  obtain ⟨W, hm, hs, he⟩ := hw (A ∩ U) (ha.subset inter_subset_left) U
    (hu.mem_nhds hy) inter_subset_right
  exact ⟨W, hm, he, (hi.inter_of_finite_sdiff
    (ha _ (hu.mem_nhds hy))).mono (subset_inter hs inter_subset_left)⟩

/-- In a countable Hausdorff space with at most one nonisolated
point the same tests give a countable k-network. -/
theorem TestsConvergence.kNetwork [T2Space X] (h : TestsConvergence x E)
    (hi : ∀ y, y ≠ x → IsOpen ({y} : Set X)) : CountableKNetwork X := by
  obtain ⟨L, hl, hw⟩ := h.interpolate
  apply CountableKNetwork.of_pseudobase
    (hl.union (countable_ofPred_finite_subset (to_countable univ)))
  intro K hk U ho hs
  by_cases hx : x ∈ U
  · have hc : Converges x K := by
      intro V hv
      obtain ⟨W, hm, hop, he⟩ := mem_nhds_iff.mp hv
      exact (AlmostDiscreteSpace.finite_away hi hk hop he).subset (sdiff_subset_sdiff_right hm)
    obtain ⟨W, hm, ha⟩ := hw _ hc _ (ho.mem_nhds hx) hs
    exact ⟨W, .inl hm, ha⟩
  have ht := AlmostDiscreteSpace.finite_away hi hk hk.isClosed.isOpen_compl
    (fun h ↦ hx (hs h))
  exact ⟨K, .inr ⟨ht.subset fun _ h ↦ ⟨h, fun e ↦ e h⟩, subset_univ _⟩, Subset.rfl, hs⟩

/-- Having a countable list of countable tests on each countable
subspace suffices for both transversal dichotomies. -/
theorem both_of_tests {Y : Type*} [TopologicalSpace Y]
    (h : ∀ D : Set Y, D.Countable → ∀ y : D, ∃ E : ℕ → ℕ → Set D, TestsConvergence y E) :
    FullTransversalDichotomy Y ∧ PartialTransversalDichotomy Y := by
  apply transversal_of_countable_subspaces
  intro D hd
  have := hd.to_subtype
  exact csStar_of_tests (h D hd)

end TopologyByExample.Alpha.Transversal
