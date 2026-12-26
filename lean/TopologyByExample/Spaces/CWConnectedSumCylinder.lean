/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumDecomposition

/-!
# A cylinder joining the lower skeleta

The cylinder has one open cell off its ends and a distinguished ruling.
This description works in every dimension. In a connected sum the
parameter of the cylinder is unique away from the two ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.CWConnectedSum

open CWComplexes

section

variable {d : ℕ} (p : Boundary (d + 1))

/-- Identify all but the marked direction with the interior of a disk. -/
def directions : SphereCell d p := sphereCell (piSphereHomeomorphEuclSphere d) p

/-- Parametrize the punctured cylinder by a product of disks. -/
def cylinderMap (v : Fin (d + 1) → ℝ) : Boundary (d + 1) × I :=
  ((directions p).param (splitDisk d 1 v).1, time (splitDisk d 1 v).2)

theorem cylinderMap_cont : ContinuousOn (cylinderMap p) (closedBall 0 1) := by
  have hc := (splitDisk d 1).continuous
  exact ((directions p).cont.comp hc.fst.continuousOn
    fun v h ↦ ((split_closed d 1 v).mp h).1).prodMk (continuous_time.comp hc.snd).continuousOn

theorem cylinderMap_open {v : Fin (d + 1) → ℝ} (hv : v ∈ ball 0 1) :
    (cylinderMap p v).1 ≠ p ∧ (cylinderMap p v).2 ≠ 0 ∧ (cylinderMap p v).2 ≠ 1 := by
  obtain ⟨h, k⟩ := (split_ball d 1 v).mp hv
  exact ⟨(directions p).bij.mapsTo h, time_interior k⟩

theorem cylinderMap_inj : InjOn (cylinderMap p) (ball 0 1) := by
  intro v hv w hw he
  obtain ⟨h, k⟩ := (split_ball d 1 v).mp hv
  obtain ⟨h', k'⟩ := (split_ball d 1 w).mp hw
  exact (splitDisk d 1).injective (Prod.ext
    ((directions p).bij.injOn h h' (congrArg Prod.fst he)) (time_inj k k' (congrArg Prod.snd he)))

theorem cylinderMap_onto {u : Boundary (d + 1)} {t : I} (hu : u ≠ p) (h₀ : t ≠ 0)
    (h₁ : t ≠ 1) : ∃ v, v ∈ ball 0 1 ∧ cylinderMap p v = (u, t) := by
  obtain ⟨x, hx, rfl⟩ := (directions p).bij.surjOn hu
  obtain ⟨y, hy, rfl⟩ := time_onto h₀ h₁
  refine ⟨(splitDisk d 1).symm (x, y), ?_, ?_⟩
  · rw [split_ball d 1, IsometryEquiv.apply_symm_apply]
    exact ⟨hx, hy⟩
  · rw [cylinderMap, IsometryEquiv.apply_symm_apply]

theorem cylinderMap_boundary {v : Fin (d + 1) → ℝ} (hv : v ∈ sphere 0 1) :
    (cylinderMap p v).1 = p ∨ (cylinderMap p v).2 = 0 ∨ (cylinderMap p v).2 = 1 :=
  (split_sphere d 1 hv).imp (directions p).bdry time_boundary

end

variable {n : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {A : Set X} {B : Set Y} (a : CellAttach X A n) (b : CellAttach Y B n)

/-- Include the first skeleton at the center of the second disk. -/
def leftEnd : C(A, Space a b) :=
  ⟨fun x ↦ ⟨(x.val, b.center), Or.inl (Or.inl ⟨x.property, rfl⟩)⟩,
    (continuous_subtypeVal.prodMk continuous_const).subtype_mk _⟩

/-- Include the second skeleton at the center of the first disk. -/
def rightEnd : C(B, Space a b) :=
  ⟨fun y ↦ ⟨(a.center, y.val), Or.inl (Or.inr ⟨rfl, y.property⟩)⟩,
    (continuous_const.prodMk continuous_subtypeVal).subtype_mk _⟩

/-- The map from the cylinder to the sum. -/
def cylinder : C(Boundary n × I, Space a b) :=
  ⟨fun z ↦ ⟨bridge a b z, Or.inr (mem_range_self _)⟩,
    (continuous_bridge a b).subtype_mk _⟩

/-- The endpoint of a ray in a characteristic disk. -/
def endpoint (u : Boundary n) : A := ⟨ray a u 1, (ray_mem_iff a u 1).mpr rfl⟩

theorem cylinder_one (u : Boundary n) : cylinder a b (u, 1) = leftEnd a b (endpoint a u) :=
  Subtype.ext (Prod.ext rfl ((ray_eq_center_iff b u _).mpr unitInterval.symm_one))

theorem cylinder_zero (u : Boundary n) : cylinder a b (u, 0) = rightEnd a b (endpoint b u) :=
  Subtype.ext (Prod.ext ((ray_eq_center_iff a u _).mpr rfl)
    (congrArg (ray b u) unitInterval.symm_zero))

theorem cylinder_inj {z w : Boundary n × I} (h₀ : z.2 ≠ 0) (h₁ : z.2 ≠ 1)
    (he : cylinder a b z = cylinder a b w) : z = w := by
  have h := ray_injective a (u := z.1) (v := w.1) (t := w.2) h₀ h₁
    (congrArg (fun x : Space a b ↦ x.val.1) he)
  exact Prod.ext h.1 h.2

/-- The two ends and the interior of the cylinder exhaust the sum. -/
theorem cases_cylinder (x : Space a b) :
    (∃ y, leftEnd a b y = x) ∨ (∃ y, rightEnd a b y = x) ∨
      ∃ u t, t ≠ 0 ∧ t ≠ 1 ∧ cylinder a b (u, t) = x := by
  rcases x with ⟨⟨x, y⟩, (h | h) | ⟨⟨u, t⟩, he⟩⟩
  · exact Or.inl ⟨⟨x, h.1⟩, Subtype.ext (Prod.ext rfl (Eq.symm h.2))⟩
  · exact Or.inr (Or.inl ⟨⟨y, h.2⟩, Subtype.ext (Prod.ext (Eq.symm h.1) rfl)⟩)
  · by_cases h₀ : t = 0
    · subst t
      exact Or.inr (Or.inl ⟨endpoint b u, (cylinder_zero a b u).symm.trans (Subtype.ext he)⟩)
    by_cases h₁ : t = 1
    · subst t
      exact Or.inl ⟨endpoint a u, (cylinder_one a b u).symm.trans (Subtype.ext he)⟩
    exact Or.inr (Or.inr ⟨u, t, h₀, h₁, Subtype.ext he⟩)

end TopologyByExample.CWConnectedSum
