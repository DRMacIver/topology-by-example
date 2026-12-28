/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseCountableType
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.FiniteCellularity
import TopologyByExample.Theorems.CompactCharacterCoherence
import Mathlib.Tactic.TypeStar

/-!
# Compact sets meeting infinitely many terms at a point of countable type

A compact set with a countable outer base lets us turn frequent visits
to neighbourhoods of a point into frequent visits to a compact set.
Apply this to open sets for feeble compactness and to singletons for
countable compactness. If the space has only finitely many irreducible
components, weak compact-boundedness already gives compact-boundedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.PointwiseCountableType

variable {X : Type*} [TopologicalSpace X]

/-- A cluster point of a sequence of sets yields a compact set meeting
infinitely many terms. -/
theorem frequently_compact (h : PointwiseCountableType X) {U : ℕ → Set X} {x : X}
    (hx : ∀ V ∈ 𝓝 x, ∃ᶠ n in atTop, (V ∩ U n).Nonempty) :
    ∃ K : Set X, IsCompact K ∧ ∃ᶠ n in atTop, (U n ∩ K).Nonempty := by
  obtain ⟨K, hxk, hk, hb⟩ := h x
  obtain ⟨B, hu⟩ := (𝓝ˢ K).exists_antitone_basis
  choose j hj f hf hm using fun n ↦ frequently_atTop.mp
    (hx (B n) (mem_nhdsSet_iff_forall.mp (hu.mem n) x hxk)) n
  have ht : Tendsto f atTop (𝓝ˢ K) := hu.toHasBasis.tendsto_right_iff.mpr
    fun n _ ↦ (eventually_ge_atTop n).mono fun m hmn ↦ hu.antitone hmn (hf m)
  exact ⟨_, HasCountableTypeAt.compact_union_range hk ht, frequently_atTop.mpr fun n ↦
    ⟨j n, hj n, f n, hm n, .inr (mem_range_self n)⟩⟩

/-- Feeble compactness suffices for weak compact-boundedness. -/
theorem weaklyCompactBounded (h : PointwiseCountableType X) (hc : FeeblyCompactSpace X) :
    WeaklyCompactBoundedSpace X := by
  intro U ho hn
  obtain ⟨_, hx⟩ := hc U ho hn
  exact h.frequently_compact hx

/-- Countable compactness suffices for total countable compactness. -/
theorem totallyCountablyCompact (h : PointwiseCountableType X) [CountablyCompactSpace X] :
    TotallyCountablyCompactSpace X := by
  intro u
  have hc := isCountablyCompact_univ_iff.mpr (inferInstance : CountablyCompactSpace X)
  obtain ⟨x, -, hx⟩ := hc.seq_clusterPt u (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨K, hk, hm⟩ := h.frequently_compact (x := x) (U := fun n ↦ {u n}) fun V hv ↦
    (mapClusterPt_iff_frequently.mp hx V hv).mono fun n hn ↦ ⟨u n, hn, rfl⟩
  refine ⟨K, hk, hm.mono fun n hn ↦ ?_⟩
  obtain ⟨_, rfl, ht⟩ := hn
  exact ht

end TopologyByExample.PointwiseCountableType

namespace TopologyByExample.CompactBoundedSpace

variable {X : Type*} [TopologicalSpace X]

private theorem hit_component (h : WeaklyCompactBoundedSpace X)
    {U : ℕ → Set X} (ho : ∀ n, IsOpen (U n)) (Z : irreducibleComponents X) :
    ∃ K : Set X, IsCompact K ∧ ∀ n, (Z.val ∩ U n).Nonempty → (U n ∩ K).Nonempty := by
  classical
  let A (n : ℕ) := if (Z.val ∩ U n).Nonempty then U n else univ
  have ha (n) : IsOpen (A n) ∧ (Z.val ∩ A n).Nonempty := by
    unfold A
    split
    · exact ⟨ho _, by assumption⟩
    exact ⟨isOpen_univ, by simpa using Z.property.1.1⟩
  let V (n : ℕ) : Set X := Nat.rec univ (fun i S ↦ S ∩ A i) n
  have hv (n) : IsOpen (V n) ∧ (Z.val ∩ V n).Nonempty := by
    induction n with
    | zero =>
      change IsOpen (univ : Set X) ∧ (Z.val ∩ univ).Nonempty
      exact ⟨isOpen_univ, by simpa using Z.property.1.1⟩
    | succ n ih =>
      exact ⟨ih.1.inter (ha n).1, Z.property.1.2 _ _ ih.1 (ha n).1 ih.2 (ha n).2⟩
  have hd : Antitone V := antitone_nat_of_succ_le fun _ ↦ inter_subset_left
  obtain ⟨K, hk, hm⟩ := h V (fun n ↦ (hv n).1)
    (fun n ↦ (hv n).2.mono inter_subset_right)
  refine ⟨K, hk, fun n hn ↦ ?_⟩
  obtain ⟨m, hmn, y, hy, hyk⟩ := frequently_atTop.mp hm (n + 1)
  have ht : y ∈ A n := (show y ∈ V n ∩ A n from hd hmn hy).2
  exact ⟨y, by simpa [A, hn] using ht, hyk⟩

/-- Finitely many irreducible components upgrade weak compact-boundedness
to compact-boundedness. -/
theorem of_weakly [hc : CountablyManyRegularOpenSets X] (h : WeaklyCompactBoundedSpace X) :
    CompactBoundedSpace X := by
  intro U ho hn
  have : Finite (irreducibleComponents X) :=
    (countablyManyRegularOpenSets_iff_components.mp hc).to_subtype
  choose K hk hm using hit_component h ho
  refine ⟨_, isCompact_iUnion hk, fun n ↦ ?_⟩
  obtain ⟨x, hx⟩ := hn n
  let Z : irreducibleComponents X :=
    ⟨irreducibleComponent x, irreducibleComponent_mem_irreducibleComponents x⟩
  obtain ⟨y, hy, hyk⟩ := hm Z n ⟨x, mem_irreducibleComponent, hx⟩
  exact ⟨y, hy, mem_iUnion.mpr ⟨Z, hyk⟩⟩

end TopologyByExample.CompactBoundedSpace
