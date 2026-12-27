/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NFoldCells.Ods
public import TopologyByExample.Theorems.Consolidated.DoubleMidset
public import Mathlib.Data.Nat.Find

/-!
# Finite intersections and connected attachments

A large partition of the intersection of two continua supplies many arms by
boundary bumping. If the number of arms is bounded one can therefore isolate
a single attachment component while retaining a prescribed subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

variable {X : Type*} [TopologicalSpace X] [T2Space X] {M D L P : Set X}

/-- Inside a continuum, the component through x in a closed neighborhood
meets the boundary of the corresponding proper open neighborhood. -/
theorem bump (hc : IsCompact D) (hp : IsConnected D) {U : Set X} (ho : IsOpen U)
    (hne : ¬ D ⊆ U) {x : X} (hx : x ∈ D) (hu : x ∈ U) :
    ∃ E ⊆ D ∩ closure U, IsCompact E ∧ IsConnected E ∧ (E \ U).Nonempty ∧
      ∀ Q ⊆ D ∩ U, x ∈ Q → IsPreconnected Q → Q ⊆ E := by
  have : CompactSpace D := isCompact_iff_compactSpace.mp hc
  have : ConnectedSpace D := isConnected_iff_connectedSpace.mp hp
  let V := (Subtype.val : D → X) ⁻¹' U
  have hv : IsOpen V := ho.preimage continuous_subtypeVal
  have hv' : V ≠ univ := fun he ↦ hne fun y hy ↦
    show (⟨y, hy⟩ : D) ∈ V from he.symm ▸ mem_univ _
  let x' : D := ⟨x, hx⟩
  have hx' : x' ∈ closure V := subset_closure hu
  obtain ⟨w, hw, hw'⟩ := DoubleMidset.boundary_bumping hv hv' hx'
  let F := Subtype.val '' connectedComponentIn (closure V) x'
  have hf : IsPreconnected F :=
    isPreconnected_connectedComponentIn.image _ continuous_subtypeVal.continuousOn
  have hsub : F ⊆ D ∩ closure U := by
    rintro _ ⟨y, hy, rfl⟩
    have h := image_closure_subset_closure_image (continuous_subtypeVal (p := (· ∈ D)))
      (mem_image_of_mem _ (connectedComponentIn_subset _ _ hy))
    exact ⟨y.property, closure_mono (image_preimage_subset _ _) h⟩
  let E := connectedComponentIn (D ∩ closure U) x
  have he : E ⊆ D ∩ closure U := connectedComponentIn_subset _ _
  have hxE : x ∈ E := mem_connectedComponentIn ⟨hx, subset_closure hu⟩
  have hfe : F ⊆ E := hf.subset_connectedComponentIn ⟨x', mem_connectedComponentIn hx', rfl⟩ hsub
  have hcl : IsClosed E := isClosed_of_closure_subset <|
    isPreconnected_connectedComponentIn.closure.subset_connectedComponentIn
      (subset_closure hxE) (closure_minimal he (hc.isClosed.inter isClosed_closure))
  exact ⟨E, he, hc.of_isClosed_subset hcl (he.trans inter_subset_left),
    ⟨⟨x, hxE⟩, isPreconnected_connectedComponentIn⟩, ⟨w, hfe ⟨w, hw, rfl⟩, hw'.2⟩,
    fun _ hs hq h ↦ h.subset_connectedComponentIn hq
      (hs.trans (inter_subset_inter_right _ subset_closure))⟩

variable [CompactSpace X] {m : ℕ}

