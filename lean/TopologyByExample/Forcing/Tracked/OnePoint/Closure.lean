/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.OnePoint.Bounded
import TopologyByExample.Forcing.HitSystems.Common
import TopologyByExample.Forcing.OstaszewskiTrees.Reflect
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closure at the extra point

If a set adheres to the extra point, its singleton family escapes
every finite union of sets of the system. The hitting property makes
the set dense at all sufficiently late points. In either case the open
complement of its closure is a countable union of basic sets.

A dense system also supplies a countable part of any unbounded set
adhering to the extra point, by reflection to a countable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.OnePoint

open TransitiveModel SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H D : ZFSet.{u}}
  (hH : H ∈ V) (h : IsDenseSystemIn V H) (hh : IsHitIn 1 V H)

include hH h

theorem close : (space V H).Close V := by
  intro D hD hs p hp hu
  obtain rfl : p = aleph1In V := ZFSet.mem_singleton.mp hp
  have huc := not_isCountableIn_of_unbounded hD hs fun a ha ↦ by
    obtain ⟨x, hx, ht⟩ := hu a ha
    exact ⟨x, hx, (at_iff.mp ht).2.2.2⟩
  obtain ⟨β, hβ, hlate⟩ := h.exists_height hH hD hs huc
  have hβV := trans aleph1In_mem hβ
  have hd := inter_mem hD hβV
  refine ⟨_, hd, fun _ hx ↦ (ZFSet.mem_inter.mp hx).1, isCountableIn_of_subset hd hβV
    (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) (isCountableIn_of_mem_aleph1In hβ),
    (adh_extra_iff h hH (fun _ hx ↦ hs (ZFSet.mem_inter.mp hx).1)).mpr ?_⟩
  intro c hc
  obtain ⟨a, ha, hbound⟩ := exists_bound_cov (fun _ _ _ hn _ he ↦ h.nb_le hn he) hc
  obtain ⟨x, hx, hβx, hax⟩ : ∃ x ∈ aleph1In V, x ∉ β ∧ x ∉ a := by
    rcases (isOrdinal_aleph1In.mem hβ).mem_trichotomous (isOrdinal_aleph1In.mem ha) with
      hlt | rfl | hgt
    exacts [⟨a, ha, ZFSet.mem_asymm hlt, ZFSet.mem_irrefl _⟩,
      ⟨_, hβ, ZFSet.mem_irrefl _, ZFSet.mem_irrefl _⟩,
      ⟨β, hβ, ZFSet.mem_irrefl _, ZFSet.mem_asymm hgt⟩]
  obtain ⟨n, hn⟩ := h.exists_nb_disjoint (h.cpt_cov (mem_codes.mp hc).2) hx
    (fun hm ↦ hax (hbound x hm))
  obtain ⟨y, hy, hyβ, hm⟩ := hlate x hx hβx _ (zfNat_mem_omega n)
  exact ⟨y, ZFSet.mem_inter.mpr ⟨hy, hyβ⟩, fun he ↦ hn y he hm⟩

include hh

theorem saturated (hD : D ∈ V) (hs : D ⊆ aleph1In V)
    (had : (space V H).Adh D (aleph1In V)) :
    ∃ a ∈ aleph1In V, ∀ x ∈ aleph1In V, a ∈ x → (space V H).Adh D x := by
  have hu := (adh_extra_iff h hH hs).mp had
  obtain ⟨a, ha, hlate⟩ := hh.hasLimits_singles (P := fun x ↦ x ∈ D)
    (singles_mem (by zfdef)) fun c hc ↦ by
      obtain ⟨y, hy, hm⟩ := hu c hc
      exact ⟨y, hs hy, hm, hy⟩
  refine ⟨a, ha, fun x hx hax ↦ (adh_iff h hH hx).mpr fun n hn ↦ ?_⟩
  obtain ⟨F, hF, hm⟩ := hlate x hx hax n hn
  obtain ⟨-, y, -, ⟨hy, -⟩, hyD⟩ := ZFSet.mem_sep.mp hF
  exact ⟨y, hyD, hm _ hy⟩

