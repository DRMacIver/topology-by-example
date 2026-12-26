/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.VertexCorner
import TopologyByExample.Theorems.SparseTwin011
import all TopologyByExample.OpenProblems.Resolved.VertexCorner
import all TopologyByExample.OpenProblems.Resolved.ColorArcs
import all TopologyByExample.OpenProblems.Resolved.Colors
import all TopologyByExample.OpenProblems.Resolved.Separation
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import all TopologyByExample.OpenProblems.Resolved.Squeeze
import all TopologyByExample.OpenProblems.Resolved.FanProducts
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import all TopologyByExample.Theorems.DendriteContraction
import all TopologyByExample.Theorems.TinyBundle053
import all TopologyByExample.Theorems.TinyBundle056
import Mathlib.Tactic

/-!
# Homeomorphisms of symmetric products preserve the pairs with a fixed vertex

Let `Φ` be a homeomorphism of `F_n(X)` onto `F_n(Y)` as in the previous files, where `n` is `2` or
`3`, and let `r` be a vertex of a simple triod in `X`. Then there is a vertex `a` in `Y` such that
`Φ` maps the pairs `{r, x}` onto the pairs `{a, y}`. Hence `X` and `Y` are homeomorphic
(`IsGood.nonempty_homeomorph`). A dendrite without vertices of simple triods is an arc
(`nonempty_homeomorph_of_forall_not_isVertex`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval Metric
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

theorem IsVertex.nontrivial {r : X} (hr : IsVertex r) : ∃ e, r ≠ e := by
  obtain ⟨p, -, hp, h0, -⟩ := hr
  exact ⟨p 0 1, fun h ↦ zero_ne_one ((hp 0) ((h0 0).trans h))⟩

/-- The images of all pairs with a fixed vertex have a common element which is a vertex. -/
theorem IsGood.exists_common [T2Space X] [T2Space Y] (hn : n ≤ 1) (hX : DendriteSpace X)
    (hY : DendriteSpace Y)
    {Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)} (hΦ : IsGood Φ)
    {r : X} (hr : IsVertex r) : ∃ a, IsVertex a ∧ ∀ x, a ∈ pts (Φ (pair n r x)) := by
  obtain ⟨e, he⟩ := hr.nontrivial
  obtain ⟨a, ha, hae⟩ := hΦ.exists_ray_color hX hY hr he
  have har := hae r (left_mem_arcHull _ _)
  refine ⟨a, ha, fun x ↦ ?_⟩
  by_cases hx : r = x
  · exact hx ▸ har
  obtain ⟨b, hb, hbx⟩ := hΦ.exists_ray_color hX hY hr hx
  have hbr := hbx r (left_mem_arcHull _ _)
  have hab : a = b := by
    by_contra hab
    refine hΦ.not_vertex_corner hn hX hY hr ha hb hab ?_
    rw [pair_eq_duo a b]
    exact (eq_duo (hΦ.bound r hr r) hab har hbr).symm
  exact hab ▸ hbx x (right_mem_arcHull _ _)

