/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Separation.Regular

/-!
# Selecting one point per dense connected set

A form of Lipham's Lemma 1 in *Large widely-connected spaces* (arXiv:1611.02303).
The relevant separators can be taken to be frontiers of nonempty open sets with
nonempty exterior. This argument needs only regularity of the ambient space and
the stated properties of the family, without a separate theory of composants.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.LiphamLarge

variable {X L : Type*} [TopologicalSpace X] {S : Set X}

/-- Meet each frontier whose two open sides are nonempty. -/
def HitsFrontiers (S : Set X) : Prop :=
  ∀ U, IsOpen U → U.Nonempty → (closure U)ᶜ.Nonempty → (S ∩ frontier U).Nonempty

theorem hitsFrontiers_of_dense_preconnected (hd : Dense S) (hc : IsPreconnected S) :
    HitsFrontiers S := by
  intro U hu h₁ h₂
  obtain ⟨x, hx, hx'⟩ := hd.exists_mem_open hu h₁
  obtain ⟨y, hy, hy'⟩ := hd.exists_mem_open isClosed_closure.isOpen_compl h₂
  rw [hu.frontier_eq]
  by_contra h
  refine hy' (subset_closure (hc.subset_of_closure_inter_subset hu ⟨x, hx, hx'⟩ ?_ hy))
  rintro z ⟨hz, hz'⟩
  by_contra hn
  exact h ⟨z, hz', hz, hn⟩

theorem HitsFrontiers.dense [RegularSpace X] (h : HitsFrontiers S) (hne : S.Nonempty) :
    Dense S := by
  rw [dense_iff_inter_open]
  rintro U hu ⟨x, hx⟩
  by_cases hf : ∀ y, y ∈ U
  · obtain ⟨y, hy⟩ := hne
    exact ⟨y, hf y, hy⟩
  push Not at hf
  obtain ⟨y, hy⟩ := hf
  obtain ⟨K, hk, hclosed, hsub⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
  have hcl : closure (interior K) ⊆ U := (closure_minimal interior_subset hclosed).trans hsub
  obtain ⟨z, hz, hz'⟩ := h (interior K) isOpen_interior ⟨x, mem_interior_iff_mem_nhds.mpr hk⟩
    ⟨y, fun h ↦ hy (hcl h)⟩
  exact ⟨z, hcl (frontier_subset_closure hz'), hz⟩

theorem HitsFrontiers.preconnected [RegularSpace X] (h : HitsFrontiers S) (hne : S.Nonempty) :
    IsPreconnected S := by
  rintro U V hu hv hcov ⟨x, _, hx⟩ ⟨y, _, hy⟩
  by_contra hdis
  have hd : Disjoint U V := by
    rw [disjoint_left]
    intro z hz hz'
    obtain ⟨w, hw, hw'⟩ := (h.dense hne).exists_mem_open (hu.inter hv) ⟨z, hz, hz'⟩
    exact hdis ⟨w, hw, hw'⟩
  have hd' := disjoint_left.mp (hd.closure_left hv)
  obtain ⟨z, hz, hz'⟩ := h U hu ⟨x, hx⟩ ⟨y, fun h ↦ hd' h hy⟩
  rw [hu.frontier_eq] at hz'
  exact (hcov hz).elim hz'.2 (hd' hz'.1)

/-- Choose one point for each label, meeting every separating frontier. -/
theorem exists_selector [Nonempty X] {C : L → Set X}
    (hd : ∀ i, Dense (C i)) (hc : ∀ i, IsPreconnected (C i))
    (task : L → {U : Set X // IsOpen U}) (ht : Surjective task) :
    ∃ z : L → X, (∀ i, z i ∈ C i) ∧ HitsFrontiers (range z) := by
  have h (i : L) : ∃ x ∈ C i, (task i).val.Nonempty → (closure (task i).val)ᶜ.Nonempty →
      x ∈ frontier (task i).val := by
    by_cases hu : (task i).val.Nonempty ∧ (closure (task i).val)ᶜ.Nonempty
    · obtain ⟨x, hx, hx'⟩ := hitsFrontiers_of_dense_preconnected (hd i) (hc i) _
        (task i).property hu.1 hu.2
      exact ⟨x, hx, fun _ _ ↦ hx'⟩
    obtain ⟨x, hx⟩ := (hd i).nonempty
    exact ⟨x, hx, fun a b ↦ (hu ⟨a, b⟩).elim⟩
  choose z hz hz' using h
  refine ⟨z, hz, fun U hu hu' hv ↦ ?_⟩
  obtain ⟨i, hi⟩ := ht ⟨U, hu⟩
  have hi' := hz' i
  rw [hi] at hi'
  exact ⟨z i, mem_range_self i, hi' hu' hv⟩

/-- The frontier selector for a disjoint family is widely connected if preconnected
sets meeting different members are dense. -/
theorem exists_widely_connected_selector [RegularSpace X] [Nonempty X] [Nonempty L]
    {C : L → Set X} (hd : ∀ i, Dense (C i)) (hc : ∀ i, IsPreconnected (C i))
    (hdis : Pairwise (fun i j ↦ Disjoint (C i) (C j)))
    (hcross : ∀ ⦃i j⦄, i ≠ j → ∀ ⦃S : Set X⦄, IsPreconnected S → ∀ ⦃x y⦄, x ∈ S → y ∈ S →
      x ∈ C i → y ∈ C j → Dense S)
    (task : L → {U : Set X // IsOpen U}) (ht : Surjective task) :
    ∃ z : L → X, Injective z ∧ IsConnected (range z) ∧
      ∀ S ⊆ range z, IsPreconnected S → ¬S.Subsingleton → Dense S := by
  obtain ⟨z, hz, hf⟩ := exists_selector hd hc task ht
  refine ⟨z, ?_, ⟨range_nonempty _, hf.preconnected (range_nonempty _)⟩, ?_⟩
  · intro i j he
    by_contra hn
    exact disjoint_left.mp (hdis hn) (hz i) (he.symm ▸ hz j)
  · intro S hs hconn hn
    obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.mp hn
    obtain ⟨i, rfl⟩ := hs hx
    obtain ⟨j, rfl⟩ := hs hy
    exact hcross (fun h ↦ hxy (congrArg z h)) hconn hx hy (hz i) (hz j)

end TopologyByExample.LiphamLarge
