/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarPowers
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Nested cylinders on countable powers

Code rows by natural numbers. A cylinder of depth n fixes all entries
whose row code and column are both at most n.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {p : Ultrafilter ℕ} {J : Type} [Countable J]

/-- A numbering of the factors. -/
noncomputable def row (j : J) : ℕ := (Countable.exists_injective_nat J).choose j

/-- Only finitely many rows are active at any one stage. -/
theorem finite_rows (n : ℕ) : {j : J | row j ≤ n}.Finite :=
  (finite_Iic n).preimage (Countable.exists_injective_nat J).choose_spec.injOn

/-- Agreement throughout a finite rectangle. -/
def Near (n : ℕ) (x y : Power p J) : Prop :=
  ∀ j, row j ≤ n → ∀ k ≤ n, (x j).val k = (y j).val k

/-- The cylinder at a point of the power. -/
def box (n : ℕ) (x : Power p J) := {y | Near n x y}

variable {x y z : Power p J} {m n : ℕ}

theorem Near.refl (n : ℕ) (x : Power p J) : Near n x x :=
  fun _ _ _ _ ↦ rfl

theorem Near.symm (h : Near n x y) : Near n y x :=
  fun j hj k hk ↦ (h j hj k hk).symm

theorem Near.trans (h : Near n x y) (h' : Near n y z) : Near n x z :=
  fun j hj k hk ↦ (h j hj k hk).trans (h' j hj k hk)

theorem Near.lower (h : Near n x y) (hle : m ≤ n) : Near m x y :=
  fun j hj k hk ↦ h j (hj.trans hle) k (hk.trans hle)

theorem eq_of_near (h : ∀ n, Near n x y) : x = y := by
  refine funext fun j ↦ Subtype.ext (funext fun k ↦ ?_)
  exact h (max (row j) k) j (le_max_left _ _) k (le_max_right _ _)

/-- A finite rectangle test is open. -/
theorem isOpen_box (n : ℕ) (x : Power p J) : IsOpen (box n x) := by
  have he : box n x = ⋂ j ∈ {i : J | row i ≤ n}, ⋂ k ∈ Iic n,
      {y | (x j).val k = (y j).val k} := by ext; simp [box, Near]
  rw [he]
  refine (finite_rows _).isOpen_biInter fun j _ ↦ (finite_Iic _).isOpen_biInter fun k _ ↦ ?_
  have hc : Continuous (fun y : Power p J ↦ (y j).val k) :=
    (continuous_apply k).comp (continuous_subtypeVal.comp (continuous_apply j))
  exact (isOpen_discrete {b | (x j).val k = b}).preimage hc

/-- Each relatively open neighbourhood contains a cylinder at its centre. -/
theorem box_inside {U : Set (Power p J)} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ n, box n x ⊆ U := by
  let f (y : Power p J) (d : J × ℕ) := (y d.1).val d.2
  have he : IsEmbedding f := _root_.Homeomorph.piCurry.symm.isEmbedding.comp
    (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal)
  obtain ⟨W, hw, rfl⟩ := he.isInducing.isOpen_iff.mp hu
  obtain ⟨s, u, hsu, hs⟩ := isOpen_pi_iff.mp hw (f x) hx
  obtain ⟨n, hn⟩ := (s.finite_toSet.image (fun d ↦ max (row d.1) d.2)).bddAbove
  refine ⟨n, fun y hy ↦ hs ?_⟩
  intro d hd
  obtain ⟨hj, hk⟩ := max_le_iff.mp (hn (mem_image_of_mem _ hd))
  have hxy : f x d = f y d := hy d.1 hj d.2 hk
  rw [← hxy]
  exact (hsu d hd).2

/-- A map preserving each depth of agreement is continuous. -/
theorem continuous_of_near {f : Power p J → Power p J}
    (h : ∀ n, ∀ x y, Near n x y → Near n (f x) (f y)) : Continuous f := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := box_inside hu (show f x ∈ U from hx)
  exact mem_of_superset ((isOpen_box n x).mem_nhds (Near.refl n x))
    (fun y hy ↦ hn (h n x y hy))

end TopologyByExample.Canjar
