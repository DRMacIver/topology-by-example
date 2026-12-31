/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Direction

/-!
# Reading the shell index from two distinct labels

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch Free shells open_shells shell_unique clopen_shell choice)
open BooleanLuzin

/-- A first coordinate of disagreement. -/
structure Diff (x y : Branch) (n : ℕ) : Prop where
  /-- The coordinates before n agree. -/
  agree : ∀ i < n, x i = y i
  /-- The coordinates at n differ. -/
  differ : x n ≠ y n

theorem xor_eq_zero {a b : ℕ} : a ^^^ b = 0 ↔ a = b := by
  constructor
  · intro h
    have he := congrArg (fun x : ℕ ↦ a ^^^ x) h
    change a ^^^ (a ^^^ b) = a ^^^ 0 at he
    rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor, Nat.xor_zero] at he
    exact he.symm
  rintro rfl
  exact Nat.xor_self _

variable {r : Free} {S : Set Branch}

/-- A neighbourhood accepting specified first disagreements. -/
def gate (x : Lift r S) (A : Set ℕ) : Set (Lift r S) :=
  (model (direction r) S).trace (shift (project x) '' shells 0 A)

theorem open_gate (x : Lift r S) (A : Set ℕ) : IsOpen (gate x A) :=
  (model _ _).isOpen_trace ((shift _).isOpenMap _ (open_shells _ _))

theorem mem_gate (x : Lift r S) {A : Set ℕ} (ha : A ∈ r.val) : x ∈ gate x A := by
  change shift (project x) '' shells 0 A ∈ (choice 0 r).point.map (shift (project x))
  rw [Ultrafilter.mem_map, preimage_image_eq _ (shift _).injective]
  exact (choice 0 r).controls A ha

theorem gate_diff {x y : Lift r S} {A : Set ℕ} (hy : y ∈ gate x A) (hne : x ≠ y) :
    ∃ n ∈ A, Diff (project x) (project y) n := by
  have hh := BooleanLuzin.mem_closure hy
  rw [← (shift _).image_closure] at hh
  obtain ⟨z, hz, he⟩ := hh
  have hd : z ≠ 0 := by
    rintro rfl
    exact hne (project_injective ((zero_right _).symm.trans he))
  obtain ⟨n, hn⟩ := RigidTraces.exists_shell hd
  obtain ⟨w, hw, hm⟩ := _root_.mem_closure_iff.mp hz _ (clopen_shell 0 n).2 hn
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp hm
  have he' : project x ⊕ₙ project y = z := by rw [← he, shift_apply, cancel]
  refine ⟨n, shell_unique hj' hw ▸ hj, ⟨fun i hi ↦ xor_eq_zero.mp ?_, fun h ↦ hn.2 ?_⟩⟩
  · exact (congrFun he' i).trans (PiNat.mem_cylinder_iff.mp hn.1 i hi)
  refine PiNat.mem_cylinder_iff.mpr fun i hi ↦ ?_
  rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | hl
  · exact (congrFun he' _).symm.trans (xor_eq_zero.mpr h)
  exact PiNat.mem_cylinder_iff.mp hn.1 i hl

/-- An ultrafilter accepts one parity of shell indices. -/
theorem parity (r : Free) : ∃ t < 2, {n : ℕ | n % 2 = t} ∈ r.val := by
  by_cases he : {n : ℕ | n % 2 = 0} ∈ r.val
  · exact ⟨0, by decide, he⟩
  refine ⟨1, by decide, mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr he) ?_⟩
  intro n hn
  change ¬n % 2 = 0 at hn
  change n % 2 = 1
  omega

end TopologyByExample.NodecOrbit
