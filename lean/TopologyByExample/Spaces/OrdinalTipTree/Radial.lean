/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTipTree.Maps
public import TopologyByExample.Theorems.LocalHomotopy

/-!
# Radial homotopies after passage to locally connected first-countable domains

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalTipTree

noncomputable section

open EndTree
open scoped unitInterval

/-- All the rays start at the same point. -/
def root : Space := ray ⊥ 0

theorem start (a : OmegaOne) : ray a 0 = root :=
  ray_eq_iff.mpr ⟨rfl, fun n h ↦ (not_lt.mpr (lev_nonneg n) h).elim⟩

/-- Radial expansion, continuous in time for each point. -/
def radial (x : Space) : C(I, Space) :=
  ⟨fun s ↦ ray (branch x) (level x * s), (OrdinalTipTree.continuous_ray _).comp
    (continuous_const.mul continuous_id)⟩

theorem radial_ray (a : OmegaOne) (t s : I) : radial (ray a t) s = ray a (t * s) := by
  refine ray_eq_iff.mpr ⟨by rw [level_ray], fun n h ↦
    (ray_eq_iff.mp (rep (ray a t))).2 n (h.trans_le ?_)⟩
  exact mul_le_of_le_one_right (level _).property.1 s.property.2

theorem radial_on_ray (a : OmegaOne) : Continuous (radial ∘ ray a) := by
  let k : C(I × I, Space) := ⟨fun u ↦ ray a (u.1 * u.2), (OrdinalTipTree.continuous_ray _).comp
    (continuous_fst.mul continuous_snd)⟩
  have eq : radial ∘ ray a = k.curry := funext fun t ↦ ContinuousMap.ext fun s ↦ radial_ray a t s
  exact eq.symm ▸ k.curry.continuous

theorem radial_below {x : Space} (h : x ∉ range tip) : ContinuousAt radial x := by
  rw [continuousAt_def]
  intro V hv
  obtain ⟨U, hu, ho, hm⟩ := mem_nhds_iff.mp hv
  have H : IsOpen ((range tip)ᶜ ∩ radial ⁻¹' U) := by
    refine (isOpen_iff _).mpr ⟨?_, fun a ↦ ?_⟩
    · simp
    · exact (tip_closed.isClosed_range.isOpen_compl.preimage
        (OrdinalTipTree.continuous_ray a)).inter (ho.preimage (radial_on_ray a))
  exact mem_of_superset (H.mem_nhds ⟨h, hm⟩) fun y hy ↦ hu hy.2

variable {Z : Type*} [TopologicalSpace Z] [FirstCountableTopology Z] [LocallyConnectedSpace Z]

theorem continuous_radial_comp {g : Z → Space} (hg : Continuous g) : Continuous (radial ∘ g) := by
  refine continuous_iff_continuousAt.mpr fun t ↦ ?_
  by_cases ht : g t ∈ range tip
  · obtain ⟨a, ha⟩ := ht
    refine (((radial_on_ray a).comp (continuous_level.comp hg)).continuousAt (x := t)).congr ?_
    filter_upwards [near_ray hg ha.symm] with s hs
    obtain ⟨u, hu⟩ := hs
    change radial (ray a (level (g s))) = radial (g s)
    rw [← hu, level_ray]
  · exact (radial_below ht).comp hg.continuousAt

/-- Radial contraction is available after pulling back to every first-countable,
locally connected domain. -/
theorem nullhomotopic (f : C(Z, Space)) : f.Nullhomotopic := by
  refine ⟨root, ContinuousMap.Homotopic.symm ⟨⟨⟨fun p ↦ radial (f p.2) p.1,
    ((continuous_radial_comp f.continuous).comp continuous_snd).eval continuous_fst⟩,
    ?_, ?_⟩⟩⟩
  · intro x
    change ray (branch (f x)) (level (f x) * 0) = root
    rw [mul_zero, start]
  · intro x
    change ray (branch (f x)) (level (f x) * 1) = f x
    rw [mul_one, rep]

end

end TopologyByExample.OrdinalTipTree
