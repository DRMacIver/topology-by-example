/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.End
public import TopologyByExample.Theorems.ConeSquare.Tilt
import TopologyByExample.Theorems.ConeSquare.Shrink

/-!
# Collapsing an attached cylinder after stabilization

If both the attaching space and the space with the cylinder attached are
Hilbert cube factors, the cylinder can be collapsed after taking a
product with the Hilbert cube. We use two applications of unknotting
to supply the homeomorphisms in the tilting argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open Unknot

attribute [local instance] cubeMetric

private theorem squeeze :
    ∃ e : I × I × Q ≃ₜ I × I × Q, (∀ u, e (0, u) = (0, 1, head.symm u)) ∧
      ∀ u, e (1, u) = (1, u) := by
  let g := fun z : I × Q ↦ ((1 : I), head.symm z)
  have hg : Continuous g := continuous_const.prodMk head.symm.continuous
  have hi : Injective g := fun _ _ h ↦ head.symm.injective (congrArg Prod.snd h)
  have h : IsCube (I × Q) := ⟨head.symm⟩
  exact h.compress hg hi

namespace Arm

variable {X : Type*} [MetricSpace X] [CompactSpace X] {A : Set X}

private theorem tilt (ha : IsClosed A) (hA : IsFactor A) (hY : IsFactor (Arm A)) :
    CanTilt A := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  have : CompactSpace (Arm A) := compact ha
  let f := fun z : A × I × Q ↦ (bar A z.1 z.2.1, (1 : I), z.2.2)
  have hf : Continuous f := by unfold f bar; fun_prop
  have hi : Injective f := by
    intro x y he
    have h := congrArg (fun z : Arm A × I × Q ↦ (z.1, z.2.2)) he
    exact injective_right A h
  have hz : IsZSet (range f) := by
    refine z_ends (isCompact_range hf).isClosed continuous_snd.fst
      (continuous_snd.fst.prodMk (continuous_fst.prodMk continuous_snd.snd.snd))
      (fun _ ↦ rfl) (fun _ _ ↦ rfl) ?_
    rintro _ ⟨x, rfl⟩
    exact .inr rfl
  have h : IsCube (I × Q) := ⟨head.symm⟩
  obtain ⟨c, hc⟩ := (hY.absorb h).collar (hA.absorb h) hf hi hz
  let r : A × I × I × Q ≃ₜ I × A × I × Q := {
    toFun z := (z.2.1, z.1, z.2.2)
    invFun z := (z.2.1, z.1, z.2.2)
    left_inv _ := rfl
    right_inv _ := rfl }
  obtain ⟨e, hb, ht⟩ := squeeze
  exact canTilt_of_collar ha (r.trans c) (fun a j q ↦ hc (a, j, q)) e hb ht

/-- Collapse a cylinder on a Hilbert cube factor inside another such
factor. The original space is then a Hilbert cube factor as well. -/
theorem factor_of_arm (ha : IsClosed A) (hA : IsFactor A) (hY : IsFactor (Arm A)) :
    IsFactor X := by
  have : CompactSpace (Arm A) := compact ha
  have hs : Surjective (forget A) := fun z ↦ ⟨left A z, rfl⟩
  obtain ⟨e⟩ := (smallFibres ha (tilt ha hA hY)).homeomorphic (continuous_forget A) hs
  exact IsCube.of_homeomorph hY e.symm

end Arm

end TopologyByExample.ConeSquare
