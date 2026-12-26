/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteCrossCompact
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Paths and homeomorphisms in cofinite cross topologies

To join two points it suffices to join their two pairs of coordinates.
If both factors are large enough, three pieces of paths on coordinate
lines even suffice inside each nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.CofiniteCross

open CrossTopology

variable {A B : Type}

/-- Both factors act by arbitrary permutations of their labels. -/
@[expose] noncomputable def permute (f : Equiv.Perm (Label A)) (g : Equiv.Perm (Label B)) :
    Grid A B ≃ₜ Grid A B where
  toFun p := ⟨f p.fst, g p.snd⟩
  invFun p := ⟨f.symm p.fst, g.symm p.snd⟩
  left_inv _ := Space.ext (f.symm_apply_apply _) (g.symm_apply_apply _)
  right_inv _ := Space.ext (f.apply_symm_apply _) (g.apply_symm_apply _)
  continuous_toFun := CrossTopology.continuous_iff.mpr
    ⟨fun x ↦ (continuous_col (f x)).comp (CofiniteTopology.continuous_of_injective g.injective),
      fun y ↦ (continuous_row (g y)).comp (CofiniteTopology.continuous_of_injective f.injective)⟩
  continuous_invFun := CrossTopology.continuous_iff.mpr
    ⟨fun x ↦ (continuous_col (f.symm x)).comp
      (CofiniteTopology.continuous_of_injective g.symm.injective),
      fun y ↦ (continuous_row (g.symm y)).comp
        (CofiniteTopology.continuous_of_injective f.symm.injective)⟩

/-- Independently transposing both coordinates interchanges any two points. -/
theorem bihomogeneous : BihomogeneousSpace (Grid A B) := by
  classical
  constructor
  intro p q
  refine ⟨permute (Equiv.swap p.fst q.fst) (Equiv.swap p.snd q.snd), ?_, ?_⟩
  · exact Space.ext (Equiv.swap_apply_left _ _) (Equiv.swap_apply_left _ _)
  exact Space.ext (Equiv.swap_apply_right _ _) (Equiv.swap_apply_right _ _)

/-- Joining two points in the grid is equivalent to joining the coordinates separately. -/
theorem joined_iff {p q : Grid A B} :
    Joined p q ↔ Joined p.fst q.fst ∧ Joined p.snd q.snd := by
  refine ⟨fun h ↦ ⟨h.map continuous_fst, h.map continuous_snd⟩, ?_⟩
  rintro ⟨hx, hy⟩
  exact (hx.map (continuous_row p.snd)).trans (hy.map (continuous_col q.fst))

/-- Countable labels in both directions force every path to be constant. -/
theorem totallyPathDisconnected [Countable A] [Countable B] :
    TotallyPathDisconnectedSpace (Grid A B) :=
  ⟨fun _ _ h ↦ Space.ext (joined_iff.mp h).1.eq_of_countable (joined_iff.mp h).2.eq_of_countable⟩

/-- Distinct rows cannot be joined when there are only countably many rows. -/
theorem not_pathConnected [Nonempty A] [Infinite B] [Countable B] :
    ¬PathConnectedSpace (Grid A B) := by
  intro h
  obtain ⟨x⟩ : Nonempty (Label A) := inferInstance
  exact CofiniteTopology.not_forall_joined (X := B) fun y z ↦
    (joined_iff.mp (h.joined (col x y) (col x z))).2

/-- With many columns and countably many rows, the path components are exactly the rows. -/
theorem path_component [Countable B] (ha : 𝔠 ≤ #A) (p : Grid A B) :
    pathComponent p = {q | q.snd = p.snd} := by
  ext q
  rw [mem_pathComponent_iff, joined_iff]
  refine ⟨fun h ↦ h.2.eq_of_countable.symm, fun h ↦ ⟨CofiniteTopology.joined ha _ _, ?_⟩⟩
  change q.snd = p.snd at h
  rw [h]

/-- Two rows through points of an open set admit a common column inside that set.
The three cofinite sections then supply paths between the points. -/
theorem open_pathConnected (ha : 𝔠 ≤ #A) (hb : 𝔠 ≤ #B) {U : Set (Grid A B)}
    (ho : IsOpen U) (hn : U.Nonempty) : IsPathConnected U := by
  have := CofiniteTopology.uncountable_of_continuum_le ha
  obtain ⟨p, hp⟩ := hn
  refine ⟨p, hp, fun q hq ↦ ?_⟩
  have h₁ := (isOpen_iff.mp ho).2 p.snd
  have h₂ := (isOpen_iff.mp ho).2 q.snd
  obtain ⟨z, hz, hz'⟩ := CofiniteTopology.nonempty_inter h₁ h₂ ⟨p.fst, hp⟩ ⟨q.fst, hq⟩
  have rows {x x' : Label A} {y : Label B} (hx : row y x ∈ U) (hx' : row y x' ∈ U) :
      JoinedIn U (row y x) (row y x') := by
    have hf := _root_.CofiniteTopology.isOpen_iff.mp ((isOpen_iff.mp ho).2 y) ⟨x, hx⟩
    exact ((CofiniteTopology.joinedIn_of_finite_compl ha hf hx hx').map
      (continuous_row y).continuousOn).mono (image_preimage_subset _ _)
  have hf := _root_.CofiniteTopology.isOpen_iff.mp ((isOpen_iff.mp ho).1 z) ⟨p.snd, hz⟩
  have h : JoinedIn U (col z p.snd) (col z q.snd) :=
    ((CofiniteTopology.joinedIn_of_finite_compl hb hf hz hz').map
      (continuous_col z).continuousOn).mono (image_preimage_subset _ _)
  exact (rows (y := p.snd) (x := p.fst) hp hz).trans
    (h.trans (rows (y := q.snd) (x' := q.fst) hz' hq))

/-- Large factors yield a locally path connected grid. -/
theorem locallyPathConnected (ha : 𝔠 ≤ #A) (hb : 𝔠 ≤ #B) :
    LocallyPathConnectedSpace (Grid A B) :=
  .of_bases (fun x ↦ nhds_basis_opens x) fun x _ ⟨hx, hu⟩ ↦
    open_pathConnected ha hb hu ⟨x, hx⟩

end TopologyByExample.CofiniteCross