/-- Every compact partition of an intersection gives disjoint branches.
When a piece is connected the corresponding branch meets the old continuum
in exactly that piece. -/
theorem branches_of_pieces (hc : IsCompact D) (hp : IsConnected D)
    (ho : (D \ M).Nonempty) {B : Fin m → Set X} (hb : Pieces (D ∩ M) B) :
    ∃ E : Fin m → Set X, Arms D M E ∧
      ∀ i, IsConnected (B i) → E i ∩ M = B i := by
  obtain ⟨U, hu, hs, hd⟩ := hb.neighborhoods
  obtain ⟨z, hz, hz'⟩ := ho
  choose x hx using hb.nonempty
  let V i := U i \ {z}
  have hv (i) : IsOpen (V i) := (hu i).sdiff isClosed_singleton
  have hv' (i) : B i ⊆ V i := by
    intro y hy
    exact ⟨hs i hy, fun e ↦ hz' ((show y = z from e) ▸ (hb.subset i hy).2)⟩
  have hn (i) : ¬ D ⊆ V i := fun h ↦ (h hz).2 rfl
  choose E he hec hep heo hem using fun i ↦
    bump hc hp (hv i) (hn i) (hb.subset i (hx i)).1 (hv' i (hx i))
  have he' (i) : E i ⊆ closure (U i) :=
    (he i).trans (inter_subset_right.trans (closure_mono sdiff_subset))
  have heB (i) : E i ∩ M ⊆ B i := by
    rintro y ⟨hy, hy'⟩
    obtain ⟨j, hj⟩ := hb.cover y ⟨(he i hy).1, hy'⟩
    by_cases h : i = j
    · exact h.symm ▸ hj
    · exact (disjoint_left.mp (hd h) (he' i hy) (subset_closure (hs j hj))).elim
  refine ⟨E, ⟨?_, ?_⟩, fun i hi ↦ (heB i).antisymm ?_⟩
  · intro i
    have hxi : x i ∈ E i := hem i {x i}
      (singleton_subset_iff.mpr ⟨(hb.subset i (hx i)).1, hv' i (hx i)⟩)
      rfl isPreconnected_singleton rfl
    obtain ⟨y, hy, hy'⟩ := heo i
    exact ⟨hec i, hep i, (he i).trans inter_subset_left,
      ⟨x i, (hb.subset i (hx i)).2, hxi⟩,
      ⟨y, hy, fun hym ↦ hy' (hv' i (heB i ⟨hy, hym⟩))⟩⟩
  · intro i j hij y hy
    exact (disjoint_left.mp (hd hij) (he' i hy.1) (he' j hy.2)).elim
  · exact subset_inter (hem i (B i) (subset_inter ((hb.subset i).trans inter_subset_left)
      (hv' i)) (hx i) hi.isPreconnected) ((hb.subset i).trans inter_subset_right)

/-- With a bound on the number of arms, an extension of a subcontinuum
can be cut down to one with a connected attachment. -/
theorem connected_attachment (hm : 1 ≤ m) (hno : ¬ HasOd L ∅ m)
    (hc : IsCompact D) (hp : IsConnected D) (hd : D ⊆ L)
    (hc' : IsCompact M) (hp' : IsConnected M) (hd' : M ⊆ L)
    (ho : (D \ M).Nonempty) (hs : P ⊆ D ∩ M) (hq : IsConnected P) :
    ∃ E, Branch D M E ∧ P ⊆ E ∩ M ∧ IsConnected (E ∩ M) := by
  classical
  let R (n : ℕ) := ∃ B : Fin n → Set X, Pieces (D ∩ M) B
  let k := Nat.findGreatest R m
  have h₁ : R 1 := ⟨_, one_piece (hc.isClosed.inter hc'.isClosed) (hq.nonempty.mono hs)⟩
  obtain ⟨B, hb⟩ : R k := Nat.findGreatest_spec hm h₁
  obtain ⟨E, he, hE⟩ := branches_of_pieces hc hp ho hb
  have hlt : k < m := by
    refine lt_of_le_of_ne (Nat.findGreatest_le _) ?_
    intro hk
    apply hno
    rw [← hk]
    exact ⟨M, hc', hp', empty_subset _, hd', E,
      fun i ↦ {he.branch i with subset := (he.branch i).subset.trans hd}, he.independent⟩
  have hmax : ∀ C : Fin (k + 1) → Set X, ¬ Pieces (D ∩ M) C := fun C h ↦
    Nat.findGreatest_is_greatest (P := R) (Nat.lt_succ_self k) hlt ⟨C, h⟩
  obtain ⟨x, hx⟩ := hq.nonempty
  obtain ⟨i, hi⟩ := hb.cover _ (hs hx)
  have hci := hb.connected hmax i
  exact ⟨E i, he.branch i, (hb.contains hs hq.isPreconnected ⟨x, hx, hi⟩).trans
    (hE i hci).superset, (hE i hci).symm ▸ hci⟩

end TopologyByExample.NFoldCells
