/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanGroupArms
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
import all TopologyByExample.Theorems.ProjectionGroups

/-!
# Compact-open topology on homeomorphisms of filtered stars

For rigid arms, testing a single noncentral point detects the image
of an entire arm. Pointwise eventual agreement therefore controls
every compact-open test. Near the centre one can use the common
neighbourhood on all arms, leaving only finitely many arms to test
on the given compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.IndependentProjection.Fan

open Space

attribute [local instance] compactOpenHomeoTopology

variable {ι X A : Type} {F : Filter ι} {P : Set X} {o : X} [TopologicalSpace X] [T1Space X]
  [Nontrivial X] [ConnectedSpace X] [ConnectedSpace {x : X // x ≠ o}] [CompactSpace X]
  [RigidSpace X] [Infinite ι] (hF : F ≤ cofinite)
  (hsmall : ∀ D : Set ι, D.Infinite → ∃ B ∈ F, (D \ B).Infinite)
  {f : A → (Space F P o ≃ₜ Space F P o)} {e : Space F P o ≃ₜ Space F P o} {l : Filter A}

include hF hsmall

private theorem eventually_arms (hf : ∀ z, ∀ᶠ a in l, f a z = e z)
    {D : Set ι} (hd : D.Finite) :
    ∀ᶠ a in l, ∀ i ∈ D, ∀ y, f a (pt i y) = e (pt i y) := by
  refine (eventually_all_finite hd).mpr fun i _ ↦ ?_
  obtain ⟨x⟩ := (inferInstance : Nonempty {x : X // x ≠ o})
  obtain ⟨j, hj⟩ := homeo_pt hF hsmall e i
  filter_upwards [hf (pt i x)] with a ha y
  obtain ⟨k, hk⟩ := homeo_pt hF hsmall (f a) i
  rw [hk, hj] at ha
  rw [hk, hj, (pt.inj ha).1]

/-- Compact-open convergence is pointwise eventual agreement. -/
theorem tendsto_iff_eventually_eq :
    Tendsto f l (𝓝 e) ↔ ∀ z, ∀ᶠ a in l, f a z = e z := by
  rw [tendsto_iff]
  constructor
  · intro hf z
    cases z with
    | hub => exact Eventually.of_forall fun a ↦
        (homeo_hub hsmall (f a)).trans (homeo_hub hsmall e).symm
    | pt i y =>
      obtain ⟨j, hj⟩ := homeo_pt hF hsmall e i
      have ht := hf {pt i y} isCompact_singleton _ (open_punctured_arm j)
        (mapsTo_singleton.mpr ⟨y, (hj y).symm⟩)
      filter_upwards [ht] with a ha
      obtain ⟨k, hk⟩ := homeo_pt hF hsmall (f a) i
      obtain ⟨x, hx⟩ := ha (mem_singleton (pt i y))
      rw [hk] at hx
      rw [hk, hj, (pt.inj hx).1]
  intro hf K hk U hu hs
  by_cases hh : hub ∈ U
  · obtain ⟨V, hv, hm⟩ := (hu.2 hh).1
    obtain ⟨W, hw, ho, h⟩ := mem_nhds_iff.mp hv
    filter_upwards [eventually_arms hF hsmall hf (finite_far hsmall hk ho h)] with a ha z hz
    cases z with
    | hub => rwa [homeo_hub hsmall]
    | pt i y =>
      by_cases hy : y.val ∈ W
      · obtain ⟨j, hj⟩ := homeo_pt hF hsmall (f a) i
        rw [hj, ← arm_ne _ y.prop]
        exact hm j (hw hy)
      rw [ha i ⟨y, hz, hy⟩]
      exact hs hz
  have h : hub ∉ K := fun hz ↦ hh (by simpa only [homeo_hub hsmall] using hs hz)
  filter_upwards [eventually_arms hF hsmall hf (finite_arms hk h)] with a ha z hz
  cases z with
  | hub => exact (h hz).elim
  | pt i y =>
    rw [ha i ⟨y, hz⟩]
    exact hs hz

/-- Compact-open homeomorphisms of the filtered star form a topological group. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup (Space F P o) := by
  refine ⟨continuous_iff_continuousAt.mpr ?_, continuous_iff_continuousAt.mpr ?_⟩
  · rintro ⟨a, b⟩
    apply (tendsto_iff_eventually_eq hF hsmall).mpr
    intro z
    have ha := (tendsto_iff_eventually_eq hF hsmall).mp (continuous_fst.tendsto (a, b)) z
    have hb := (tendsto_iff_eventually_eq hF hsmall).mp (continuous_snd.tendsto (a, b)) (a z)
    filter_upwards [ha, hb] with p hp hq
    exact (congrArg p.2 hp).trans hq
  intro a
  apply (tendsto_iff_eventually_eq hF hsmall).mpr
  intro z
  filter_upwards [(tendsto_iff_eventually_eq hF hsmall).mp
    (tendsto_id (x := 𝓝 a)) (a.symm z)] with b hb
  exact b.symm_apply_eq.mpr ((a.apply_symm_apply z).symm.trans hb.symm)

end TopologyByExample.IndependentProjection.Fan