/-- If `X` contains a vertex of a simple triod, then `X` and `Y` are homeomorphic. -/
public theorem IsGood.nonempty_homeomorph [T2Space X] [T2Space Y] (hn : n ≤ 1)
    (hX : DendriteSpace X) (hY : DendriteSpace Y)
    {Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)} (hΦ : IsGood Φ)
    {r : X} (hr : IsVertex r) : Nonempty (X ≃ₜ Y) := by
  have := hX.1
  have := hY.1
  have := hX.2.1
  have := hY.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  obtain ⟨a, ha, haX⟩ := hΦ.exists_common hn hX hY hr
  obtain ⟨r', -, hrY⟩ := hΦ.symm.exists_common hn hY hX ha
  have hr' : r' = r := by
    obtain ⟨y, hy⟩ := exists_pair (hΦ.bound r hr r) (haX r)
    have h1 := hrY y
    rw [← hy, Φ.symm_apply_apply, pts_pair, pair_eq_singleton] at h1
    exact h1
  subst hr'
  have h2 : Φ '' range (pair n r') = range (pair n a) := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
      obtain ⟨y, hy⟩ := exists_pair (hΦ.bound r' hr x) (haX x)
      exact ⟨y, hy.symm⟩
    · rintro _ ⟨y, rfl⟩
      obtain ⟨x, hx⟩ := exists_pair (hΦ.bound' a ha y) (hrY y)
      exact ⟨_, ⟨x, rfl⟩, by rw [← hx, Φ.apply_symm_apply]⟩
  have h3 : IsEmbedding (pair n r') :=
    ((continuous_pair r').isClosedEmbedding (pair_injective r')).isEmbedding
  have h4 : IsEmbedding (pair n a) :=
    ((continuous_pair a).isClosedEmbedding (pair_injective a)).isEmbedding
  exact ⟨(h3.toHomeomorph.trans (Φ.image _)).trans
    ((Homeomorph.setCongr h2).trans h4.toHomeomorph.symm)⟩

/-- The arcs from an inner point of an arc to the endpoints have only this point in common. -/
theorem arcHull_inter_arcHull (hX : DendriteSpace X) {x x' m : X} (hm : m ∈ arcHull x x') :
    arcHull m x ∩ arcHull m x' = {m} := by
  refine Subset.antisymm ?_
    (singleton_subset_iff.2 ⟨left_mem_arcHull _ _, left_mem_arcHull _ _⟩)
  by_cases hx : x = x'
  · subst hx
    rw [arcHull_self] at hm
    rw [mem_singleton_iff.1 hm, inter_self, arcHull_self]
  obtain ⟨J, hJ, hJi, rfl, rfl, hJr⟩ := exists_parametrization hX hx
  rw [← hJr] at hm
  obtain ⟨t, ht, rfl⟩ := hm
  rintro z ⟨hz, hz'⟩
  obtain ⟨s, hs, rfl⟩ := arcHull_subset (isPreconnected_Icc.image _ hJ.continuousOn)
    ⟨t, right_mem_Icc.2 ht.1, rfl⟩ ⟨0, left_mem_Icc.2 ht.1, rfl⟩ hz
  obtain ⟨s', hs', hss⟩ := arcHull_subset (isPreconnected_Icc.image _ hJ.continuousOn)
    ⟨t, left_mem_Icc.2 ht.2, rfl⟩ ⟨1, right_mem_Icc.2 ht.2, rfl⟩ hz'
  have h2 : s' = s := hJi ⟨ht.1.trans hs'.1, hs'.2⟩ ⟨hs.1, hs.2.trans ht.2⟩ hss
  have h3 : s = t := le_antisymm hs.2 (h2 ▸ hs'.1)
  rw [h3]
  rfl

/-- The centre of three directions is a vertex. -/
theorem isVertex_of_spread (hX : DendriteSpace X) {m a b c : X} (ha : m ≠ a) (hb : m ≠ b)
    (hc : m ≠ c) (hab : arcHull m a ∩ arcHull m b = {m}) (hac : arcHull m a ∩ arcHull m c = {m})
    (hbc : arcHull m b ∩ arcHull m c = {m}) : IsVertex m := by
  have hne : ∀ {u v : X}, m ≠ u → arcHull m u ∩ arcHull m v = {m} → u ≠ v := by
    rintro u v hu h rfl
    rw [inter_self] at h
    exact hu ((mem_singleton_iff.1 (h ▸ right_mem_arcHull m u)).symm)
  obtain ⟨k, ℓ, hℓ, -, -, hk⟩ := exists_fan hX (a := m) (E := {a, b, c}) (toFinite _) univ_mem
  refine hℓ.isVertex ?_
  have h1 := hk {a, b, c} subset_rfl (by
    rintro (h | h | h)
    · exact ha h
    · exact hb h
    · exact hc h) (by
    rintro u (rfl | rfl | rfl) v (rfl | rfl | rfl) huv
    · exact absurd rfl huv
    · exact hab
    · exact hac
    · rw [inter_comm]
      exact hab
    · exact absurd rfl huv
    · exact hbc
    · rw [inter_comm]
      exact hac
    · rw [inter_comm]
      exact hbc
    · exact absurd rfl huv)
  rwa [ncard_eq_three.2 ⟨a, b, c, hne ha hab, hne ha hac, hne hb hbc, rfl⟩] at h1

/-- A nondegenerate dendrite without vertices of simple triods is an arc. -/
public theorem nonempty_homeomorph_of_forall_not_isVertex (hX : DendriteSpace X) [Nontrivial X]
    (hv : ∀ x : X, ¬ IsVertex x) : Nonempty (X ≃ₜ I) := by
  have := hX.1
  have := hX.2.1
  have := hX.2.2.1
  have := hX.2.2.2.1
  have hn := hX.2.2.2.2
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  let := metrizableSpaceMetric X
  obtain ⟨a₀⟩ : Nonempty X := inferInstance
  let q := denseSeq X
  have hq : DenseRange q := denseRange_denseSeq X
  -- an endpoint
  obtain ⟨a, -, ha⟩ := isCompact_univ.exists_isMaxOn univ_nonempty
    (continuous_arcMeasure hn a₀ q).continuousOn
  have hend : ∀ x, a ∈ arcHull a₀ x → x = a := fun x hx ↦ by
    by_contra hxa
    exact ((arcMeasure_strictMono hn a₀ q hq hx (Ne.symm hxa)).trans_le (ha (mem_univ x))).false
  have hcomp : ∀ x y, x ∈ arcHull a y ∨ y ∈ arcHull a x := by
    intro x y
    by_contra hcon
    rw [not_or] at hcon
    obtain ⟨hxy, hyx⟩ := hcon
    have hK : IsClosed (arcHull a x) := (isCompact_arcHull hn a x).isClosed
    have hKn : (arcHull a x).Nonempty := ⟨a, left_mem_arcHull _ _⟩
    have hKc := isPreconnected_arcHull hn a x
    have hg := gateMap_isGate hK hKn y
    have hg' := fun z (hz : z ∈ arcHull a x) ↦ gateMap_mem_arcHull hn hK hKn hKc y hz
    generalize gateMap (arcHull a x) hK hKn y = m at hg hg'
    have hma := hg' a (left_mem_arcHull _ _)
    have hmx : m ≠ x := fun h ↦ hxy (by rw [arcHull_comm]; exact h ▸ hma)
    have hmy : m ≠ y := fun h ↦ hyx (h ▸ hg.1)
    by_cases hm : m = a
    · subst hm
      have h1 : m ∈ arcHull x y := by
        rw [arcHull_comm]
        exact hg' x (right_mem_arcHull _ _)
      rcases arcHull_triangle_subset hn x a₀ y h1 with h2 | h2
      · exact hmx (hend x (by rwa [arcHull_comm])).symm
      · exact hmy (hend y h2).symm
    · refine hv m (isVertex_of_spread hX (b := x) (c := y) hm hmx hmy
        (arcHull_inter_arcHull hX hg.1) ?_ ?_)
      · refine arcHull_inter_arcHull hX ?_
        rw [arcHull_comm]
        exact hma
      · refine arcHull_inter_arcHull hX ?_
        rw [arcHull_comm]
        exact hg' x (right_mem_arcHull _ _)
  refine exists_homeomorph_unitInterval_of_injective_real (continuous_arcMeasure hn a q)
    fun x y hxy ↦ ?_
  rcases hcomp x y with h | h
  · exact injOn_arcMeasure hn a hq y h (right_mem_arcHull _ _) hxy
  · exact injOn_arcMeasure hn a hq x (right_mem_arcHull _ _) h hxy

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
