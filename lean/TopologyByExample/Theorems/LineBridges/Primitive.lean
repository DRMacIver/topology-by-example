/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.TwoSided
import all TopologyByExample.Theorems.VanKampen.Groupoid
import Mathlib.Tactic.Group

/-!
# Point labels for a groupoid representation

On a simply connected subspace the value of a representation
on each path is an increment of point labels. The label at one
chosen point can be prescribed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

open CategoryTheory VanKampen AsphericalUnion

namespace Labelling

variable {X Y G : Type} [TopologicalSpace X] [TopologicalSpace Y] [Group G]

/-- A groupoid representation defined by point labels. -/
def increments (k : X → G) : FundamentalGroupoid X ⥤ SingleObj G where
  obj _ := SingleObj.star _
  map {x y} _ := (k y.as)⁻¹ * k x.as
  map_id _ := inv_mul_cancel _
  map_comp _ _ := by rw [SingleObj.comp_as_mul]; group

/-- Change the coordinate at every object by a group element. -/
def change (F : FundamentalGroupoid X ⥤ SingleObj G) (d : X → G) :
    FundamentalGroupoid X ⥤ SingleObj G where
  obj _ := SingleObj.star _
  map {x y} f := d y.as * F.map f * (d x.as)⁻¹
  map_id x := by
    rw [F.map_id]
    change d x.as * 1 * (d x.as)⁻¹ = 1
    group
  map_comp f g := by rw [F.map_comp, SingleObj.comp_as_mul, SingleObj.comp_as_mul]; group

theorem changed (F : FundamentalGroupoid X ⥤ SingleObj G) (d : X → G)
    {x y : X} (p : Path x y) : label (change F d) p = d y * label F p * (d x)⁻¹ := rfl

theorem same (F : FundamentalGroupoid X ⥤ SingleObj G) {x y : X} {p q : Path x y}
    (h : p.Homotopic q) : label F p = label F q := by
  unfold label
  rw [Path.Homotopic.Quotient.eq.mpr h]

theorem identity (F : FundamentalGroupoid X ⥤ SingleObj G) (x : X) :
    label F (Path.refl x) = 1 := F.map_id (FundamentalGroupoid.mk x)

/-- A normalised primitive on a simply connected subspace, after any continuous map. -/
theorem primitive (F : FundamentalGroupoid Y ⥤ SingleObj G)
    {S : Set X} (hs : IsSimplyConnected S) (f : C(S, Y)) {x : X} (hx : x ∈ S) (a : G) :
    ∃ k : X → G, k x = a ∧ ∀ {y z : X} (p : Path y z) (hp : range p ⊆ S),
      label F ((liftPath p hp).map f.continuous) = (k z)⁻¹ * k y := by
  classical
  have := hs.simplyConnectedSpace
  let r : S := ⟨x, hx⟩
  let q (y : S) := (PathConnectedSpace.joined y r).somePath
  let k (y : X) := if hy : y ∈ S then a * label F ((q ⟨y, hy⟩).map f.continuous) else 1
  refine ⟨k, ?_, ?_⟩
  · have he := same F ((SimplyConnectedSpace.paths_homotopic (q r) (Path.refl r)).map f)
    change label F ((q r).map f.continuous) = label F (Path.refl (f r)) at he
    simp only [k, hx, ↓reduceDIte]
    change a * label F ((q r).map f.continuous) = a
    rw [he, identity, mul_one]
  intro y z p hp
  have hy := hp p.source_mem_range
  have hz := hp p.target_mem_range
  have he := same F ((SimplyConnectedSpace.paths_homotopic (q ⟨y, hy⟩)
    ((liftPath p hp).trans (q ⟨z, hz⟩))).map f)
  rw [Path.map_trans, label_trans] at he
  simp only [k, hy, hz, ↓reduceDIte, he]
  group

end Labelling

end TopologyByExample.LineBridges
