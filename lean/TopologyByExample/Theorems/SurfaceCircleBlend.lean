/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfacePole
public import TopologyByExample.Theorems.SurfaceLineBlend
import Mathlib.Topology.Order.Compact

/-!
# Extending an interpolation over the pole of a circle

The points whose images avoid a given neighbourhood of the pole
lie in the image of one compact real interval for the entire path.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Surface

open Classical in
/-- Extend the real interpolation by fixing the pole. -/
def circleBlend (f : ℝ → ℝ) (t : I) (z : Circle) : Circle :=
  if z = 1 then 1 else cayley (lineBlend f t (pole z))

variable {f : ℝ → ℝ}

theorem circleBlend_pole (t : I) : circleBlend f t 1 = 1 := ite_eq_left rfl

theorem circleBlend_cayley (t : I) (x : ℝ) :
    circleBlend f t (cayley x) = cayley (lineBlend f t x) := by
  rw [circleBlend, ite_eq_right (cayley_ne _), pole_cayley]

theorem bijective_circleBlend (hc : Continuous f) (hi : StrictMono f) (hs : Surjective f)
    (t : I) : Bijective (circleBlend f t) := by
  have hb := bijective_lineBlend hc hi hs t
  constructor
  · intro z w h
    by_cases hz : z = 1 <;> by_cases hw : w = 1
    · exact hz.trans hw.symm
    · rw [hz, circleBlend_pole, circleBlend, ite_eq_right hw] at h
      exact (cayley_ne _ h.symm).elim
    · rw [hw, circleBlend_pole, circleBlend, ite_eq_right hz] at h
      exact (cayley_ne _ h).elim
    · rw [circleBlend, circleBlend, ite_eq_right hz, ite_eq_right hw] at h
      have he := congrArg (fun v : Circle ↦ pole v) h
      simp only [pole_cayley] at he
      exact (cayley_pole hz).symm.trans ((congrArg cayley (hb.1 he)).trans (cayley_pole hw))
  · intro z
    by_cases hz : z = 1
    · exact ⟨1, (circleBlend_pole t).trans hz.symm⟩
    obtain ⟨x, hx⟩ := hb.2 (pole z)
    exact ⟨cayley x, by rw [circleBlend_cayley, hx, cayley_pole hz]⟩

theorem circleBlend_near (hi : StrictMono f) (hs : Surjective f)
    {U : Set Circle} (ho : IsOpen U) (hu : 1 ∈ U) :
    ∀ᶠ z in 𝓝 (1 : Circle), ∀ t, circleBlend f t z ∈ U := by
  have hk : IsCompact ((fun w : Circle ↦ pole w) '' Uᶜ) :=
    ho.isClosed_compl.isCompact.image_of_continuousOn fun z hz ↦
      (continuousAt_pole_coe (show z ≠ 1 from fun h ↦ hz (h.symm ▸ hu))).continuousWithinAt
  obtain ⟨a, ha⟩ := hk.bddBelow
  obtain ⟨b, hb⟩ := hk.bddAbove
  obtain ⟨u, v, hu', hv'⟩ := lineBlend_bounds hi hs a b
  have hp : 1 ∉ cayley '' Icc u v := by
    rintro ⟨_, -, h⟩
    exact cayley_ne _ h
  filter_upwards [((isCompact_Icc.image continuous_cayley).isClosed.isOpen_compl.mem_nhds hp)]
    with z hz t
  by_cases he : z = 1
  · rwa [he, circleBlend_pole]
  rw [circleBlend, ite_eq_right he]
  by_contra h
  have hm := mem_image_of_mem (fun w : Circle ↦ pole w)
    (show cayley (lineBlend f t (pole z)) ∈ Uᶜ from h)
  simp only [pole_cayley] at hm
  have hl := monotone_lineBlend hi t
  exact hz ⟨pole z, ⟨hl.le_iff_le.mp ((hu' t).trans (ha hm)),
    hl.le_iff_le.mp ((hb hm).trans (hv' t))⟩,
    cayley_pole he⟩

theorem continuous_circleBlend (hc : Continuous f) (hi : StrictMono f) (hs : Surjective f) :
    Continuous (fun p : I × Circle ↦ circleBlend f p.1 p.2) := by
  refine continuous_iff_continuousAt.mpr ?_
  rintro ⟨t, z⟩
  by_cases hz : z = 1
  · subst z
    rw [ContinuousAt, circleBlend_pole]
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    have hh : Tendsto Prod.snd (𝓝 (t, (1 : Circle))) (𝓝 1) := continuous_snd.continuousAt
    filter_upwards [hh.eventually (circleBlend_near hi hs ho hu)] with p hp
    exact hp p.1
  have hw := (continuousAt_pole_coe hz).comp (continuous_snd.continuousAt (x := (t, z)))
  have hb := continuous_cayley.comp (continuous_lineBlend hc)
  refine (hb.continuousAt.comp (continuous_fst.continuousAt.prodMk hw)).congr ?_
  have hs' : ∀ᶠ p in 𝓝 (t, z), p.2 ≠ (1 : Circle) :=
    (continuous_snd.continuousAt (x := (t, z))).eventually (eventually_ne_nhds hz)
  filter_upwards [hs'] with p hp
  exact (ite_eq_right hp).symm

end TopologyByExample.FixedPointIndex.Surface
