/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneContacts.Translate
public import TopologyByExample.Theorems.PlaneContacts.Shifts
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Putting edge contacts in affine position by two local translations

A domain translation is conjugated into a change of the target.
There is a single region with compact closure on which the second
translation is prescribed, independently of the first displacement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
open Cancellation

variable {m : ℕ} {F : E m ≃ₜ E m} {K O : Set (E m)} {a b : V m} {ε : ℝ}

private theorem germ {g h : E m ≃ₜ E m} {x v w : E m}
    (hg : ∀ᶠ y in 𝓝 x, g y = y + v)
    (hh : ∀ᶠ z in 𝓝 (F (g x)), h z = z + w)
    (ha : AffineAt F (x + v)) : AffineAt ((g.trans F).trans h) x := by
  obtain ⟨A, b, he⟩ := ha
  have ht : Continuous fun y ↦ y + v := continuous_id.add continuous_const
  refine ⟨A, A v + (b + w), ?_⟩
  filter_upwards [(g.trans F).continuous.continuousAt.eventually hh, hg,
    (ht.tendsto x).eventually he] with y hy hgy hey
  change h (F (g y)) = _
  change h (F (g y)) = F (g y) + w at hy
  rw [hy, hgy, hey, map_add, add_assoc, add_assoc]

/-- Local finite affine selections at the contacts suffice for the edge step.
Use one small translation in the source and one in the target. -/
theorem affine_contacts (hf : Inside F univ) (hk : IsCompact K)
    (hs : K ⊆ base m '' segment ℝ a b) (ho : IsOpen O) (hko : MapsTo F K O)
    (hl : ∀ x ∈ K, (F x).2 = 0 → LocalRules F x) (hε : 0 < ε) :
    ∃ L : E m ≃ₜ E m, Inside L O ∧ (∀ y, dist (L y) y < ε) ∧
      ∀ x ∈ K, (L (F x)).2 = 0 → AffineAt (F.trans L) x := by
  obtain ⟨W, hw, hW, hwo, hcw⟩ :=
    exists_open_between_and_isCompact_closure (hk.image F.continuous) ho hko.image_subset
  have hkw : K ⊆ F ⁻¹' W := image_subset_iff.mp hW
  obtain ⟨r, hr, h₁⟩ := translate_compact hk (hw.preimage F.continuous) hkw
  obtain ⟨s, hS, h₂⟩ := translate_compact hcw ho hwo
  obtain ⟨δ, hδ, hmod⟩ := Metric.uniformContinuous_iff.mp hf.uniform _ (half_pos hε)
  obtain ⟨v, hv, c, hc, ha⟩ := contact_shifts hk F.continuous hs hl
    (lt_min (lt_min hr hδ) (lt_min hS (half_pos hε)))
  obtain ⟨hrv, hδv⟩ := lt_min_iff.mp (lt_min_iff.mp hv).1
  obtain ⟨hsc, hεc⟩ := lt_min_iff.mp (lt_min_iff.mp hc.2).2
  let w : E m := (0, c)
  have nw : ‖w‖ = c := by
    rw [Prod.norm_def, norm_zero, Real.norm_eq_abs, abs_of_pos hc.1, max_eq_right hc.1.le]
  obtain ⟨g, hg, hdg, he⟩ := h₁ v hrv
  obtain ⟨h, hh, hdh, he'⟩ := h₂ w (nw.trans_lt hsc)
  let M := (F.symm.trans g).trans F
  have hM : Inside M W := hg.conjugate F
  have hm : F.trans (M.trans h) = (g.trans F).trans h := by
    ext x : 1
    change h (F (g (F.symm (F x)))) = h (F (g x))
    rw [F.symm_apply_apply]
  refine ⟨M.trans h, (hM.mono (subset_closure.trans hwo)).trans hh, fun y ↦ ?_, fun x hx hz ↦ ?_⟩
  · have ht : dist (M y) (F (F.symm y)) < ε / 2 := hmod ((hdg _).trans_lt hδv)
    rw [F.apply_symm_apply] at ht
    exact (dist_triangle (h (M y)) (M y) y).trans_lt
      (by linarith [(hdh (M y)).trans_eq nw])
  have hhx : F (g x) ∈ closure W := subset_closure (hg.maps (hkw hx))
  change ((F.trans (M.trans h)) x).2 = 0 at hz
  rw [hm] at hz ⊢
  change (h (F (g x))).2 = 0 at hz
  rw [(he' _ hhx).self_of_nhds, (he x hx).self_of_nhds] at hz
  exact germ (he x hx) (he' _ hhx) (ha x hx hz)

assert_standard_axioms affine_contacts

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
