/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPatchIsotopy
public import TopologyByExample.Theorems.FixedPointPointInsertion

/-!
# Keeping an isolated fixed point while refining the remaining fixed set

Perturb on the complement of a closed neighbourhood of the point.
A displacement gap on a surrounding compact annulus prevents new
fixed points between the protected neighbourhood and the region of
the chart grids.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} [NeZero m] {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Arrange small disjoint chart box covers of the fixed set of
a continuous map while preserving its germ at an isolated fixed point. -/
theorem tame_while_isolated (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {h : X → X} (hh : Continuous h) {o : X} (hf : h o = o)
    (hi : ∀ᶠ x in 𝓝 o, h x = x → x = o) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t x, dist (H.map t x) x < ε) ∧
      (H.map 1 ∘ h) =ᶠ[𝓝 o] h ∧ HasSmallChartBoxes m {x | H.map 1 (h x) = x} := by
  obtain ⟨K, hn, hk, hku⟩ := exists_mem_nhds_isClosed_subset hi
  obtain ⟨D, hD, hd, hdk⟩ := exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr hn)
  have hm : ∀ x ∈ K ∩ (interior D)ᶜ, h x ≠ x := by
    intro x hx hfix
    exact hx.2 ((hku hx.1 hfix).symm ▸ mem_interior_iff_mem_nhds.mpr hD)
  obtain ⟨r, hr, hgap⟩ := displacement_gap (hk.isCompact.inter_right
    isOpen_interior.isClosed_compl) hh hm
  let Y := (interior K)ᶜ
  have hy : IsCompact Y := isOpen_interior.isClosed_compl.isCompact
  obtain ⟨H, hH, hsmall, hboxes⟩ := tame_on_patch hc hh hy hd.isOpen_compl
    (compl_subset_compl.mpr hdk) (lt_min hε hr)
  have hnear : (H.map 1 ∘ h) =ᶠ[𝓝 o] h := by
    have hD' : D ∈ 𝓝 (h o) := hf.symm ▸ hD
    exact Filter.mem_of_superset (hh.continuousAt.preimage_mem_nhds hD')
      (fun x hx ↦ hH 1 _ (not_not.mpr hx))
  refine ⟨H, fun t x ↦ (lt_min_iff.mp (hsmall t x)).1, hnear, ?_⟩
  let F := {x | H.map 1 (h x) = x}
  have heq : F = insert o (Y ∩ F) := by
    ext x
    constructor
    · intro hx
      by_cases hy' : x ∈ Y
      · exact Or.inr ⟨hy', hx⟩
      have hxk : x ∈ K := interior_subset (not_not.mp hy')
      left
      by_cases hxd : x ∈ D
      · exact hku hxk ((H.map 1).injective
          (Eq.trans hx (hH 1 _ (not_not.mpr hxd)).symm))
      have hd' := (lt_min_iff.mp (hsmall 1 (h x))).2
      rw [show H.map 1 (h x) = x from hx, dist_comm] at hd'
      exact (hd'.not_ge (hgap x ⟨hxk, fun h' ↦ hxd (interior_subset h')⟩)).elim
    rintro (rfl | hx)
    · exact hnear.eq_of_nhds.trans hf
    exact hx.2
  have hfc : IsClosed F := isClosed_eq ((H.map 1).continuous.comp hh) continuous_id
  change HasSmallChartBoxes m F
  rw [heq]
  exact hboxes.insert (hy.inter_right hfc) (hc o)

end TopologyByExample.FixedPointIndex
