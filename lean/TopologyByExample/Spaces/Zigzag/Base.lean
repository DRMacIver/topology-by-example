/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle013
public import TopologyByExample.Spaces.CircleTower

/-!
# A two-sided chain of mapping cylinders

Use open copies of a space to link consecutive vertex copies. At each
link the two attaching maps are the identity and the given self-map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- The vertex and edge copies in the chain associated with a self-map. -/
inductive Zigzag {X : Type} [TopologicalSpace X] (f : C(X, X))
  | v (i : ℤ) (x : X)
  | e (i : ℤ) (x : X)

namespace Zigzag

variable {X : Type} [TopologicalSpace X] (f : C(X, X))

instance : TopologicalSpace (Zigzag f) where
  IsOpen U := (∀ i, IsOpen (v i ⁻¹' U)) ∧ (∀ i, IsOpen (e i ⁻¹' U)) ∧
    (∀ i x, v i x ∈ U → e i x ∈ U) ∧ (∀ i x, v (i + 1) (f x) ∈ U → e i x ∈ U)
  isOpen_univ := by simp
  isOpen_inter _ _ hu hw :=
    ⟨fun i ↦ (hu.1 i).inter (hw.1 i), fun i ↦ (hu.2.1 i).inter (hw.2.1 i),
      fun i x h ↦ ⟨hu.2.2.1 i x h.1, hw.2.2.1 i x h.2⟩,
      fun i x h ↦ ⟨hu.2.2.2 i x h.1, hw.2.2.2 i x h.2⟩⟩
  isOpen_sUnion _ hs := by
    refine ⟨fun i ↦ ?_, fun i ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hs _ hu).1 i
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hs _ hu).2.1 i
    · rintro i x ⟨u, hu, hx⟩
      exact ⟨u, hu, (hs _ hu).2.2.1 i x hx⟩
    · rintro i x ⟨u, hu, hx⟩
      exact ⟨u, hu, (hs _ hu).2.2.2 i x hx⟩

theorem continuous_v (i : ℤ) : Continuous (v i : X → Zigzag f) :=
  continuous_def.mpr fun _ h ↦ h.1 i

theorem continuous_e (i : ℤ) : Continuous (e i : X → Zigzag f) :=
  continuous_def.mpr fun _ h ↦ h.2.1 i

theorem left (i : ℤ) (x : X) : (e i x : Zigzag f) ⤳ v i x :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.2.1 i x

theorem right (i : ℤ) (x : X) : (e i x : Zigzag f) ⤳ v (i + 1) (f x) :=
  specializes_iff_forall_open.mpr fun _ h ↦ h.2.2.2 i x

/-- The vertex copy at index i. -/
def level (i : ℤ) : C(X, Zigzag f) := ⟨v i, continuous_v f i⟩

open TwoPoleExtension

/-- Extend the map by fixing each new pole. -/
def susp : C(TwoPoleExtension X, TwoPoleExtension X) where
  toFun
    | base x => base (f x)
    | pole b => pole b
  continuous_toFun := continuous_def.mpr fun _ h ↦
    ⟨h.1.preimage f.continuous, fun b hb x ↦ h.2 b hb (f x)⟩

/-- Squaring on the unit circle. -/
def sq : C(Circle, Circle) := ⟨fun x ↦ x ^ 2, by fun_prop⟩

/-- The twofold suspension of the squaring map. -/
abbrev dyadic := susp (susp sq)

/-- The fibre at a vertex or edge. -/
abbrev Fibre := TwoPoleExtension (TwoPoleExtension Circle)

/-- The two-sided zigzag of the suspended maps. -/
abbrev Space := Zigzag dyadic

/-- The incidence space of the integer line. -/
abbrev Spine := Zigzag (ContinuousMap.id Unit)

end Zigzag

end TopologyByExample
