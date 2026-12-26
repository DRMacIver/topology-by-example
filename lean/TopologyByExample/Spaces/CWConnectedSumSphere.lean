/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWCircleBase
public import TopologyByExample.Spaces.CWConnectedSumCover

/-!
# The top cell in a product of two spheres

The closed unit disk in the maximum norm is exactly a product of disks.
Use the quotient maps of the two disks onto their spheres to give a
characteristic map for the complement of the two coordinate spheres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.CWConnectedSum

open CWComplexes CWManifolds

/-- A disk map into a Hausdorff space exhibiting a single open cell supplies
the attaching data. Compactness gives continuity of the inverse. -/
def attachOfMap {X : Type} [TopologicalSpace X] [T2Space X] {A : Set X} {d : ℕ}
    (ha : IsClosed A) (f : (Fin d → ℝ) → X) (hf : ContinuousOn f (closedBall 0 1))
    (hb : BijOn f (ball 0 1) Aᶜ) (hs : MapsTo f (sphere 0 1) A) : CellAttach X A d := by
  let D := closedBall (0 : Fin d → ℝ) 1
  let φ : C(D, X) := ⟨D.domRestrict f, continuousOn_iff_continuous_domRestrict.mp hf⟩
  have hp (v : D) : φ v ∈ Aᶜ ↔ v.val ∈ ball 0 1 := by
    refine ⟨fun h ↦ ?_, fun h ↦ hb.mapsTo h⟩
    exact (mem_ball.mpr ((mem_closedBall.mp v.property).lt_of_ne fun he ↦ h
      (hs (mem_sphere.mpr he))))
  have he : φ ⁻¹' Aᶜ = (Subtype.val : D → _) ⁻¹' ball 0 1 := Set.ext hp
  let e := (Homeomorph.setCongr he).trans (IsEmbedding.subtypeVal.homeomorphOfSubsetRange
    (by rw [Subtype.range_val]; exact ball_subset_closedBall))
  have hφ : Function.Bijective (Aᶜ.restrictPreimage φ) := by
    constructor
    · intro x y h
      exact Subtype.ext (Subtype.ext (hb.injOn ((hp _).mp x.property) ((hp _).mp y.property)
        (congrArg Subtype.val h)))
    · rintro ⟨x, hx⟩
      obtain ⟨v, hv, rfl⟩ := hb.surjOn hx
      exact ⟨⟨⟨v, ball_subset_closedBall hv⟩, hx⟩, rfl⟩
  let g := (Equiv.ofBijective _ hφ).toHomeomorphOfContinuousClosed
    φ.continuous.restrictPreimage (φ.continuous.isClosedMap.restrictPreimage _)
  refine ⟨ha, φ, e.symm.trans g, ?_, fun _ h ↦ hs h⟩
  intro v
  exact congrArg (fun w : ball (0 : Fin d → ℝ) 1 ↦ f w.val) (e.apply_symm_apply v)

variable (m n : ℕ)

/-- The two groups of coordinates in the characteristic disk. -/
def splitDisk : (Fin (m + n) → ℝ) ≃ᵢ (Fin m → ℝ) × (Fin n → ℝ) :=
  (Fin.appendIsometry m n).symm

/-- Distance to the origin is the larger of the distances in the two factors. -/
theorem split_dist (v : Fin (m + n) → ℝ) :
    dist v 0 = max (dist (splitDisk m n v).1 0) (dist (splitDisk m n v).2 0) := by
  rw [← (splitDisk m n).dist_eq v 0, Prod.dist_eq]
  rfl

/-- The open disk is a product of open disks. -/
theorem split_ball (v : Fin (m + n) → ℝ) : v ∈ ball 0 1 ↔
    (splitDisk m n v).1 ∈ ball 0 1 ∧ (splitDisk m n v).2 ∈ ball 0 1 := by
  simp only [mem_ball, split_dist m n v, max_lt_iff]

/-- The closed disk is a product of closed disks. -/
theorem split_closed (v : Fin (m + n) → ℝ) : v ∈ closedBall 0 1 ↔
    (splitDisk m n v).1 ∈ closedBall 0 1 ∧ (splitDisk m n v).2 ∈ closedBall 0 1 := by
  simp only [mem_closedBall, split_dist m n v, max_le_iff]

