/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Frames
public import TopologyByExample.Spaces.CarpetPlane.Germs
public import TopologyByExample.Spaces.CarpetPlane.Taper

/-!
# Localization of a plane homeomorphism modulo isometries

Every elementary germ can be realized, up to an isometry of its image, by an
elementary homeomorphism supported in an arbitrary neighbourhood of its base point.
For a composite, transport the second localized change by the first isometry.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPlane

open Metric

variable {g : P ≃ₜ P} {U : Set P} {x : P}

private theorem Vertical.normalized (hg : Vertical g) (x : P) :
    ∃ e : P ≃ₜ P, Isometry e ∧ Vertical (g.trans e) ∧ (g.trans e) x = x := by
  let e := shift (0, x.2 - (g x).2)
  refine ⟨e, shift_isometry _, ⟨?_, ?_⟩, ?_⟩
  · intro z
    exact (add_zero _).trans (hg.1 z)
  · intro a y z hyz
    exact add_lt_add_left (hg.2 a hyz) _
  · exact Prod.ext ((add_zero _).trans (hg.1 x)) (add_sub_cancel _ _)

private theorem Vertical.local (hg : Vertical g) (hx : g x = x) (hU : U ∈ 𝓝 x) :
    ∃ k : P ≃ₜ P, Generated k ∧ Supported U k ∧ k =ᶠ[𝓝 x] g := by
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨k, hk, hk', _, he⟩ :=
    clip x r (fun z ↦ (g z).2) g.continuous.snd hg.2
  refine ⟨k, .vertical hk, hk'.mono hs, ?_⟩
  have hv : |(g x).2 - x.2| < taper x r x := by
    rw [hx, sub_self, abs_zero]
    exact taper_pos (mem_ball_self hr)
  filter_upwards [(isOpen_lt (g.continuous.snd.sub continuous_snd).abs
    (continuous_taper x r)).mem_nhds hv] with z hz
  rw [he z (le_of_lt hz)]
  exact Prod.ext (hg.1 z).symm rfl

/-- Realize an elementary map locally, modulo a change of frame. The representative
fixes the point and is supported in the given neighbourhood. -/
theorem Generated.localize (hg : Generated g) (x : P) (hU : U ∈ 𝓝 x) :
    ∃ k e : P ≃ₜ P, Generated k ∧ Supported U k ∧ k x = x ∧ Isometry e ∧
      k =ᶠ[𝓝 x] e ∘ g := by
  induction hg generalizing x U with
  | @rigid g h =>
    exact ⟨Homeomorph.refl P, g.symm, .refl, .refl U, rfl, isometry_inverse h,
      Eventually.of_forall (fun z ↦ (g.symm_apply_apply z).symm)⟩
  | @vertical g h =>
    obtain ⟨e, he, hv, hx⟩ := h.normalized x
    obtain ⟨k, hk, hs, ek⟩ := hv.local hx hU
    exact ⟨k, e, hk, hs, ek.eq_of_nhds.trans hx, he, ek⟩
  | @trans g h _ _ ih jh =>
    obtain ⟨k, e, hk, hs, hx, he, ek⟩ := ih x hU
    have h₀ : e (g x) = x := ek.eq_of_nhds.symm.trans hx
    have hV : e ⁻¹' U ∈ 𝓝 (g x) :=
      e.continuous.continuousAt.preimage_mem_nhds (h₀.symm ▸ hU)
    obtain ⟨l, d, hl, ht, hy, hd, el⟩ := jh (g x) hV
    have he' : Generated e := .rigid he
    refine ⟨k.trans ((e.symm.trans l).trans e), d.trans e,
      hk.trans ((he'.symm.trans hl).trans he'), hs.trans ?_, ?_, he.comp hd, ?_⟩
    · exact (ht.conjugate e.symm).mono (by
        intro z hz
        change e (e.symm z) ∈ U at hz
        simpa using hz)
    · change e (l (e.symm (k x))) = x
      have he₀ : e.symm x = g x := e.symm_apply_eq.mpr h₀.symm
      rw [hx, he₀, hy, h₀]
    · filter_upwards [ek, (g.continuous.tendsto x).eventually el] with z hz hz'
      change e (l (e.symm (k z))) = e (d (h (g z)))
      change k z = e (g z) at hz
      rw [hz, e.symm_apply_apply, hz']
      rfl

/-- Precompose a map at an elementary germ so that it agrees with an isometry
throughout a neighbourhood, preserving the value at the base point. -/
theorem SimpleAt.straighten {f : P → P} (hf : SimpleAt f x) (hU : U ∈ 𝓝 x) :
    ∃ k e : P ≃ₜ P, Generated k ∧ Supported U k ∧ k x = x ∧ Isometry e ∧
      f ∘ k =ᶠ[𝓝 x] e := by
  obtain ⟨g, hg, eg⟩ := hf
  obtain ⟨k, e, hk, hs, hx, he, ek⟩ := hg.localize x hU
  have hx' : k.symm x = x := k.symm_apply_eq.mpr hx.symm
  have ht : Tendsto k.symm (𝓝 x) (𝓝 x) := by
    simpa only [hx'] using k.symm.continuous.tendsto x
  refine ⟨k.symm, e.symm, hk.symm, hs.symm, hx', isometry_inverse he, ?_⟩
  filter_upwards [ht.eventually eg, ht.eventually ek] with z hz hz'
  exact hz.trans (e.eq_symm_apply.mpr
    (hz'.symm.trans (k.apply_symm_apply z)))

end TopologyByExample.CarpetPlane
