/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Direction
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The refined orbit and its translation homeomorphisms

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open BooleanLuzin
open RigidTraces (Branch Free)

namespace Action

variable {G : Type} [Group G] (a : Action G) (r : Free)

/-- The orbit topologized by clopen traces of the transported directions. -/
abbrev Lift := BooleanLuzin.Space (a.direction r) (range a.orbit)

/-- Every point of the refined orbit has exactly one group label. -/
def pt : G ≃ a.Lift r where
  toFun g := ⟨⟨a.orbit g, mem_range_self _⟩⟩
  invFun x := x.val.property.choose
  left_inv _ := a.free (Exists.choose_spec (mem_range_self _ : _ ∈ range a.orbit))
  right_inv x := project_injective x.val.property.choose_spec

@[simp] theorem project_pt (g : G) : project (a.pt r g) = a.orbit g := rfl

instance : Nonempty (a.Lift r) := ⟨a.pt r 1⟩

instance [Countable G] : Countable (a.Lift r) := (a.pt r).surjective.countable

instance [Infinite G] : Infinite (a.Lift r) := Infinite.of_injective _ (a.pt r).injective

instance : T2Space (a.Lift r) := BooleanLuzin.t2

/-- Left translations transported by the labelling. -/
def translate (g : G) : Equiv.Perm (a.Lift r) :=
  (a.pt r).symm.trans ((Equiv.mulLeft g).trans (a.pt r))

@[simp] theorem translate_pt (g k : G) : a.translate r g (a.pt r k) = a.pt r (g * k) := by
  simp [translate]

theorem translate_trace (g : G) (x : a.Lift r) (U : Set Branch) :
    a.translate r g x ∈ (model (a.direction r) (range a.orbit)).trace U ↔
      x ∈ (model (a.direction r) (range a.orbit)).trace (a.move g ⁻¹' U) := by
  obtain ⟨k, rfl⟩ := (a.pt r).surjective x
  rw [translate_pt]
  exact a.equivariant r g k U

theorem translate_continuous (g : G) : Continuous (a.translate r g) := by
  let m := model (a.direction r) (range a.orbit)
  refine continuous_def.mpr fun W hw ↦ m.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hm, hs⟩ := m.isOpen_iff.mp hw _ hx
  exact ⟨_, IsOpen.preimage (a.move g).continuous hu, (a.translate_trace _ _ _ _).mp hm,
    fun y hy ↦ hs ((a.translate_trace _ _ y U).mpr hy)⟩

/-- The permutation indexed by each group element is a homeomorphism. -/
def left (g : G) : a.Lift r ≃ₜ a.Lift r where
  toFun := a.translate r g
  invFun := a.translate r g⁻¹
  left_inv x := by
    obtain ⟨k, rfl⟩ := (a.pt r).surjective x
    simp
  right_inv x := by
    obtain ⟨k, rfl⟩ := (a.pt r).surjective x
    simp
  continuous_toFun := a.translate_continuous r g
  continuous_invFun := a.translate_continuous r g⁻¹

@[simp] theorem left_pt (g k : G) : a.left r g (a.pt r k) = a.pt r (g * k) :=
  a.translate_pt r g k

theorem homogeneous : HomogeneousSpace (a.Lift r) := by
  constructor
  intro x y
  obtain ⟨g, rfl⟩ := (a.pt r).surjective x
  obtain ⟨k, rfl⟩ := (a.pt r).surjective y
  exact ⟨a.left r (k * g⁻¹), by simp⟩

end Action

end TopologyByExample.ShiftOrbit
