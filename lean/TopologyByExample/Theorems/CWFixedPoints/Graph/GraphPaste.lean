/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Graph.Graph

/-!
# Deforming a graph edge by edge

Families of maps on the edges that fix their endpoints descend to a
continuous family on the graph. Compactness of the closed intervals gives
continuity even at vertices shared by several edges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.EdgeSpace

variable {Y : Type} [TopologicalSpace Y] (G : EdgeSpace Y)

theorem endpoints {e : G.E} {t : ℝ} (ht : t ∈ I) (he : G.edge e t ∈ range G.vertex) :
    t = 0 ∨ t = 1 := by
  rcases ht.1.eq_or_lt with h | h
  · exact Or.inl h.symm
  rcases ht.2.eq_or_lt with h' | h'
  · exact Or.inr h'
  exact (G.away e t ⟨h, h'⟩ he).elim

variable [T2Space Y]

theorem continuous {F : I × Y → Y}
    (hv : ∀ v, Continuous (fun u ↦ F (u, G.vertex v)))
    (he : ∀ e, Continuous (fun p : I × I ↦ F (p.1, G.edge e p.2))) :
    Continuous F := by
  let v (a : G.V) (u : I) : I × Y := (u, G.vertex a)
  let q (e : G.E) (p : I × I) : I × Y := (p.1, G.edge e p.2)
  rw [continuous_iff_isClosed]
  intro A hA
  have h : F ⁻¹' A = (⋃ a, v a '' ((F ∘ v a) ⁻¹' A)) ∪ ⋃ e, q e '' ((F ∘ q e) ⁻¹' A) := by
    ext ⟨u, y⟩
    constructor
    · intro h
      rcases G.cover y with ⟨a, rfl⟩ | ⟨e, t, ht, rfl⟩
      · exact Or.inl (mem_iUnion.mpr ⟨a, u, h, rfl⟩)
      exact Or.inr (mem_iUnion.mpr ⟨e, (u, ⟨t, Ioo_subset_Icc_self ht⟩), h, rfl⟩)
    rintro (h | h)
    · obtain ⟨a, t, ht, he⟩ := mem_iUnion.mp h
      exact he ▸ (show v a t ∈ F ⁻¹' A from ht)
    obtain ⟨e, p, hp, he⟩ := mem_iUnion.mp h
    exact he ▸ (show q e p ∈ F ⁻¹' A from hp)
  rw [h]
  refine IsClosed.union (isClosed_iUnion_of_finite fun a ↦ ?_)
    (isClosed_iUnion_of_finite fun e ↦ ?_)
  · have hc : Continuous (v a) := continuous_id.prodMk continuous_const
    exact hc.isClosedMap _ (hA.preimage (hv a))
  have hc : Continuous (q e) := continuous_fst.prodMk
    ((G.edge e).continuous.comp (continuous_subtypeVal.comp continuous_snd))
  exact hc.isClosedMap _ (hA.preimage (he e))

theorem paste (d : G.E → C(I × ℝ, ℝ))
    (h₀ : ∀ e u, d e (u, 0) = 0) (h₁ : ∀ e u, d e (u, 1) = 1) :
    ∃ F : C(I × Y, Y), (∀ u v, F (u, G.vertex v) = G.vertex v) ∧
      ∀ u e t, t ∈ I → F (u, G.edge e t) = G.edge e (d e (u, t)) := by
  have hex (p : I × Y) : ∃ z : Y, (p.2 ∈ range G.vertex → z = p.2) ∧
      ∀ e t, t ∈ I → G.edge e t = p.2 → z = G.edge e (d e (p.1, t)) := by
    rcases G.cover p.2 with h | ⟨e, t, ht, he⟩
    · refine ⟨p.2, fun _ ↦ rfl, ?_⟩
      intro e t ht he
      rcases G.endpoints ht (he.symm ▸ h) with rfl | rfl
      · rwa [h₀, eq_comm]
      rwa [h₁, eq_comm]
    refine ⟨G.edge e (d e (p.1, t)), fun h ↦ (G.away e t ht (he.symm ▸ h)).elim, ?_⟩
    intro f s hs hf
    have h := hf.trans he.symm
    have hs' := G.interior hs (h.symm ▸ G.away e t ht)
    obtain ⟨rfl, rfl⟩ := G.same hs' ht h
    rfl
  choose F hv he using hex
  have h₁ (u : I) (v : G.V) : F (u, G.vertex v) = G.vertex v :=
    hv _ (mem_range_self _)
  have h₂ (u : I) (e : G.E) (t : ℝ) (ht : t ∈ I) :
      F (u, G.edge e t) = G.edge e (d e (u, t)) :=
    he _ e t ht rfl
  refine ⟨⟨F, G.continuous ?_ ?_⟩, h₁, h₂⟩
  · exact fun v ↦ continuous_const.congr (fun u ↦ (h₁ u v).symm)
  exact fun e ↦ ((G.edge e).continuous.comp ((d e).continuous.comp
    (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)))).congr
      (fun p ↦ (h₂ p.1 e p.2 p.2.property).symm)

end TopologyByExample.FixedPointIndex.EdgeSpace
