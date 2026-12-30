/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Boolean
public import TopologyByExample.Theorems.RigidTraces.Codes
public import TopologyByExample.Theorems.BooleanLuzin.Category
public import TopologyByExample.Theorems.DenseSets
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# A translation invariant choice of remote directions

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open BooleanLuzin
open RigidTraces (Branch Free choice)

variable (r : Free)

/-- Transport a single direction at zero throughout Baire space.
The topology only uses its traces on open sets. -/
def direction : Direction Branch where
  point x := (choice 0 r).point.map (shift x)
  converges x := by
    rw [Ultrafilter.coe_map]
    refine (map_mono (choice 0 r).converges).trans ?_
    simpa only [ContinuousAt, Tendsto, shift_apply, zero_right] using
      (shift x).continuous.continuousAt (x := 0)
  avoids x := by
    rw [Ultrafilter.coe_map]
    exact (map_mono (choice 0 r).avoids).trans_eq (shift x).residual_map_eq

theorem equivariant (x y : Branch) (U : Set Branch) :
    U ∈ (direction r).point (x ⊕ₙ y) ↔ shift x ⁻¹' U ∈ (direction r).point y := by
  change _ ∈ (choice 0 r).point.map (shift _) ↔ _ ∈ (choice 0 r).point.map (shift y)
  rw [Ultrafilter.mem_map, Ultrafilter.mem_map, preimage_preimage,
    show (fun z ↦ shift x (shift y z)) = shift (x ⊕ₙ y) from funext fun _ ↦ (assoc _ _ _).symm]

/-- An accepted open test can have its closure inside any prescribed
dense open set, with the possible exception of the centre. -/
theorem remote (x : Branch) {D : Set Branch} (ho : IsOpen D) (hd : Dense D) :
    ∃ V ∈ (direction r).point x, IsOpen V ∧ closure V ⊆ insert x D := by
  have h : Dense (shift x ⁻¹' D) := by
    rw [dense_iff_closure_eq, ← (shift x).preimage_closure, hd.closure_eq, preimage_univ]
  obtain ⟨V, hv, hV, hs⟩ := (choice 0 r).remote _ (ho.preimage (shift x).continuous) h
  refine ⟨shift x '' V, ?_, (shift x).isOpenMap V hV, ?_⟩
  · change _ ∈ (choice 0 r).point.map (shift x)
    rw [Ultrafilter.mem_map, preimage_image_eq _ (shift x).injective]
    exact hv
  rw [← (shift x).image_closure]
  rintro _ ⟨z, hz, rfl⟩
  rcases hs hz with rfl | hm
  · exact .inl (zero_right _)
  exact .inr hm

/-- The clopen refinement of a subset in these directions. -/
abbrev Lift (S : Set Branch) := BooleanLuzin.Space (direction r) S

variable {S : Set Branch}

instance : T2Space (Lift r S) := BooleanLuzin.t2

/-- The old labels give a bijection with the original subset. -/
def label (S : Set Branch) : Lift r S ≃ S where
  toFun x := x.val
  invFun y := ⟨y⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem pi_weight (hd : Dense S) : CountablePiWeight (Lift r S) :=
  countablePiWeight (direction r) CountablePiWeight.of_second hd

theorem extremal (hd : Dense S) : ExtremallyDisconnected (Lift r S) :=
  extremallyDisconnected (direction r) hd

/-- Traces on any dense subset give a nodec space. -/
theorem nodec (hd : Dense S) : NodecSpace (Lift r S) := by
  intro A hn
  have h := nowhereDense_image (direction r) hd hn
  have ho := isClosed_closure (s := project '' A) |>.isOpen_compl
  have hd' := interior_eq_empty_iff_dense_compl.mp h
  refine isOpen_compl_iff.mp ((model _ _).isOpen_iff.mpr fun x hx ↦ ?_)
  obtain ⟨V, hv, hv', hs⟩ := remote r (project x) ho hd'
  refine ⟨V, hv', hv, fun z hz ha ↦ ?_⟩
  rcases hs (BooleanLuzin.mem_closure hz) with he | hm
  · exact hx (project_injective he ▸ ha)
  exact hm (subset_closure (mem_image_of_mem _ ha))

end TopologyByExample.NodecOrbit