/-- At a boundary point at least one of the two coordinates belongs to its sphere. -/
theorem split_sphere {v : Fin (m + n) → ℝ} (hv : v ∈ sphere 0 1) :
    (splitDisk m n v).1 ∈ sphere 0 1 ∨ (splitDisk m n v).2 ∈ sphere 0 1 := by
  rw [mem_sphere, split_dist m n v, max_eq_iff] at hv
  exact hv.imp (fun h ↦ mem_sphere.mpr h.1) (fun h ↦ mem_sphere.mpr h.1)

/-- Union of the two coordinate spheres at the pair of south poles. -/
def axes : Set (EuclSphere m × EuclSphere n) :=
  {z | z.1 = euclSphereSouthPole m ∨ z.2 = euclSphereSouthPole n}

/-- The lower skeleton is closed. -/
theorem closed_axes : IsClosed (axes m n) :=
  (isClosed_singleton.preimage continuous_fst).union
    (isClosed_singleton.preimage continuous_snd)

/-- The characteristic map of the product of the two top cells. -/
def productMap (v : Fin (m + n) → ℝ) : EuclSphere m × EuclSphere n :=
  (euclSphereCellMap m (splitDisk m n v).1, euclSphereCellMap n (splitDisk m n v).2)

/-- The product characteristic map is continuous on the closed disk. -/
theorem continuousOn_productMap : ContinuousOn (productMap m n) (closedBall 0 1) := by
  have hc := (splitDisk m n).continuous
  exact ((continuousOn_euclSphereCellMap m).comp hc.fst.continuousOn
    fun v h ↦ ((split_closed m n v).mp h).1).prodMk
    ((continuousOn_euclSphereCellMap n).comp hc.snd.continuousOn
      fun v h ↦ ((split_closed m n v).mp h).2)

/-- The boundary maps into the union of the coordinate spheres. -/
theorem productMap_sphere : MapsTo (productMap m n) (sphere 0 1) (axes m n) := by
  intro v hv
  exact (split_sphere m n hv).imp euclSphereCellMap_eq_southPole_of_mem_sphere
    euclSphereCellMap_eq_southPole_of_mem_sphere

/-- The remaining points come from the interior and have unique preimages there. -/
theorem productMap_bijOn : BijOn (productMap m n) (ball 0 1) (axes m n)ᶜ := by
  let f := euclSphereCellPartialEquiv m
  let g := euclSphereCellPartialEquiv n
  refine ⟨?_, ?_, ?_⟩
  · intro v hv
    obtain ⟨a, b⟩ := (split_ball m n v).mp hv
    exact not_or.mpr ⟨f.map_source a, g.map_source b⟩
  · intro v hv w hw h
    obtain ⟨a, b⟩ := (split_ball m n v).mp hv
    obtain ⟨c, d⟩ := (split_ball m n w).mp hw
    exact (splitDisk m n).injective
      (Prod.ext (f.injOn a c (congrArg Prod.fst h)) (g.injOn b d (congrArg Prod.snd h)))
  · rintro ⟨x, y⟩ h
    have hx : x ∈ f.target := fun e ↦ h (Or.inl e)
    have hy : y ∈ g.target := fun e ↦ h (Or.inr e)
    refine ⟨(splitDisk m n).symm (f.symm x, g.symm y), ?_, ?_⟩
    · rw [split_ball m n, IsometryEquiv.apply_symm_apply]
      exact ⟨f.map_target hx, g.map_target hy⟩
    · rw [productMap, IsometryEquiv.apply_symm_apply]
      exact Prod.ext (f.right_inv hx) (g.right_inv hy)

/-- The top cell of a product of two spheres. -/
def productAttach : CellAttach _ (axes m n) (m + n) :=
  attachOfMap (closed_axes m n) (productMap m n) (continuousOn_productMap m n)
    (productMap_bijOn m n) (productMap_sphere m n)

end TopologyByExample.CWConnectedSum
