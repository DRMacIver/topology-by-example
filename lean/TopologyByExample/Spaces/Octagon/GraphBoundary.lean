/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Graph
public import TopologyByExample.Spaces.Octagon.HomologySum

/-!
# Homology of the graph with parallel edges

The boundary identifies the first homology of the graph with the
augmentation kernel of its discrete family of edges. For two edges
their difference determines a preferred orientation of the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

attribute [local instance high] Prod.instModule

open Bridge

/-- A specified generator of a free abelian group of rank one. -/
def Generator {M : Type} [AddCommGroup M] (x : M) : Prop :=
  Bijective fun n : ℤ ↦ n • x

namespace Generator

variable {M N : Type} [AddCommGroup M] [AddCommGroup N] {x : M}

theorem cancel (h : Generator x) {a : ℤ} (ha : a • x = 0) : a = 0 :=
  h.1 (ha.trans (zero_zsmul x).symm)

theorem image [Module ℤ M] [Module ℤ N] (h : Generator x) {l : M →ₗ[ℤ] N}
    (hl : Bijective l) : Generator (l x) := by
  have he : (fun n : ℤ ↦ n • l x) = l ∘ (fun n : ℤ ↦ n • x) :=
    funext fun n ↦ (map_zsmul l n x).symm
  rw [Generator, he]
  exact hl.comp h

end Generator

/-- The class of a point in a path-connected space. -/
def pointClass (X : Type) [TopologicalSpace X] [PathConnectedSpace X] : H X 0 :=
  (pathConnectedSingularHomologyZeroEquiv ℤ).symm 1

theorem point_generator (X : Type) [TopologicalSpace X] [PathConnectedSpace X] :
    Generator (pointClass X) := by
  let e := (pathConnectedSingularHomologyZeroEquiv ℤ (X := X)).symm
  have he (n : ℤ) : n • pointClass X = e n := by
    change n • e 1 = _
    rw [← map_zsmul, zsmul_eq_mul, mul_one, Int.cast_id]
  rw [Generator, funext he]
  exact e.bijective

theorem point_map {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] (f : C(X, Y)) :
    hmap f 0 (pointClass X) = pointClass Y := by
  apply (pathConnectedSingularHomologyZeroEquiv ℤ).injective
  exact (singularHomologyZeroAug_naturality ℤ f _).trans
    (((pathConnectedSingularHomologyZeroEquiv ℤ (X := X)).apply_symm_apply 1).trans
      ((pathConnectedSingularHomologyZeroEquiv ℤ (X := Y)).apply_symm_apply 1).symm)

theorem hmap_zero_bijective {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] (f : C(X, Y)) : Bijective (hmap f 0) := by
  have h : hmap f 0 = ((pathConnectedSingularHomologyZeroEquiv ℤ (X := X)).trans
      (pathConnectedSingularHomologyZeroEquiv ℤ (X := Y)).symm).toLinearMap := by
    apply LinearMap.ext
    intro z
    exact (LinearEquiv.eq_symm_apply _).mpr (singularHomologyZeroAug_naturality ℤ f z)
  rw [h]
  exact LinearEquiv.bijective _

namespace Parallel

variable {ι : Type}

/-- The point class of an edge label. -/
def tag (i : ι) : H (Labels ι) 0 :=
  hmap (summand (fun _ : ι ↦ Unit) i) 0 (pointClass Unit)

@[simp]
theorem tag_map (i : ι) : hmap (pole ι) 0 (tag i) = pointClass Unit := by
  rw [tag, ← hmap_comp, point_map]

/-- Signed edge counts, computed by the Mayer–Vietoris boundary. -/
def count (ι : Type) : H (Parallel ι) 1 →ₗ[ℤ] H (Labels ι) 0 := delta (pole ι) (pole ι) 0

theorem boundary_injective (ι : Type) (n : ℕ) : Injective (delta (pole ι) (pole ι) n) := by
  have : Subsingleton (H Unit (n + 1)) :=
    totallyDisconnected_singularHomology_subsingleton ℤ (Nat.succ_pos _)
  rw [injective_iff_map_eq_zero]
  intro z hz
  obtain ⟨x, y, rfl⟩ := (exact_middle _ _ _ z).mp hz
  rw [Subsingleton.elim x 0, Subsingleton.elim y 0, map_zero, map_zero, add_zero]

theorem count_inj (ι : Type) : Injective (count ι) := boundary_injective ι 0

theorem count_zero (z : H (Parallel ι) 1) : hmap (pole ι) 0 (count ι z) = 0 :=
  (delta_zero _ _ _ z).1

theorem vanish (ι : Type) (n : ℕ) : Subsingleton (H (Parallel ι) (n + 2)) := by
  have : Subsingleton (H (Labels ι) (n + 1)) :=
    totallyDisconnected_singularHomology_subsingleton ℤ (Nat.succ_pos _)
  exact (boundary_injective ι (n + 1)).subsingleton

theorem lift (i j : ι) : ∃ z, count ι z = tag i - tag j := by
  apply (exact_source (pole ι) (pole ι) 0 _).mpr
  simp

/-- The oriented circle class, positive on the first edge. -/
def generator : H Loop 1 := Classical.choose (lift false true)

theorem count_generator : count Bool generator = tag false - tag true :=
  Classical.choose_spec (lift false true)

theorem circle_generator : Generator generator := by
  let M := twoH (fun _ ↦ Unit) 0
  have eq (m n : ℤ) :
      M (m • pointClass Unit, n • pointClass Unit) = m • tag false + n • tag true := by
    rw [show M = twoH (fun _ ↦ Unit) 0 from rfl, twoH_apply, map_zsmul, map_zsmul]
    rfl
  have h (m : ℤ) : count Bool (m • generator) =
      M (m • pointClass Unit, -m • pointClass Unit) := by
    rw [map_zsmul, count_generator, zsmul_sub, eq, neg_zsmul, sub_eq_add_neg]
  constructor
  · intro m n he
    apply (point_generator Unit).1
    have he' := congrArg (count Bool) he
    rw [h, h] at he'
    exact congrArg Prod.fst (M.injective he')
  intro z
  obtain ⟨⟨x, y⟩, he⟩ := M.surjective (count Bool z)
  obtain ⟨m, rfl⟩ := (point_generator Unit).2 x
  obtain ⟨n, rfl⟩ := (point_generator Unit).2 y
  change M (m • pointClass Unit, n • pointClass Unit) = _ at he
  have hn := count_zero z
  rw [← he, eq, map_add, map_zsmul, map_zsmul, tag_map, tag_map, ← add_zsmul] at hn
  have hm := (point_generator Unit).cancel hn
  refine ⟨m, count_inj Bool ?_⟩
  change count Bool (m • generator) = _
  rw [h, ← he, show -m = n by omega]

end Parallel

end TopologyByExample.CWOctagon
