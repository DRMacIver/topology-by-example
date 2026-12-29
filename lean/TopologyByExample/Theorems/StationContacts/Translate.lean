/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationContacts.Choose
public import TopologyByExample.Theorems.PlaneContacts.Translate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Translating the two charts at once

Three scalar parameters are enough. Translate the station and the normal
on the source side, and the normal on the target side. On suitable compact
neighbourhoods these translations change the offset by their parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.StationContacts

variable {X : Type*} [TopologicalSpace X] [T2Space X]
  {F G : V → X} {D U : Set V} {ε : ℝ}

/-- Translate both charts throughout a compact set, using the three
entries of a given small change in the offset. -/
theorem shift_offset {K : Set V} (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) :
    ∃ d : ℝ, 0 < d ∧ ∀ a ∈ ball (0 : V) d, ∃ (P Q : V ≃ₜ V) (u v : V),
      Small P U d ∧ Small Q U d ∧
      (∀ x ∈ K, ∀ᶠ z in 𝓝 x, P z = z + u) ∧ (∀ x ∈ K, ∀ᶠ z in 𝓝 x, Q z = z + v) ∧
      (∀ x y, offset (x + u) (y + v) = offset x y + a) ∧
      ∀ x, dist (P x) x ≤ ‖a‖ ∧ dist (Q x) x ≤ ‖a‖ := by
  obtain ⟨r, hr, h⟩ := Sweep.LocalIsolation.translate_compact hk hu hs
  refine ⟨r, hr, fun a ha ↦ ?_⟩
  rw [mem_ball_zero_iff] at ha
  let u : V := (a.1, a.2.1, 0)
  let v : V := (0, a.2.2, 0)
  have hu' : ‖u‖ ≤ ‖a‖ := by
    simp only [u, Prod.norm_def, norm_zero, max_eq_left (norm_nonneg _)]
    exact max_le_max le_rfl (le_max_left _ _)
  have hv' : ‖v‖ ≤ ‖a‖ := by
    simp only [v, Prod.norm_def, norm_zero, max_eq_left (norm_nonneg _),
      max_eq_right (norm_nonneg _)]
    exact (le_max_right _ _).trans (le_max_right _ _)
  obtain ⟨P, hp, hp', he⟩ := h u (hu'.trans_lt ha)
  obtain ⟨Q, hq, hq', he'⟩ := h v (hv'.trans_lt ha)
  refine ⟨P, Q, u, v, ⟨hp, fun x ↦ (hp' x).trans_lt (hu'.trans_lt ha)⟩,
    ⟨hq, fun x ↦ (hq' x).trans_lt (hv'.trans_lt ha)⟩, he, he', fun x y ↦ ?_,
    fun x ↦ ⟨(hp' x).trans hu', (hq' x).trans hv'⟩⟩
  simp [offset, u, v, add_sub_right_comm]
  rfl

/-- Contacts with equal station coordinates. -/
def contacts (D : Set V) (F G : V → X) : Set (V × V) :=
  vertical D ∩ {p | F p.1 = G p.2}

theorem compact_contacts (hd : IsCompact D) (hf : Continuous F) (hg : Continuous G) :
    IsCompact (contacts D F G) :=
  (compact_vertical hd).inter_right (isClosed_eq (hf.comp continuous_fst) (hg.comp continuous_snd))

theorem zero_offset (hp : ∀ p ∈ D, p.2.1 = 0) {p} (hm : p ∈ vertical D) :
    offset p.1 p.2 = 0 := by
  rw [offset, hp _ hm.1.1, hp _ hm.1.2, hm.2, sub_self]
  rfl

/-- Make all equal-station contacts regular by translating on two
compact neighbourhoods. -/
theorem translate (hf : Continuous F) (hg : Continuous G) (hi : Injective G)
    (hd : IsCompact D) (hp : ∀ p ∈ D, p.2.1 = 0) (hu : IsOpen U)
    (ht : contacts D F G ⊆ U ×ˢ U)
    (hm : ∀ p ∈ contacts D F G, Modeled F G p.1) (he : 0 < ε) :
    ∃ P Q : V ≃ₜ V, Small P U ε ∧ Small Q U ε ∧
      ∀ p ∈ contacts D (F ∘ P) (G ∘ Q), Regular (F ∘ P) (G ∘ Q) p.1 := by
  have hc := compact_contacts hd hf hg
  obtain ⟨K, hk, hku, hk'⟩ := buffer hc hu ht
  obtain ⟨d, hd', hd₀⟩ := shift_offset hk hu hku
  obtain ⟨c, hc', hc₀⟩ := control (compact_vertical hd) hf hg
    (isOpen_interior.prod isOpen_interior) (fun p h h' ↦ hk' ⟨h, h'⟩)
  obtain ⟨B, W, -, hb, hw, hw₀, hw'⟩ := choose_offset hi (hc.image continuous_fst)
    (by rintro _ ⟨p, h, rfl⟩; exact hm p h)
  have ho : IsOpen {p : V × V | F p.1 ≠ G p.2 ∨ p.1 ∈ W} :=
    (isOpen_ne_fun (hf.comp continuous_fst) (hg.comp continuous_snd)).union
      (hw.preimage continuous_fst)
  obtain ⟨b, hb', hb₀⟩ := (compact_vertical hd).exists_cthickening_subset_open ho
    (fun p h ↦ or_iff_not_imp_left.mpr fun hn ↦
      hw₀ (mem_image_of_mem _ (show p ∈ contacts D F G from ⟨h, not_not.mp hn⟩)))
  let r := min (min d ε) (min c b)
  have hr : 0 < r := lt_min (lt_min hd' he) (lt_min hc' hb')
  obtain ⟨a, ha, ha'⟩ := hb.exists_dist_lt (0 : V) hr
  rw [dist_comm, dist_zero_right] at ha'
  simp only [r, lt_min_iff] at ha'
  obtain ⟨⟨ha₀, ha₁⟩, ha₂, ha₃⟩ := ha'
  obtain ⟨P, Q, u, v, hP, hQ, hu', hv', hev, hdist⟩ :=
    hd₀ a (mem_ball_zero_iff.mpr ha₀)
  refine ⟨P, Q, ⟨hP.inside, fun x ↦ (hdist x).1.trans_lt ha₁⟩,
    ⟨hQ.inside, fun x ↦ (hdist x).2.trans_lt ha₁⟩, fun p h ↦ ?_⟩
  have heq : F (P p.1) = G (Q p.2) := h.2
  have hm' := hc₀ p h.1 _ _ ((hdist _).1.trans_lt ha₂) ((hdist _).2.trans_lt ha₂) heq
  have hn : dist (P p.1, Q p.2) p ≤ b := by
    rw [Prod.dist_eq]
    exact (max_le (hdist _).1 (hdist _).2).trans ha₃.le
  have hf' := hu' _ (interior_subset hm'.1)
  have hg' := hv' _ (interior_subset hm'.2)
  have hW := (hb₀ (mem_cthickening_of_dist_le _ p _ _ h.1 hn)).resolve_left
    (fun h ↦ h heq)
  apply Regular.translate hi hf' hg' heq
  apply hw' _ hW _ heq
  rwa [hf'.self_of_nhds, hg'.self_of_nhds, hev, zero_offset hp h.1, zero_add]

assert_standard_axioms translate

end TopologyByExample.FixedPointIndex.StationContacts
