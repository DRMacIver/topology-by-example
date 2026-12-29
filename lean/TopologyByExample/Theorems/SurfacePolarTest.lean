/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfacePolar
public import TopologyByExample.Theorems.SurfaceRegularAt
public import TopologyByExample.Theorems.SurfaceHorizontal
public import TopologyByExample.Theorems.SurfaceAdapted

/-!
# Testing radial and angular coordinates on a level

In a chart adapted to the radial function, regularity at a level
point is equivalent to a nonvanishing horizontal derivative of a
smooth local longitude.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Complex

variable {X : Type*} [TopologicalSpace X]

/-- Assemble the radius and angle into a plane map. -/
def radial (f : X → ℝ) (Q : X → Circle) (x : X) : ℂ :=
  (f x : ℂ) * (Q x : ℂ)

variable {f : X → ℝ} {Q : X → Circle} {A : Atlas X} {e : Chart X} {p : Longitude}

theorem Atlas.Adapted.test (ha : A.Adapted f e) {t : ℝ} (ht : (t : ℂ) ∈ e.target)
    (hc : ContinuousAt Q (e.symm t)) (hp : Q (e.symm t) ≠ p.pivot) :
    A.RegularAt (radial f Q) (e.symm t) ↔ Horizontal (p.read ∘ Q ∘ e.symm) t := by
  let g := pair (p.read ∘ Q ∘ e.symm) imCLM
  have hgc : ContinuousAt g (t : ℂ) :=
    equivRealProdCLM.symm.continuous.continuousAt.comp
      ((((Longitude.continuousAt_read hp).comp hc).comp (e.continuousAt_symm ht)).prodMk
        continuous_im.continuousAt)
  have hr : Regular p.polar (g t) := p.regular_polar (by simp [g, pair_im])
  have he : p.polar ∘ g =ᶠ[𝓝 (t : ℂ)] radial f Q ∘ e.symm := by
    filter_upwards [e.open_target.mem_nhds ht,
      (hc.comp (e.continuousAt_symm ht)).eventually_ne hp] with z hz hn
    rw [comp_apply] at hn
    have hv := ha.vertical _ (e.map_target hz)
    rw [e.right_inv hz] at hv
    simp only [comp_apply, Longitude.polar, g, pair_re, pair_im, imCLM_apply, radial,
      Longitude.write_read hn, hv, sub_add_cancel]
  have ha' := ha.admits (e.map_target ht)
  rw [horizontal_iff]
  constructor
  · intro hr'
    have hd := hr'.change ha'
    rw [e.right_inv ht] at hd
    exact hr.of_comp hgc (hd.congr he)
  intro hg
  refine ⟨e, ha', ?_⟩
  rw [e.right_inv ht]
  exact (hr.comp hg).congr he.symm

end TopologyByExample.FixedPointIndex.Surface
