/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Theorems.QuasiDefs
import all TopologyByExample.Theorems.DomainQuasiSmyth
import TopologyByExample.Theorems.DomainQuasiMetricGame
import TopologyByExample.Theorems.QuasiPolish
import TopologyByExample.Theorems.QuasiTransfers

/-!
# A quasi-metric on the Smyth powerdomain

The distance from one compact saturated set to another is the infimum of the
radii for which the forward neighbourhood of the first set contains the second.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

section

open Set Topology Filter

namespace TopologyByExample.SmythPowerdomain

variable {X : Type*} [TopologicalSpace X] (q : CompatibleQuasiMetric X)

private def tube (K : SmythPowerdomain X) (r : ℝ) : Set X :=
  {y | ∃ x ∈ K.val, q.d x y < r}

private theorem tube_open (K : SmythPowerdomain X) (r : ℝ) : IsOpen (tube q K r) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro y ⟨x, hx, hy⟩
  refine mem_of_superset ((q.basis y).mem_of_mem (sub_pos.mpr hy)) fun z hz ↦ ⟨x, hx, ?_⟩
  exact (q.triangle x y z).trans_lt ((add_lt_add_right hz _).trans_eq (add_sub_cancel _ _))

private theorem tube_mono (K : SmythPowerdomain X) : Monotone (tube q K) := by
  rintro r s hrs y ⟨x, hx, hy⟩
  exact ⟨x, hx, hy.trans_le hrs⟩

private theorem tube_self (K : SmythPowerdomain X) {r : ℝ} (hr : 0 < r) :
    K.val ⊆ tube q K r := fun x hx ↦ ⟨x, hx, (q.self x).trans_lt hr⟩