private theorem outside (hD : D ∈ V) (hs : D ⊆ aleph1In V) :
    ∃ a ∈ aleph1In V, ∃ C ∈ V, C ⊆ base V H ∧ IsCountableIn V C ∧
      ∀ x ∈ carrier V, ¬ (space V H).Adh D x → (x ∈ aleph1In V ∧ a ∉ x) ∨
        ∃ b ∈ C, x ∈ b ∧ ∀ y ∈ D, y ∉ b := by
  by_cases hp : (space V H).Adh D (aleph1In V)
  · obtain ⟨a, ha, hlate⟩ := saturated hH h hh hD hs hp
    refine ⟨a, ha, ∅, empty_mem _, ZFSet.empty_subset _, isCountableIn_empty,
      fun x hx hn ↦ .inl ?_⟩
    have hx' := (mem_carrier.mp hx).resolve_left fun he ↦ hn (he.symm ▸ hp)
    exact ⟨hx', fun hax ↦ hn (hlate x hx' hax)⟩
  unfold Space.Adh at hp
  push Not at hp
  obtain ⟨b, hb, hpb, hmiss⟩ := hp
  obtain ⟨a, ha, ht⟩ := tail h hH hb hpb
  have hbV := trans (internal hH).b_mem hb
  refine ⟨a, ha, {b}, singleton_mem hbV, fun _ hm ↦ ZFSet.mem_singleton.mp hm ▸ hb,
    isCountableIn_singleton hbV, fun x hx _ ↦ ?_⟩
  by_cases hxb : x ∈ b
  · exact .inr ⟨b, ZFSet.mem_singleton.mpr rfl, hxb, hmiss⟩
  have hx' := (mem_carrier.mp hx).resolve_left fun he ↦ hxb (he.symm ▸ hpb)
  exact .inl ⟨hx', fun hax ↦ hxb (ht x hx' hax)⟩

theorem zero (hD : D ∈ V) (hs : D ⊆ aleph1In V) :
    ∃ C ∈ V, C ⊆ base V H ∧ IsCountableIn V C ∧
      ∀ x ∈ carrier V, ¬ (space V H).Adh D x ↔ ∃ b ∈ C, x ∈ b := by
  obtain ⟨a, ha, E, hE, hsE, hcE, he⟩ := outside hH h hh hD hs
  obtain ⟨C, hC, hsC, hcC, hf⟩ := bounded hH h ha
  let L := ZFSet.sep (fun b ↦ ∀ y ∈ D, y ∉ b) (E ∪ C)
  have hL : L ∈ V := sep_mem_of_definable (by zfdef) (union_mem hE hC)
  have hsub : L ⊆ base V H := fun _ hb ↦
    (ZFSet.mem_union.mp (ZFSet.mem_sep.mp hb).1).elim (hsE ·) (hsC ·)
  refine ⟨L, hL, hsub, isCountableIn_of_subset hL (union_mem hE hC) ZFSet.sep_subset
    (isCountableIn_union hE hC hcE hcC), fun x hx ↦ ⟨fun hn ↦ ?_, ?_⟩⟩
  · rcases he x hx hn with ⟨hx', hax⟩ | ⟨b, hb, hxb, hm⟩
    · unfold Space.Adh at hn
      push Not at hn
      obtain ⟨b, hb, hxb, hm⟩ := hn
      obtain ⟨u, hu, hxu, hs⟩ := hf x hx' hax b hb hxb
      exact ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.mem_union.mpr (.inr hu),
        fun _ hy he ↦ hm _ hy (hs he)⟩, hxu⟩
    exact ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.mem_union.mpr (.inl hb), hm⟩, hxb⟩
  · rintro ⟨b, hb, hxb⟩ had
    obtain ⟨y, hy, hm⟩ := had b (hsub hb) hxb
    exact (ZFSet.mem_sep.mp hb).2 y hy hm

end TopologyByExample.Forcing.Tracked.OnePoint
