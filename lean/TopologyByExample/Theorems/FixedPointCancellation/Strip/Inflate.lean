/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Band
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Radial

/-!
# Applying the radial expansion in the transverse directions

For each pair of plane coordinates the change is bijective on the
fibre. Compact support then gives continuity of the inverse on the
whole product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {ν : ℝ → ℝ}
open ChartStrip

variable {n : ℕ} {r R s : ℝ}

private theorem homeo_of_compact_change {X : Type} [MetricSpace X] {g : X → X}
    (hg : Continuous g) (hb : Function.Bijective g) {K : Set X} (hk : IsCompact K)
    (ho : ∀ x ∉ K, g x = x) : IsHomeomorph g := by
  refine isHomeomorph_iff_continuous_isClosedMap_bijective.mpr ⟨hg, ?_, hb⟩
  intro S hs
  have he : g '' S = g '' (K ∩ S) ∪ (S ∩ {x | g x = x}) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      by_cases hk : x ∈ K
      · exact .inl ⟨x, ⟨hk, hx⟩, rfl⟩
      rw [ho _ hk]
      exact .inr ⟨hx, ho _ hk⟩
    rintro (⟨x, hx, rfl⟩ | ⟨hy, hy'⟩)
    · exact mem_image_of_mem _ hx.2
    exact ⟨y, hy, hy'⟩
  rw [he]
  exact ((hk.inter_right hs).image hg).isClosed.union (hs.inter (isClosed_eq hg continuous_id))

/-- Radially expand only the last n coordinates. -/
def Gauge.inflate (h : Gauge ν) (r R : ℝ) (p : Space n) : Space n :=
  (p.1, p.2.1, h.expand (roomAt r R p.1 |p.2.1|) p.2.2)

theorem Gauge.inflate_off (h : Gauge ν) {p : Space n} (hp : p ∉ band n r R) :
    h.inflate r R p = p := by
  rw [inflate, h.expand_off (roomAt_expand_off hp)]

theorem Gauge.inflate_continuous (h : Gauge ν) (n : ℕ) (r R : ℝ) :
    Continuous (h.inflate r R : Space n → Space n) := by
  refine continuous_fst.prodMk (continuous_snd.fst.prodMk
    (h.expand_continuous ?_ continuous_snd.snd))
  unfold roomAt width
  fun_prop

theorem Gauge.inflate_homeo (h : Gauge ν) (n : ℕ) (r R : ℝ) :
    IsHomeomorph (h.inflate r R : Space n → Space n) := by
  refine homeo_of_compact_change (h.inflate_continuous n r R) ⟨?_, ?_⟩ (compact_band n r R)
    (fun _ hp ↦ h.inflate_off hp)
  · rintro ⟨s, z, w⟩ ⟨t, u, v⟩ he
    obtain rfl : s = t := congrArg Prod.fst he
    obtain rfl : z = u := congrArg (fun p : Space n ↦ p.2.1) he
    have hw : w = v := (h.expand (roomAt r R s |z|)).injective
      (congrArg (fun p : Space n ↦ p.2.2) he)
    rw [hw]
  rintro ⟨s, z, w⟩
  obtain ⟨v, hv⟩ := (h.expand (roomAt r R s |z|)).surjective w
  exact ⟨(s, z, v), Prod.ext rfl (Prod.ext rfl hv)⟩

theorem Gauge.inflate_axis (h : Gauge ν) (n : ℕ) (r R s : ℝ) :
    h.inflate r R ((s, 0, 0) : Space n) = (s, 0, 0) := by
  simp only [inflate, h.expand_zero]

theorem Gauge.inflate_norm (h : Gauge ν) (r R : ℝ) (p : Space n) :
    ‖(h.inflate r R p).2.2‖ = radius ν (roomAt r R p.1 |p.2.1|) ‖p.2.2‖ :=
  h.expand_norm _ _

end TopologyByExample.FixedPointIndex.Cancellation
