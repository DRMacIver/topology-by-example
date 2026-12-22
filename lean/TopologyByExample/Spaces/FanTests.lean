/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequentialBridgeTreeLabels
public import TopologyByExample.Theorems.BiconnectedBridge
public import TopologyByExample.Theorems.BiconnectedBridgeTreeBasic
public import TopologyByExample.Theorems.LeafBundle028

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

/-- A free ultrafilter specifying which apex sets are large. -/
class System (J : Type) where
  /-- The ultrafilter. -/
  filter : Ultrafilter J
  /-- No singleton is large. -/
  free : ∀ j, {j} ∉ filter

instance : System I := ⟨ultra,fun i ↦ notMem_ultra_of_countable (countable_singleton i)⟩

instance : System ℕ where
  filter := UltrafilterCorkscrew.freeU
  free j := by
    have h := UltrafilterCorkscrew.mem_freeU_of_cofinite (s := ({j} : Set ℕ)ᶜ)
      (by simp)
    exact Ultrafilter.compl_mem_iff_notMem.mp h

/-- The chosen ultrafilter for the index type. -/
abbrev system (J : Type) [System J] := System.filter (J := J)

variable {J : Type}

/-- A cube point with equal values at a complementary pair. -/
def Defect (x : Set J → Bool) := ∃ A, x A = x Aᶜ

open Classical in
/-- Membership evaluation at one apex. -/
def evalAt (j : J) (A : Set J) : Bool := decide (j ∈ A)

@[simp] theorem evalAt_true (j : J) (A : Set J) : evalAt j A = true ↔ j ∈ A := by simp [evalAt]

theorem evalAt_good (j : J) : ¬Defect (evalAt j) := by
  rintro ⟨A,h⟩
  have : evalAt j A = true ↔ evalAt j Aᶜ = true := by rw [h]
  simp at this

theorem evalAt_inj : Function.Injective (evalAt (J := J)) := by
  intro i j h
  have hi := (evalAt_true i {i}).mpr rfl
  rw [h, evalAt_true] at hi
  exact hi.symm

variable [System J]

open Classical in
/-- The point representing the ultrafilter. -/
def origin (A : Set J) : Bool := decide (A ∈ system J)

@[simp] theorem origin_true (A : Set J) : origin A = true ↔ A ∈ system J := by simp [origin]

theorem origin_good : ¬Defect (origin (J := J)) := by
  rintro ⟨A,h⟩
  have : origin A = true ↔ origin Aᶜ = true := by rw [h]
  simp [Ultrafilter.compl_mem_iff_notMem] at this

theorem evalAt_ne (i : J) : evalAt i ≠ origin := by
  intro h
  have hi := (evalAt_true i {i}).mpr rfl
  rw [h, origin_true] at hi
  exact System.free i hi

/-- The possible limits of a test sequence. -/
def Allowed (x : Set J → Bool) := x = origin ∨ (∃ i, x = evalAt i) ∨ Defect x

