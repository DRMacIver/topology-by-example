/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Disk
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Paths through the unsplit centre

A continuous map from a second-countable space meets only countably many
split fibres. A pair of basic open sets in the domain and in the plane
distinguishes each such fibre, since the directions between two distinct
centres are opposite. Thus the radii of the points visited form a countable
set, and a connected image through the centre cannot leave it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TwinCone

open FilippovDiskConstructions

private theorem direction_patch {A : Set (Set ℂ)} (ha : IsTopologicalBasis A) (u : S1) :
    ∃ a : A, u.val ∈ a.val ∧ ∀ x ∈ a.val, -x ∉ a.val := by
  have hne : u.val ≠ -u.val := by
    intro h
    have hn : ‖u.val‖ = 1 := norm_eq_of_mem_sphere u
    rw [CharZero.eq_neg_self_iff.mp h, norm_zero] at hn
    exact zero_ne_one hn
  obtain ⟨U, V, ho, hv, hu, hu', hd⟩ := t2_separation hne
  obtain ⟨a, ha', h, hs⟩ := ha.isOpen_iff.mp (ho.inter (hv.preimage continuous_neg)) _
    ⟨hu, hu'⟩
  exact ⟨⟨a, ha'⟩, h, fun _ hx hy ↦ disjoint_left.mp hd (hs hy).1 (hs hx).2⟩

private theorem opposite {x y : Disk} {p q : centres} (hx : (proj x).val = p.val)
    (hy : (proj y).val = q.val) (hne : p.val ≠ q.val) :
    (x.val.2 q).val = -(y.val.2 p).val := by
  change x.val.1.val = p.val at hx
  change y.val.1.val = q.val at hy
  rw [coord_eq_unitDir x q (hx ▸ hne), coord_eq_unitDir y p (hy ▸ hne.symm),
    unitDir_val, unitDir_val, hx, hy, ← neg_div, neg_sub, norm_sub_rev p.val q.val]

variable {Z : Type} [TopologicalSpace Z] [SecondCountableTopology Z] {f : Z → Disk}

/-- A second-countable domain can visit only countably many split centres. -/
theorem countableCentres (hf : Continuous f) :
    (range (fun z ↦ (proj (f z)).val) ∩ centres).Countable := by
  let T := range (fun z ↦ (proj (f z)).val) ∩ centres
  let c (p : T) : centres := ⟨p.val, p.property.2⟩
  have h (p : T) : ∃ z, (proj (f z)).val = (c p).val := p.property.1
  choose t ht using h
  let d (p : T) (z : Z) := ((f z).val.2 (c p)).val
  have hd (p : T) : Continuous (d p) :=
    continuous_subtypeVal.comp ((continuous_apply (c p)).comp
      (continuous_snd.comp (continuous_subtypeVal.comp hf)))
  obtain ⟨A, hAc, -, hA⟩ := exists_countable_basis ℂ
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis Z
  choose a ha hn using fun p : T ↦ direction_patch hA ((f (t p)).val.2 (c p))
  have h' (p : T) : ∃ b : B, t p ∈ b.val ∧ ∀ z ∈ b.val, d p z ∈ (a p).val := by
    obtain ⟨v, hv, hm, hs⟩ := hB.isOpen_iff.mp
      ((hA.isOpen (a p).property).preimage (hd p)) (t p) (ha p)
    exact ⟨⟨v, hv⟩, hm, fun _ hz ↦ hs hz⟩
  choose b hb hs using h'
  have : Countable A := hAc.to_subtype
  have : Countable B := hBc.to_subtype
  apply countable_coe_iff.mp
  apply Function.Injective.countable (f := fun p : T ↦ (a p, b p))
  intro p q heq
  obtain ⟨hae, hbe⟩ := Prod.mk.inj heq
  apply Subtype.ext
  by_contra hne
  have hp : d p (t q) ∈ (a p).val := hs p _ (hbe.symm ▸ hb q)
  have hq : d q (t p) ∈ (a p).val := hae.symm ▸ hs q _ (hbe ▸ hb p)
  apply hn p _ hp
  rw [← show d q (t p) = -d p (t q) from opposite (ht p) (ht q) hne]
  exact hq

/-- A continuous image of a preconnected second-countable space in the split
disk that contains the unsplit centre is a singleton. -/
theorem diskConstant [PreconnectedSpace Z] (hf : Continuous f) {z : Z} (hz : f z = origin)
    (w : Z) : f w = origin := by
  let r (x : Z) := ‖(proj (f x)).val‖
  have hr : Continuous r := (continuous_subtypeVal.comp (continuous_proj.comp hf)).norm
  have hc : (range r).Countable := by
    apply (((countableCentres hf).image (fun p ↦ ‖p‖)).insert 0 |>.insert 1).mono
    rintro _ ⟨x, rfl⟩
    have hx : r x ≤ 1 := by
      simpa only [Metric.mem_closedBall, dist_zero_right] using (proj (f x)).property
    rcases hx.eq_or_lt with h | h
    · exact Or.inl h
    by_cases h0 : (proj (f x)).val = 0
    · exact Or.inr (Or.inl (by simp [r, h0]))
    exact Or.inr (Or.inr ⟨_, ⟨mem_range_self x, by
      exact ⟨Metric.mem_ball.mpr (by rw [dist_zero_right]; exact h), h0⟩⟩, rfl⟩)
  have he := hc.isTotallyDisconnected _ subset_rfl (isPreconnected_range hr)
    (mem_range_self w) (mem_range_self z)
  have hw : (proj (f w)).val = 0 := norm_eq_zero.mp (by simpa [r, hz] using he)
  apply eq_of_proj_eq_of_notMem
  · exact Subtype.ext hw
  · change (proj (f w)).val ∉ centres
    exact fun h ↦ h.2 hw

end TopologyByExample.TwinCone
