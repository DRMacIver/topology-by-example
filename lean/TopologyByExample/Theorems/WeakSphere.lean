/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.Acyclicity
public import TopologyByExample.Theorems.GoodManifoldPairs
public import TopologyByExample.Theorems.HomologyPairs
public import TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Spaces.CWManifoldLandmarks
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# From nullhomotopies of spheres to based homotopy groups

A sphere map that extends over the ball contracts relative to any chosen
point: take the straight segments to that point in the ball. This turns an
unbased hypothesis on sphere maps into the vanishing of based homotopy groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Metric Topology TopologicalSpace
open scoped OnePoint unitInterval

namespace TopologyByExample.LocalHomotopy

variable {X : Type*} [TopologicalSpace X]

private theorem segment_to_point {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {A : Type*} [TopologicalSpace A] {B : Set A} (v : C(A, closedBall (0 : E) 1))
    (w : closedBall (0 : E) 1) (hw : ∀ a ∈ B, v a = w) :
    v.HomotopicRel (ContinuousMap.const _ w) B := by
  refine ⟨{
    toFun := fun p ↦ ⟨p.1.val • (w : E) + (1 - p.1.val) • (v p.2 : E), ?_⟩
    continuous_toFun := ?_
    map_zero_left := fun a ↦ Subtype.ext (by simp)
    map_one_left := fun a ↦ Subtype.ext (by simp)
    prop' := ?_
  }⟩
  · exact convex_closedBall _ _ w.property (v p.2).property p.1.property.1
      (sub_nonneg.2 p.1.property.2) (add_sub_cancel _ _)
  · fun_prop
  · intro t a ha
    apply Subtype.ext
    change (t : ℝ) • (w : E) + (1 - (t : ℝ)) • (v a : E) = (v a : E)
    rw [hw a ha, ← add_smul, add_sub_cancel, one_smul]

private theorem based (h : WeakContractible X) (x : X) (n : ℕ) [NeZero n]
    (p : GenLoop (Fin n) X x) : GenLoop.Homotopic p GenLoop.const := by
  let e : OnePoint (Fin n → ℝ) ≃ₜ sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1 :=
    onePointEquivSphereOfFinrankEq (by simp)
  let q := CubeBoundary.cubicalSphere (Fin n)
  have hq := IsQuotientMap.of_surjective_continuous
    (CubeBoundary.cubicalSphere_surjective (Fin n)) q.continuous
  have hfac : Function.FactorsThrough p.val q := by
    intro a b hab
    obtain rfl | ⟨ha, hb⟩ := CubeBoundary.eq_or_boundary_of_cubicalSphere_eq (Fin n) hab
    · rfl
    exact (p.property _ ha).trans (p.property _ hb).symm
  let g := (hq.lift p.val hfac).comp e.symm.toContinuousMap
  obtain ⟨y, hy⟩ := h.2 n g
  obtain ⟨F, hF⟩ := SphereExtension.exists_extension_of_nullhomotopic ⟨e ∞⟩ g y hy
  let v := SphereExtension.inclusion.comp (e.toContinuousMap.comp q)
  let w := SphereExtension.inclusion (e ∞)
  have hw : ∀ a ∈ Cube.boundary (Fin n), v a = w := by
    intro a ha
    change SphereExtension.inclusion (e (q a)) = w
    rw [CubeBoundary.cubicalSphere_boundary _ ha]
  have he : F.comp v = p.val := by
    ext a
    change (F.comp SphereExtension.inclusion) (e (q a)) = p.val a
    rw [hF]
    change (hq.lift p.val hfac) (e.symm (e (q a))) = p.val a
    rw [e.symm_apply_apply]
    exact DFunLike.congr_fun (hq.lift_comp p.val hfac) a
  have hew : F w = x := by
    let a : Fin n → I := fun _ ↦ 0
    have ha : a ∈ Cube.boundary (Fin n) := ⟨0, Or.inl rfl⟩
    rw [← hw a ha]
    exact (DFunLike.congr_fun he a).trans (p.property a ha)
  change p.val.HomotopicRel (ContinuousMap.const _ x) (Cube.boundary _)
  have hs := (segment_to_point v w hw).comp_continuousMap F
  rw [he, ContinuousMap.comp_const, hew] at hs
  exact hs

/-- All higher homotopy groups of a weakly contractible space vanish. -/
theorem aspherical_of_weak (h : WeakContractible X) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have : NeZero n := ⟨by omega⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ ?_⟩
  exact (Quotient.sound (based h x n p)).trans (Quotient.sound (based h x n q)).symm

/-- A simply connected aspherical space has zero reduced integral homology. -/
theorem acyclic_of_simple [SimplyConnectedSpace X] [h : AsphericalSpace X] : AcyclicSpace X :=
  acyclic_of_simplyConnected_aspherical h

/-- A weakly contractible space is acyclic. -/
theorem acyclic_of_weak (h : WeakContractible X) : AcyclicSpace X := by
  have := simplyConnected_of_weak h
  exact acyclic_of_simplyConnected_aspherical (aspherical_of_weak h)

/-- Compact subsets of the long ray lie in arcs. -/
theorem longRay_weak : WeakContractible LongRay := by
  apply weakContractible_of_compact_subsets
  intro K hk
  obtain ⟨b, hb⟩ := hk.bddAbove
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨e⟩ := LongRay.nonempty_homeomorph_Icc (bot_le.trans_lt hc)
  exact ⟨Icc ⊥ c, fun _ hz ↦ ⟨bot_le, (hb hz).trans hc.le⟩,
    e.contractibleSpace_iff.mpr ((convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩)⟩

end TopologyByExample.LocalHomotopy
