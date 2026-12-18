/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMissingTips
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
import all TopologyByExample.Theorems.ProjectionGroups

/-!
# Compact-open tests for the star with missing tips

Homeomorphisms permute whole arms without changing coordinates.
When an open set contains the centre, control the images of the
finitely many tips in the compact set and the inverse images of the
finitely many exceptional target arms. Pointwise eventual agreement
suffices for both tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.IndependentProjection.Missing

open Fan Fan.Space

attribute [local instance] compactOpenHomeoTopology

variable {ι X A : Type} {o d : X} [TopologicalSpace X] [T2Space X] [Infinite ι]
  [Nontrivial X] [ConnectedSpace X] [ConnectedSpace {x : X // x ≠ o}] [CompactSpace X]
  [RigidSpace X] (hd : d ≠ o)
  {f : A → (Star ι o d ≃ₜ Star ι o d)} {e : Star ι o d ≃ₜ Star ι o d} {l : Filter A}

include hd

private theorem permutes (e : Star ι o d ≃ₜ Star ι o d) (i : ι) :
    ∃ j, ∀ y, e (pt i y) = pt j y := by
  obtain ⟨j, hj⟩ := homeo_arm_of_hub le_rfl e (fix_hub hd e) i
  exact ⟨j, fun y ↦ by simpa only [arm_ne _ y.prop] using hj y.val⟩

private theorem agree (hf : ∀ z, ∀ᶠ a in l, f a z = e z)
    {D : Set ι} (hD : D.Finite) :
    ∀ᶠ a in l, ∀ i ∈ D, ∀ y, f a (pt i y) = e (pt i y) := by
  refine (eventually_all_finite hD).mpr fun i _ ↦ ?_
  obtain ⟨j, hj⟩ := permutes hd e i
  filter_upwards [hf (tip o d i)] with a ha y
  obtain ⟨k, hk⟩ := permutes hd (f a) i
  rw [tip, arm_ne _ hd, hk, hj] at ha
  rw [hk, hj, (pt.inj ha).1]

omit hd [T2Space X] [Infinite ι] [Nontrivial X] [ConnectedSpace X]
    [ConnectedSpace {x : X // x ≠ o}] [CompactSpace X] [RigidSpace X] in
private theorem inverse_agree (hf : ∀ z, ∀ᶠ a in l, f a z = e z) (z : Star ι o d) :
    ∀ᶠ a in l, (f a).symm z = e.symm z := by
  filter_upwards [hf (e.symm z)] with a ha
  exact (f a).symm_apply_eq.mpr ((e.apply_symm_apply z).symm.trans ha.symm)

private theorem criterion : Tendsto f l (𝓝 e) ↔ ∀ z, ∀ᶠ a in l, f a z = e z := by
  rw [tendsto_iff]
  constructor
  · intro hf z
    cases z with
    | hub => exact Eventually.of_forall fun a ↦ (fix_hub hd (f a)).trans (fix_hub hd e).symm
    | pt i y =>
      obtain ⟨j, hj⟩ := permutes hd e i
      have ht := hf {pt i y} isCompact_singleton _ (open_punctured_arm j)
        (mapsTo_singleton.mpr ⟨y, (hj y).symm⟩)
      filter_upwards [ht] with a ha
      obtain ⟨k, hk⟩ := permutes hd (f a) i
      obtain ⟨x, hx⟩ := ha (mem_singleton (pt i y))
      rw [hk] at hx
      rw [hk, hj, (pt.inj hx).1]
  intro hf K hk U hu hs
  by_cases hh : hub ∈ U
  · have hD := eventually_cofinite.mp (hu.2 hh).2
    filter_upwards [agree hd hf (finite_tips hd hk), agree hd (inverse_agree hf) hD]
      with a hsrc htgt z hz
    cases z with
    | hub => rwa [fix_hub hd]
    | pt i y =>
      by_cases hy : y.val = d
      · have he : pt i y = tip o d i := (arm_ne i y.prop).symm.trans (congrArg (arm i) hy)
        have ht : tip o d i ∈ K := he ▸ hz
        rw [hsrc i ht]
        exact hs hz
      obtain ⟨j, hj⟩ := permutes hd (f a) i
      rw [hj]
      by_cases hm : MapsTo (arm j) {d}ᶜ U
      · rw [← arm_ne _ y.prop]
        exact hm hy
      have he : e.symm (pt j y) = pt i y := (htgt j hm y).symm.trans
        ((f a).symm_apply_eq.mpr (hj y).symm)
      rw [e.symm_apply_eq.mp he]
      exact hs hz
  have h : hub ∉ K := fun hz ↦ hh (by simpa only [fix_hub hd] using hs hz)
  filter_upwards [agree hd hf (finite_arms hk h)] with a ha z hz
  cases z with
  | hub => exact (h hz).elim
  | pt i y =>
    rw [ha i ⟨y, hz⟩]
    exact hs hz

theorem group : CompactOpenHomeoGroup (Star ι o d) := by
  refine ⟨continuous_iff_continuousAt.mpr ?_, continuous_iff_continuousAt.mpr ?_⟩
  · rintro ⟨a, b⟩
    apply (criterion hd).mpr
    intro z
    have ha := (criterion hd).mp (continuous_fst.tendsto (a, b)) z
    have hb := (criterion hd).mp (continuous_snd.tendsto (a, b)) (a z)
    filter_upwards [ha, hb] with p hp hq
    exact (congrArg p.2 hp).trans hq
  intro a
  exact (criterion hd).mpr (inverse_agree ((criterion hd).mp (tendsto_id (x := 𝓝 a))))

end TopologyByExample.IndependentProjection.Missing