/-- A convergent test in the cube. -/
structure TestOf (J : Type) [System J] where
  /-- Target of the test. -/
  x : Set J → Bool
  /-- Only centres, marks and defective points are used. -/
  hx : Allowed x
  /-- Sequence of defective points. -/
  u : ℕ → {z : Set J → Bool // Defect z}
  /-- Convergence in the ordinary product. -/
  ht : Tendsto (fun n ↦ (u n).val) atTop (𝓝 x)
  /-- Index repeated copies of each test. -/
  token : Set (Set (Set ℝ)) := ∅

/-- Each vertex has a family of successors in the cube and a family of
punctured fans testing convergence between those successors. -/
inductive TreeOf (J : Type) [System J] where
  /-- Shared apex. -/
  | apex (i : J)
  /-- Vertex for a defective label. -/
  | child (w : TreeOf J) (z : {x : Set J → Bool // Defect x})
  /-- Interior of a test fan, leaving out its attaching point. -/
  | inner (w : TreeOf J) (t : TestOf J) (n : ℕ) (z : {a : Z // a ≠ q})

/-- The original tests indexed by the uniform ultrafilter. -/
abbrev Test := TestOf I

/-- The original tree indexed by the uniform ultrafilter. -/
abbrev Tree := TreeOf I

namespace Tree

export TreeOf (apex child inner)

/-- Realise a cube point at a vertex. -/
def point (w : TreeOf J) (x : (Set J → Bool)) : (TreeOf J) := by
  classical
  exact if hx : Defect x then child w ⟨x, hx⟩
    else if h : ∃ i, evalAt i = x then apex h.choose else w

/-- Realise the fan for one term of a test. -/
def arm (w : TreeOf J) (t : TestOf J) (n : ℕ) (z : Z) : (TreeOf J) := by
  classical
  exact if hz : z = q then child w (t.u n) else inner w t n ⟨z, hz⟩

/-- The feet which converge in the test. -/
def feet (w : TreeOf J) (t : TestOf J) (n : ℕ) := arm w t n p

/-- Openness along fans and at the test limits. -/
def OpenTest (s : Set (TreeOf J)) : Prop :=
  (∀ w t n, IsOpen (arm w t n ⁻¹' s)) ∧
  ∀ w (t : TestOf J), point w t.x ∈ s → ∀ᶠ n in atTop, feet w t n ∈ s

instance : TopologicalSpace (TreeOf J) where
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
theorem isOpen_iff {s : Set (TreeOf J)} : IsOpen s ↔ OpenTest s := Iff.rfl

/-- Each test fan maps continuously into the tree. -/
theorem continuous_arm (w : TreeOf J) (t : TestOf J) (n : ℕ) : Continuous (arm w t n) :=
  continuous_def.mpr fun _ h ↦ (isOpen_iff.mp h).1 w t n

/-- Convergence of the feet. -/
theorem tendsto_feet (w : TreeOf J) (t : TestOf J) :
    Tendsto (feet w t) atTop (𝓝 (point w t.x)) :=
  tendsto_nhds.mpr fun _ ho hx ↦ (isOpen_iff.mp ho).2 w t hx

/-- The higher point belongs to the cube. -/
@[simp] theorem arm_q (w : TreeOf J) (t : TestOf J) (n : ℕ) : arm w t n q = child w (t.u n) := by
  simp [arm]

/-- Other points are new. -/
@[simp] theorem arm_inner (w : TreeOf J) (t : TestOf J) (n : ℕ) (z : {a : Z // a ≠ q}) :
    arm w t n z.val = inner w t n z := by simp [arm, z.property]

/-- Explicit form of a foot. -/
theorem feet_eq (w : TreeOf J) (t : TestOf J) (n : ℕ) :
    feet w t n = inner w t n ⟨p, p_ne_q⟩ := by simp [feet, arm, p_ne_q]
/-- The origin is the attaching vertex. -/
@[simp] theorem point_origin (w : TreeOf J) : point w origin = w := by
  simp [point, origin_good, evalAt_ne]

/-- Each evaluation maps to its global apex. -/
@[simp] theorem point_evalAt (w : TreeOf J) (i : J) : point w (evalAt i) = apex i := by
  have h : ∃ j, evalAt j = evalAt i := ⟨i, rfl⟩
  simp only [point, dite_eq_right (evalAt_good i), dite_eq_left h]
  exact congrArg apex (evalAt_inj h.choose_spec)

/-- Ordinary points map to children. -/
@[simp] theorem point_bad (w : TreeOf J) {x : (Set J → Bool)} (hx : Defect x) :
    point w x = child w ⟨x, hx⟩ := dite_eq_left hx

@[simp] theorem point_centre (w : Tree) : point w centre = w := point_origin w

@[simp] theorem point_mark (w : Tree) (i : I) : point w (mark i) = apex i :=
  point_evalAt w i

end Tree
end TopologyByExample.FanTests
