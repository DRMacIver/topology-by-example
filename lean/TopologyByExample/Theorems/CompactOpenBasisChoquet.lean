/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sober
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Order.Zorn
public import TopologyByExample.Theorems.PointGames

/-!
# Quasi-sober spaces with a base of compact open sets are strongly Choquet

In a quasi-sober space a decreasing sequence of nonempty compact open sets has a common point
(a generic point of a minimal closed set meeting all of them). Answering every move of the strong
Choquet game with a compact open neighbourhood of the marked point inside the marked
neighbourhood therefore wins.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SatM

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A decreasing sequence of nonempty compact open sets in a quasi-sober space has a common
point. -/
theorem exists_mem_iInter_of_antitone [QuasiSober X] {V : ℕ → Set X} (hV : Antitone V)
    (ho : ∀ n, IsOpen (V n)) (hc : ∀ n, IsCompact (V n)) (hn : ∀ n, (V n).Nonempty) :
    ∃ x, ∀ n, x ∈ V n := by
  let S : Set (Set X) := {F | IsClosed F ∧ ∀ n, (F ∩ V n).Nonempty}
  obtain ⟨F, hF⟩ : ∃ F, Minimal (· ∈ S) F := by
    refine zorn_superset S fun c hcS hch ↦ ?_
    rcases c.eq_empty_or_nonempty with rfl | hne
    · exact ⟨univ, ⟨isClosed_univ, fun n ↦ by simpa using hn n⟩, by simp⟩
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hcS hF).1, fun n ↦ ?_⟩,
      fun F hF ↦ sInter_subset_of_mem hF⟩
    have : Nonempty c := hne.to_subtype
    have : CompactSpace (V n) := isCompact_iff_compactSpace.1 (hc n)
    let t : c → Set (V n) := fun F ↦ Subtype.val ⁻¹' (F : Set X)
    have hdir : Directed (· ⊇ ·) t := by
      intro F G
      rcases hch.total F.property G.property with h | h
      · exact ⟨F, subset_rfl, fun x hx ↦ h hx⟩
      · exact ⟨G, fun x hx ↦ h hx, subset_rfl⟩
    obtain ⟨⟨x, hxV⟩, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed t
      hdir (fun F ↦ by
        obtain ⟨y, hy, hyV⟩ := (hcS F.property).2 n
        exact ⟨⟨y, hyV⟩, hy⟩)
      (fun F ↦ (((hcS F.property).1).preimage continuous_subtypeVal).isCompact)
      (fun F ↦ ((hcS F.property).1).preimage continuous_subtypeVal)
    refine ⟨x, mem_sInter.2 fun G hG ↦ ?_, hxV⟩
    exact mem_iInter.1 hx ⟨G, hG⟩
  obtain ⟨hFc, hFn⟩ := hF.prop
  have hirr : IsIrreducible F := by
    refine ⟨?_, ?_⟩
    · obtain ⟨x, hx, -⟩ := hFn 0
      exact ⟨x, hx⟩
    · intro u v hu hv ⟨a, haF, hau⟩ ⟨b, hbF, hbv⟩
      by_contra hno
      rw [not_nonempty_iff_eq_empty] at hno
      have hmin {G : Set X} (hG : G ∈ S) (hGF : G ⊆ F) : F ⊆ G := hF.2 hG hGF
      have h1 : ∃ m, F ∩ uᶜ ∩ V m = ∅ := by
        by_contra hx
        push Not at hx
        have := hmin ⟨hFc.inter hu.isClosed_compl, hx⟩ inter_subset_left haF
        exact this.2 hau
      have h2 : ∃ m, F ∩ vᶜ ∩ V m = ∅ := by
        by_contra hx
        push Not at hx
        have := hmin ⟨hFc.inter hv.isClosed_compl, hx⟩ inter_subset_left hbF
        exact this.2 hbv
      obtain ⟨m₁, hm₁⟩ := h1
      obtain ⟨m₂, hm₂⟩ := h2
      obtain ⟨y, hyF, hyV⟩ := hFn (max m₁ m₂)
      have hy1 : y ∈ V m₁ := hV (le_max_left _ _) hyV
      have hy2 : y ∈ V m₂ := hV (le_max_right _ _) hyV
      by_cases hyu : y ∈ u
      · by_cases hyv : y ∈ v
        · exact (eq_empty_iff_forall_notMem.1 hno) y ⟨hyF, hyu, hyv⟩
        · exact (eq_empty_iff_forall_notMem.1 hm₂) y ⟨⟨hyF, hyv⟩, hy2⟩
      · exact (eq_empty_iff_forall_notMem.1 hm₁) y ⟨⟨hyF, hyu⟩, hy1⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr hFc
  refine ⟨x, fun n ↦ ?_⟩
  obtain ⟨y, hyF, hyV⟩ := hFn n
  rw [← hx.def] at hyF
  obtain ⟨z, hzV, hz⟩ := mem_closure_iff.1 hyF (V n) (ho n) hyV
  rwa [mem_singleton_iff.1 hz] at hzV

/-- A quasi-sober space with a base of compact open sets is strongly Choquet. -/
theorem stronglyChoquetSpace_of_prespectral_quasiSober [PrespectralSpace X] [QuasiSober X] :
    StronglyChoquetSpace X := by
  have hex : ∀ p : X × Set X, ∃ W : Set X, p.2 ∈ 𝓝 p.1 →
      IsOpen W ∧ IsCompact W ∧ p.1 ∈ W ∧ W ⊆ p.2 := by
    intro p
    by_cases hp : p.2 ∈ 𝓝 p.1
    · obtain ⟨W, ⟨hWo, hWc⟩, hxW, hWp⟩ :=
        (PrespectralSpace.isTopologicalBasis (X := X)).mem_nhds_iff.1 hp
      exact ⟨W, fun _ ↦ ⟨hWo, hWc, hxW, hWp⟩⟩
    · exact ⟨∅, fun h ↦ (hp h).elim⟩
  choose W hW using hex
  refine ⟨fun _ _ p ↦ W p, fun n t p hp ↦ ?_, fun p hp hr ↦ ?_⟩
  · obtain ⟨ho, -, hx, hs⟩ := hW p hp
    exact ⟨ho.mem_nhds hx, hs⟩
  · have hmono : Antitone fun n ↦ W (p n) := by
      refine antitone_nat_of_succ_le fun n ↦ ?_
      exact ((hW (p (n + 1)) (hp (n + 1))).2.2.2).trans (hr n)
    obtain ⟨x, hx⟩ := exists_mem_iInter_of_antitone hmono (fun n ↦ (hW _ (hp n)).1)
      (fun n ↦ (hW _ (hp n)).2.1) (fun n ↦ ⟨(p n).1, (hW _ (hp n)).2.2.1⟩)
    exact ⟨x, fun n ↦ (hW _ (hp n)).2.2.2 (hx n)⟩

end TopologyByExample.SatM
