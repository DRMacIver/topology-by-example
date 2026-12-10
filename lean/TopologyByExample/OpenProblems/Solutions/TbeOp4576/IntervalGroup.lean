/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4583.HomeoGroup
public import Mathlib.Algebra.Order.Group.End
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Topology.Order.IntermediateValue

/-!
# The group of increasing self-homeomorphisms of the unit interval

`IntervalGroup` is the group of order automorphisms of the unit interval `I = [0, 1]` (that is,
of increasing self-homeomorphisms of `I`) under composition, with the topology induced by the
compact-open topology of `C(I, I)`, through the injective group homomorphism into the
homeomorphism group `HomeoGroup I`. It is a Hausdorff topological group.

Since `I` is compact, the compact-open topology on `C(I, I)` is the topology of the supremum
metric; we record that every neighbourhood of the identity contains a ball for the supremum
distance to the identity map, and that these balls are open. We also give a constructor from a
continuous strictly increasing map fixing `0` and `1`. These are standard facts.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function unitInterval
open TopologyByExample.OpenProblems.Solutions.TbeOp4583

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4576

/-- The group of increasing self-homeomorphisms (order automorphisms) of the unit interval. -/
def IntervalGroup : Type := I ≃o I

namespace IntervalGroup

instance : Group IntervalGroup := inferInstanceAs (Group (I ≃o I))

instance : EquivLike IntervalGroup I I := inferInstanceAs (EquivLike (I ≃o I) I I)

/-- The underlying order isomorphism of an element of `IntervalGroup`. -/
def toOrderIso (g : IntervalGroup) : I ≃o I := g

/-- The underlying order isomorphism has the same underlying function. -/
@[simp]
theorem coe_toOrderIso (g : IntervalGroup) : ⇑g.toOrderIso = ⇑g := rfl

/-- Two elements with the same values are equal. -/
@[ext]
theorem ext {f g : IntervalGroup} (h : ∀ x, f x = g x) : f = g := DFunLike.ext f g h

/-- Multiplication is composition. -/
@[simp]
theorem mul_apply (f g : IntervalGroup) (x : I) : (f * g) x = f (g x) := rfl

/-- The identity element is the identity map. -/
@[simp]
theorem one_apply (x : I) : (1 : IntervalGroup) x = x := rfl

/-- The inverse undoes the map. -/
@[simp]
theorem inv_apply_self (g : IntervalGroup) (x : I) : g⁻¹ (g x) = x :=
  OrderIso.symm_apply_apply g.toOrderIso x

/-- The map undoes its inverse. -/
@[simp]
theorem apply_inv_self (g : IntervalGroup) (x : I) : g (g⁻¹ x) = x :=
  OrderIso.apply_symm_apply g.toOrderIso x

/-- Every element is strictly increasing. -/
theorem strictMono (g : IntervalGroup) : StrictMono g := g.toOrderIso.strictMono

/-- The inclusion into the homeomorphism group of `I`, as a group homomorphism. -/
def toHomeoGroup : IntervalGroup →* HomeoGroup I where
  toFun g := g.toOrderIso.toHomeomorph
  map_one' := Homeomorph.ext fun _ => rfl
  map_mul' _ _ := Homeomorph.ext fun _ => rfl

/-- The inclusion into the homeomorphism group does not change the underlying function. -/
@[simp]
theorem toHomeoGroup_apply (g : IntervalGroup) (x : I) : toHomeoGroup g x = g x := rfl

/-- The topology induced from the homeomorphism group (that is, the compact-open topology). -/
instance : TopologicalSpace IntervalGroup :=
  TopologicalSpace.induced toHomeoGroup inferInstance

/-- `IntervalGroup` is a topological group. -/
instance : IsTopologicalGroup IntervalGroup := isTopologicalGroup_induced toHomeoGroup

/-- The underlying continuous map of an element of `IntervalGroup`. -/
def toCM (g : IntervalGroup) : C(I, I) := (toHomeoGroup g).toContinuousMap

/-- The underlying continuous map has the same underlying function. -/
@[simp]
theorem coe_toCM (g : IntervalGroup) : ⇑g.toCM = ⇑g := rfl

/-- The identity element has the identity map as underlying continuous map. -/
@[simp]
theorem toCM_one : toCM 1 = ContinuousMap.id I := rfl

/-- The map to `C(I, I)` is continuous. -/
theorem continuous_toCM : Continuous toCM :=
  HomeoGroup.continuous_toContinuousMap.comp continuous_induced_dom

/-- The map to `C(I, I)` is injective. -/
theorem toCM_injective : Injective toCM := fun f g h =>
  ext fun x => by simpa using DFunLike.congr_fun h x

