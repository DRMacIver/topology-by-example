/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemCompact
public import TopologyByExample.Spaces.LadderSystemDevelopment
public import TopologyByExample.Spaces.LadderSystemCountable
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Spectral.Prespectral

/-!
# General properties of ladder spaces

Isolated nodes witness the lower bound on cellularity, while
the tips witness the lower bound on extent. The cells are compact
and open.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Data

open Set Cardinal Topology TopologicalSpace Filter Space

variable {I N : Type} (A : Data I N)

theorem prespectral : PrespectralSpace A.Space := by
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
  intro p U hp hu
  obtain ⟨k, _, hk⟩ := (A.cell_basis p).mem_iff.mp (hu.mem_nhds hp)
  exact ⟨A.cell k p, ⟨(A.cell_open k p).1, A.isCompact_cell k p⟩, (A.cell_open k p).2, hk⟩

theorem scattered : ScatteredSpace A.Space := by
  constructor
  intro D hd
  have hn (u : N) : node u ∉ D := by
    intro hu
    obtain ⟨_, ⟨h, _⟩, hne⟩ := preperfect_iff_nhds.mp hd _ hu _
      ((A.isOpen_node u).mem_nhds rfl)
    exact hne h
  apply eq_empty_of_forall_notMem
  rintro (i | u) h
  · obtain ⟨p, ⟨hp, hp'⟩, hne⟩ := preperfect_iff_nhds.mp hd _ h _
      ((A.isOpen_basic i 0).mem_nhds rfl)
    cases p with
    | tip j => exact hne (congrArg tip (tip_mem_basic.mp hp))
    | node v => exact hn v hp'
  exact hn u h

theorem no_accPt_tips (x : A.Space) : ¬ AccPt x (𝓟 A.tips) := by
  intro h
  obtain ⟨y, ⟨hy, ⟨i, rfl⟩⟩, hne⟩ := accPt_iff_nhds.mp h _
    ((A.cell_open 0 x).1.mem_nhds (A.cell_open 0 x).2)
  cases x with
  | tip j => exact hne (congrArg tip (tip_mem_basic.mp hy))
  | node u => exact hne hy

theorem not_countableExtent (h : ¬ Countable I) :
    ¬ ∀ D : Set A.Space, ¬D.Countable → ∃ x, AccPt x (𝓟 D) := by
  intro hc
  have ht : ¬A.tips.Countable := fun ht ↦ h (countable_univ_iff.mp
    ((ht.preimage (show Function.Injective (tip : I → A.Space) from
      fun _ _ he ↦ tip.inj he)).mono fun i _ ↦ A.tip_mem_tips i))
  obtain ⟨x, hx⟩ := hc _ ht
  exact A.no_accPt_tips x hx

theorem not_ccc (h : ¬ Countable N) :
    ¬ ∀ S : Set (Set A.Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  let f (u : N) := ({node u} : Set A.Space)
  intro hc
  have hd : (range f).PairwiseDisjoint id := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    exact disjoint_singleton.mpr fun h ↦ hne (congrArg f (node.inj h))
  have hs := hc (range f) (by rintro _ ⟨u, rfl⟩; exact ⟨A.isOpen_node u, ⟨_, rfl⟩⟩) hd
  have hinj : Function.Injective f := fun _ _ he ↦ node.inj (singleton_injective he)
  exact h (countable_univ_iff.mp ((hs.preimage hinj).mono fun _ _ ↦ mem_range_self _))

theorem size : #A.Space = #I + #N := by
  let e : I ⊕ N ≃ A.Space := {
    toFun := Sum.elim tip node
    invFun := fun p ↦ match p with
      | tip i => .inl i
      | node u => .inr u
    left_inv := by rintro (i | u) <;> rfl
    right_inv := by rintro (i | u) <;> rfl }
  rw [Cardinal.mk_congr e.symm, mk_sum, lift_id, lift_id]

theorem separated_graded (h : A.Separated univ) : A.Graded := by
  have := A.metrizable_iff.mpr h
  exact A.tips_gdelta_iff.mp A.isClosed_tips.isGδ

theorem size_of_equal {κ : Cardinal} (hk : ℵ₀ ≤ κ) (h : #I = κ ∧ #N = κ) :
    #A.Space = κ := by rw [A.size, h.1, h.2, Cardinal.add_eq_left hk le_rfl]

end TopologyByExample.LadderSystems.Data
