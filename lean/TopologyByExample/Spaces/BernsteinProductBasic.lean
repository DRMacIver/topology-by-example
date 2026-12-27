/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinActionStudy
public import TopologyByExample.Spaces.BernsteinActionDensity
public import TopologyByExample.Spaces.BernsteinCrossFactors
public import TopologyByExample.Spaces.CDHBernsteinBalls
public import TopologyByExample.Spaces.CDHBernsteinMenger

/-!
# Products of incomparable Bernstein subgroups of the plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BernsteinCross

open BernsteinAction

variable (A : Set Index)

/-- One factor for each selected index, without repetition. -/
abbrev Product := ∀ i : A, Space i.val

theorem nontrivial (i : Index) : Nontrivial (Space i) := by
  have := uncountable i
  infer_instance

theorem connected (i : Index) : ConnectedSpace (Space i) := by
  have : PreconnectedSpace (Space i) := Subtype.preconnectedSpace ((bernstein i).connected rank).2
  exact { toPreconnectedSpace := this, toNonempty := inferInstance }

theorem perfect (i : Index) : PerfectSpace (Space i) := by
  have := nontrivial i
  have := connected i
  infer_instance

theorem cross : Cross (fun i : A ↦ Space i.val) := by
  intro i j hij f hf
  exact constant_of_ne (fun h ↦ hij (Subtype.ext h)) hf

theorem joint (i : Index) : Joint (Space i) :=
  affine_joint (bernstein i) (splits i) rank

theorem compact_open : CompactOpenHomeoGroup (Product A) :=
  (cross A).compact_open (fun i ↦ joint i.val)
    (fun i ↦ BernsteinGroup.compact_open (bernstein i.val) (splits i.val) rank)

theorem product_joint : Joint (Product A) :=
  (cross A).joint (fun i ↦ joint i.val)

theorem depends {f : Product A → Product A} (hf : Continuous f) (i : A)
    {x y : Product A} (h : x i = y i) : f x i = f y i :=
  (cross A).depends hf h

end TopologyByExample.BernsteinCross
