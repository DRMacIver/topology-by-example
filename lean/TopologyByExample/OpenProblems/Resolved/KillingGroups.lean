/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.FilterBasis
public import TopologyByExample.OpenProblems.Resolved.KillingInduction

/-!
# Groups of words

Let `G` be a topological group with homomorphisms `r B`, for the sets `B` in a metric space `M`,
that take finitely many values at each element of `G`. We use a refinement of the topology of `G`
for which the words `r {m | t < l m} w` are close to the identity for all Lipschitz functions `l`
with a given constant, except for a set of numbers `t` of small measure, if `w` is close to the
identity. This is a group topology. If `G` is free in a suitable sense, then the refinement does not
change the topology, and `G` is a space of words in the sense of `KillingLetters.Letters`.

The construction is a variant of the construction of Hartman and Mycielski that embeds a topological
group in a group of step functions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology Filter MeasureTheory
open scoped NNReal ENNReal Pointwise

namespace TopologyByExample.OpenProblems.Resolved.KillingLetters

variable {M G : Type} [PseudoMetricSpace M] [Group G] (r : Set M → G →* G)

/-- The elements `w` for which `r {m | t < l m} w` is in `V` for most `t`. -/
def mostly (c : ℝ≥0) (V : Set G) (ε : ℝ≥0∞) : Set G :=
  {w | ∀ l : M → ℝ, LipschitzWith c l →
    volume {t ∈ Ioo (0 : ℝ) 1 | r {m | t < l m} w ∉ V} < ε}