/-- The topology of `IntervalGroup` is induced by the map to `C(I, I)`. -/
theorem isEmbedding_toCM : Topology.IsEmbedding toCM :=
  ⟨⟨by
    change TopologicalSpace.induced toHomeoGroup
        (TopologicalSpace.induced HomeoGroup.toContinuousMap inferInstance) = _
    rw [induced_compose]
    rfl⟩, toCM_injective⟩

/-- `IntervalGroup` is Hausdorff. -/
instance : T2Space IntervalGroup := isEmbedding_toCM.t2Space

/-- The supremum distance to the identity controls each pointwise displacement. -/
theorem abs_sub_le_dist (g : IntervalGroup) (x : I) :
    |(g x : ℝ) - x| ≤ dist g.toCM (ContinuousMap.id I) := by
  have := ContinuousMap.dist_apply_le_dist (f := g.toCM) (g := ContinuousMap.id I) x
  rwa [Subtype.dist_eq, Real.dist_eq] at this

/-- A uniform bound on the pointwise displacement bounds the distance to the identity. -/
theorem dist_le_of_forall {g : IntervalGroup} {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ x : I, |(g x : ℝ) - x| ≤ C) : dist g.toCM (ContinuousMap.id I) ≤ C := by
  refine (ContinuousMap.dist_le hC).2 fun x => ?_
  rw [Subtype.dist_eq, Real.dist_eq]
  exact h x

/-- The balls for the supremum distance to the identity are open. -/
theorem isOpen_ball (ε : ℝ) : IsOpen {g : IntervalGroup | dist g.toCM (ContinuousMap.id I) < ε} :=
  isOpen_lt (continuous_toCM.dist continuous_const) continuous_const

/-- The identity lies in every ball of positive radius around itself. -/
theorem one_mem_ball {ε : ℝ} (hε : 0 < ε) :
    (1 : IntervalGroup) ∈ {g : IntervalGroup | dist g.toCM (ContinuousMap.id I) < ε} := by
  simpa using hε

/-- Every open neighbourhood of the identity contains a ball for the supremum distance. -/
theorem exists_ball_subset {U : Set IntervalGroup} (hU : IsOpen U) (h1 : (1 : IntervalGroup) ∈ U) :
    ∃ δ > 0, ∀ g : IntervalGroup, dist g.toCM (ContinuousMap.id I) < δ → g ∈ U := by
  obtain ⟨s, hs, rfl⟩ := isEmbedding_toCM.isInducing.isOpen_iff.1 hU
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hs _ h1
  exact ⟨δ, hδ, fun g hg => hball hg⟩

/-- An element of `IntervalGroup` from a continuous strictly increasing map fixing `0`
and `1`. -/
noncomputable def mk (φ : I → I) (hc : Continuous φ) (hm : StrictMono φ) (h0 : φ 0 = 0)
    (h1 : φ 1 = 1) : IntervalGroup :=
  hm.orderIsoOfSurjective φ fun y => by
    have : y ∈ Icc (φ 0) (φ 1) := by
      rw [h0, h1]
      exact ⟨unitInterval.nonneg', unitInterval.le_one'⟩
    exact intermediate_value_univ 0 1 hc this

/-- `mk` does not change the underlying function. -/
@[simp]
theorem mk_apply (φ : I → I) (hc : Continuous φ) (hm : StrictMono φ) (h0 : φ 0 = 0)
    (h1 : φ 1 = 1) (x : I) : mk φ hc hm h0 h1 x = φ x := rfl

/-- An element of `IntervalGroup` from a continuous strictly increasing real function with
`F 0 = 0` and `F 1 = 1`, restricted to the unit interval. -/
noncomputable def ofReal (F : ℝ → ℝ) (hc : Continuous F) (hm : StrictMono F) (h0 : F 0 = 0)
    (h1 : F 1 = 1) : IntervalGroup :=
  mk (fun s => ⟨F s, h0 ▸ hm.monotone s.property.1, h1 ▸ hm.monotone s.property.2⟩)
    ((hc.comp continuous_subtypeVal).subtype_mk _)
    (fun _ _ h => hm h) (Subtype.ext h0) (Subtype.ext h1)

/-- `ofReal` does not change the underlying function. -/
@[simp]
theorem coe_ofReal_apply (F : ℝ → ℝ) (hc : Continuous F) (hm : StrictMono F) (h0 : F 0 = 0)
    (h1 : F 1 = 1) (x : I) : (ofReal F hc hm h0 h1 x : ℝ) = F x := rfl

end IntervalGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp4576
