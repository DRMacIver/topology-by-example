/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.ThinPlane
public import TopologyByExample.Theorems.PlanarLipschitz.Subspaces
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Complex

/-!
# Fixed points for nonseparating Suslinian plane continua

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped Function ENNReal

/-- Suslinian condition on subsets, with the subcontinua represented
in the ambient space. -/
def Suslinian (K : Set ℂ) : Prop :=
  ∀ {ι : Type} (A : ι → Set ℂ), Pairwise (Disjoint on A) →
    (∀ i, A i ⊆ K ∧ IsCompact (A i) ∧ IsConnected (A i) ∧ (A i).Nontrivial) → Countable ι

variable {K : Set ℂ}

/-- An open disc contains uncountably many disjoint nondegenerate
circles. -/
theorem Suslinian.dense_compl (h : Suslinian K) : Dense Kᶜ := by
  refine dense_iff_inter_open.mpr fun U hu ⟨x, hx⟩ ↦ ?_
  by_contra hn
  have hs : U ⊆ K := fun z hz ↦ not_not.mp fun h' ↦ hn ⟨z, hz, h'⟩
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.mp hu x hx
  let A (t : Ioo 0 r) := sphere x t.val
  have hd : Pairwise (Disjoint on A) := by
    intro i j hij
    exact disjoint_left.mpr fun z hi hj ↦ hij (Subtype.ext
      ((mem_sphere.mp hi).symm.trans (mem_sphere.mp hj)))
  have hA (t) : A t ⊆ K ∧ IsCompact (A t) ∧ IsConnected (A t) ∧ (A t).Nontrivial := by
    have ht := t.property.1
    obtain ⟨a, b, hab⟩ := exists_pair_ne Turn
    refine ⟨fun _ hz ↦ hs (hb (mem_ball.mpr ((mem_sphere.mp hz).trans_lt t.property.2))),
      isCompact_sphere _ _, ⟨⟨_, orbit_mem x ht a⟩, isPreconnected_sphere plane_rank _ _⟩,
      _, orbit_mem x ht a, _, orbit_mem x ht b, ?_⟩
    intro he
    exact hab ((bearing_orbit x ht a).symm.trans
      ((congrArg (bearing x) he).trans (bearing_orbit x ht b)))
  have hc : (Ioo 0 r).Countable := h A hd hA
  have he := hc.measure_zero (μ := volume)
  rw [Real.volume_Ioo, sub_zero] at he
  exact (ENNReal.ofReal_pos.mpr hr).ne' he

/-- A nonseparating Suslinian continuum has the fixed point property. -/
theorem property_of_suslinian (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (h : Suslinian K) : FixedPointProperty K := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra! hn
  obtain ⟨x, hx⟩ := forced_crossings hk hc ho h.dense_compl hf hn
  have he : x.val ≠ (f x).val := fun he ↦ hn x (Subtype.ext he.symm)
  obtain ⟨U, V, hu, hv, hxu, hxv, hd⟩ := t2_separation he
  obtain ⟨ι, hi, A, ha, hb⟩ := hx U V hu hv hxu hxv
  refine hi (h A ha ?_)
  intro i
  obtain ⟨hs, hk', hc', ⟨y, hy, hy'⟩, z, hz, hz'⟩ := hb i
  exact ⟨hs, hk', hc', y, hy, z, hz, fun he ↦ disjoint_left.mp hd hy' (he ▸ hz')⟩

end TopologyByExample.PlanarLipschitz