theorem mostly_mono {c : ℝ≥0} {V V' : Set G} {ε ε' : ℝ≥0∞} (hV : V ⊆ V') (hε : ε ≤ ε') :
    mostly r c V ε ⊆ mostly r c V' ε' := fun w hw l hl ↦
  have h1 : {t ∈ Ioo (0 : ℝ) 1 | r {m | t < l m} w ∉ V'} ⊆
      {t ∈ Ioo (0 : ℝ) 1 | r {m | t < l m} w ∉ V} := fun _ ht ↦ ⟨ht.1, fun h ↦ ht.2 (hV h)⟩
  ((measure_mono h1).trans_lt (hw l hl)).trans_le hε

variable {r} [tG : TopologicalSpace G] [IsTopologicalGroup G]

/-- The refined topology is a group topology. -/
theorem exists_topology (hr : ∀ h, ∃ Y : Set G, Y.Finite ∧ ∀ B, r B h ∈ Y) (c : ℝ≥0) :
    ∃ τ : TopologicalSpace G, @IsTopologicalGroup G τ _ ∧ τ ≤ tG ∧
      (∀ V ∈ @nhds G tG 1, ∀ ε > 0, mostly r c V ε ∈ @nhds G τ 1) ∧
      ∀ U ∈ @nhds G τ 1, ∃ V ∈ @nhds G tG 1, ∃ ε > 0, V ∩ mostly r c V ε ⊆ U := by
  let 𝓑 : GroupFilterBasis G :=
    { sets := {U | ∃ V ∈ 𝓝 (1 : G), ∃ ε : ℝ≥0∞, 0 < ε ∧ U = V ∩ mostly r c V ε}
      nonempty := ⟨_, univ, univ_mem, 1, one_pos, rfl⟩
      inter_sets := by
        rintro _ _ ⟨V, hV, ε, hε, rfl⟩ ⟨V', hV', ε', hε', rfl⟩
        exact ⟨_, ⟨V ∩ V', inter_mem hV hV', min ε ε', lt_min hε hε', rfl⟩, fun w hw ↦
          ⟨⟨hw.1.1, mostly_mono r inter_subset_left (min_le_left _ _) hw.2⟩,
            hw.1.2, mostly_mono r inter_subset_right (min_le_right _ _) hw.2⟩⟩
      one' := by
        rintro _ ⟨V, hV, ε, hε, rfl⟩
        refine ⟨mem_of_mem_nhds hV, fun l _ ↦ ?_⟩
        simpa [mem_of_mem_nhds hV] using hε
      mul' := by
        rintro _ ⟨V, hV, ε, hε, rfl⟩
        obtain ⟨V', hV', hVV⟩ := exists_nhds_one_split hV
        refine ⟨_, ⟨V', hV', ε / 2, ENNReal.half_pos hε.ne', rfl⟩, ?_⟩
        rintro _ ⟨w, hw, w', hw', rfl⟩
        refine ⟨hVV w hw.1 w' hw'.1, fun l hl ↦ ?_⟩
        refine (measure_mono fun t ht ↦ ?_).trans_lt ((measure_union_le _ _).trans_lt
          ((ENNReal.add_lt_add (hw.2 l hl) (hw'.2 l hl)).trans_eq (ENNReal.add_halves ε)))
        by_contra h
        rw [mem_union, not_or] at h
        have h1 : r {m | t < l m} w ∈ V' := by
          by_contra h'
          exact h.1 ⟨ht.1, h'⟩
        have h2 : r {m | t < l m} w' ∈ V' := by
          by_contra h'
          exact h.2 ⟨ht.1, h'⟩
        exact ht.2 (by rw [map_mul]; exact hVV _ h1 _ h2)
      inv' := by
        rintro _ ⟨V, hV, ε, hε, rfl⟩
        refine ⟨_, ⟨V⁻¹, inv_mem_nhds_one G hV, ε, hε, rfl⟩, fun w hw ↦ ⟨hw.1, fun l hl ↦ ?_⟩⟩
        have h1 := hw.2 l hl
        simp only [Set.mem_inv, ← map_inv] at h1
        exact h1
      conj' := by
        rintro h _ ⟨V, hV, ε, hε, rfl⟩
        obtain ⟨Y, hY, hhY⟩ := hr h
        have hc (y : G) : {v | y * v * y⁻¹ ∈ V} ∈ 𝓝 (1 : G) := by
          have : Continuous fun v ↦ y * v * y⁻¹ := by fun_prop
          exact this.continuousAt.preimage_mem_nhds (by simpa using hV)
        refine ⟨_, ⟨{v | h * v * h⁻¹ ∈ V} ∩ ⋂ y ∈ Y, {v | y * v * y⁻¹ ∈ V},
          inter_mem (hc h) ((biInter_mem hY).2 fun y _ ↦ hc y), ε, hε, rfl⟩,
          fun w hw ↦ ⟨hw.1.1, fun l hl ↦ ?_⟩⟩
        refine (measure_mono fun t ht ↦ ?_).trans_lt (hw.2 l hl)
        refine ⟨ht.1, fun h' ↦ ht.2 ?_⟩
        rw [map_mul, map_mul, map_inv]
        exact mem_iInter₂.1 h'.2 _ (hhY _) }
  have h1 (U : Set G) : U ∈ @nhds G 𝓑.topology 1 ↔ ∃ B ∈ 𝓑, B ⊆ U := 𝓑.nhds_one_hasBasis.mem_iff
  refine ⟨𝓑.topology, 𝓑.isTopologicalGroup, ?_, fun V hV ε hε ↦ ?_, fun U hU ↦ ?_⟩
  · refine (@le_iff_nhds G 𝓑.topology _).2 fun x ↦ ?_
    rw [𝓑.nhds_eq, ← @map_mul_left_nhds_one G tG _ _ x]
    refine map_mono fun U hU ↦ ?_
    rw [← 𝓑.nhds_one_eq]
    exact (h1 U).2 ⟨_, ⟨U, hU, 1, one_pos, rfl⟩, inter_subset_left⟩
  · exact (h1 _).2 ⟨_, ⟨V, hV, ε, hε, rfl⟩, inter_subset_right⟩
  · obtain ⟨_, ⟨V, hV, ε, hε, rfl⟩, h⟩ := (h1 U).1 hU
    exact ⟨V, hV, ε, hε, h⟩

private theorem eventually_mem {X : Type} [TopologicalSpace X] {i : X → G} (hi : Continuous i)
    (x : X) {V : Set G} (hV : V ∈ 𝓝 1) : ∀ᶠ y in 𝓝 x, (i x)⁻¹ * i y ∈ V := by
  have : Continuous fun y ↦ (i x)⁻¹ * i y := by fun_prop
  exact this.continuousAt.preimage_mem_nhds (by simpa using hV)

/-- The inclusion of the letters is continuous for the refined topology. -/
theorem continuous_letters {X : Type} [TopologicalSpace X] {i : X → G} (hi : Continuous i)
    {f : X → M} (hf : Continuous f) (hr : ∀ B x, (f x ∈ B → r B (i x) = i x) ∧
      (f x ∉ B → r B (i x) = 1)) {c : ℝ≥0} {τ : TopologicalSpace G}
    (hτ : @IsTopologicalGroup G τ _)
    (h : ∀ U ∈ @nhds G τ 1, ∃ V ∈ @nhds G tG 1, ∃ ε > 0, V ∩ mostly r c V ε ⊆ U) :
    @Continuous X G _ τ i := by
  refine (@continuous_iff_continuousAt _ _ _ τ _).2 fun x U hU ↦ ?_
  rw [← @map_mul_left_nhds_one G τ _ _ (i x)] at hU
  obtain ⟨V, hV, ε, hε, hVU⟩ := h _ hU
  have h1 : ∀ᶠ y in 𝓝 x, (i x)⁻¹ * i y ∈ V := eventually_mem (tG := tG) hi x hV
  have h2 : ∀ᶠ y in 𝓝 x, ENNReal.ofReal (c * dist (f x) (f y)) < ε := by
    have : Continuous fun y ↦ ENNReal.ofReal (c * dist (f x) (f y)) :=
      ENNReal.continuous_ofReal.comp (by fun_prop)
    exact this.continuousAt.eventually_lt_const (by simpa using hε)
  refine mem_map.2 ?_
  filter_upwards [h1, h2] with y hy1 hy2
  have h3 : i x * ((i x)⁻¹ * i y) ∈ U := by
    refine hVU ⟨hy1, fun l hl ↦ ?_⟩
    have h4 : {t ∈ Ioo (0 : ℝ) 1 | r {m | t < l m} ((i x)⁻¹ * i y) ∉ V} ⊆
        uIcc (l (f x)) (l (f y)) := fun t ht ↦ by
      by_contra h5
      refine ht.2 ?_
      rw [map_mul, map_inv]
      rw [mem_uIcc, not_or, not_and, not_and, not_le, not_le] at h5
      by_cases hx : t < l (f x)
      · have hy : t < l (f y) := by
          by_contra hy
          exact lt_irrefl _ (hx.trans (h5.2 (not_lt.1 hy)))
        rwa [(hr _ x).1 hx, (hr _ y).1 hy]
      · have hy : ¬ t < l (f y) := not_lt.2 (h5.1 (not_lt.1 hx)).le
        rw [(hr _ x).2 hx, (hr _ y).2 hy, inv_one, one_mul]
        exact @mem_of_mem_nhds _ tG _ _ hV
    refine (measure_mono h4).trans_lt (lt_of_le_of_lt ?_ hy2)
    rw [Real.volume_interval]
    refine ENNReal.ofReal_le_ofReal ?_
    rw [abs_sub_comm]
    exact hl.dist_le_mul (f x) (f y)
  rwa [mul_inv_cancel_left] at h3

/-- A group is a space of words if the sets `mostly r c V ε` are neighbourhoods of the identity. -/
noncomputable def lettersOfMostly (r : Set M → G →* G) (Supp : Finset M → G → Prop)
    (exists_supp : ∀ g, ∃ S, Supp S g)
    (r_congr : ∀ {S g} {B B' : Set M}, Supp S g → (∀ m ∈ S, m ∈ B ↔ m ∈ B') → r B g = r B' g)
    (supp_r : ∀ {S S' : Finset M} {g} {B : Set M}, Supp S g → (∀ m ∈ S, m ∈ B → m ∈ S') →
      Supp S' (r B g))
    (r_eq_self : ∀ {S g} {B : Set M}, Supp S g → (∀ m ∈ S, m ∈ B) → r B g = g)
    (h : (∀ h, ∃ Y : Set G, Y.Finite ∧ ∀ B, r B h ∈ Y) →
      ∀ c, ∀ V ∈ 𝓝 (1 : G), ∀ ε > 0, mostly r c V ε ∈ 𝓝 1) : Letters M G where
  r B := r B
  Supp := Supp
  exists_supp := exists_supp
  r_congr := r_congr
  supp_r := supp_r
  r_eq_self := r_eq_self
  close c g V hV ε hε := by
    classical
    have hr : ∀ h, ∃ Y : Set G, Y.Finite ∧ ∀ B, r B h ∈ Y := fun h ↦ by
      obtain ⟨S, hS⟩ := exists_supp h
      refine ⟨(fun S' : Finset M ↦ r ↑S' h) '' ↑S.powerset, S.powerset.finite_toSet.image _,
        fun B ↦ ⟨S.filter (· ∈ B),
          Finset.mem_coe.2 (Finset.mem_powerset.2 (Finset.filter_subset _ _)), ?_⟩⟩
      exact r_congr hS fun m hm ↦ by simp [hm]
    obtain ⟨Y, hY, hgY⟩ := hr g
    have hW : (⋂ y ∈ Y, {v | y * v ∈ V y}) ∈ 𝓝 (1 : G) := (biInter_mem hY).2 fun y _ ↦
      (continuous_const_mul y).continuousAt.preimage_mem_nhds (by simpa using hV y)
    refine ⟨{y | g⁻¹ * y ∈ mostly r c (⋂ y ∈ Y, {v | y * v ∈ V y}) ε},
      (continuous_const_mul g⁻¹).continuousAt.preimage_mem_nhds
        (by simpa using h hr c _ hW ε hε), fun y hy l hl ↦ ?_⟩
    refine (measure_mono fun t ht ↦ ?_).trans_lt (hy l hl)
    refine ⟨ht.1, fun h' ↦ ht.2 ?_⟩
    have := mem_iInter₂.1 h' _ (hgY {m | t < l m})
    rwa [mem_ofPred_eq, ← map_mul, mul_inv_cancel_left] at this

end TopologyByExample.OpenProblems.Resolved.KillingLetters
