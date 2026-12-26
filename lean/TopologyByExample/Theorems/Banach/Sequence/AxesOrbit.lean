/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Swap
public import TopologyByExample.Theorems.Banach.Sequence.Equinormal
public import TopologyByExample.Theorems.Banach.Oscillation.Strong
import Mathlib.Analysis.Normed.Module.Normalize
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Failure of equinormality for isometry actions on coordinate spheres

Along the product of any ultrafilter with itself, coordinate swaps
tend strongly to the identity. Boundedness of the coordinates suffices.
If all linear isometries preserve the coordinate axes, the orbit of
the coordinate vectors is uniformly discrete. The discrete orbit
criterion now applies to the action on the unit sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric NormedSpace

namespace TopologyByExample.Banach

open scoped Oscillation.Strong

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The action of the real linear isometry group on the unit sphere. -/
def sphereIsometryAction (g : E ≃ₗᵢ[ℝ] E) (x : {x : E | ‖x‖ = 1}) :
    {x : E | ‖x‖ = 1} :=
  ⟨g x.val, (g.norm_map _).trans x.property⟩

namespace Axes

variable {A : Axes E ι}

/-- Strong convergence even when individual coordinates need not vanish at infinity. -/
theorem IsSwapInvariant.tendsto_swap (h : A.IsSwapInvariant) {J : Type*}
    (u : J → ι) (F : Ultrafilter J) :
    Tendsto (fun p : J × J ↦ h.swap (u p.1) (u p.2))
      ((F : Filter J) ×ˢ (F : Filter J)) (𝓝 1) := by
  rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds]
  intro x
  let v (i : J) := A.coord (u i) x
  have hc : IsCompact (Icc (-‖x‖) ‖x‖) := isCompact_Icc
  have hm : ∀ᶠ i in F, v i ∈ Icc (-‖x‖) ‖x‖ :=
    Eventually.of_forall fun i ↦ abs_le.mp (A.bound (u i) x)
  obtain ⟨a, -, ha⟩ := hc.ultrafilter_le_nhds' (F.map v) hm
  have ht : Tendsto v F (𝓝 a) := ha
  have hd : Tendsto (fun p : J × J ↦ dist (v p.2) (v p.1) * 2)
      ((F : Filter J) ×ˢ (F : Filter J)) (𝓝 (dist a a * 2)) :=
    ((ht.comp tendsto_snd).dist (ht.comp tendsto_fst)).mul_const _
  rw [dist_self, zero_mul] at hd
  exact tendsto_iff_dist_tendsto_zero.mpr (squeeze_zero (fun _ ↦ dist_nonneg)
    (fun p ↦ A.dist_transpose_le (u p.1) (u p.2) x) hd)

variable (A)

/-- The point on the unit sphere corresponding to one axis. -/
def sphereUnit (i : ι) : {x : E | ‖x‖ = 1} := ⟨_, A.norm_unit i⟩

theorem one_le_dist_sphereUnit {i j : ι} (h : i ≠ j) :
    1 ≤ dist (A.sphereUnit i) (A.sphereUnit j) := by
  change 1 ≤ dist (A.unit i) (A.unit j)
  rw [dist_eq_norm]
  simpa [A.self, A.other h] using A.bound i (A.unit i - A.unit j)

theorem near_sphereUnit [Nontrivial ι] (i : ι) (ε : ℝ) (hp : 0 < ε) :
    ∃ x, x ≠ A.sphereUnit i ∧ dist x (A.sphereUnit i) < ε := by
  obtain ⟨j, hj⟩ := exists_ne i
  let v (t : ℝ) := A.unit i + t • A.unit j
  have hv : Tendsto v (𝓝[>] 0) (𝓝 (A.unit i)) := by
    have ht : Tendsto id (𝓝[>] (0 : ℝ)) (𝓝 0) := nhdsWithin_le_nhds
    simpa only [v, id, zero_smul, add_zero] using
      (tendsto_const_nhds (x := A.unit i)).add (ht.smul (tendsto_const_nhds (x := A.unit j)))
  have hn : Tendsto (fun t ↦ normalize (v t)) (𝓝[>] 0) (𝓝 (A.unit i)) := by
    simpa [NormedSpace.normalize, A.norm_unit] using
      (hv.norm.inv₀ (by rw [A.norm_unit]; exact one_ne_zero)).smul hv
  obtain ⟨t, ht, hd⟩ := ((eventually_mem_nhdsWithin (s := Ioi (0 : ℝ))).and
    (Metric.tendsto_nhds.mp hn ε hp)).exists
  have he : A.coord j (v t) = t := by simp [v, A.other hj, A.self]
  have hh : v t ≠ 0 := fun hz ↦ (show 0 < t from ht).ne (by rw [← he, hz, map_zero])
  refine ⟨⟨_, norm_normalize hh⟩, fun e ↦ ?_, hd⟩
  have heq : normalize (v t) = A.unit i := congrArg Subtype.val e
  have hn' := norm_smul_normalize (v t)
  rw [heq] at hn'
  exact (show 0 < t from ht).ne (by rw [← he, ← hn', map_smul, A.other hj, smul_zero])

variable {A}

/-- The action on the sphere fails to separate closed sets whose
saturations are disjoint. -/
theorem hasInseparableClosedSets [Infinite ι] (h : A.IsSwapInvariant)
    (ha : ∀ g : E ≃ₗᵢ[ℝ] E, A.PreservesAxes A g) :
    HasInseparableClosedSets (sphereIsometryAction (E := E)) := by
  let u := Infinite.natEmbedding ι
  let F := Ultrafilter.of (atTop : Filter ℕ)
  refine hasInseparableClosedSets_of_discrete_orbit
    (a := fun i ↦ A.sphereUnit (u i)) (fun g ↦ Isometry.of_dist_eq fun x y ↦
      g.isometry.dist_eq x.val y.val)
    (fun _ _ hij ↦ A.one_le_dist_sphereUnit (u.injective.ne hij))
    (fun i ↦ A.near_sphereUnit (u i)) ?_
    (fun i j ↦ Subtype.ext (h.swap_unit (u i) (u j))) (Ultrafilter.of_le _) (h.tendsto_swap u F)
  intro g f i j hd
  let T := ((h.swap (u i) (u j)).trans g).trans f.symm
  have he : T (A.unit (u j)) = f.symm (g (A.unit (u i))) := by
    simp [T, h.swap_unit]
  have ht : dist (T (A.unit (u j))) (A.unit (u j)) < 1 := by
    rw [he, ← f.isometry.dist_eq, f.apply_symm_apply]
    exact hd
  have hr := (ha T).isolated ht
  rw [he] at hr
  exact Subtype.ext (by
    change g (A.unit (u i)) = f (A.unit (u j))
    rw [← hr, f.apply_symm_apply])

end Axes

end TopologyByExample.Banach
