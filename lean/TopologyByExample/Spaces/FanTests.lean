/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequentialBridgeTreeLabels
public import TopologyByExample.Theorems.BiconnectedBridge

/-!
# Testing convergence with punctured fans

Clopen sets see a converging sequence of feet as if the corresponding
higher points converged too. This allows the latter to remain closed discrete.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.SequentialBridge TopologyByExample.UniformUltrafilterOmegaOne
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.FanTests

/-- A convergent test in the cube. -/
structure Test where
  /-- Target of the test. -/
  x : Cube
  /-- Only centres, marks and defective points are used. -/
  hx : SequentialBridgeTree.Used x
  /-- Sequence of defective points. -/
  u : ℕ → {z : Cube // Bad z}
  /-- Convergence in the ordinary product. -/
  ht : Tendsto (fun n ↦ (u n).val) atTop (𝓝 x)
  /-- Index repeated copies of each test. -/
  token : Set (Set (Set ℝ)) := ∅

/-- Each vertex has a family of successors in the cube and a family of
punctured fans testing convergence between those successors. -/
inductive Tree where
  /-- Shared apex. -/
  | apex (i : I)
  /-- Vertex for a defective label. -/
  | child (w : Tree) (z : {x : Cube // Bad x})
  /-- Interior of a test fan, leaving out its attaching point. -/
  | inner (w : Tree) (t : Test) (n : ℕ) (z : {a : Z // a ≠ q})

namespace Tree

/-- Realise a cube point at a vertex. -/
def point (w : Tree) (x : Cube) : Tree := by
  classical
  exact if hx : Bad x then child w ⟨x, hx⟩
    else if h : ∃ i, mark i = x then apex h.choose else w

/-- Realise the fan for one term of a test. -/
def arm (w : Tree) (t : Test) (n : ℕ) (z : Z) : Tree := by
  classical
  exact if hz : z = q then child w (t.u n) else inner w t n ⟨z, hz⟩

/-- The feet which converge in the test. -/
def feet (w : Tree) (t : Test) (n : ℕ) := arm w t n p

/-- Openness along fans and at the test limits. -/
def OpenTest (s : Set Tree) : Prop :=
  (∀ w t n, IsOpen (arm w t n ⁻¹' s)) ∧
  ∀ w (t : Test), point w t.x ∈ s → ∀ᶠ n in atTop, feet w t n ∈ s

instance : TopologicalSpace Tree where
  IsOpen := OpenTest
  isOpen_univ := ⟨fun _ _ _ ↦ isOpen_univ, fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ h g := ⟨fun w t n ↦ (h.1 w t n).inter (g.1 w t n),
    fun w t e ↦ (h.2 w t e.1).and (g.2 w t e.2)⟩
  isOpen_sUnion F h := by
    constructor
    · intro w t n
      rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1 _ _ _
    · intro w t hw
      obtain ⟨s, hs, hw⟩ := mem_sUnion.mp hw
      exact ((h s hs).2 w t hw).mono fun _ hn ↦ mem_sUnion.mpr ⟨s, hs, hn⟩

/-- Openness criterion. -/
theorem isOpen_iff {s : Set Tree} : IsOpen s ↔ OpenTest s := Iff.rfl

/-- Each test fan maps continuously into the tree. -/
theorem continuous_arm (w : Tree) (t : Test) (n : ℕ) : Continuous (arm w t n) :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1 w t n

/-- Convergence of the feet. -/
theorem tendsto_feet (w : Tree) (t : Test) :
    Tendsto (feet w t) atTop (𝓝 (point w t.x)) :=
  tendsto_nhds.mpr fun _ ho hx ↦ (isOpen_iff.mp ho).2 w t hx

/-- The higher point belongs to the cube. -/
@[simp] theorem arm_q (w : Tree) (t : Test) (n : ℕ) : arm w t n q = child w (t.u n) := by
  simp [arm]

/-- Other points are new. -/
@[simp] theorem arm_inner (w : Tree) (t : Test) (n : ℕ) (z : {a : Z // a ≠ q}) :
    arm w t n z.val = inner w t n z := by simp [arm, z.property]

/-- Explicit form of a foot. -/
theorem feet_eq (w : Tree) (t : Test) (n : ℕ) :
    feet w t n = inner w t n ⟨p, p_ne_q⟩ := by simp [feet, arm, p_ne_q]
/-- The centre is the attaching vertex. -/
@[simp] theorem point_centre (w : Tree) : point w centre = w := by
  simp [point, not_bad_centre, mark_ne_centre]

/-- Each mark maps to its global apex. -/
@[simp] theorem point_mark (w : Tree) (i : I) : point w (mark i) = apex i := by
  have h : ∃ j, mark j = mark i := ⟨i, rfl⟩
  simp only [point, dite_eq_right (not_bad_mark i), dite_eq_left h]
  exact congrArg apex (mark_injective h.choose_spec)

/-- Ordinary points map to children. -/
@[simp] theorem point_bad (w : Tree) {x : Cube} (hx : Bad x) :
    point w x = child w ⟨x, hx⟩ := dite_eq_left hx

end Tree
end TopologyByExample.FanTests
