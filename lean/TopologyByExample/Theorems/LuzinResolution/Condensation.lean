/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Stability
import Mathlib.Topology.Homotopy.Basic

/-!
# Points fixed throughout a homotopy of the identity

Where every neighbourhood meets uncountably many exceptional fibres,
no motion from the identity is possible. At almost every site the
whole fibre consists of such points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- A condensation point of the family of exceptional fibres. -/
def Condensation (p : Space E) : Prop :=
  ∀ U ∈ 𝓝 p, ¬(sites U).Countable

private theorem avoid_countable (E : Set ℝ) :
    ∃ C : Set E, C.Countable ∧ ∀ D : Set E, D.Countable → Cᶜ ⊆ closure Dᶜ := by
  let B := {V : Set E | V ∈ countableBasis E ∧ V.Countable}
  have hb : B.Countable := (countable_countableBasis E).mono fun _ h ↦ h.1
  refine ⟨⋃₀ B, hb.sUnion_iff.mpr (fun _ h ↦ h.2), ?_⟩
  intro D hd x hx
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, hV, hs⟩ := (isBasis_countableBasis E).mem_nhds_iff.mp hu
  have hn : ¬V ⊆ D := fun h ↦ hx (mem_sUnion.mpr ⟨V, ⟨hv, hd.mono h⟩, hV⟩)
  obtain ⟨y, hy, hn'⟩ := not_subset.mp hn
  exact ⟨y, hs hy, hn'⟩

/-- All but countably many fibres consist entirely of condensation points. -/
theorem Thin.condensation (h : Thin E) (hb : ∀ x ∈ E, |x| ≤ 1) :
    ∃ C : Set E, C.Countable ∧ ∀ x ∉ C, ∀ p, Over p x → Condensation p := by
  obtain ⟨C, hc, hC⟩ := avoid_countable E
  refine ⟨C ∪ (Cᶜ \ interiorSites Cᶜ), hc.union (h Cᶜ), ?_⟩
  intro x hx p hp U hu hd
  have hi : x ∈ interiorSites Cᶜ :=
    by_contra fun hn ↦ hx (Or.inr ⟨fun h' ↦ hx (Or.inl h'), hn⟩)
  have hs : interiorSites Cᶜ ⊆ interiorSites (sites U)ᶜ := by
    refine preimage_mono (interior_mono (closure_minimal ?_ isClosed_closure))
    rintro _ ⟨y, hy, rfl⟩
    exact mem_closure_image continuous_subtypeVal.continuousAt (hC _ hd hy)
  have hcl : p ∈ closure Uᶜ := by
    refine hp.forced (hs hi) fun y hy _ ↦ ?_
    obtain ⟨q, hq⟩ := exists_over y (hb _ y.property)
    exact ⟨q, fun hU ↦ hy ⟨q, hU, hq⟩, hq⟩
  obtain ⟨q, hq, hn⟩ := mem_closure_iff_nhds.mp hcl U hu
  exact hn hq

theorem Thin.two_points (h : Thin E) (hb : ∀ x ∈ E, |x| ≤ 1) (he : ¬E.Countable) :
    ∃ p q : Space E, Condensation p ∧ Condensation q ∧ p ≠ q := by
  obtain ⟨C, hc, hC⟩ := h.condensation hb
  have hn : ¬(univ : Set E) ⊆ C := by
    intro h'
    apply he
    refine (hc.image (Subtype.val : E → ℝ)).mono ?_
    intro x hx
    exact ⟨⟨x, hx⟩, h' (mem_univ _), rfl⟩
  obtain ⟨x, -, hx⟩ := not_subset.mp hn
  obtain ⟨r, hr⟩ := exists_over x (hb _ x.property)
  obtain ⟨p, hp, hp'⟩ := hr.exists_value 0 (by simp)
  obtain ⟨q, hq, hq'⟩ := hr.exists_value 1 (by simp)
  exact ⟨p, q, hC x hx _ hp, hC x hx _ hq,
    fun h' ↦ zero_ne_one (hp'.symm.trans ((congrArg (z x) h').trans hq'))⟩

/-- A self-map homotopic to the identity fixes every condensation point. -/
theorem Condensation.fixed {p : Space E} (hp : Condensation p) (h : Thin E)
    {f : C(Space E, Space E)} (hf : f.Homotopic (ContinuousMap.id _)) : f p = p := by
  obtain ⟨H⟩ := hf
  obtain ⟨C, hc, hs⟩ := h.stability H.continuous
  have hb {x : E} (hx : x ∉ C) {q : Space E} (hq : Over q x) : Over (f q) x := by
    have ht := hs x hx q 1 0 (by rw [H.apply_one]; exact hq)
    rwa [H.apply_zero] at ht
  apply point_eq
  · by_contra hn
    refine hp _ ((isOpen_ne_fun (continuous_base.comp f.continuous)
      continuous_base).mem_nhds hn) (hc.mono ?_)
    rintro x ⟨q, hq, hy⟩
    exact by_contra fun hx ↦ hq ((hb hx hy).base_eq hy)
  intro x
  by_contra hn
  refine hp _ ((isOpen_ne_fun ((continuous_z x).comp f.continuous)
    (continuous_z x)).mem_nhds hn) ((hc.insert x).mono ?_)
  rintro y ⟨q, hq, hy⟩
  exact or_iff_not_imp_right.mpr fun he ↦ by_contra fun h' ↦
    hq (((hb he hy).wave_eq h').trans (hy.wave_eq h').symm)

end TopologyByExample.LuzinResolution
