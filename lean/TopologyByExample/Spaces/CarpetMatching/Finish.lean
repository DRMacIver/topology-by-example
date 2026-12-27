/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Convergence

/-!
# The exact limiting realisation of the carpet

Every later change agrees with its predecessor off the movable open region. Thus the
limit maps each finite native domain onto its recorded image and sends the carpet to
the intersection. Every peripheral point eventually lies on a frozen boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

namespace Run

variable {M : Set P} (R : Run M) {n : ℕ} {x : P}

/-- The limiting homeomorphism of the ambient plane. -/
def map : P ≃ₜ P := R.converges.choose

theorem base_anti {m : ℕ} (h : n ≤ m) : (R.level m).base ⊆ (R.level n).base :=
  domain_anti (R.monotone h)

theorem region_anti {m : ℕ} (h : n ≤ m) : (R.level m).region ⊆ (R.level n).region :=
  fun _ hx ↦ ⟨interior_mono (R.base_anti h) hx.1, hx.2⟩

theorem fixed (h : x ∉ (R.level n).region) : R.map x = (R.level n).H x := by
  have ht : Tendsto (fun m ↦ (R.level m).H x) atTop (𝓝 (R.map x)) :=
    R.converges.choose_spec.1.tendsto_at x
  apply tendsto_nhds_unique ht
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop n] with m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    exact ih.trans ((R.progress m).fixed x fun hx ↦ h (R.region_anti hm hx)).symm

theorem marked (hx : x ∈ M) : R.map x = (R.level 0).H x :=
  R.fixed (fun h ↦ h.2 hx)

theorem outer_fixed (hx : x ∈ outer.rim) : R.map x = (R.level 0).H x := by
  apply R.fixed
  intro h
  have hv := interior_mono (R.level 0).subset h.1
  rw [outer.interior_disk] at hv
  exact (show x ∈ outer.disk \ outer.hole by rwa [outer.disk_sdiff]).2 hv

theorem stage_image (n : ℕ) : R.map '' (R.level n).base = (R.level n).image := by
  have hs : Supported (R.level n).base (R.map.trans (R.level n).H.symm) := by
    intro x hx
    exact (congrArg (R.level n).H.symm
      (R.fixed (fun h ↦ hx ((R.level n).region_subset h)))).trans
      ((R.level n).H.symm_apply_apply x)
  have he := congrArg (fun s ↦ (R.level n).H '' s) hs.invariant
  rw [Level.image, ← he, ← image_comp]
  congr 1
  funext z
  simp

theorem base_inter : carpet = ⋂ n, (R.level n).base := by
  refine Subset.antisymm (subset_iInter fun n ↦ (R.level n).contains) ?_
  rw [carpet_eq]
  intro x hx
  refine ⟨(R.level 0).subset (mem_iInter.mp hx 0), ?_⟩
  intro D hD
  obtain ⟨n, hn⟩ := R.exhaustive hD
  exact (mem_iInter.mp hx n).2 _ hn

/-- The limiting map identifies the carpet with the intersection of all
ambient realisations. -/
theorem exact_image : R.map '' carpet = ⋂ n, (R.level n).image := by
  rw [R.base_inter, image_iInter R.map.bijective]
  exact iInter_congr R.stage_image

private theorem freezes (hx : peripheral x) :
    ∀ᶠ n in atTop, x ∉ interior (R.level n).base := by
  rcases hx with h | ⟨D, hd, h⟩
  · refine Eventually.of_forall fun n hn ↦ ?_
    have hv := interior_mono (R.level n).subset hn
    rw [outer.interior_disk] at hv
    exact (show x ∈ outer.disk \ outer.hole by rwa [outer.disk_sdiff]).2 hv
  obtain ⟨m, hm⟩ := R.exhaustive hd
  exact (eventually_ge_atTop m).mono fun n hn h' ↦
    misses_disk h' (R.monotone hn hm) (D.rim_subset h)

/-- The image of a peripheral point belongs to the boundary of every sufficiently
late ambient domain. -/
theorem outside (hx : peripheral x) :
    ∀ᶠ n in atTop, R.map x ∉ interior (R.level n).image := by
  filter_upwards [R.freezes hx] with n hn
  rw [← R.stage_image, ← R.map.image_interior, R.map.injective.mem_set_image]
  exact hn

end Run

end TopologyByExample.CarpetMatching
