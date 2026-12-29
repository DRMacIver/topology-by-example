/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.RadiusMap
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Avoiding compacta with sparse chart projections

A shell avoiding the entire forbidden set lets us remove contacts
in its inner ball. The replacements never introduce contacts,
so finitely many such operations suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Seam
open scoped Topology

variable {S V Q T : Set Pt} {σ : Signs} {F : Pt → Bit} {x y a : Pt} {t : ℝ}

variable {J : Pt ≃ₜ Pt} {D E K O L M : Set Pt} {p : Pt}

/-- Ability to remove the part of a forbidden set in a test region
without introducing any new contacts. -/
def Removable (K E O L : Set Pt) : Prop :=
  ∀ S : Set Pt, Sphere id S → K ⊆ S →
    ∃ Q, Sphere id Q ∧ K ⊆ Q ∧ Q ⊆ S ∪ (O \ E) ∧ Disjoint Q (E ∩ L)

theorem Removable.mono (h : Removable K E O L) (hs : M ⊆ L) : Removable K E O M := by
  intro S hS hk
  obtain ⟨Q, hq, hi, hu, hd⟩ := h S hS hk
  exact ⟨_, hq, hi, hu, hd.mono_right (inter_subset_inter_right _ hs)⟩

theorem Removable.union (h : Removable K E O L) (g : Removable K E O M) :
    Removable K E O (L ∪ M) := by
  intro S hS hk
  obtain ⟨Q, hq, hi, hu, hd⟩ := h S hS hk
  obtain ⟨P, hp, hv, hs, he⟩ := g Q hq hi
  refine ⟨P, hp, hv, hs.trans (union_subset hu subset_union_right), disjoint_left.mpr ?_⟩
  rintro z hz ⟨hz', h' | h'⟩
  · exact disjoint_left.mp hd ((hs hz).resolve_right fun h₁ ↦ h₁.2 hz') ⟨hz', h'⟩
  exact disjoint_left.mp he hz ⟨hz', h'⟩

theorem Dust.removable (h : Dust D) (J : Pt ≃ₜ Pt) (ho : IsOpen O) (hx : J x ∈ O)
    (hp : ∀ x ∈ O, x 0 ≠ p 0) (hk : IsClosed K) (hc : IsPreconnected K)
    (hn : Disjoint K O) (ha : p ∈ K) :
    ∃ L ∈ 𝓝 (J x), Removable K (J '' D) O L := by
  obtain ⟨t, ht, hs⟩ := Metric.isOpen_iff.mp (ho.preimage J.continuous) x hx
  obtain ⟨r, R, hr, hh, hR, hd⟩ := h.annulus x (lt_min one_pos ht)
  obtain ⟨f, hf, hf'⟩ := radius_map x hr hh (lt_min_iff.mp hR).1
  let L := J '' ball x (r / 2)
  let U := (O \ J '' D) \ (J '' closedBall x (r / 2))
  have hu : IsOpen U := (ho.sdiff (h.compact.image J.continuous).isClosed).sdiff
    ((isCompact_closedBall _ _).image J.continuous).isClosed
  have hv : U ⊆ O := Set.sdiff_subset.trans Set.sdiff_subset
  have hsub : (f.trans J) '' Rim.annulus ⊆ U := by
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨hl, hu'⟩ := hf' y hy
    change J (f y) ∈ U
    refine ⟨⟨hs (mem_ball.mpr (hu'.trans_lt (lt_min_iff.mp hR).2)), ?_⟩, ?_⟩
    · exact fun hz ↦ hd _ (J.injective.mem_set_image.mp hz) ⟨hl, hu'⟩
    intro hz
    exact (half_lt_self hr).not_ge (hl.trans (mem_closedBall.mp (J.injective.mem_set_image.mp hz)))
  have hi : Disjoint L U := by
    apply disjoint_left.mpr
    exact fun _ hl hu' ↦ hu'.2 (image_mono ball_subset_closedBall hl)
  have hL : IsPreconnected L := (convex_ball x (r / 2)).isPreconnected.image _
    J.continuous.continuousOn
  have hm : L ∈ 𝓝 (J x) := (J.isOpenMap _ isOpen_ball).mem_nhds
    (mem_image_of_mem _ (mem_ball_self (half_pos hr)))
  refine ⟨L, hm, fun S hS hK ↦ ?_⟩
  have hf₀ : (f.trans J) 0 = J x := congrArg J hf
  obtain ⟨Q, hq, hq', hq'', he⟩ := hS.avoid (f.trans J) hu hsub hi hL
    (hf₀.symm ▸ hm) (fun _ hz ↦ hp _ (hv hz)) hk hc hK (hn.mono_right hv) ha
  exact ⟨Q, hq, hq', hq''.trans (union_subset_union_right _ Set.sdiff_subset),
    he.mono_right inter_subset_right⟩

theorem Sphere.avoid_dust (h : Sphere id S) (J : Pt ≃ₜ Pt) (hd : Dust D)
    (ho : IsOpen O) (hu : S ∩ J '' D ⊆ O) (hp : ∀ x : Pt, ∃ p ∈ K, x 0 ≠ p 0)
    (hk : IsClosed K) (hc : IsPreconnected K) (hs : K ⊆ S)
    (hn : Disjoint K (J '' D)) :
    ∃ Q, Sphere id Q ∧ K ⊆ Q ∧ Q ⊆ S ∪ O ∧ Disjoint Q (J '' D) := by
  have h' : Removable K (J '' D) O (S ∩ J '' D) := by
    refine (h.compact.inter (hd.compact.image J.continuous)).induction_on
      (p := Removable K (J '' D) O) ?_ (fun _ _ he h ↦ h.mono he)
      (fun _ _ h g ↦ h.union g) ?_
    · exact fun B hB hi ↦ ⟨B, hB, hi, subset_union_left, by simp⟩
    rintro _ ⟨hx, y, hy, rfl⟩
    obtain ⟨p, ha, hb⟩ := hp (J y)
    let U := (O \ K) ∩ {x : Pt | x 0 ≠ p 0}
    have hv : IsOpen U := (ho.sdiff hk).inter (isOpen_ne_fun (continuous_apply _) continuous_const)
    have hw : J y ∈ U := ⟨⟨hu ⟨hx, _, hy, rfl⟩, disjoint_left.mp hn.symm ⟨_, hy, rfl⟩⟩, hb⟩
    have h₁ : Disjoint K U := disjoint_left.mpr fun _ h h' ↦ h'.1.2 h
    obtain ⟨L, hl, he⟩ := hd.removable J hv hw (fun _ hz ↦ hz.2) hk hc h₁ ha
    refine ⟨L, mem_nhdsWithin_of_mem_nhds hl, fun Q hQ hK ↦ ?_⟩
    obtain ⟨B, hB, hB', hb', hc'⟩ := he Q hQ hK
    exact ⟨B, hB, hB', hb'.trans (union_subset_union_right _
      (fun _ h ↦ ⟨h.1.1.1, h.2⟩)), hc'⟩
  obtain ⟨Q, hq, hi, he, hl⟩ := h' S h hs
  exact ⟨Q, hq, hi, he.trans (union_subset_union_right _ Set.sdiff_subset),
    disjoint_left.mpr fun _ hx hy ↦ disjoint_left.mp hl hx
      ⟨hy, (he hx).resolve_right (fun hh ↦ hh.2 hy), hy⟩⟩

assert_standard_axioms Sphere.avoid_dust

end TopologyByExample.FixedPointIndex.Cubical
