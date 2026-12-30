/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Centres
public import TopologyByExample.Theorems.EuclideanCharts

/-!
# Topologizing a family of interval charts

The charts prescribe the same filter at every point they share. Consequently
the prescribed filters are neighbourhood filters for a topology in which all
these charts are open embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

variable {X Y : Type}

/-- An interval chart realizing a prescription of neighbourhood filters. -/
def ChartAt (G : Y → Filter Y) (y : Y) : Prop :=
  ∃ (f : ℝ → Y) (S : Set ℝ) (t : ℝ), IsOpen S ∧ t ∈ S ∧ f t = y ∧ InjOn f S ∧
    ∀ u ∈ S, map f (𝓝 u) = G (f u)

namespace ChartAt

variable {G : Y → Filter Y} {y : Y}

theorem push {g : X → Filter X} {x : X} (h : ChartAt g x) {i : X → Y}
    (hi : Injective i) (he : ∀ a, map i (g a) = G (i a)) : ChartAt G (i x) := by
  obtain ⟨f, S, t, ho, ht, rfl, hj, hm⟩ := h
  refine ⟨i ∘ f, S, t, ho, ht, rfl, fun _ ha _ hb hh ↦ hj ha hb (hi hh), ?_⟩
  intro u hu
  rw [← map_map, hm u hu, he]
  rfl

theorem contains (h : ChartAt G y) {U : Set Y} (hu : U ∈ G y) : y ∈ U := by
  obtain ⟨f, S, t, _, ht, rfl, _, hm⟩ := h
  rw [← hm t ht] at hu
  change t ∈ f ⁻¹' U
  exact mem_of_mem_nhds (show f ⁻¹' U ∈ 𝓝 t from hu)

theorem around (h : ChartAt G y) {U : Set Y} (hu : U ∈ G y) :
    ∀ᶠ v in G y, U ∈ G v := by
  obtain ⟨f, S, t, ho, ht, rfl, _, hm⟩ := h
  rw [← hm t ht] at hu ⊢
  rw [eventually_map]
  filter_upwards [ho.mem_nhds ht, eventually_eventually_nhds.mpr
    (show ∀ᶠ u in 𝓝 t, f u ∈ U from hu)] with u hus huu
  rw [← hm u hus]
  exact huu

theorem nhds_eq (h : ∀ y, ChartAt G y) (y : Y) :
    @nhds Y (.mkOfNhds G) y = G y :=
  nhds_mkOfNhds G y (fun a _ hu ↦ (h a).contains hu) (fun a _ hu ↦ (h a).around hu)

theorem embed [TopologicalSpace X] [TopologicalSpace Y] {i : X → Y} (hi : Injective i)
    (he : ∀ a, map i (𝓝 a) = 𝓝 (i a)) : IsOpenEmbedding i :=
  .of_continuous_injective_isOpenMap (continuous_iff_continuousAt.mpr fun a ↦ (he a).le) hi
    (isOpenMap_iff_nhds_le.mpr fun a ↦ (he a).ge)

theorem charts (h : ∀ y, ChartAt G y) :
    letI : TopologicalSpace Y := .mkOfNhds G
    LocalModels.Charts Y ℝ := by
  let : TopologicalSpace Y := .mkOfNhds G
  constructor
  intro y
  obtain ⟨f, S, t, ho, ht, rfl, hj, hm⟩ := h y
  let p : S := ⟨t, ht⟩
  have he : IsOpenEmbedding (f ∘ ((↑) : S → ℝ)) := by
    refine embed (fun a b hab ↦ Subtype.ext (hj a.property b.property hab)) fun a ↦ ?_
    rw [← map_map, ho.isOpenEmbedding_subtypeVal.map_nhds_eq, hm a a.property]
    exact (nhds_eq h _).symm
  exact (LocalModels.At.pull ho.isOpenEmbedding_subtypeVal (LocalModels.self (p : ℝ))).push he

end ChartAt

namespace Supply

variable {T : Layout X} {P : Ports Y T.leaf} (D : Supply T P) {G : Y → Filter Y}

theorem chart (h : D.Fits G) (x : X) : ChartAt G (P.centre x) := by
  let f := (D.tiles x 0).path
  exact ⟨f.run, Ioo 0 1, 1 / 2, isOpen_Ioo, ⟨Route.left_pos, Route.right_pos⟩,
    D.centre x 0, f.inj.mono Ioo_subset_Icc_self, D.follows h x 0⟩

theorem embedding [TopologicalSpace X] [TopologicalSpace Y] (h : D.Fits G)
    (hy : ∀ y, 𝓝 y = G y) (hx : ∀ x, (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (T.K x)) :
    IsEmbedding P.centre := by
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ ?_, fun a b hab ↦ P.unique (P.owns a) ?_⟩
  · rw [hy, ← h.centre]
    ext U
    rw [(hx x).mem_iff, (D.basis x).mem_iff]
  rw [hab]
  exact P.owns b

end Supply

end TopologyByExample.HalfLineBridges