private theorem tube_small (K : SmythPowerdomain X) {U : Set X}
    (hu : IsOpen U) (hs : K.val ⊆ U) : ∃ r : ℝ, 0 < r ∧ tube q K r ⊆ U := by
  let A (r : Ioi (0 : ℝ)) := interior {x | ∀ y, q.d x y < r → y ∈ U}
  have hc : K.val ⊆ ⋃ r, A r := by
    intro x hx
    obtain ⟨s, hs', hsu⟩ := (q.basis x).mem_iff.mp (hu.mem_nhds (hs hx))
    refine mem_iUnion.mpr ⟨⟨s / 2, half_pos hs'⟩, mem_interior_iff_mem_nhds.mpr ?_⟩
    refine mem_of_superset ((q.basis _).mem_of_mem (half_pos hs')) fun y hy z hz ↦ hsu ?_
    exact (q.triangle x y z).trans_lt ((add_lt_add hy hz).trans_eq (add_halves _))
  have hd : Directed (· ⊆ ·) A := by
    intro r s
    refine ⟨min r s, interior_mono ?_, interior_mono ?_⟩
    · exact fun _ h y hy ↦ h y (hy.trans_le (min_le_left _ _))
    · exact fun _ h y hy ↦ h y (hy.trans_le (min_le_right _ _))
  obtain ⟨r, hr⟩ := K.isCompact.elim_directed_cover A (fun _ ↦ isOpen_interior) hc hd
  refine ⟨r, r.property, ?_⟩
  rintro y ⟨x, hx, hy⟩
  exact interior_subset (hr hx) y hy

private def radii (K L : SmythPowerdomain X) : Set ℝ := {r | L.val ⊆ tube q K r}

private theorem radii_nonempty (K L : SmythPowerdomain X) : (radii q K L).Nonempty := by
  obtain ⟨x, hx⟩ := K.nonempty
  refine L.isCompact.elim_directed_cover _ (tube_open q K) ?_ (tube_mono q K).directed_le
  exact fun y _ ↦ mem_iUnion.mpr ⟨q.d x y + 1, x, hx, lt_add_one _⟩

private theorem lower (K L : SmythPowerdomain X) : 0 ∈ lowerBounds (radii q K L) := by
  obtain ⟨y, hy⟩ := L.nonempty
  intro r hr
  obtain ⟨x, _, h⟩ := hr hy
  exact (q.nonneg x y).trans h.le

private noncomputable def excess (K L : SmythPowerdomain X) : ℝ := sInf (radii q K L)

private theorem excess_lt {K L : SmythPowerdomain X} {r : ℝ}
    (h : excess q K L < r) : L.val ⊆ tube q K r := by
  obtain ⟨s, hs, hsr⟩ := exists_lt_of_csInf_lt (radii_nonempty q K L) h
  exact hs.trans (tube_mono q K hsr.le)

private theorem excess_zero {K L : SmythPowerdomain X} (h : excess q K L = 0) :
    L.val ⊆ K.val := by
  rw [← K.isSaturated]
  intro y hy U hU
  obtain ⟨r, hr, hs⟩ := tube_small q K hU.1 hU.2
  exact hs (excess_lt q (h.trans_lt hr) hy)

private theorem excess_triangle (K L M : SmythPowerdomain X) :
    excess q K M ≤ excess q K L + excess q L M := by
  by_contra! h
  obtain ⟨r, hr, hr'⟩ := exists_lt_of_csInf_lt (radii_nonempty q K L) (lt_sub_iff_add_lt.mpr h)
  obtain ⟨s, hs, hs'⟩ := exists_lt_of_csInf_lt (radii_nonempty q L M)
    (lt_sub_iff_add_lt'.mpr (lt_sub_iff_add_lt.mp hr'))
  apply (lt_sub_iff_add_lt'.mp hs').not_ge
  refine csInf_le ⟨_, lower q K M⟩ ?_
  intro z hz
  obtain ⟨y, hy, hyz⟩ := hs hz
  obtain ⟨x, hx, hxy⟩ := hr hy
  exact ⟨x, hx, (q.triangle x y z).trans_lt (add_lt_add hxy hyz)⟩

/-- The one-sided excess of compact saturated sets generates the upper Vietoris topology. -/
public theorem quasiMetrizable (h : QuasiMetrizableSpace X) :
    QuasiMetrizableSpace (SmythPowerdomain X) := by
  obtain ⟨q⟩ := h
  refine ⟨⟨excess q, fun K L ↦ le_csInf (radii_nonempty q K L) (lower q K L),
    fun K ↦ ?_, fun K L hkl hlk ↦ ext (Subset.antisymm (excess_zero q hlk) (excess_zero q hkl)),
    excess_triangle q, fun K ↦ ?_⟩⟩
  · refine le_antisymm ?_ (le_csInf (radii_nonempty q K K) (lower q K K))
    by_contra! hpos
    exact (half_lt_self hpos).not_ge
      (csInf_le ⟨_, lower q K K⟩ (tube_self q K (half_pos hpos)))
  · constructor
    intro G
    constructor
    · intro hg
      obtain ⟨U, hu, hk, hs⟩ := exists_box_subset isOpen_interior
        (mem_interior_iff_mem_nhds.mpr hg)
      obtain ⟨r, hr, hs'⟩ := tube_small q K hu hk
      exact ⟨r, hr, fun _ hl ↦ interior_subset (hs ((excess_lt q hl).trans hs'))⟩
    · rintro ⟨r, hr, hs⟩
      refine mem_of_superset ((isOpen_box (tube_open q K (r / 2))).mem_nhds
        (tube_self q K (half_pos hr))) fun L hl ↦ hs ?_
      exact (csInf_le ⟨_, lower q K L⟩ hl).trans_lt (half_lt_self hr)

/-- The map sending a point to its saturation induces the original topology. -/
private theorem inducing_point : IsInducing (point (X := X)) := by
  refine isInducing_iff_nhds.mpr fun x ↦ Filter.ext fun U ↦ ?_
  constructor
  · intro hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact mem_comap.mpr ⟨_, (isOpen_box ho).mem_nhds (point_box ho hx),
      fun y hy ↦ hv (hy (mem_saturation_singleton y))⟩
  · intro hu
    obtain ⟨G, hg, hs⟩ := mem_comap.mp hu
    obtain ⟨V, ho, hx, hv⟩ := box_nhds hg
    exact mem_of_superset (ho.mem_nhds (hx (mem_saturation_singleton x)))
      fun _ hy ↦ hs (hv (point_box ho hy))

/-- The Smyth powerdomain reflects quasi-metrizability on T₀ spaces. -/
public theorem quasiMetrizable_of_smyth (h : T0Space X)
    (hq : QuasiMetrizableSpace (SmythPowerdomain X)) : QuasiMetrizableSpace X :=
  hq.of_embedding (isEmbedding_iff_isInducing.mpr inducing_point)

/-- Combine quasi-metrizability with the preservation of convergent play. -/
public theorem completelyQuasiMetrizable (h : CompletelyQuasiMetrizableSpace X) :
    CompletelyQuasiMetrizableSpace (SmythPowerdomain X) :=
  (quasiMetrizable h.quasiMetrizable).completelyQuasiMetrizable
    (convergentlyStronglyChoquet h.convergentlyStronglyChoquet)

end TopologyByExample.SmythPowerdomain

end
