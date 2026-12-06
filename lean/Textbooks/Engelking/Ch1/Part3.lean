/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch1
import Engelking.Ch1.Part1
import Engelking.Ch1.Part2

/-!
# `Engelking.Ch1.Part3` (part 3 of 3)

This module consolidates 57 items of the library, each in its own section, in dependency order:

* `Engelking.Ch1.S1_5.I1_5_D_T1_neighbourhoods`: Engelking 1.5.D.T1-neighbourhoods
* `Engelking.Ch1.S1_5.I1_5_D_T1_first_countable_Gdelta`
* `Engelking.Ch1.S1_5.I1_5_D_T2_closures`
* `Engelking.Ch1.S1_5.I1_5_D_Tychonoff_examples`
* `Engelking.Ch1.S1_5.I1_5_D_Tychonoff_regular`
* `Engelking.Ch1.S1_5.I1_5_D_closed_mapping_invariant_axioms`
* `Engelking.Ch1.S1_5.I1_5_D_countable_base_perfectly_normal`
* `Engelking.Ch1.S1_5.I1_5_D_countable_regular_not_first_countable`
* `Engelking.Ch1.S1_5.I1_5_D_discrete_and_A_normal`
* `Engelking.Ch1.S1_5.I1_5_D_functionally_closed_countable_intersection`
* `Engelking.Ch1.S1_5.I1_5_D_functionally_closed_is_closed`
* `Engelking.Ch1.S1_5.I1_5_D_functionally_closed_open_inverse_images`
* `Engelking.Ch1.S1_5.I1_5_D_functionally_closed_union_intersection`
* `Engelking.Ch1.S1_5.I1_5_D_functionally_closed_via_R`
* `Engelking.Ch1.S1_5.I1_5_D_functionally_open_base`
* `Engelking.Ch1.S1_5.I1_5_D_functionally_open_properties`
* `Engelking.Ch1.S1_5.I1_5_D_hausdorff_not_closed_open_invariant`
* `Engelking.Ch1.S1_5.I1_5_D_inclusions`
* `Engelking.Ch1.S1_5.I1_5_D_lemma_converse`
* `Engelking.Ch1.S1_5.I1_5_D_locally_finite_point_finite`
* `Engelking.Ch1.S1_5.I1_5_D_normal_De_Morgan`
* `Engelking.Ch1.S1_5.I1_5_D_normal_characterization`
* `Engelking.Ch1.S1_5.I1_5_D_normal_first_countable_not_perfect`
* `Engelking.Ch1.S1_5.I1_5_D_perfectly_normal_discrete_countable`
* `Engelking.Ch1.S1_5.I1_5_D_perfectly_normal_open_Fsigma`
* `Engelking.Ch1.S1_5.I1_5_D_separation_not_continuous_invariant`
* `Engelking.Ch1.S1_5.I1_5_D_sorgenfrey_normal`
* `Engelking.Ch1.S1_5.I1_5_D_sorgenfrey_perfectly_normal`
* `Engelking.Ch1.S1_5.I1_5_D_urysohn_converse`
* `Engelking.Ch1.S1_6.I1_6_1`
* `Engelking.Ch1.S1_6.I1_6_10`
* `Engelking.Ch1.S1_6.I1_6_11`
* `Engelking.Ch1.S1_6.I1_6_12`
* `Engelking.Ch1.S1_6.I1_6_13`
* `Engelking.Ch1.S1_6.I1_6_14`
* `Engelking.Ch1.S1_6.I1_6_6`
* `Engelking.Ch1.S1_6.I1_6_15`
* `Engelking.Ch1.S1_6.I1_6_7`
* `Engelking.Ch1.S1_6.I1_6_16`
* `Engelking.Ch1.S1_6.I1_6_17`
* `Engelking.Ch1.S1_6.I1_6_18`
* `Engelking.Ch1.S1_6.I1_6_19`
* `Engelking.Ch1.S1_6.I1_6_2`
* `Engelking.Ch1.S1_6.I1_6_20`
* `Engelking.Ch1.S1_6.I1_6_3`
* `Engelking.Ch1.S1_6.I1_6_4`
* `Engelking.Ch1.S1_6.I1_6_5`
* `Engelking.Ch1.S1_6.I1_6_8`
* `Engelking.Ch1.S1_6.I1_6_9`
* `Engelking.Ch1.S1_6.I1_6_D_F_G_is_filter`
* `Engelking.Ch1.S1_6.I1_6_D_cluster_point_filter_characterization`
* `Engelking.Ch1.S1_6.I1_6_D_limit_filter_base_characterization`
* `Engelking.Ch1.S1_6.I1_6_D_nondecreasing_implies_FN1`
* `Engelking.Ch1.S1_6.I1_6_D_sequence_is_net`
* `Engelking.Ch1.S1_6.I1_6_D_subsequence_is_finer`
* `Engelking.Ch1.S1_6.I1_6_D_subsequence_limits_clusters`
* `Engelking.Ch1.S1_6.I1_6_D_ultrafilter_cluster_point_is_limit`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I1_5_D_T1_neighbourhoods

/-!
## Engelking 1.5.D.T1-neighbourhoods

Characterisation of `T₁`-spaces by neighbourhoods, and a consequence for one-point sets.
Neighbourhoods are Engelking's (open sets containing the point, `Engelking.IsNbhd`).
-/

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.5.D.T1-neighbourhoods: a space is `T₁` iff every point is the intersection of
all its neighbourhoods. -/
theorem t1Space_iff_sInter_isNbhd_eq_singleton (X : Type u) [TopologicalSpace X] :
    T1Space X ↔ ∀ x : X, ⋂₀ {U : Set X | IsNbhd x U} = {x} := by
  constructor
  · -- forward: a point `y ≠ x` is excluded by the open set `{y}ᶜ`, which is a neighbourhood of `x`
    intro h x
    ext y
    simp only [mem_sInter, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · intro hy
      by_contra hne
      have hU : IsNbhd x ({y}ᶜ : Set X) := ⟨isOpen_compl_singleton, fun e => hne e.symm⟩
      exact (hy _ hU) rfl
    · intro hy
      subst hy
      intro U hU
      exact hU.2
  · -- backward: for `x ≠ y`, `y` is not in the intersection of the neighbourhoods of `x`
    intro h
    rw [t1Space_iff_exists_open_mem_not_mem]
    intro x y hxy
    have hy : y ∉ ⋂₀ {U : Set X | IsNbhd x U} := by
      rw [h x]
      exact fun e => hxy (mem_singleton_iff.1 e).symm
    simp only [mem_sInter, mem_ofPred_eq, not_forall] at hy
    obtain ⟨U, hU, hyU⟩ := hy
    exact ⟨U, hU.1, hU.2, hyU⟩

/-- Engelking 1.5.D.T1-neighbourhoods: in a first-countable `T₁`-space, every one-point set is a
`G_δ`-set. -/
theorem isGδ_singleton_of_firstCountable_t1 (X : Type u) [TopologicalSpace X]
    (hfc : FirstCountable X) (ht1 : T1Space X) (x : X) :
    IsGδ ({x} : Set X) := by
  -- Engelking's first countability is Mathlib's `FirstCountableTopology`; then the singleton is a
  -- countable intersection of neighbourhoods of `x` (Mathlib's `IsGδ.singleton`).
  have : FirstCountableTopology X := firstCountable_iff.1 hfc
  have : T1Space X := ht1
  exact IsGδ.singleton x

end Engelking

end I1_5_D_T1_neighbourhoods

section I1_5_D_T1_first_countable_Gdelta

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.T1-first-countable-Gdelta. A space is `T₁` exactly when, for each point `x`,
the intersection of all neighbourhoods of `x` is the singleton `{x}`. -/
theorem t1Space_iff_sInter_nbhds_eq_singleton (X : Type u) [TopologicalSpace X] :
    T1Space X ↔ ∀ x : X, ⋂₀ {U : Set X | IsNbhd x U} = {x} :=
  -- The characterisation of `T₁` by neighbourhoods is the earlier item 1.5.D.T1-neighbourhoods.
  t1Space_iff_sInter_isNbhd_eq_singleton X

/-- Engelking 1.5.D.T1-first-countable-Gdelta. In a first-countable `T₁`-space every one-point
set is a `G_δ`-set. -/
theorem isGδ_singleton_of_firstCountable_of_t1 (X : Type u) [TopologicalSpace X]
    (hfc : FirstCountable X) (ht1 : T1Space X) (x : X) :
    IsGδ ({x} : Set X) :=
  -- In a first-countable `T₁`-space the point is the intersection of a countable neighbourhood
  -- base, so it is a `G_δ`; this is the earlier item 1.5.D.T1-neighbourhoods.
  isGδ_singleton_of_firstCountable_t1 X hfc ht1 x

end Engelking

end I1_5_D_T1_first_countable_Gdelta

section I1_5_D_T2_closures

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.5.D.T2-closures. A space is Hausdorff exactly when each point is the
intersection of the closures of its neighbourhoods. -/
theorem t2Space_iff_iInter_closure_isNbhd_eq_singleton :
    T2Space X ↔ ∀ x : X, (⋂ (U : Set X) (_ : IsNbhd x U), closure U) = {x} := by
  constructor
  · -- Hausdorff: a point `y ≠ x` is separated from `x` by an open set `U ∋ x` whose
    -- closure misses `y`, so `y` is not in the intersection.
    intro h x
    ext y
    rw [mem_singleton_iff]
    constructor
    · intro hy
      by_contra hne
      obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation (Ne.symm hne)
      have hyc : y ∈ closure U := mem_iInter₂.1 hy U ⟨hU, hxU⟩
      obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.1 hyc V hV hyV
      exact Set.disjoint_left.mp hUV hzU hzV
    · rintro rfl
      -- every neighbourhood of `x` contains `x`, hence its closure does
      exact mem_iInter₂.2 fun U hU => subset_closure hU.2
  · intro h
    refine ⟨fun x y hxy => ?_⟩
    -- `y` is not in the intersection, so some open `U ∋ x` has `y ∉ closure U`;
    -- the complement of `closure U` is an open neighbourhood of `y` disjoint from `U`.
    have hy : y ∉ ⋂ (U : Set X) (_ : IsNbhd x U), closure U := by
      rw [h x, mem_singleton_iff]
      exact fun e => hxy e.symm
    have hex : ¬ ∀ U : Set X, IsNbhd x U → y ∈ closure U := fun h' => hy (mem_iInter₂.2 h')
    push Not at hex
    obtain ⟨U, hU, hyU⟩ := hex
    refine ⟨U, (closure U)ᶜ, hU.1, isClosed_closure.isOpen_compl, hU.2, hyU, ?_⟩
    exact Set.disjoint_left.mpr fun a haU haC => haC (subset_closure haU)

end Engelking

end I1_5_D_T2_closures

section I1_5_D_Tychonoff_examples

open Set Topology Filter
open scoped Classical
/-! Engelking 1.5.D.Tychonoff-examples. The book says every space defined in §1.1 is Tychonoff. That is false for the
anti-discrete space on two or more points, so only the intended spaces are stated here. See docs/DECISIONS.md, D3 errata. -/

namespace Engelking

universe u

-- `Engelking.niemytzki_nonneg` is also declared, with the same statement, in `Engelking.Ch1.S1_2.I1_2_4`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

-- `Engelking.niemytzki_exists_index_small` is also declared, with the same statement, in `Engelking.Ch1.S1_2.I1_2_4`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

-- `Engelking.niemytzki_one_div_le` is also declared, with the same statement, in `Engelking.Ch1.S1_2.I1_2_4`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

-- `Engelking.niemytzki_abs_lt_of_sq` is also declared, with the same statement, in `Engelking.Ch1.S1_2.I1_2_4`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

-- `Engelking.niemytzki_box_of_open` is also declared, with the same statement, in `Engelking.Ch1.S1_2.I1_2_4`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

-- `Engelking.niemytzki_centred_sub` is also declared, with the same statement, in `Engelking.Ch1.S1_2.I1_2_4`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

-- `Engelking.niemytzki_tangent_sub` is also declared, with the same statement, in `Engelking.Ch1.S1_2.I1_2_4`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

-- `Engelking.niemytzki_tangent_mono` is also declared, with the same statement, in `Engelking.Ch1.S1_2.I1_2_4`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

-- `Engelking.niemytzki_centred_mono` is also declared, with the same statement, in `Engelking.Ch1.S1_2.I1_2_4`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

-- `Engelking.niemytzki_pos_of_mem_tangentDisc` is also declared, with the same statement, in `Engelking.Ch1.S1_2.I1_2_4`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

-- `Engelking.niemytzkiNbhd_nbhdSystemAxioms` is also declared, with the same statement, in `Engelking.Ch1.S1_2.I1_2_4`, which this item now
-- sees; Lean used that copy wherever both were imported, so this one is omitted (tools/consolidate_textbook.py).

/-! ### Generic helpers -/

/-- A function that is `1` on an open set `S` and `0` off it is continuous when `S` is clopen. -/
theorem tych_indicator_continuous {X : Type*} [TopologicalSpace X] (S : Set X)
    (hS : IsOpen S) (hSc : IsOpen Sᶜ) :
    Continuous (fun y : X => if y ∈ S then (1 : unitInterval) else 0) := by
  refine continuous_def.2 fun V _ => ?_
  by_cases h0 : (0 : unitInterval) ∈ V <;> by_cases h1 : (1 : unitInterval) ∈ V
  · have e : (fun y : X => if y ∈ S then (1 : unitInterval) else 0) ⁻¹' V = univ := by
      ext y; by_cases hy : y ∈ S <;> simp [hy, h0, h1]
    rw [e]; exact isOpen_univ
  · have e : (fun y : X => if y ∈ S then (1 : unitInterval) else 0) ⁻¹' V = Sᶜ := by
      ext y; by_cases hy : y ∈ S <;> simp [hy, h0, h1]
    rw [e]; exact hSc
  · have e : (fun y : X => if y ∈ S then (1 : unitInterval) else 0) ⁻¹' V = S := by
      ext y; by_cases hy : y ∈ S <;> simp [hy, h0, h1]
    rw [e]; exact hS
  · have e : (fun y : X => if y ∈ S then (1 : unitInterval) else 0) ⁻¹' V = ∅ := by
      ext y; by_cases hy : y ∈ S <;> simp [hy, h0, h1]
    rw [e]; exact isOpen_empty

/-- A continuous real function with values in `[0, 1]` gives a continuous map into `I`. -/
theorem tych_unitInterval_of_real {X : Type*} [TopologicalSpace X] (h : X → ℝ) (hc : Continuous h)
    (hb : ∀ z, h z ∈ Icc (0 : ℝ) 1) :
    ∃ f : X → unitInterval, Continuous f ∧ ∀ z, (f z : ℝ) = h z :=
  ⟨fun z => ⟨h z, hb z⟩, hc.subtype_mk _, fun _ => rfl⟩

/-! ### Sorgenfrey line -/

/-- Each basic set `[x, q[` is open in the Sorgenfrey line. -/
theorem tych_sorg_Ico_open {x : ℝ} {q : ℚ} (hxq : x < q) :
    IsOpen (X := SorgenfreyLine) (Ico x (q : ℝ) : Set ℝ) :=
  (isOpen_sorgenfreyLine_iff _).2
    ⟨{Ico x (q : ℝ)}, singleton_subset_iff.2 ⟨x, q, hxq, rfl⟩, (sUnion_singleton _).symm⟩

/-- The Sorgenfrey line is `T₁`: the basic set `[z, q[` avoids every point other than `z` when
`q` lies between `z` and any point `y ≠ z` on the far side, so singletons are closed. -/
theorem sorgenfreyLine_t1 : T1Space SorgenfreyLine := by
  refine ⟨fun y => isOpen_compl_iff.1 (isOpen_iff_forall_mem_open.2 fun z hz => ?_)⟩
  have hzy : (id z : ℝ) ≠ (id y : ℝ) := fun e => hz (mem_singleton_iff.2 e)
  rcases lt_or_gt_of_ne hzy with h | h
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
    refine ⟨Ico (α := ℝ) (id z : ℝ) (q : ℝ), ?_, tych_sorg_Ico_open hq1, ⟨le_refl (id z : ℝ), hq1⟩⟩
    intro w hw hwy
    rw [mem_singleton_iff] at hwy
    have h3 : (id w : ℝ) < (id y : ℝ) := lt_trans hw.2 hq2
    rw [hwy] at h3
    exact lt_irrefl _ h3
  · obtain ⟨q, hq⟩ := exists_rat_gt (id z : ℝ)
    refine ⟨Ico (α := ℝ) (id z : ℝ) (q : ℝ), ?_, tych_sorg_Ico_open hq, ⟨le_refl (id z : ℝ), hq⟩⟩
    intro w hw hwy
    rw [mem_singleton_iff] at hwy
    have hw1 : (id z : ℝ) ≤ (id w : ℝ) := hw.1
    rw [hwy] at hw1
    exact not_le.2 h hw1

/-- Engelking 1.5.D.Tychonoff-examples. The Sorgenfrey line is a Tychonoff space. -/
theorem sorgenfreyLine_isTychonoff : IsTychonoff SorgenfreyLine := by
  refine ⟨sorgenfreyLine_t1, fun x F hF hxF => ?_⟩
  obtain ⟨A, hA, hAU⟩ := (isOpen_sorgenfreyLine_iff _).1 hF.isOpen_compl
  have hx : (id x : ℝ) ∈ ⋃₀ A := by rw [← hAU]; exact hxF
  obtain ⟨B, hBA, hxB⟩ := mem_sUnion.1 hx
  obtain ⟨a, q, haq, rfl⟩ := hA hBA
  have hxq : (id x : ℝ) < (q : ℝ) := hxB.2
  have hIco : ∀ w : SorgenfreyLine, (id x : ℝ) ≤ (id w : ℝ) → (id w : ℝ) < (q : ℝ) → w ∉ F :=
    fun w h1 h2 hw => by
      have hmem : (id w : ℝ) ∈ ⋃₀ A :=
        mem_sUnion.2 ⟨Ico a (q : ℝ), hBA, ⟨by linarith [hxB.1], h2⟩⟩
      rw [← hAU] at hmem
      exact hmem hw
  have hc := continuous_sorgenfreyLine_indicator_Ico (id x : ℝ) q hxq
  exact ⟨_, hc, ite_eq_left ⟨le_rfl, hxq⟩, fun y hy => ite_eq_right (fun h => hIco y h.1 h.2 hy)⟩

/-! ### Niemytzki plane -/

/-- Neighbourhood base at a point of the Niemytzki plane. -/
theorem tych_nhds_basis (y : NiemytzkiPlane) :
    (𝓝 y).HasBasis (fun U => U ∈ niemytzkiNbhd y) id :=
  (isBaseAt_iff.1 (niemytzkiNbhd_nbhdSystemAxioms.isNbhdSystem y)).2

theorem tych_prod_dist_lt {a b : ℝ × ℝ} {δ : ℝ} (h : dist a b < δ) :
    |a.1 - b.1| < δ ∧ |a.2 - b.2| < δ := by
  rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq] at h
  exact h

theorem tych_dist_of_abs {a b : ℝ × ℝ} {δ : ℝ} (h1 : |a.1 - b.1| < δ) (h2 : |a.2 - b.2| < δ) :
    dist a b < δ := by
  rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq]
  exact ⟨h1, h2⟩

/-- Every neighbourhood of a point of the Niemytzki plane contains a basic set lying within
coordinate distance `δ` of that point. -/
theorem tych_small_nbhd (y : NiemytzkiPlane) {δ : ℝ} (hδ : 0 < δ) :
    ∃ B ∈ niemytzkiNbhd y, ∀ z ∈ B, dist z.1 y.1 < δ := by
  rcases (niemytzki_nonneg y).eq_or_lt with h0 | hpos
  · obtain ⟨k, hk, hks⟩ := niemytzki_exists_index_small (half_pos hδ)
    have hs : (0 : ℝ) ≤ 1 / (k : ℝ) := by positivity
    refine ⟨tangentDisc y.1.1 (1 / (k : ℝ)) ∪ {y}, Or.inl ⟨h0.symm, k, hk, rfl⟩, ?_⟩
    intro z hz
    rcases hz with hz | hz
    · have hz' : (z.1.1 - y.1.1) ^ 2 + (z.1.2 - 1 / (k : ℝ)) ^ 2 < (1 / (k : ℝ)) ^ 2 := hz
      obtain ⟨h1, h2⟩ := niemytzki_abs_lt_of_sq hs hz'
      have h2' := abs_lt.1 h2
      apply tych_dist_of_abs
      · linarith
      · rw [← h0, sub_zero, abs_of_nonneg (niemytzki_nonneg z)]
        linarith [h2'.2]
    · rw [mem_singleton_iff.1 hz, dist_self]
      exact hδ
  · obtain ⟨k, hk, hks⟩ := niemytzki_exists_index_small hδ
    have hs : (0 : ℝ) ≤ 1 / (k : ℝ) := by positivity
    refine ⟨centredDisc y (1 / (k : ℝ)), Or.inr ⟨hpos, k, hk, rfl⟩, fun z hz => ?_⟩
    have hz' : (z.1.1 - y.1.1) ^ 2 + (z.1.2 - y.1.2) ^ 2 < (1 / (k : ℝ)) ^ 2 := hz
    obtain ⟨h1, h2⟩ := niemytzki_abs_lt_of_sq hs hz'
    exact tych_dist_of_abs (by linarith) (by linarith)

/-- Eventually (in the Niemytzki topology) close to `y` in the coordinates. -/
theorem tych_eventually_dist (y : NiemytzkiPlane) {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ z in 𝓝 y, dist z.1 y.1 < δ := by
  obtain ⟨B, hB, hsub⟩ := tych_small_nbhd y hδ
  exact (tych_nhds_basis y).eventually_iff.2 ⟨B, hB, hsub⟩

/-- A real function on the Niemytzki plane is continuous if at each point, for each `ε`, some
neighbourhood of that point keeps its values within `ε`. -/
theorem tych_continuous_of_nbhd (h : NiemytzkiPlane → ℝ)
    (hc : ∀ y : NiemytzkiPlane, ∀ ε > 0, ∃ B ∈ niemytzkiNbhd y, ∀ z ∈ B, |h z - h y| < ε) :
    Continuous h := by
  rw [continuous_iff_continuousAt]
  intro y
  refine Metric.tendsto_nhds.2 fun ε hε => ?_
  obtain ⟨B, hB, hsub⟩ := hc y ε hε
  exact (tych_nhds_basis y).eventually_iff.2
    ⟨B, hB, fun z hz => by rw [Real.dist_eq]; exact hsub z hz⟩

/-- A Euclidean-continuous function of the coordinates is continuous on the Niemytzki plane (its
topology is finer than the Euclidean one). -/
theorem tych_continuous_val_comp {g : ℝ × ℝ → ℝ} (hg : Continuous g) :
    Continuous (fun z : NiemytzkiPlane => g z.1) := by
  rw [continuous_iff_continuousAt]
  intro y
  have ht : Tendsto (fun z : NiemytzkiPlane => z.1) (𝓝 y) (𝓝 y.1) :=
    Metric.tendsto_nhds.2 fun ε hε => tych_eventually_dist y hε
  exact (hg.tendsto y.1).comp ht

/-- Local version: at a point of `L₂`, a function that agrees with a Euclidean-continuous `g` on
`L₂` satisfies the continuity criterion. -/
theorem tych_local_of_pos (h : NiemytzkiPlane → ℝ) (g : ℝ × ℝ → ℝ) (y : NiemytzkiPlane)
    (hy : 0 < y.1.2) (hagree : ∀ z : NiemytzkiPlane, 0 < z.1.2 → h z = g z.1)
    (hg : ContinuousAt g y.1) (ε : ℝ) (hε : 0 < ε) :
    ∃ B ∈ niemytzkiNbhd y, ∀ z ∈ B, |h z - h y| < ε := by
  obtain ⟨δ, hδ, hgδ⟩ := Metric.continuousAt_iff.1 hg ε hε
  have hm1 : min δ (y.1.2 / 2) ≤ δ := min_le_left _ _
  have hm2 : min δ (y.1.2 / 2) ≤ y.1.2 / 2 := min_le_right _ _
  obtain ⟨B, hB, hsub⟩ := tych_small_nbhd y (lt_min hδ (half_pos hy))
  refine ⟨B, hB, fun z hz => ?_⟩
  have hd := hsub z hz
  have h2 := (tych_prod_dist_lt hd).2
  have hzpos : 0 < z.1.2 := by
    have := abs_lt.1 (lt_of_lt_of_le h2 hm2)
    linarith [this.1]
  rw [hagree z hzpos, hagree y hy, ← Real.dist_eq]
  exact hgδ (lt_of_lt_of_le hd hm1)

/-- `T₁` for the Niemytzki plane. -/
theorem niemytzki_t1 : T1Space NiemytzkiPlane := by
  refine ⟨fun x => isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun z hz => ?_)⟩
  have hzx : z ≠ x := by simpa using hz
  have hpos : 0 < dist z.1 x.1 := dist_pos.2 fun h => hzx (Subtype.ext h)
  filter_upwards [tych_eventually_dist z (half_pos hpos)] with w hw
  intro hwx
  rw [mem_singleton_iff] at hwx
  rw [hwx, dist_comm] at hw
  linarith

open Classical in
/-- The function used when `x ∈ L₁`: it is `0` at `x`, `1` on the rest of `L₁`, and `min 1 q` on
`L₂`, where `q` is the quotient below. -/
noncomputable def tychH1 (x : NiemytzkiPlane) (R : ℝ) (z : NiemytzkiPlane) : ℝ :=
  if z.1.2 = 0 then (if z.1 = x.1 then 0 else 1)
  else min 1 (((z.1.1 - x.1.1) ^ 2 + z.1.2 ^ 2) / (2 * R * z.1.2))

theorem tychH1_pos (x : NiemytzkiPlane) (R : ℝ) {z : NiemytzkiPlane} (hz : 0 < z.1.2) :
    tychH1 x R z = min 1 (((z.1.1 - x.1.1) ^ 2 + z.1.2 ^ 2) / (2 * R * z.1.2)) := by
  unfold tychH1
  rw [ite_eq_right hz.ne']

theorem tychH1_of_L1_ne (x y : NiemytzkiPlane) (R : ℝ) (hy : y.1.2 = 0) (hne : y.1.1 ≠ x.1.1) :
    tychH1 x R y = 1 := by
  unfold tychH1
  rw [ite_eq_left hy, ite_eq_right (fun e => hne (congrArg Prod.fst e))]

theorem tychH1_of_x (x : NiemytzkiPlane) (R : ℝ) (hx : x.1.2 = 0) : tychH1 x R x = 0 := by
  unfold tychH1
  rw [ite_eq_left hx, ite_eq_left rfl]

theorem tychH1_mem (x : NiemytzkiPlane) {R : ℝ} (hR : 0 < R) (z : NiemytzkiPlane) :
    tychH1 x R z ∈ Icc (0 : ℝ) 1 := by
  rcases (niemytzki_nonneg z).eq_or_lt with h0 | hpos
  · unfold tychH1
    rw [ite_eq_left h0.symm]
    split_ifs
    · exact ⟨le_refl _, zero_le_one⟩
    · exact ⟨zero_le_one, le_refl _⟩
  · rw [tychH1_pos x R hpos]
    exact ⟨le_min zero_le_one (div_nonneg (add_nonneg (sq_nonneg _) (sq_nonneg _))
      (mul_nonneg (mul_nonneg zero_le_two hR.le) hpos.le)), min_le_left _ _⟩

/-- `tychH1 x R` is continuous on the Niemytzki plane when `x ∈ L₁`. -/
theorem tychH1_continuous (x : NiemytzkiPlane) (hx : x.1.2 = 0) {R : ℝ} (hR : 0 < R) :
    Continuous (tychH1 x R) := by
  refine tych_continuous_of_nbhd _ fun y ε hε => ?_
  rcases (niemytzki_nonneg y).eq_or_lt with hy0 | hy
  · by_cases hyx : y = x
    · rw [hyx]
      obtain ⟨k, hk, hks⟩ := niemytzki_exists_index_small (mul_pos hε hR)
      refine ⟨tangentDisc x.1.1 (1 / (k : ℝ)) ∪ {x}, Or.inl ⟨hx, k, hk, rfl⟩, fun z hz => ?_⟩
      rw [tychH1_of_x x R hx, sub_zero]
      rcases hz with hz | hz
      · have hzpos := niemytzki_pos_of_mem_tangentDisc hz
        have hz' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - 1 / (k : ℝ)) ^ 2 < (1 / (k : ℝ)) ^ 2 := hz
        have hq : ((z.1.1 - x.1.1) ^ 2 + z.1.2 ^ 2) / (2 * R * z.1.2) < ε := by
          rw [div_lt_iff₀ (mul_pos (mul_pos two_pos hR) hzpos)]
          nlinarith [mul_pos (sub_pos.2 hks) hzpos]
        have hm := tychH1_mem x hR z
        rw [abs_of_nonneg hm.1, tychH1_pos x R hzpos]
        exact lt_of_le_of_lt (min_le_right _ _) hq
      · rw [mem_singleton_iff.1 hz, tychH1_of_x x R hx, abs_zero]
        exact hε
    · have hyx1 : y.1.1 ≠ x.1.1 :=
        fun e => hyx (Subtype.ext (Prod.ext e (hy0.symm.trans hx.symm)))
      have hd : 0 < |y.1.1 - x.1.1| := abs_pos.2 (sub_ne_zero.2 hyx1)
      obtain ⟨k, hk, hks⟩ := niemytzki_exists_index_small
        (lt_min (half_pos hd) (div_pos (pow_pos hd 2) (mul_pos (by norm_num : (0:ℝ) < 16) hR)))
      have hs1 : 1 / (k : ℝ) < |y.1.1 - x.1.1| / 2 := lt_of_lt_of_le hks (min_le_left _ _)
      have hs2 : 1 / (k : ℝ) < |y.1.1 - x.1.1| ^ 2 / (16 * R) :=
        lt_of_lt_of_le hks (min_le_right _ _)
      have hs3 : 16 * R * (1 / (k : ℝ)) < |y.1.1 - x.1.1| ^ 2 := by
        have := (lt_div_iff₀ (mul_pos (by norm_num : (0:ℝ) < 16) hR)).1 hs2
        linarith
      have hs0 : (0 : ℝ) ≤ 1 / (k : ℝ) := by positivity
      refine ⟨tangentDisc y.1.1 (1 / (k : ℝ)) ∪ {y}, Or.inl ⟨hy0.symm, k, hk, rfl⟩,
        fun z hz => ?_⟩
      have hy1 : tychH1 x R y = 1 := tychH1_of_L1_ne x y R hy0.symm hyx1
      have hz1 : tychH1 x R z = 1 := by
        rcases hz with hz | hz
        · have hzpos := niemytzki_pos_of_mem_tangentDisc hz
          have hz' : (z.1.1 - y.1.1) ^ 2 + (z.1.2 - 1 / (k : ℝ)) ^ 2 < (1 / (k : ℝ)) ^ 2 := hz
          obtain ⟨h1, h2⟩ := niemytzki_abs_lt_of_sq hs0 hz'
          have h2' := abs_lt.1 h2
          have htri : |y.1.1 - x.1.1| ≤ |z.1.1 - y.1.1| + |z.1.1 - x.1.1| := by
            have := abs_sub_le y.1.1 z.1.1 x.1.1
            rw [abs_sub_comm y.1.1 z.1.1] at this
            exact this
          have hza : |y.1.1 - x.1.1| / 2 ≤ |z.1.1 - x.1.1| := by linarith
          have hsq : (|y.1.1 - x.1.1| / 2) ^ 2 ≤ (z.1.1 - x.1.1) ^ 2 := by
            rw [← sq_abs (z.1.1 - x.1.1)]
            nlinarith [abs_nonneg (y.1.1 - x.1.1)]
          have hq1 : 1 ≤ ((z.1.1 - x.1.1) ^ 2 + z.1.2 ^ 2) / (2 * R * z.1.2) := by
            rw [le_div_iff₀ (mul_pos (mul_pos two_pos hR) hzpos)]
            have hz2 : z.1.2 < 2 * (1 / (k : ℝ)) := by linarith [h2'.2]
            nlinarith [mul_lt_mul_of_pos_left hz2 (mul_pos two_pos hR), sq_nonneg z.1.2]
          rw [tychH1_pos x R hzpos, min_eq_left hq1]
        · rw [mem_singleton_iff.1 hz]
          exact hy1
      rw [hz1, hy1, sub_self, abs_zero]
      exact hε
  · exact tych_local_of_pos _ (fun w => min 1 (((w.1 - x.1.1) ^ 2 + w.2 ^ 2) / (2 * R * w.2)))
      y hy (fun z hz => tychH1_pos x R hz)
      (by fun_prop (disch := exact (mul_pos (mul_pos two_pos hR) hy).ne'))
      ε hε

/-- Tychonoff witness at a point `x ∈ L₁`. -/
theorem tych_L1 (F : Set NiemytzkiPlane) (x : NiemytzkiPlane) (hx : x.1.2 = 0) (hxF : x ∉ F)
    {R : ℝ} (hR : 0 < R) (hBF : tangentDisc x.1.1 R ∪ {x} ⊆ Fᶜ) :
    ∃ f : NiemytzkiPlane → unitInterval, Continuous f ∧ f x = 0 ∧ ∀ y ∈ F, f y = 1 := by
  obtain ⟨f, hf, hfv⟩ := tych_unitInterval_of_real (tychH1 x R) (tychH1_continuous x hx hR)
    (tychH1_mem x hR)
  refine ⟨f, hf, Subtype.ext ?_, fun y hy => Subtype.ext ?_⟩
  · rw [hfv, tychH1_of_x x R hx]
    rfl
  · rw [hfv]
    have hyB : y ∉ tangentDisc x.1.1 R ∪ {x} := fun hm => hBF hm hy
    have hyx : y ≠ x := fun e => hxF (e ▸ hy)
    rcases (niemytzki_nonneg y).eq_or_lt with hy0 | hy0
    · have hne : y.1.1 ≠ x.1.1 := fun e => hyx (Subtype.ext (Prod.ext e (hy0.symm.trans hx.symm)))
      rw [tychH1_of_L1_ne x y R hy0.symm hne]
      rfl
    · have hq : 1 ≤ ((y.1.1 - x.1.1) ^ 2 + y.1.2 ^ 2) / (2 * R * y.1.2) := by
        rw [le_div_iff₀ (mul_pos (mul_pos two_pos hR) hy0)]
        have hnot : ¬ ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - R) ^ 2 < R ^ 2) :=
          fun hlt => hyB (Or.inl (show y ∈ tangentDisc x.1.1 R from hlt))
        push Not at hnot
        nlinarith
      rw [tychH1_pos x R hy0, min_eq_left hq]
      rfl

/-- Tychonoff witness at a point `x ∈ L₂`. -/
theorem tych_L2 (F : Set NiemytzkiPlane) (x : NiemytzkiPlane)
    {R : ℝ} (hR : 0 < R) (hBF : centredDisc x R ⊆ Fᶜ) :
    ∃ f : NiemytzkiPlane → unitInterval, Continuous f ∧ f x = 0 ∧ ∀ y ∈ F, f y = 1 := by
  have hc : Continuous (fun z : NiemytzkiPlane =>
      min (1 : ℝ) (((z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2) / R ^ 2)) :=
    tych_continuous_val_comp (g := fun w : ℝ × ℝ =>
      min (1 : ℝ) (((w.1 - x.1.1) ^ 2 + (w.2 - x.1.2) ^ 2) / R ^ 2)) (by fun_prop)
  have hb : ∀ z : NiemytzkiPlane, min (1 : ℝ) (((z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2) / R ^ 2)
      ∈ Icc (0 : ℝ) 1 := fun z =>
    ⟨le_min zero_le_one (div_nonneg (add_nonneg (sq_nonneg _) (sq_nonneg _)) (sq_nonneg _)),
      min_le_left _ _⟩
  obtain ⟨f, hf, hfv⟩ := tych_unitInterval_of_real _ hc hb
  refine ⟨f, hf, Subtype.ext ?_, fun y hy => Subtype.ext ?_⟩
  · rw [hfv]
    simp
  · rw [hfv]
    have hyB : ¬ ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2 < R ^ 2) :=
      fun hlt => hBF (show y ∈ centredDisc x R from hlt) hy
    push Not at hyB
    have hq : 1 ≤ ((y.1.1 - x.1.1) ^ 2 + (y.1.2 - x.1.2) ^ 2) / R ^ 2 := by
      rw [le_div_iff₀ (pow_pos hR 2)]
      linarith
    rw [min_eq_left hq]
    rfl

/-- Engelking 1.5.D.Tychonoff-examples. The Niemytzki plane is a Tychonoff space. -/
theorem niemytzkiPlane_isTychonoff : IsTychonoff NiemytzkiPlane := by
  refine ⟨niemytzki_t1, ?_⟩
  intro x F hF hxF
  obtain ⟨B, hB, hBF⟩ : ∃ B ∈ niemytzkiNbhd x, B ⊆ Fᶜ :=
    (tych_nhds_basis x).mem_iff.1 (hF.isOpen_compl.mem_nhds hxF)
  rcases (niemytzki_nonneg x).eq_or_lt with h0 | hpos
  · rcases hB with ⟨-, i, hi, rfl⟩ | ⟨hx2, -⟩
    · exact tych_L1 F x h0.symm hxF (one_div_pos.2 (by exact_mod_cast hi)) hBF
    · exact absurd h0 hx2.ne
  · rcases hB with ⟨hx2, -⟩ | ⟨-, i, hi, rfl⟩
    · exact absurd hx2 hpos.ne'
    · exact tych_L2 F x (one_div_pos.2 (by exact_mod_cast hi)) hBF

/-! ### Discrete, cofinite-at-a-point, real line, unit interval -/

/-- Engelking 1.5.D.Tychonoff-examples. The discrete space of Section 1.1 (the topology `⊥` on any
set `X`) is a Tychonoff space. -/
theorem discreteSpace_isTychonoff (X : Type u) : @IsTychonoff X ⊥ := by
  let : TopologicalSpace X := ⊥
  have hd : DiscreteTopology X := ⟨rfl⟩
  refine ⟨inferInstance, fun x F _ hxF => ⟨fun y => if y = x then 0 else 1,
    _root_.continuous_of_discreteTopology, by simp, fun y hy => ?_⟩⟩
  have hne : y ≠ x := fun h => hxF (h ▸ hy)
  simp [hne]

/-- Engelking 1.5.D.Tychonoff-examples. The infinite set with the cofinite-at-a-point topology of
Example 1.1.8 is a Tychonoff space. -/
theorem cofiniteAtPoint_isTychonoff (X : Type u) [Infinite X] (x₀ : X) :
    @IsTychonoff X (cofiniteAtPoint x₀) := by
  let : TopologicalSpace X := cofiniteAtPoint x₀
  have hopen : ∀ S : Set X, IsOpen S ↔ x₀ ∉ S ∨ Sᶜ.Finite :=
    fun S => isOpen_cofiniteAtPoint_iff x₀ S
  have hsing : ∀ x : X, IsOpen ({x}ᶜ : Set X) := fun x =>
    (hopen _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton x))
  refine ⟨⟨fun x => isOpen_compl_iff.1 (hsing x)⟩, fun x F hF hxF => ?_⟩
  by_cases hx0 : x = x₀
  · have hS : IsOpen F := (hopen F).2 (Or.inl (fun h => hxF (by rw [hx0]; exact h)))
    refine ⟨_, tych_indicator_continuous F hS hF.isOpen_compl, ?_, fun y hy => ?_⟩
    · exact ite_eq_right hxF
    · exact ite_eq_left hy
  · have hS : IsOpen ({x}ᶜ : Set X) := hsing x
    have hSc : IsOpen (({x}ᶜ : Set X))ᶜ := by
      rw [compl_compl]
      exact (hopen _).2 (Or.inl (fun h => hx0 (mem_singleton_iff.1 h).symm))
    refine ⟨_, tych_indicator_continuous _ hS hSc, ?_, fun y hy => ?_⟩
    · exact ite_eq_right (fun h => h rfl)
    · refine ite_eq_left (fun h => ?_)
      have e : y = x := mem_singleton_iff.1 h
      subst e
      exact hxF hy

/-- Engelking 1.5.D.Tychonoff-examples. The real line with its natural topology (Example 1.1.9)
is a Tychonoff space. -/
theorem real_natural_isTychonoff : IsTychonoff ℝ :=
  isTychonoff_iff_t35Space.2 inferInstance

/-- Engelking 1.5.D.Tychonoff-examples. The closed unit interval `I = [0, 1]` with its natural
topology (Example 1.1.10) is a Tychonoff space. -/
theorem unitInterval_natural_isTychonoff : IsTychonoff unitInterval :=
  isTychonoff_iff_t35Space.2 inferInstance

end Engelking

end I1_5_D_Tychonoff_examples

section I1_5_D_Tychonoff_regular

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.5.D.Tychonoff-regular. A Tychonoff space is regular: a continuous separating
function gives the two disjoint open sets needed for the regularity condition. -/
theorem isRegularSpace_of_isTychonoff (h : IsTychonoff X) : IsRegularSpace X := by
  unfold IsTychonoff at h
  obtain ⟨hT1, hf⟩ := h
  refine ⟨hT1, fun x F hF hx => ?_⟩
  obtain ⟨f, hfc, hfx, hfF⟩ := hf x F hF hx
  -- Compose with the inclusion `I ⊆ ℝ`, so that the two sets are preimages of half-lines.
  have hg : Continuous fun y => (f y : ℝ) := continuous_subtypeVal.comp hfc
  refine ⟨{y | (f y : ℝ) < 1 / 2}, {y | 1 / 2 < (f y : ℝ)}, isOpen_lt hg continuous_const,
    isOpen_lt continuous_const hg, ?_, fun y hy => ?_, ?_⟩
  · show (f x : ℝ) < 1 / 2
    rw [hfx]
    norm_num
  · show 1 / 2 < (f y : ℝ)
    rw [hfF y hy]
    norm_num
  · ext y
    simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and, not_lt]
    intro h1
    linarith

end Engelking

end I1_5_D_Tychonoff_regular

section I1_5_D_closed_mapping_invariant_axioms

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.closed-mapping-invariant-axioms. The property of being `T₁` is preserved by
closed mappings onto. -/
theorem t1Space_of_isClosedMapping_surjective' {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (f : X → Y) (hf : IsClosedMapping f) (hsurj : Function.Surjective f)
    (hX : T1Space X) : T1Space Y :=
  -- Same argument as 1.5.20: singletons are images of closed singletons.
  t1Space_of_isClosedMapping_surjective X Y f hf hsurj hX

/-- Engelking 1.5.D.closed-mapping-invariant-axioms. The property of being normal (`T₄`, including
`T₁`) is preserved by closed mappings onto. -/
theorem isNormalSpace_of_isClosedMapping_surjective' {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (f : X → Y) (hf : IsClosedMapping f) (hsurj : Function.Surjective f)
    (hX : IsNormalSpace X) : IsNormalSpace Y :=
  -- Pull back the disjoint closed sets, separate them, and push the separating sets down.
  isNormalSpace_of_isClosedMapping_surjective X Y f hf hsurj hX

/-- Engelking 1.5.D.closed-mapping-invariant-axioms. The property of being perfectly normal is
preserved by closed mappings onto. -/
theorem isPerfectlyNormal_of_isClosedMapping_surjective' {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (f : X → Y) (hf : IsClosedMapping f) (hsurj : Function.Surjective f)
    (hX : IsPerfectlyNormal X) : IsPerfectlyNormal Y :=
  -- Normality transfers as above, and each closed set is an intersection of countably many
  -- open sets obtained by pushing down the open sets that cut out its preimage.
  isPerfectlyNormal_of_isClosedMapping_surjective X Y f hf hsurj hX

/-- Engelking 1.5.D.closed-mapping-invariant-axioms (the "only" part, cited, not proved here). The
property of being `T₀` is not preserved by closed mappings onto: some `T₀` space is mapped onto a
non-`T₀` space by a closed mapping. -/
def Cited.exists_T0_closedMapping_surjection_onto_non_T0 : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    T0Space X ∧ ¬ T0Space Y ∧ Function.Surjective f ∧ IsClosedMapping f

/-- Engelking 1.5.D.closed-mapping-invariant-axioms (the "only" part, cited, not proved here). The
property of being Hausdorff (`T₂`) is not preserved by closed mappings onto: some Hausdorff space is
mapped onto a non-Hausdorff space by a closed mapping. -/
def Cited.exists_T2_closedMapping_surjection_onto_non_T2 : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    T2Space X ∧ ¬ T2Space Y ∧ Function.Surjective f ∧ IsClosedMapping f

/-- Engelking 1.5.D.closed-mapping-invariant-axioms (the "only" part, cited, not proved here). The
property of being regular (`T₃`) is not preserved by closed mappings onto. -/
def Cited.exists_regular_closedMapping_surjection_onto_non_regular : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    IsRegularSpace X ∧ ¬ IsRegularSpace Y ∧ Function.Surjective f ∧ IsClosedMapping f

/-- Engelking 1.5.D.closed-mapping-invariant-axioms (the "only" part, cited, not proved here). The
property of being Tychonoff (`T₃½`) is not preserved by closed mappings onto. -/
def Cited.exists_tychonoff_closedMapping_surjection_onto_non_tychonoff : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    IsTychonoff X ∧ ¬ IsTychonoff Y ∧ Function.Surjective f ∧ IsClosedMapping f

end Engelking

end I1_5_D_closed_mapping_invariant_axioms

section I1_5_D_countable_base_perfectly_normal

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.countable-base-perfectly-normal.
Every open set of a normal space with a countable base is the union of the closures of those base
members whose closures lie inside it. -/
theorem isOpen_eq_iUnion_closure_of_countable_base {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (B : Set (Set X)) (hB : IsBase B) (_hBc : B.Countable)
    (U : Set X) (hU : IsOpen U) :
    U = ⋃ V ∈ {V ∈ B | closure V ⊆ U}, closure V := by
  unfold IsNormalSpace at hX
  obtain ⟨hT1, hsep⟩ := hX
  apply Set.Subset.antisymm
  · intro x hx
    -- separate the point `x` from the closed set `Uᶜ` by disjoint open sets
    have hA : IsClosed ({x} : Set X) := by
      have := hT1
      exact isClosed_singleton
    have hdisj : ({x} : Set X) ∩ Uᶜ = ∅ := by
      ext y
      constructor
      · rintro ⟨hy1, hy2⟩
        rw [mem_singleton_iff.1 hy1] at hy2
        exact hy2 hx
      · intro h; exact h.elim
    obtain ⟨U1, U2, h1, h2, hxU1, hcU2, hd⟩ := hsep {x} Uᶜ hA hU.isClosed_compl hdisj
    -- the closure of `U1` misses `U2`, hence lies inside `U`
    have hsub : closure U1 ⊆ U2ᶜ := by
      apply closure_minimal _ h2.isClosed_compl
      intro y hy hy2
      have hmem : y ∈ U1 ∩ U2 := ⟨hy, hy2⟩
      rw [hd] at hmem
      exact hmem
    have hcl : closure U1 ⊆ U := by
      intro y hy
      by_contra hyU
      exact hsub hy (hcU2 hyU)
    -- a basic set around `x` inside `U1`
    obtain ⟨V, hVB, hxV, hVU1⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x U1 ⟨h1, hxU1 (mem_singleton x)⟩
    have hVU : closure V ⊆ U := (closure_mono hVU1).trans hcl
    exact mem_iUnion₂.2 ⟨V, ⟨hVB, hVU⟩, subset_closure hxV⟩
  · exact iUnion₂_subset fun V hV => hV.2

/-- Engelking 1.5.D.countable-base-perfectly-normal.
In a normal space with a countable base, every open set is a countable union of closed sets
(an F_sigma set). -/
theorem exists_countable_closed_sUnion_of_isOpen_of_countable_base {X : Type u}
    [TopologicalSpace X]
    (hX : IsNormalSpace X) (B : Set (Set X)) (hB : IsBase B) (hBc : B.Countable)
    (U : Set X) (hU : IsOpen U) :
    ∃ S : Set (Set X), S.Countable ∧ (∀ F ∈ S, IsClosed F) ∧ ⋃₀ S = U := by
  refine ⟨(fun V => closure V) '' {V ∈ B | closure V ⊆ U}, ?_, ?_, ?_⟩
  · exact (hBc.mono (sep_subset _ _)).image _
  · rintro F ⟨V, _, rfl⟩
    exact isClosed_closure
  · rw [sUnion_image]
    exact (isOpen_eq_iUnion_closure_of_countable_base hX B hB hBc U hU).symm

/-- Engelking 1.5.D.countable-base-perfectly-normal.
A normal space with a countable base is perfectly normal. -/
theorem isPerfectlyNormal_of_isNormalSpace_of_countable_base {X : Type u}
    [TopologicalSpace X]
    (hX : IsNormalSpace X) (B : Set (Set X)) (hB : IsBase B) (hBc : B.Countable) :
    IsPerfectlyNormal X := by
  unfold IsPerfectlyNormal
  refine ⟨hX, fun F hF => ?_⟩
  obtain ⟨S, hSc, hSclosed, hSU⟩ :=
    exists_countable_closed_sUnion_of_isOpen_of_countable_base hX B hB hBc Fᶜ hF.isOpen_compl
  refine ⟨compl '' S, ?_, hSc.image _, ?_⟩
  · rintro t ⟨C, hC, rfl⟩
    exact (hSclosed C hC).isOpen_compl
  · ext x
    rw [mem_sInter]
    constructor
    · intro hxF t ht
      obtain ⟨C, hC, rfl⟩ := ht
      intro hxC
      have hxS : x ∈ ⋃₀ S := ⟨C, hC, hxC⟩
      rw [hSU] at hxS
      exact hxS hxF
    · intro h
      by_contra hxF
      have hxS : x ∈ ⋃₀ S := by
        rw [hSU]
        exact hxF
      obtain ⟨C, hC, hxC⟩ := hxS
      exact h Cᶜ ⟨C, hC, rfl⟩ hxC

end Engelking

end I1_5_D_countable_base_perfectly_normal

section I1_5_D_countable_regular_not_first_countable

open Set Topology Filter
namespace Engelking

/-!
The example: take `ℕ × ℕ` (countable, all points isolated) and add one point `∞ = none`.
Its neighbourhoods of `∞` are `{∞} ∪ A` where `A` lies in the filter `colF` of sets that contain,
for all but finitely many columns `m`, all but finitely many points of column `m`. This filter
contains all co-singletons, which makes the space `T₁` and regular, but it has no countable base.
-/

/-- The filter on `ℕ × ℕ`: `A` belongs to it iff for all large `m` the column `m` of `A` is
cofinite. -/
def colF : Filter (ℕ × ℕ) where
  sets := {s | ∀ᶠ m in atTop, ∀ᶠ n in atTop, (m, n) ∈ s}
  univ_sets := Filter.Eventually.of_forall fun _ => Filter.Eventually.of_forall fun _ => trivial
  sets_of_superset := fun hs hst => hs.mono fun _ hm => hm.mono fun _ hn => hst hn
  inter_sets := fun hs ht => (hs.and ht).mono fun _ hm => (hm.1.and hm.2).mono fun _ hn => ⟨hn.1, hn.2⟩

theorem mem_colF {s : Set (ℕ × ℕ)} :
    s ∈ colF ↔ ∀ᶠ m in atTop, ∀ᶠ n in atTop, (m, n) ∈ s :=
  Iff.rfl

/-- Co-singletons belong to `colF`. -/
theorem compl_singleton_mem_colF (y : ℕ × ℕ) : ({y}ᶜ : Set (ℕ × ℕ)) ∈ colF := by
  rw [mem_colF]
  refine Filter.eventually_atTop.2 ⟨y.1 + 1, fun m hm => Filter.Eventually.of_forall fun n => ?_⟩
  intro h
  have hm' : m = y.1 := congrArg Prod.fst (Set.mem_singleton_iff.1 h)
  omega

/-- The open-set predicate: `U` is open iff it misses `∞`, or its trace on `ℕ × ℕ` lies in `colF`. -/
def exOpen (U : Set (Option (ℕ × ℕ))) : Prop :=
  none ∉ U ∨ Option.some ⁻¹' U ∈ colF

/-- The topology of the example. -/
instance exTop : TopologicalSpace (Option (ℕ × ℕ)) where
  IsOpen := exOpen
  isOpen_univ := Or.inr (by rw [Set.preimage_univ]; exact univ_mem)
  isOpen_inter := by
    intro U V hU hV
    rcases hU with hU | hU
    · exact Or.inl fun h => hU h.1
    rcases hV with hV | hV
    · exact Or.inl fun h => hV h.2
    exact Or.inr (by rw [Set.preimage_inter]; exact inter_mem hU hV)
  isOpen_sUnion := by
    intro S hS
    by_cases h : none ∈ ⋃₀ S
    · obtain ⟨U, hUS, hnU⟩ := h
      rcases hS U hUS with hU | hU
      · exact absurd hnU hU
      · refine Or.inr (mem_of_superset hU fun p hp => ⟨U, hUS, hp⟩)
    · exact Or.inl h

theorem isOpen_iff_exOpen {U : Set (Option (ℕ × ℕ))} : IsOpen U ↔ exOpen U := Iff.rfl

theorem preimage_some_compl_singleton (y : ℕ × ℕ) :
    Option.some ⁻¹' ({Option.some y}ᶜ : Set (Option (ℕ × ℕ))) = ({y}ᶜ : Set (ℕ × ℕ)) := by
  ext p
  simp

/-- The diagonal step: for countably many members of `colF` there is a member of `colF`
containing none of them. -/
theorem exists_not_subset_colF (G : ℕ → Set (ℕ × ℕ)) (hG : ∀ n, G n ∈ colF) :
    ∃ W ∈ colF, ∀ n, ¬ G n ⊆ W := by
  have hM : ∀ k, ∃ M : ℕ, ∀ m, M ≤ m → ∀ᶠ n in atTop, (m, n) ∈ G k := fun k =>
    Filter.eventually_atTop.1 (mem_colF.1 (hG k))
  choose M hM using hM
  have hT : ∀ k m : ℕ, ∃ N : ℕ, m < M k ∨ ∀ n, N ≤ n → (m, n) ∈ G k := by
    intro k m
    by_cases h : m < M k
    · exact ⟨0, Or.inl h⟩
    · obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hM k m (by omega))
      exact ⟨N, Or.inr hN⟩
  choose T hT using hT
  refine ⟨{p | ∑ k ∈ Finset.range (p.1 + 1), T k p.1 < p.2}, ?_, ?_⟩
  · rw [mem_colF]
    refine Filter.Eventually.of_forall fun m => Filter.eventually_atTop.2 ⟨(∑ k ∈ Finset.range (m + 1), T k m) + 1, fun n hn => ?_⟩
    show ∑ k ∈ Finset.range (m + 1), T k m < n
    omega
  · intro k hsub
    have hm1 : ¬ (k + M k) < M k := by omega
    have hpt : (k + M k, T k (k + M k)) ∈ G k :=
      ((hT k (k + M k)).resolve_left hm1) (T k (k + M k)) le_rfl
    have hin := hsub hpt
    have hle : T k (k + M k) ≤ ∑ k' ∈ Finset.range (k + M k + 1), T k' (k + M k) :=
      Finset.single_le_sum (f := fun k' => T k' (k + M k)) (fun _ _ => Nat.zero_le _)
        (Finset.mem_range.2 (by omega))
    have hin' : ∑ k' ∈ Finset.range (k + M k + 1), T k' (k + M k) < T k (k + M k) := hin
    omega

/-- Neighbourhoods of `∞` have traces in `colF`. -/
theorem nhds_none_preimage {s : Set (Option (ℕ × ℕ))} (hs : s ∈ 𝓝 none) :
    Option.some ⁻¹' s ∈ colF := by
  obtain ⟨V, hVs, hVo, hnV⟩ := mem_nhds_iff.1 hs
  have hV : Option.some ⁻¹' V ∈ colF := (isOpen_iff_exOpen.1 hVo).resolve_left (fun h => h hnV)
  exact mem_of_superset hV (Set.preimage_mono hVs)

/-- The space is `T₁` and regular. -/
theorem isRegular_exTop : IsRegularSpace (Option (ℕ × ℕ)) := by
  refine ⟨⟨fun x => ?_⟩, fun x K hK hx => ?_⟩
  · refine isOpen_compl_iff.1 ?_
    cases x with
    | none => exact isOpen_iff_exOpen.2 (Or.inl (by simp))
    | some y =>
      refine isOpen_iff_exOpen.2 (Or.inr ?_)
      rw [preimage_some_compl_singleton]
      exact compl_singleton_mem_colF y
  · cases x with
    | none =>
      refine ⟨Kᶜ, K, hK.isOpen_compl, isOpen_iff_exOpen.2 (Or.inl hx), hx, subset_rfl,
        Set.compl_inter_self K⟩
    | some y =>
      refine ⟨{Option.some y}, {Option.some y}ᶜ, isOpen_iff_exOpen.2 (Or.inl (by simp)),
        isOpen_iff_exOpen.2 (Or.inr ?_), rfl, ?_, Set.inter_compl_self _⟩
      · rw [preimage_some_compl_singleton]
        exact compl_singleton_mem_colF y
      · intro z hz hzy
        have hz' : z = Option.some y := Set.mem_singleton_iff.1 hzy
        subst hz'
        exact hx hz

/-- The space is not first countable at `∞`. -/
theorem not_firstCountable_exTop : ¬ FirstCountable (Option (ℕ × ℕ)) := by
  intro h
  have hfc : FirstCountableTopology (Option (ℕ × ℕ)) := firstCountable_iff.1 h
  obtain ⟨b, hb⟩ := (Filter.isCountablyGenerated_iff_exists_antitone_basis).1
    (hfc.nhds_generated_countable none)
  obtain ⟨W, hW, hnot⟩ := exists_not_subset_colF (fun n => Option.some ⁻¹' b n)
    (fun n => nhds_none_preimage (hb.mem_of_mem trivial))
  set O : Set (Option (ℕ × ℕ)) := insert none (Option.some '' W) with hO
  have hpre : Option.some ⁻¹' O = W := by
    ext p
    simp [hO]
  have hOopen : IsOpen O := isOpen_iff_exOpen.2 (Or.inr (by rw [hpre]; exact hW))
  have hnO : none ∈ O := Set.mem_insert _ _
  obtain ⟨n, hsub⟩ := hb.mem_iff.1 (hOopen.mem_nhds hnO)
  apply hnot n
  intro p hp
  have hpO : Option.some p ∈ O := hsub hp
  have : p ∈ Option.some ⁻¹' O := hpO
  rw [hpre] at this
  exact this

/-- Engelking 1.5.D.countable-regular-not-first-countable. There exists a countable regular
space which does not satisfy the first axiom of countability. -/
theorem exists_countable_regular_not_firstCountable :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ IsRegularSpace X ∧ ¬ FirstCountable X :=
  ⟨Option (ℕ × ℕ), exTop, inferInstance, isRegular_exTop, not_firstCountable_exTop⟩

/-- Engelking 1.5.D.countable-regular-not-first-countable. There exists a countable regular
space which does not satisfy the second axiom of countability. This follows a fortiori from the
previous statement, since the second axiom implies the first. -/
theorem exists_countable_regular_not_secondCountable :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ IsRegularSpace X ∧ ¬ SecondCountable X := by
  refine ⟨Option (ℕ × ℕ), exTop, inferInstance, isRegular_exTop, fun h => ?_⟩
  have h2 : SecondCountableTopology (Option (ℕ × ℕ)) := secondCountable_iff.1 h
  exact not_firstCountable_exTop (firstCountable_iff.2 inferInstance)

end Engelking

end I1_5_D_countable_regular_not_first_countable

section I1_5_D_discrete_and_A_normal

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.5.D.discrete-and-A-normal. Every discrete space (in particular each `D(𝔪)`) is
a normal space. -/
theorem isNormalSpace_of_discreteTopology (X : Type u) [TopologicalSpace X]
    [DiscreteTopology X] : IsNormalSpace X := by
  -- Every set is open and closed, so any two disjoint closed sets are already disjoint open sets.
  refine ⟨⟨fun x => isClosed_discrete _⟩, fun A B _ _ hAB => ?_⟩
  exact ⟨A, B, isOpen_discrete A, isOpen_discrete B, subset_rfl, subset_rfl, hAB⟩

/-- Engelking 1.5.D.discrete-and-A-normal. For an infinite set `X` with a distinguished point `x₀`,
the space carrying the topology `cofiniteAtPoint x₀` (the space `A(𝔪)` of 1.1.8, with `𝔪` the
cardinality of `X`) is a normal space. -/
theorem isNormalSpace_cofiniteAtPoint (X : Type u) [Infinite X] (x₀ : X) :
    @IsNormalSpace X (cofiniteAtPoint x₀) := by
  let _ : TopologicalSpace X := cofiniteAtPoint x₀
  -- A set is closed iff its complement is open, iff it contains `x₀` or is finite.
  have hclosed : ∀ F : Set X, IsClosed F ↔ x₀ ∈ F ∨ F.Finite := by
    intro F
    rw [← isOpen_compl_iff, isOpen_cofiniteAtPoint_iff]
    simp
  -- Singletons are finite, hence closed.
  have hT1 : T1Space X :=
    ⟨fun x => (hclosed {x}).2 (Or.inr (finite_singleton x))⟩
  refine ⟨hT1, fun A B hA hB hAB => ?_⟩
  have hdis : Disjoint A B := disjoint_iff_inter_eq_empty.2 hAB
  rcases (hclosed A).1 hA with ha | haFin
  · -- `x₀ ∈ A`, so `x₀ ∉ B` and `B` is finite.
    have hx0B : x₀ ∉ B := Set.disjoint_left.1 hdis ha
    have hBfin : B.Finite := ((hclosed B).1 hB).resolve_left hx0B
    refine ⟨Bᶜ, B, ?_, ?_, fun a ha' hb => Set.disjoint_left.1 hdis ha' hb, subset_rfl,
      compl_inter_self B⟩
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact hBfin))
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl hx0B)
  · -- `A` is finite, so `A` is open or `x₀ ∉ A`; in either case `Aᶜ` is open.
    by_cases hx0A : x₀ ∈ A
    · -- Same as above with the roles of the two cases in mind: `x₀ ∈ A`.
      have hx0B : x₀ ∉ B := Set.disjoint_left.1 hdis hx0A
      have hBfin : B.Finite := ((hclosed B).1 hB).resolve_left hx0B
      refine ⟨Bᶜ, B, ?_, ?_, fun a ha' hb => Set.disjoint_left.1 hdis ha' hb, subset_rfl,
        compl_inter_self B⟩
      · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact hBfin))
      · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl hx0B)
    · refine ⟨A, Aᶜ, ?_, ?_, subset_rfl, fun b hb hbA => Set.disjoint_left.1 hdis hbA hb,
        inter_compl_self A⟩
      · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl hx0A)
      · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact haFin))

end Engelking

end I1_5_D_discrete_and_A_normal

section I1_5_D_functionally_closed_countable_intersection

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.functionally-closed-countable-intersection. The intersection of a sequence
of functionally closed subsets of a space is functionally closed. -/
theorem isFunctionallyClosed_iInter_nat (X : Type u) [TopologicalSpace X] (A : ℕ → Set X)
    (h : ∀ i, IsFunctionallyClosed (A i)) :
    IsFunctionallyClosed (⋂ i, A i) := by
  -- Pick continuous `f i : X → I` with zero set `A i`, as in the book.
  choose f hf hA using h
  -- Weights `1/2^(i+1)`: they are positive, summable, and sum to `1`.
  set c : ℕ → ℝ := fun i => 1 / 2 / 2 ^ i with hc
  have hc_pos : ∀ i, 0 < c i := fun i => by simp only [hc]; positivity
  have hcs : Summable c := summable_geometric_two' 1
  have hsum1 : ∑' i, c i = 1 := tsum_geometric_two' 1
  have hb : ∀ i x, 0 ≤ (f i x : ℝ) ∧ (f i x : ℝ) ≤ 1 := fun i x => ⟨(f i x).2.1, (f i x).2.2⟩
  -- The combined function `F = ∑ c i * f i` with values in `[0, 1]`.
  have hterm_nonneg : ∀ i x, 0 ≤ c i * (f i x : ℝ) := fun i x =>
    mul_nonneg (hc_pos i).le (hb i x).1
  have hterm_le : ∀ i x, c i * (f i x : ℝ) ≤ c i := fun i x =>
    mul_le_of_le_one_right (hc_pos i).le (hb i x).2
  have hsumm : ∀ x, Summable (fun i => c i * (f i x : ℝ)) := fun x =>
    Summable.of_nonneg_of_le (fun i => hterm_nonneg i x) (fun i => hterm_le i x) hcs
  set F : X → ℝ := fun x => ∑' i, c i * (f i x : ℝ) with hF
  -- Continuity of `F` by the Weierstrass M-test (uniform convergence).
  have hFc : Continuous F := by
    refine continuous_tsum (fun i => ?_) hcs (fun i x => ?_)
    · exact continuous_const.mul (continuous_subtypeVal.comp (hf i))
    · rw [Real.norm_eq_abs, abs_of_nonneg (hterm_nonneg i x)]
      exact hterm_le i x
  have hF0 : ∀ x, 0 ≤ F x := fun x => tsum_nonneg (fun i => hterm_nonneg i x)
  have hF1 : ∀ x, F x ≤ 1 := fun x => by
    calc F x ≤ ∑' i, c i := Summable.tsum_le_tsum (fun i => hterm_le i x) (hsumm x) hcs
      _ = 1 := hsum1
  -- `F x = 0` exactly when every `f i x = 0`, since all terms are nonnegative.
  have hzero : ∀ x, F x = 0 ↔ ∀ i, f i x = 0 := by
    intro x
    constructor
    · intro h0 i
      by_contra hne
      have hne' : (f i x : ℝ) ≠ 0 := fun h' => hne (Subtype.ext h')
      have hpos : 0 < c i * (f i x : ℝ) :=
        mul_pos (hc_pos i) (lt_of_le_of_ne (hb i x).1 (Ne.symm hne'))
      have hpos' : 0 < ∑' j, c j * (f j x : ℝ) :=
        Summable.tsum_pos (hsumm x) (fun j => hterm_nonneg j x) i hpos
      linarith
    · intro h0
      simp [hF, h0]
  refine ⟨fun x => ⟨F x, hF0 x, hF1 x⟩, Continuous.subtype_mk hFc _, ?_⟩
  ext x
  simp only [mem_iInter, mem_preimage, mem_singleton_iff, hA]
  constructor
  · intro hx
    apply Subtype.ext
    exact (hzero x).2 (fun i => hx i)
  · intro hx i
    have hFx : F x = 0 := congrArg Subtype.val hx
    exact (hzero x).1 hFx i

end Engelking

end I1_5_D_functionally_closed_countable_intersection

section I1_5_D_functionally_closed_is_closed

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.functionally-closed-is-closed. Every functionally closed subset of a space
is closed in that space. -/
theorem isClosed_of_isFunctionallyClosed (X : Type u) [TopologicalSpace X] (A : Set X)
    (h : IsFunctionallyClosed A) :
    IsClosed A := by
  -- A is the preimage of the closed point {0} under a continuous map, hence closed.
  obtain ⟨f, hf, rfl⟩ := h
  exact isClosed_singleton.preimage hf

end Engelking

end I1_5_D_functionally_closed_is_closed

section I1_5_D_functionally_closed_open_inverse_images

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.functionally-closed-open-inverse-images. A clopen subset of a space is
functionally closed. -/
theorem isFunctionallyClosed_of_isClopen' {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsClopen A) : IsFunctionallyClosed A := by
  -- The indicator of the complement of `A` is continuous because `Aᶜ` is clopen, and
  -- its zero set is exactly `A`.
  refine ⟨Aᶜ.indicator 1, hA.compl.continuous_indicator continuous_one, ?_⟩
  ext x
  by_cases hx : x ∈ A <;> simp [Set.indicator, hx]

/-- Engelking 1.5.D.functionally-closed-open-inverse-images. A clopen subset of a space is
functionally open. -/
theorem isFunctionallyOpen_of_isClopen' {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsClopen A) : IsFunctionallyOpen A :=
  -- `A` is functionally open iff `Aᶜ` is functionally closed, and `Aᶜ` is clopen too.
  isFunctionallyClosed_of_isClopen' hA.compl

/-- Engelking 1.5.D.functionally-closed-open-inverse-images. The preimage of a functionally closed
set under a continuous map is functionally closed. -/
theorem isFunctionallyClosed_preimage_of_continuous {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} {B : Set Y} (hf : Continuous f)
    (hB : IsFunctionallyClosed B) : IsFunctionallyClosed (f ⁻¹' B) := by
  -- If `B = g⁻¹(0)`, then `f⁻¹(B) = (g ∘ f)⁻¹(0)` and `g ∘ f` is continuous.
  obtain ⟨g, hg, rfl⟩ := hB
  exact ⟨g ∘ f, hg.comp hf, rfl⟩

/-- Engelking 1.5.D.functionally-closed-open-inverse-images. The preimage of a functionally open
set under a continuous map is functionally open. -/
theorem isFunctionallyOpen_preimage_of_continuous {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} {B : Set Y} (hf : Continuous f)
    (hB : IsFunctionallyOpen B) : IsFunctionallyOpen (f ⁻¹' B) := by
  -- Complements commute with preimages, so this reduces to the closed case applied to `Bᶜ`.
  show IsFunctionallyClosed (f ⁻¹' B)ᶜ
  rw [← preimage_compl]
  exact isFunctionallyClosed_preimage_of_continuous hf hB

end Engelking

end I1_5_D_functionally_closed_open_inverse_images

section I1_5_D_functionally_closed_union_intersection

open Set Topology
namespace Engelking

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.5.D.functionally-closed-union-intersection (auxiliary construction). The pointwise
product of two maps `X → I`, as a map `X → I`. -/
-- LOCAL DEF
def mulI (f g : X → unitInterval) : X → unitInterval :=
  fun x => ⟨(f x : ℝ) * (g x : ℝ), unitInterval.mul_mem (f x).2 (g x).2⟩

/-- Engelking 1.5.D.functionally-closed-union-intersection (auxiliary construction). The pointwise
average of two maps `X → I`, as a map `X → I`. -/
-- LOCAL DEF
noncomputable def avgI (f g : X → unitInterval) : X → unitInterval :=
  fun x => ⟨((f x : ℝ) + (g x : ℝ)) / 2, by
    have h1 := (f x).2
    have h2 := (g x).2
    exact ⟨by linarith [h1.1, h2.1], by linarith [h1.2, h2.2]⟩⟩

/-- Engelking 1.5.D.functionally-closed-union-intersection. For continuous `f, g : X → I`, the
pointwise product is continuous. -/
theorem continuous_mulI {f g : X → unitInterval} (hf : Continuous f) (hg : Continuous g) :
    Continuous (mulI f g) := by
  refine Continuous.subtype_mk ?_ _
  exact (continuous_subtypeVal.comp hf).mul (continuous_subtypeVal.comp hg)

/-- Engelking 1.5.D.functionally-closed-union-intersection. For continuous `f, g : X → I`, the
pointwise average is continuous. -/
theorem continuous_avgI {f g : X → unitInterval} (hf : Continuous f) (hg : Continuous g) :
    Continuous (avgI f g) := by
  refine Continuous.subtype_mk ?_ _
  exact (((continuous_subtypeVal.comp hf).add (continuous_subtypeVal.comp hg))).div_const 2

omit [TopologicalSpace X] in
/-- Engelking 1.5.D.functionally-closed-union-intersection. The zero set of the pointwise product
of `f` and `g` is the union of the zero sets of `f` and `g`. -/
theorem preimage_zero_mulI_eq_union (f g : X → unitInterval) :
    mulI f g ⁻¹' {0} = f ⁻¹' {0} ∪ g ⁻¹' {0} := by
  ext x
  simp only [mem_preimage, mem_singleton_iff, mem_union, mulI, Subtype.ext_iff,
    Set.Icc.coe_zero]
  exact mul_eq_zero

omit [TopologicalSpace X] in
/-- Engelking 1.5.D.functionally-closed-union-intersection. The zero set of the pointwise average
of `f` and `g` is the intersection of the zero sets of `f` and `g`. -/
theorem preimage_zero_avgI_eq_inter (f g : X → unitInterval) :
    avgI f g ⁻¹' {0} = f ⁻¹' {0} ∩ g ⁻¹' {0} := by
  ext x
  have h1 := (f x).2
  have h2 := (g x).2
  simp only [mem_preimage, mem_singleton_iff, mem_inter_iff, avgI, Subtype.ext_iff,
    Set.Icc.coe_zero]
  constructor
  · intro h
    exact ⟨by linarith [h1.1, h2.1], by linarith [h1.1, h2.1]⟩
  · rintro ⟨h3, h4⟩
    rw [h3, h4]
    norm_num

/-- Engelking 1.5.D.functionally-closed-union-intersection. The union of two functionally closed
sets is functionally closed. -/
theorem isFunctionallyClosed_union {A B : Set X} (hA : IsFunctionallyClosed A)
    (hB : IsFunctionallyClosed B) :
    IsFunctionallyClosed (A ∪ B) := by
  obtain ⟨f, hf, rfl⟩ := hA
  obtain ⟨g, hg, rfl⟩ := hB
  exact ⟨mulI f g, continuous_mulI hf hg, (preimage_zero_mulI_eq_union f g).symm⟩

/-- Engelking 1.5.D.functionally-closed-union-intersection. The intersection of two functionally
closed sets is functionally closed. -/
theorem isFunctionallyClosed_inter {A B : Set X} (hA : IsFunctionallyClosed A)
    (hB : IsFunctionallyClosed B) :
    IsFunctionallyClosed (A ∩ B) := by
  obtain ⟨f, hf, rfl⟩ := hA
  obtain ⟨g, hg, rfl⟩ := hB
  exact ⟨avgI f g, continuous_avgI hf hg, (preimage_zero_avgI_eq_inter f g).symm⟩

/-- Engelking 1.5.D.functionally-closed-union-intersection. The union of finitely many functionally
closed sets is functionally closed. -/
theorem isFunctionallyClosed_biUnion_finset {ι : Type v} (s : Finset ι) (A : ι → Set X)
    (hA : ∀ i ∈ s, IsFunctionallyClosed (A i)) :
    IsFunctionallyClosed (⋃ i ∈ s, A i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, Set.iUnion_false, Set.iUnion_empty]
    exact ⟨fun _ => 1, continuous_const, by ext x; simp⟩
  | insert a s ha ih =>
    rw [Finset.set_biUnion_insert]
    exact isFunctionallyClosed_union (hA a (Finset.mem_insert_self a s))
      (ih fun i hi => hA i (Finset.mem_insert_of_mem hi))

/-- Engelking 1.5.D.functionally-closed-union-intersection. The intersection of finitely many
functionally closed sets is functionally closed. -/
theorem isFunctionallyClosed_biInter_finset {ι : Type v} (s : Finset ι) (A : ι → Set X)
    (hA : ∀ i ∈ s, IsFunctionallyClosed (A i)) :
    IsFunctionallyClosed (⋂ i ∈ s, A i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, Set.iInter_false, Set.iInter_univ]
    exact ⟨fun _ => 0, continuous_const, by ext x; simp⟩
  | insert a s ha ih =>
    rw [Finset.set_biInter_insert]
    exact isFunctionallyClosed_inter (hA a (Finset.mem_insert_self a s))
      (ih fun i hi => hA i (Finset.mem_insert_of_mem hi))

end Engelking

end I1_5_D_functionally_closed_union_intersection

section I1_5_D_functionally_closed_via_R

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.5.D.functionally-closed-via-R. The real line is perfectly normal. -/
theorem isPerfectlyNormal_real : IsPerfectlyNormal ℝ := by
  -- `ℝ` is metrizable, hence perfectly normal (and `T₁`).
  exact isPerfectlyNormal_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 1.5.D.functionally-closed-via-R. A subset of a space is functionally closed exactly
when it is the inverse image, under some continuous real-valued function, of a closed subset of ℝ. -/
theorem isFunctionallyClosed_iff_exists_continuous_real_preimage_closed
    {X : Type u} [TopologicalSpace X] {A : Set X} :
    IsFunctionallyClosed A ↔
      ∃ f : X → ℝ, Continuous f ∧ ∃ C : Set ℝ, IsClosed C ∧ A = f ⁻¹' C := by
  constructor
  · intro hA
    -- Take the real-valued zero function `g` and the closed set `{0}`.
    obtain ⟨g, hg, hAg⟩ := isFunctionallyClosed_iff_exists_real.1 hA
    exact ⟨g, hg, {0}, isClosed_singleton, hAg⟩
  · rintro ⟨f, hf, C, hC, rfl⟩
    -- Since `ℝ` is perfectly normal, `C` is a closed `G_δ`, so by Corollary 1.5.12 it is the
    -- zero set of a continuous function `h : ℝ → I`; then `h ∘ f` works for `f⁻¹ C`.
    obtain ⟨hR, hG⟩ := isPerfectlyNormal_real
    obtain ⟨h, hh, hCh⟩ :=
      (isClosed_and_isGδ_iff_exists_continuous_preimage_zero hR C).1 ⟨hC, hG C hC⟩
    refine ⟨h ∘ f, hh.comp hf, ?_⟩
    rw [hCh, Set.preimage_comp]

/-- Engelking 1.5.D.functionally-closed-via-R. A subset of a space is functionally open exactly
when it is the inverse image, under some continuous real-valued function, of an open subset of ℝ. -/
theorem isFunctionallyOpen_iff_exists_continuous_real_preimage_open
    {X : Type u} [TopologicalSpace X] {A : Set X} :
    IsFunctionallyOpen A ↔
      ∃ f : X → ℝ, Continuous f ∧ ∃ C : Set ℝ, IsOpen C ∧ A = f ⁻¹' C := by
  unfold IsFunctionallyOpen
  rw [isFunctionallyClosed_iff_exists_continuous_real_preimage_closed]
  constructor
  · rintro ⟨f, hf, C, hC, hAc⟩
    refine ⟨f, hf, Cᶜ, hC.isOpen_compl, ?_⟩
    rw [← compl_compl A, hAc, Set.preimage_compl]
  · rintro ⟨f, hf, C, hC, hA⟩
    refine ⟨f, hf, Cᶜ, hC.isClosed_compl, ?_⟩
    rw [hA, Set.preimage_compl]

end Engelking

end I1_5_D_functionally_closed_via_R

section I1_5_D_functionally_open_base

open Set Topology
namespace Engelking

universe u

/-- Functionally open sets are open: the complement of such a set is the zero set of a continuous
map to `I`, hence closed. -/
private theorem isOpen_of_isFunctionallyOpen_I1_5_D_functionally_open_base {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsFunctionallyOpen U) : IsOpen U := by
  unfold IsFunctionallyOpen IsFunctionallyClosed at hU
  obtain ⟨g, hg, hUc⟩ := hU
  have h : IsClosed Uᶜ := by
    rw [hUc]
    exact isClosed_singleton.preimage hg
  simpa using h.isOpen_compl

/-- Engelking 1.5.D.functionally-open-base. For a `T₁`-space, being completely regular (Tychonoff)
is equivalent to the functionally open sets forming a base. -/
theorem isTychonoff_iff_isBase_isFunctionallyOpen {X : Type u} [TopologicalSpace X]
    (hX : T1Space X) :
    IsTychonoff X ↔ IsBase {U : Set X | IsFunctionallyOpen U} := by
  constructor
  · -- Given a point `x` in an open `V`, separate `x` from the closed set `Vᶜ` by `f`; then
    -- the complement of `{f = 1}` is a functionally open set between `x` and `V`.
    intro hT
    rw [isBase_iff_forall_isNbhd]
    refine ⟨fun U hU => isOpen_of_isFunctionallyOpen_I1_5_D_functionally_open_base hU, fun x V hV => ?_⟩
    obtain ⟨f, hf, hf0, hf1⟩ := hT.2 x Vᶜ (isClosed_compl_iff.2 hV.1) (fun h => h hV.2)
    have hg : Continuous (fun y => unitInterval.symm (f y)) :=
      unitInterval.continuous_symm.comp hf
    refine ⟨(fun y => unitInterval.symm (f y)) ⁻¹' {0}ᶜ, ?_, ?_, ?_⟩
    · show IsFunctionallyClosed _
      exact ⟨fun y => unitInterval.symm (f y), hg, by rw [← Set.preimage_compl, compl_compl]⟩
    · show unitInterval.symm (f x) ≠ 0
      rw [hf0, unitInterval.symm_zero]
      exact one_ne_zero
    · intro y hy
      by_contra hyV
      apply hy
      show unitInterval.symm (f y) = 0
      rw [hf1 y hyV, unitInterval.symm_one]
  · intro hB
    refine ⟨hX, fun x F hF hxF => ?_⟩
    obtain ⟨U, hU, hxU, hUF⟩ :=
      (isBase_iff_forall_isNbhd.1 hB).2 x Fᶜ ⟨hF.isOpen_compl, hxF⟩
    have hU' : IsFunctionallyOpen U := hU
    unfold IsFunctionallyOpen IsFunctionallyClosed at hU'
    obtain ⟨h, hh, hUc⟩ := hU'
    -- `h` vanishes exactly on the complement of `U`
    have hx0 : h x ≠ 0 := by
      intro h0
      have : x ∈ Uᶜ := by
        rw [hUc]
        exact h0
      exact this hxU
    have hF0 : ∀ y ∈ F, h y = 0 := by
      intro y hy
      have : y ∈ Uᶜ := fun hyU => hUF hyU hy
      rw [hUc] at this
      exact this
    have hc : (0 : ℝ) < (h x : ℝ) :=
      lt_of_le_of_ne (h x).2.1 (fun h0 => hx0 (Subtype.ext (by simpa using h0.symm)))
    have key : ∀ y, 0 ≤ 1 - min ((h y : ℝ) / (h x : ℝ)) 1 ∧ 1 - min ((h y : ℝ) / (h x : ℝ)) 1 ≤ 1 :=
      fun y => ⟨by linarith [min_le_right ((h y : ℝ) / (h x : ℝ)) 1],
        by linarith [le_min (div_nonneg (h y).2.1 hc.le) zero_le_one]⟩
    have hc1 : Continuous fun y => (h y : ℝ) := continuous_subtypeVal.comp hh
    have hc2 : Continuous fun y => 1 - min ((h y : ℝ) / (h x : ℝ)) 1 :=
      continuous_const.sub ((hc1.div_const _).min continuous_const)
    refine ⟨fun y => ⟨1 - min ((h y : ℝ) / (h x : ℝ)) 1, key y⟩,
      Continuous.subtype_mk hc2 _, ?_, ?_⟩
    · apply Subtype.ext
      show 1 - min ((h x : ℝ) / (h x : ℝ)) 1 = 0
      rw [div_self hc.ne', min_self, sub_self]
    · intro y hy
      apply Subtype.ext
      show 1 - min ((h y : ℝ) / (h x : ℝ)) 1 = 1
      simp [hF0 y hy]

end Engelking

end I1_5_D_functionally_open_base

section I1_5_D_functionally_open_properties

open Set Topology
namespace Engelking

universe u

/-- Functionally open sets are open: the complement of such a set is the zero set of a continuous
map to `I`, hence closed. -/
theorem isOpen_of_isFunctionallyOpen {X : Type u} [TopologicalSpace X] (A : Set X)
    (h : IsFunctionallyOpen A) :
    IsOpen A := by
  -- The complement of `A` is the zero set of some `f`, hence closed, so `A` is open.
  obtain ⟨f, hf, hA⟩ : IsFunctionallyClosed Aᶜ := h
  have hAeq : A = (f ⁻¹' {0})ᶜ := by rw [← hA, compl_compl]
  rw [hAeq]
  exact (isClosed_singleton.preimage hf).isOpen_compl

/-- Engelking 1.5.D.functionally-open-properties. A countable union of functionally open sets
is functionally open. -/
theorem isFunctionallyOpen_iUnion {X : Type u} [TopologicalSpace X] {ι : Type*} [Countable ι]
    (A : ι → Set X) (h : ∀ i, IsFunctionallyOpen (A i)) :
    IsFunctionallyOpen (⋃ i, A i) := by
  -- The complement of the union is the intersection of the complements, which is functionally
  -- closed by the countable-intersection result (after indexing by `ℕ`).
  show IsFunctionallyClosed (⋃ i, A i)ᶜ
  rw [compl_iUnion]
  have hc : ∀ i, IsFunctionallyClosed (A i)ᶜ := h
  rcases isEmpty_or_nonempty ι with hι | hι
  · rw [iInter_of_empty]
    exact ⟨fun _ => 0, continuous_const, by ext; simp⟩
  · obtain ⟨s, hs⟩ := exists_surjective_nat ι
    have key : (⋂ i, (A i)ᶜ) = ⋂ n, (A (s n))ᶜ :=
      (Function.Surjective.iInter_comp hs (fun i => (A i)ᶜ)).symm
    rw [key]
    exact isFunctionallyClosed_iInter_nat X (fun n => (A (s n))ᶜ) (fun n => hc (s n))

/-- Engelking 1.5.D.functionally-open-properties. A finite intersection of functionally open sets
is functionally open. -/
theorem isFunctionallyOpen_biInter_finset {X : Type u} [TopologicalSpace X] {ι : Type*}
    (s : Finset ι) (A : ι → Set X) (h : ∀ i ∈ s, IsFunctionallyOpen (A i)) :
    IsFunctionallyOpen (⋂ i ∈ s, A i) := by
  -- Same argument as for the union, using De Morgan and the finite-union result.
  show IsFunctionallyClosed (⋂ i ∈ s, A i)ᶜ
  rw [compl_iInter₂]
  exact isFunctionallyClosed_biUnion_finset s (fun i => (A i)ᶜ) (fun i hi => h i hi)

/-- Engelking 1.5.D.functionally-open-properties. A closed-and-open set is functionally closed. -/
theorem isFunctionallyClosed_of_isClopen {X : Type u} [TopologicalSpace X] (A : Set X)
    (h : IsClopen A) :
    IsFunctionallyClosed A := by
  -- `f` is `0` on `A` and `1` off `A`; it is continuous because the frontier of a clopen set
  -- is empty.
  classical
  have hfr : ∀ a ∈ frontier A, (fun _ : X => (0 : unitInterval)) a = (fun _ => (1 : unitInterval)) a := by
    intro a ha
    exfalso
    simp [_root_.isClopen_iff_frontier_eq_empty.mp h] at ha
  refine ⟨A.piecewise (fun _ => 0) (fun _ => 1),
    Continuous.piecewise hfr continuous_const continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ A <;> simp [Set.piecewise, hx]

/-- Engelking 1.5.D.functionally-open-properties. A closed-and-open set is functionally open. -/
theorem isFunctionallyOpen_of_isClopen {X : Type u} [TopologicalSpace X] (A : Set X)
    (h : IsClopen A) :
    IsFunctionallyOpen A := by
  -- The complement of a clopen set is clopen, so the previous result applies to it.
  exact isFunctionallyClosed_of_isClopen Aᶜ h.compl

/-- Engelking 1.5.D.functionally-open-properties. The inverse image of a functionally closed set
under a continuous map is functionally closed. -/
theorem isFunctionallyClosed_preimage {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) (A : Set Y) (h : IsFunctionallyClosed A) :
    IsFunctionallyClosed (f ⁻¹' A) := by
  -- Compose the defining map with `f`.
  obtain ⟨g, hg, rfl⟩ := h
  exact ⟨g ∘ f, hg.comp hf, rfl⟩

/-- Engelking 1.5.D.functionally-open-properties. The inverse image of a functionally open set
under a continuous map is functionally open. -/
theorem isFunctionallyOpen_preimage {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) (A : Set Y) (h : IsFunctionallyOpen A) :
    IsFunctionallyOpen (f ⁻¹' A) := by
  -- Pull back the complement, using that preimages commute with complements.
  have h' : IsFunctionallyClosed Aᶜ := h
  have hpre := isFunctionallyClosed_preimage f hf Aᶜ h'
  show IsFunctionallyClosed (f ⁻¹' A)ᶜ
  rw [← Set.preimage_compl]
  exact hpre

end Engelking

end I1_5_D_functionally_open_properties

section I1_5_D_hausdorff_not_closed_open_invariant

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.hausdorff-not-closed-open-invariant (cited from Alster's example, via
Chaber [1972]; not proved here). The class of Hausdorff spaces is not invariant under
closed-and-open mappings: there is a Hausdorff space mapped onto a non-Hausdorff space by a
closed-and-open mapping. -/
def Cited.exists_hausdorff_closedAndOpen_surjection_onto_non_hausdorff : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    T2Space X ∧ ¬ T2Space Y ∧ Function.Surjective f ∧ IsClosedAndOpenMapping f

end Engelking

end I1_5_D_hausdorff_not_closed_open_invariant

section I1_5_D_inclusions

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.inclusions. Every `T₁`-space is a `T₀`-space. -/
theorem t0Space_of_t1Space (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X := by
  -- `T₁` already gives `T₀`: a `T₁` point is separated from each other point by an open set,
  -- which is the `T₀` condition.
  exact inferInstance

/-- Engelking 1.5.D.inclusions. Every `T₂`-space (Hausdorff space) is a `T₁`-space. -/
theorem t1Space_of_t2Space (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X := by
  -- Distinct points are separated by disjoint open sets, in particular by an open set missing
  -- one of them.
  exact inferInstance

/-- Engelking 1.5.D.inclusions. Every regular space (`T₃` in the book's sense, which includes
`T₁`) is a Hausdorff space. -/
theorem t2Space_of_isRegularSpace (X : Type u) [TopologicalSpace X]
    (h : IsRegularSpace X) :
    T2Space X := by
  -- Unfold the book's `T₃` into `T₁` plus regularity, and use that a regular `T₀` space is `T₂`.
  have h3 : T3Space X := isRegularSpace_iff_t3Space.1 h
  exact inferInstance

/-- Engelking 1.5.D.inclusions. Every normal space (`T₄` in the book's sense, which includes
`T₁`) is a regular space (`T₃` in the book's sense). -/
theorem isRegularSpace_of_isNormalSpace (X : Type u) [TopologicalSpace X]
    (h : IsNormalSpace X) :
    IsRegularSpace X := by
  -- Normality plus `T₁` gives `T₄`, and `T₄` in Mathlib includes regularity (`T₃`) once `T₁`
  -- is available, so we pass through the glossary bridge to `IsRegularSpace`.
  have h4 : T4Space X := isNormalSpace_iff_t4Space.1 h
  exact isRegularSpace_iff_t3Space.2 inferInstance

end Engelking

end I1_5_D_inclusions

section I1_5_D_lemma_converse

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.lemma-converse. Converse of Lemma 1.5.15: in a normal `T₁`-space, for every
closed `F` and open `W ⊇ F` there is a sequence of open sets whose union contains `F` and whose
closures lie in `W`. -/
theorem exists_seq_open_closure_subset_of_isNormalSpace
    {X : Type u} [TopologicalSpace X] [T1Space X] (hX : IsNormalSpace X)
    (F W : Set X) (hF : IsClosed F) (hW : IsOpen W) (hFW : F ⊆ W) :
    ∃ W' : ℕ → Set X, (∀ n, IsOpen (W' n)) ∧ F ⊆ ⋃ n, W' n ∧ ∀ n, closure (W' n) ⊆ W := by
  -- Normality gives one open set between `F` and `W`; the constant sequence then works.
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨U, hU, hFU, hUW⟩ := normal_exists_closure_subset hF hW hFW
  exact ⟨fun _ => U, fun _ => hU, fun x hx => Set.mem_iUnion.2 ⟨0, hFU hx⟩, fun _ => hUW⟩

end Engelking

end I1_5_D_lemma_converse

section I1_5_D_locally_finite_point_finite

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.locally-finite-point-finite.
Every locally finite cover (of a space by an indexed family) is point-finite. -/
theorem pointFinite_of_isCover_of_locallyFiniteFamily (X : Type u) [TopologicalSpace X]
    (S : Type u) (A : S → Set X) (_hcov : IsCover A) (hlf : LocallyFiniteFamily A) :
    PointFinite A := by
  -- a neighbourhood of `x` meeting only finitely many `A s` also contains `x` in only those
  intro x
  obtain ⟨U, ⟨_, hxU⟩, hfin⟩ := hlf x
  exact hfin.subset fun s hs => ⟨x, hxU, hs⟩

/-- Engelking 1.5.D.locally-finite-point-finite (local construction for the example).
The index `none` gives the whole interval `I`. The index `some j` (with `j ≥ 0`) gives the open
interval `(1/(j+2), 1/(j+1))` in `I`. This is the book's family of intervals `(1/(i+1), 1/i)`,
`i = 1, 2, …`, re-indexed by `i = j + 1`. -/
-- LOCAL DEF
def exampleIntervalFamily : Option ℕ → Set unitInterval
  | none => univ
  | some j => {x | 1 / ((j : ℝ) + 2) < (x : ℝ) ∧ (x : ℝ) < 1 / ((j : ℝ) + 1)}

/-- Two of the intervals `(1/(j+2), 1/(j+1))` with `j < k` are disjoint. -/
private lemma exampleInterval_disjoint {j k : ℕ} {t : ℝ} (hjk : j < k)
    (hj : 1 / ((j : ℝ) + 2) < t ∧ t < 1 / ((j : ℝ) + 1))
    (hk : 1 / ((k : ℝ) + 2) < t ∧ t < 1 / ((k : ℝ) + 1)) : False := by
  have h0 : j + 1 ≤ k := Nat.succ_le_of_lt hjk
  have h1 : (j : ℝ) + 1 ≤ k := by exact_mod_cast h0
  have h2 : 1 / ((k : ℝ) + 1) ≤ 1 / ((j : ℝ) + 2) :=
    one_div_le_one_div_of_le (by positivity) (by linarith)
  linarith [hj.1, hk.2]

/-- Engelking 1.5.D.locally-finite-point-finite.
The family of the example (the interval `I` together with the intervals `(1/(i+1), 1/i)`) is an
open cover of `I`. -/
theorem isOpenCover_exampleIntervalFamily : IsOpenCover exampleIntervalFamily := by
  refine ⟨?_, ?_⟩
  · -- the member `none` is all of `I`
    refine isCover_iff_forall_exists.2 fun x => ⟨none, ?_⟩
    simp [exampleIntervalFamily]
  · intro s
    cases s with
    | none => exact isOpen_univ
    | some j => exact isOpen_Ioo.preimage continuous_subtypeVal

/-- Engelking 1.5.D.locally-finite-point-finite.
The family of the example is point-finite: each point of `I` lies in `I` and in at most one of the
intervals. -/
theorem pointFinite_exampleIntervalFamily : PointFinite exampleIntervalFamily := by
  intro x
  have hsub : {j : ℕ | x ∈ exampleIntervalFamily (some j)}.Subsingleton := by
    intro j hj k hk
    have hj' : 1 / ((j : ℝ) + 2) < (x : ℝ) ∧ (x : ℝ) < 1 / ((j : ℝ) + 1) := hj
    have hk' : 1 / ((k : ℝ) + 2) < (x : ℝ) ∧ (x : ℝ) < 1 / ((k : ℝ) + 1) := hk
    rcases lt_trichotomy j k with h | h | h
    · exact (exampleInterval_disjoint h hj' hk').elim
    · exact h
    · exact (exampleInterval_disjoint h hk' hj').elim
  refine ((hsub.finite.image some).insert none).subset ?_
  rintro (_ | j) hj
  · exact mem_insert _ _
  · exact mem_insert_of_mem _ ⟨j, hj, rfl⟩

/-- Engelking 1.5.D.locally-finite-point-finite.
The family of the example is not locally finite: every neighbourhood of the point `0` meets
infinitely many of the intervals. -/
theorem not_locallyFiniteFamily_exampleIntervalFamily :
    ¬ LocallyFiniteFamily exampleIntervalFamily := by
  intro h
  obtain ⟨U, ⟨hUo, h0U⟩, hfin⟩ := h 0
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hUo
  have h0V : (0 : ℝ) ∈ V := h0U
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV 0 h0V
  -- only finitely many intervals meet the neighbourhood, so they all have index below some `N`
  have hTfin : {j : ℕ | (Subtype.val ⁻¹' V ∩ exampleIntervalFamily (some j)).Nonempty}.Finite :=
    Set.Finite.preimage (fun a _ b _ hab => Option.some_injective _ hab) hfin
  obtain ⟨N, hN⟩ := hTfin.bddAbove
  -- pick an index `m > N` whose interval lies within `ε` of `0`
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨m, hmN, hmε⟩ : ∃ m : ℕ, N < m ∧ 1 / ((m : ℝ) + 1) < ε :=
    ⟨n + N + 1, by omega, lt_of_le_of_lt
      (one_div_le_one_div_of_le (by positivity) (by
        push_cast
        have := (Nat.cast_nonneg (α := ℝ) N)
        linarith)) hn⟩
  -- a point of the interval with index `m`, lying in `U`
  have hlo : 1 / ((m : ℝ) + 2) < 1 / ((m : ℝ) + 1) :=
    one_div_lt_one_div_of_lt (by positivity) (by linarith)
  have hle1 : 1 / ((m : ℝ) + 1) ≤ 1 := by
    rw [div_le_one (by positivity)]
    linarith [(Nat.cast_nonneg (α := ℝ) m)]
  obtain ⟨y, hyval⟩ : ∃ y : unitInterval,
      (y : ℝ) = (1 / ((m : ℝ) + 2) + 1 / ((m : ℝ) + 1)) / 2 :=
    ⟨⟨(1 / ((m : ℝ) + 2) + 1 / ((m : ℝ) + 1)) / 2, ⟨by positivity, by linarith⟩⟩, rfl⟩
  have hyI : y ∈ exampleIntervalFamily (some m) := by
    show 1 / ((m : ℝ) + 2) < (y : ℝ) ∧ (y : ℝ) < 1 / ((m : ℝ) + 1)
    rw [hyval]
    constructor <;> linarith
  have hy0 : (0 : ℝ) ≤ (y : ℝ) := y.2.1
  have hyV : (y : ℝ) ∈ V := by
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg hy0, hyval]
    have : (1 / ((m : ℝ) + 2) + 1 / ((m : ℝ) + 1)) / 2 < 1 / ((m : ℝ) + 1) := by linarith
    linarith
  have hmem : m ∈ {j : ℕ | (Subtype.val ⁻¹' V ∩ exampleIntervalFamily (some j)).Nonempty} :=
    ⟨y, hyV, hyI⟩
  have := hN hmem
  omega

end Engelking

end I1_5_D_locally_finite_point_finite

section I1_5_D_normal_De_Morgan

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.normal-De-Morgan. For a `T₁`-space, normality is equivalent to the following
covering property: whenever two open sets cover the space, there are two closed sets, each inside
the corresponding open set, that also cover the space. -/
theorem isNormalSpace_iff_closed_cover_of_open_cover {X : Type u} [TopologicalSpace X] [T1Space X] :
    IsNormalSpace X ↔
      ∀ U V : Set X, IsOpen U → IsOpen V → U ∪ V = univ →
        ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ⊆ U ∧ B ⊆ V ∧ A ∪ B = univ := by
  constructor
  · intro hN U V hU hV hcov
    obtain ⟨-, hsep⟩ := hN
    -- The complements of `U` and `V` are disjoint closed sets, since `U ∪ V = X`.
    have hd : Uᶜ ∩ Vᶜ = ∅ := by
      rw [← compl_union, hcov, compl_univ]
    obtain ⟨G, H, hG, hH, hUG, hVH, hGH⟩ := hsep Uᶜ Vᶜ hU.isClosed_compl hV.isClosed_compl hd
    -- Their complements `Gᶜ ⊆ U` and `Hᶜ ⊆ V` are closed and still cover `X`, as `G ∩ H = ∅`.
    refine ⟨Gᶜ, Hᶜ, hG.isClosed_compl, hH.isClosed_compl, ?_, ?_, ?_⟩
    · intro x hx
      by_contra hxU
      exact hx (hUG hxU)
    · intro x hx
      by_contra hxV
      exact hx (hVH hxV)
    · rw [eq_univ_iff_forall]
      intro x
      by_contra h
      simp only [mem_union, mem_compl_iff, not_or, not_not] at h
      have hx : x ∈ G ∩ H := ⟨h.1, h.2⟩
      rw [hGH] at hx
      exact hx
  · intro h
    refine ⟨inferInstance, ?_⟩
    intro A' B' hA' hB' hd
    -- The complements of two disjoint closed sets form a cover by open sets.
    have hcov : A'ᶜ ∪ B'ᶜ = univ := by
      rw [← compl_inter, hd, compl_empty]
    obtain ⟨A, B, hA, hB, hAU, hBV, hAB⟩ :=
      h A'ᶜ B'ᶜ hA'.isOpen_compl hB'.isOpen_compl hcov
    -- The complements of the closed cover `A ∪ B = X` give the required disjoint open sets.
    refine ⟨Aᶜ, Bᶜ, hA.isOpen_compl, hB.isOpen_compl, ?_, ?_, ?_⟩
    · intro x hx
      exact fun hxA => hAU hxA hx
    · intro x hx
      exact fun hxB => hBV hxB hx
    · rw [← compl_union, hAB, compl_univ]

end Engelking

end I1_5_D_normal_De_Morgan

section I1_5_D_normal_characterization

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.normal-characterization. For a `T₁`-space, normality is equivalent to the
following: whenever a closed set `F` lies in an open set `V`, there is an open `U` with `F ⊆ U`
and `closure U ⊆ V`. -/
theorem isNormalSpace_iff_exists_open_closure_subset {X : Type u} [TopologicalSpace X] [T1Space X] :
    IsNormalSpace X ↔
      ∀ F V : Set X, IsClosed F → IsOpen V → F ⊆ V →
        ∃ U : Set X, IsOpen U ∧ F ⊆ U ∧ closure U ⊆ V := by
  unfold IsNormalSpace
  constructor
  · -- Normality gives `U ⊇ F` and `W ⊇ Vᶜ` with `U ∩ W = ∅`; then `closure U ⊆ Wᶜ ⊆ V`.
    rintro ⟨-, h⟩ F V hF hV hFV
    have hd : Disjoint F Vᶜ := Set.disjoint_left.2 fun x hxF hxV => hxV (hFV hxF)
    obtain ⟨U, W, hU, hW, hFU, hVW, hUW⟩ :=
      h F Vᶜ hF hV.isClosed_compl (disjoint_iff_inter_eq_empty.1 hd)
    refine ⟨U, hU, hFU, ?_⟩
    have hUW' : U ⊆ Wᶜ := fun x hxU hxW =>
      (Set.disjoint_left.1 (disjoint_iff_inter_eq_empty.2 hUW)) hxU hxW
    exact (closure_minimal hUW' hW.isClosed_compl).trans
      (fun x hx => by_contra fun hxV => hx (hVW hxV))
  · -- Given the closure property, the two disjoint closed sets `A`, `B` are separated by
    -- `U ⊇ A` and `(closure U)ᶜ ⊇ B`.
    intro h
    refine ⟨‹T1Space X›, fun A B hA hB hd => ?_⟩
    have hd' : Disjoint A B := disjoint_iff_inter_eq_empty.2 hd
    obtain ⟨U, hU, hAU, hcl⟩ :=
      h A Bᶜ hA hB.isOpen_compl fun x hxA => Set.disjoint_left.1 hd' hxA
    refine ⟨U, (closure U)ᶜ, hU, isClosed_closure.isOpen_compl, hAU,
      fun x hxB hxc => hcl hxc hxB, ?_⟩
    exact disjoint_iff_inter_eq_empty.1 (Set.disjoint_left.2 fun x hxU hxc => hxc (subset_closure hxU))

end Engelking

end I1_5_D_normal_characterization

section I1_5_D_normal_first_countable_not_perfect

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.normal-first-countable-not-perfect (cited from Example 3.1.26, not proved
here). There is a normal space in which every one-point set is a `G_δ`-set, and which is not
perfectly normal. -/
def Cited.exists_normal_pointGδ_not_perfectlyNormal : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X),
    IsNormalSpace X ∧ (∀ x : X, IsGδ ({x} : Set X)) ∧ ¬ IsPerfectlyNormal X

/-- Engelking 1.5.D.normal-first-countable-not-perfect (cited from Example 3.1.26, not proved
here; the strengthening noted in the parenthesis of the remark). There is a normal first-countable
space which is not perfectly normal. -/
def Cited.exists_normal_firstCountable_not_perfectlyNormal : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X),
    IsNormalSpace X ∧ FirstCountable X ∧ ¬ IsPerfectlyNormal X

end Engelking

end I1_5_D_normal_first_countable_not_perfect

section I1_5_D_perfectly_normal_discrete_countable

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.perfectly-normal-discrete-countable. Every discrete space `D(m)` (here, any
type carrying the discrete topology `⊥`) is perfectly normal. -/
theorem discreteSpace_isPerfectlyNormal (X : Type u) : @IsPerfectlyNormal X ⊥ := by
  -- Every set is open for the discrete topology, so every set is clopen; this gives `T₁`,
  -- normality (take `U = A`, `V = B`) and `G_δ`-ness of closed sets (they are open).
  let _ : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  refine ⟨⟨inferInstance, fun A B _ _ hAB => ⟨A, B, isOpen_discrete A, isOpen_discrete B,
    subset_rfl, subset_rfl, hAB⟩⟩, fun F _ => (isOpen_discrete F).isGδ⟩

/-- Engelking 1.5.D.perfectly-normal-discrete-countable. Every countable normal space is perfectly
normal. -/
theorem countable_normal_isPerfectlyNormal (X : Type u) [TopologicalSpace X] [Countable X]
    (hX : IsNormalSpace X) : IsPerfectlyNormal X := by
  -- In a countable `T₁` space every subset `S` is a countable set, so `Sᶜ` is `G_δ`; applied to
  -- the complement of a closed set this makes every closed set `G_δ`.
  have : T1Space X := hX.1
  refine ⟨hX, fun F _ => ?_⟩
  have h := (Set.to_countable Fᶜ).isGδ_compl
  rwa [compl_compl] at h

end Engelking

end I1_5_D_perfectly_normal_discrete_countable

section I1_5_D_perfectly_normal_open_Fsigma

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.perfectly-normal-open-Fsigma. For a normal space `X`, being perfectly normal
is equivalent to every open subset of `X` being an `F_σ`-set. -/
theorem isPerfectlyNormal_iff_forall_isOpen_isFsigma (X : Type u) [TopologicalSpace X]
    (hX : IsNormalSpace X) :
    IsPerfectlyNormal X ↔ ∀ U : Set X, IsOpen U → IsFsigma U := by
  -- A set is `F_σ` exactly when its complement is `G_δ`, so "closed sets are `G_δ`" and
  -- "open sets are `F_σ`" are the same condition, related by complementation.
  constructor
  · intro h U hU
    exact isFsigma_iff_isGδ_compl.2 ((h.2) Uᶜ hU.isClosed_compl)
  · intro h
    refine ⟨hX, fun F hF => ?_⟩
    exact isGδ_iff_isFsigma_compl.2 (h Fᶜ hF.isOpen_compl)

end Engelking

end I1_5_D_perfectly_normal_open_Fsigma

section I1_5_D_separation_not_continuous_invariant

open Set Topology
namespace Engelking

universe u

/-- A two-point type carrying the discrete topology. A fresh name is used so that instance search
does not pick up the topology that `ULift Bool` already has. -/
private def D2 : Type u := ULift.{u} Bool

/-- A two-point type carrying the indiscrete topology (the one with only `∅` and the whole space
open). -/
private def I2_I1_5_D_separation_not_continuous_invariant : Type u := ULift.{u} Bool

private local instance : TopologicalSpace D2 := ⊥

private local instance : TopologicalSpace I2_I1_5_D_separation_not_continuous_invariant := ⊤

private local instance : DiscreteTopology D2 := ⟨rfl⟩

/-- The two distinct points of `I2`. -/
private def p₁_I1_5_D_separation_not_continuous_invariant : I2_I1_5_D_separation_not_continuous_invariant := ULift.up true

/-- The two distinct points of `I2`. -/
private def p₀ : I2_I1_5_D_separation_not_continuous_invariant := ULift.up false

private theorem p₁_ne_p₀ : p₁_I1_5_D_separation_not_continuous_invariant ≠ p₀ := fun h => Bool.noConfusion (congrArg ULift.down h)

/-- A discrete space is regular in the book's sense. -/
private theorem discrete_isRegular (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    IsRegularSpace X := by
  unfold IsRegularSpace
  refine ⟨inferInstance, fun x F _ hx => ⟨{x}, F, isOpen_discrete _, isOpen_discrete _,
    rfl, subset_rfl, ?_⟩⟩
  exact Set.singleton_inter_eq_empty.2 hx

/-- A discrete space is Tychonoff in the book's sense. -/
private theorem discrete_isTychonoff (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    IsTychonoff X := by
  unfold IsTychonoff
  refine ⟨inferInstance, fun x F _ hx => ?_⟩
  classical
  refine ⟨fun z => if z ∈ F then (1 : unitInterval) else 0, _root_.continuous_of_discreteTopology,
    by simp [hx], fun y hy => by simp [hy]⟩

/-- A discrete space is normal in the book's sense. -/
private theorem discrete_isNormal (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    IsNormalSpace X := by
  unfold IsNormalSpace
  exact ⟨inferInstance, fun A B _ _ hAB =>
    ⟨A, B, isOpen_discrete _, isOpen_discrete _, subset_rfl, subset_rfl, hAB⟩⟩

/-- A discrete space is perfectly normal in the book's sense. -/
private theorem discrete_isPerfectlyNormal (X : Type u) [TopologicalSpace X]
    [DiscreteTopology X] : IsPerfectlyNormal X := by
  unfold IsPerfectlyNormal
  exact ⟨discrete_isNormal X, fun F _ => (isOpen_discrete F).isGδ⟩

/-- The book's regular, Tychonoff, normal and perfectly normal axioms each include `T₁`. -/
private theorem t1_of_isRegular {X : Type u} [TopologicalSpace X] (h : IsRegularSpace X) :
    T1Space X := (isRegularSpace_iff.1 h).1

private theorem t1_of_isTychonoff {X : Type u} [TopologicalSpace X] (h : IsTychonoff X) :
    T1Space X := (isTychonoff_iff.1 h).1

private theorem t1_of_isNormal {X : Type u} [TopologicalSpace X] (h : IsNormalSpace X) :
    T1Space X := (isNormalSpace_iff.1 h).1

private theorem t1_of_isPerfectlyNormal {X : Type u} [TopologicalSpace X]
    (h : IsPerfectlyNormal X) : T1Space X := t1_of_isNormal h.1

/-- The indiscrete two-point space is not `T₀`: the two points lie in the same open sets. -/
private theorem not_t0_I2 : ¬ T0Space I2_I1_5_D_separation_not_continuous_invariant := by
  intro h
  obtain ⟨U, hU, hxy⟩ := t0Space_iff_exists_open_exactly_one.1 h p₁_I1_5_D_separation_not_continuous_invariant p₀ p₁_ne_p₀
  rcases (isOpen_top_iff U).1 hU with h1 | h1 <;> subst h1 <;> simp_all

/-- The indiscrete two-point space is not `T₁` (its singletons are not closed). -/
private theorem not_t1_I2 : ¬ T1Space I2_I1_5_D_separation_not_continuous_invariant := by
  intro h
  have hc : IsClosed ({p₁_I1_5_D_separation_not_continuous_invariant} : Set I2_I1_5_D_separation_not_continuous_invariant) := isClosed_singleton
  have ho : IsOpen ({p₁_I1_5_D_separation_not_continuous_invariant} : Set I2_I1_5_D_separation_not_continuous_invariant)ᶜ := hc.isOpen_compl
  rcases (isOpen_top_iff _).1 ho with h1 | h1
  · have hmem : p₀ ∈ ({p₁_I1_5_D_separation_not_continuous_invariant} : Set I2_I1_5_D_separation_not_continuous_invariant)ᶜ := fun hh => p₁_ne_p₀ hh.symm
    rw [h1] at hmem
    exact hmem
  · have hmem : p₁_I1_5_D_separation_not_continuous_invariant ∈ ({p₁_I1_5_D_separation_not_continuous_invariant} : Set I2_I1_5_D_separation_not_continuous_invariant)ᶜ := by rw [h1]; trivial
    exact hmem rfl

/-- Engelking 1.5.D.separation-not-continuous-invariant.
Every topological space is the image of a discrete space under a continuous surjection.
The witness is the underlying type with the discrete topology, mapped by the identity. -/
theorem exists_discrete_continuous_surjection (Y : Type u) [TopologicalSpace Y] :
    ∃ (X : Type u) (_ : TopologicalSpace X), DiscreteTopology X ∧
      ∃ f : X → Y, Continuous f ∧ Function.Surjective f := by
  refine ⟨Y, ⊥, ?_, id, @Continuous.mk Y Y ⊥ _ id (fun _ _ => trivial), Function.surjective_id⟩
  exact @DiscreteTopology.mk Y ⊥ rfl

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₀` is not invariant under continuous surjections: some `T₀` space has a continuous
surjective image which is not `T₀`. -/
theorem t0Space_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      T0Space X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧ ¬ T0Space Y := by
  exact ⟨D2, I2_I1_5_D_separation_not_continuous_invariant, inferInstance, inferInstance, inferInstance, id, _root_.continuous_of_discreteTopology,
    Function.surjective_id, not_t0_I2⟩

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₁` is not invariant under continuous surjections: some `T₁` space has a continuous
surjective image which is not `T₁`. -/
theorem t1Space_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      T1Space X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧ ¬ T1Space Y := by
  exact ⟨D2, I2_I1_5_D_separation_not_continuous_invariant, inferInstance, inferInstance, inferInstance, id, _root_.continuous_of_discreteTopology,
    Function.surjective_id, not_t1_I2⟩

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₂` is not invariant under continuous surjections: some Hausdorff space has a
continuous surjective image which is not `T₂`. -/
theorem t2Space_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      T2Space X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧ ¬ T2Space Y := by
  exact ⟨D2, I2_I1_5_D_separation_not_continuous_invariant, inferInstance, inferInstance, inferInstance, id, _root_.continuous_of_discreteTopology,
    Function.surjective_id, fun h => not_t1_I2 (by have := h; exact inferInstance)⟩

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₃` (book-regular) is not invariant under continuous surjections: some regular space
has a continuous surjective image which is not regular. -/
theorem isRegularSpace_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsRegularSpace X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧
        ¬ IsRegularSpace Y := by
  exact ⟨D2, I2_I1_5_D_separation_not_continuous_invariant, inferInstance, inferInstance, discrete_isRegular D2, id,
    _root_.continuous_of_discreteTopology, Function.surjective_id, fun h => not_t1_I2 (t1_of_isRegular h)⟩

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₃½` (book-Tychonoff) is not invariant under continuous surjections: some Tychonoff
space has a continuous surjective image which is not Tychonoff. -/
theorem isTychonoff_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsTychonoff X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧
        ¬ IsTychonoff Y := by
  exact ⟨D2, I2_I1_5_D_separation_not_continuous_invariant, inferInstance, inferInstance, discrete_isTychonoff D2, id,
    _root_.continuous_of_discreteTopology, Function.surjective_id,
    fun h => not_t1_I2 (t1_of_isTychonoff h)⟩

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₄` (book-normal) is not invariant under continuous surjections: some normal space
has a continuous surjective image which is not normal. -/
theorem isNormalSpace_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsNormalSpace X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧
        ¬ IsNormalSpace Y := by
  exact ⟨D2, I2_I1_5_D_separation_not_continuous_invariant, inferInstance, inferInstance, discrete_isNormal D2, id,
    _root_.continuous_of_discreteTopology, Function.surjective_id, fun h => not_t1_I2 (t1_of_isNormal h)⟩

/-- Engelking 1.5.D.separation-not-continuous-invariant.
The axiom `T₆` (book-perfectly-normal) is not invariant under continuous surjections: some
perfectly normal space has a continuous surjective image which is not perfectly normal. -/
theorem isPerfectlyNormal_not_continuous_invariant :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsPerfectlyNormal X ∧ ∃ f : X → Y, Continuous f ∧ Function.Surjective f ∧
        ¬ IsPerfectlyNormal Y := by
  exact ⟨D2, I2_I1_5_D_separation_not_continuous_invariant, inferInstance, inferInstance, discrete_isPerfectlyNormal D2, id,
    _root_.continuous_of_discreteTopology, Function.surjective_id,
    fun h => not_t1_I2 (t1_of_isPerfectlyNormal h)⟩

end Engelking

end I1_5_D_separation_not_continuous_invariant

section I1_5_D_sorgenfrey_normal

open Set Topology
namespace Engelking

universe u

/-- The underlying real number of a point of the Sorgenfrey line (the two types are the same set).
Using this function keeps the order relations elaborated on `ℝ`. -/
private def ofS_I1_5_D_sorgenfrey_normal (x : SorgenfreyLine) : ℝ := x

/-- The half-open interval `[p, q[` of the Sorgenfrey line, with `q` rational. -/
private def ivl (p : ℝ) (q : ℚ) : Set SorgenfreyLine := {z | p ≤ ofS_I1_5_D_sorgenfrey_normal z ∧ ofS_I1_5_D_sorgenfrey_normal z < q}

/-- The basic open sets `[p, q[` (with `q` rational) of the Sorgenfrey line are open. -/
private theorem isOpen_ivl (p : ℝ) (q : ℚ) (h : p < q) : IsOpen (ivl p q) := by
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{Set.Ico p q}, Set.singleton_subset_iff.2 ⟨p, q, h, rfl⟩, ?_⟩
  rw [Set.sUnion_singleton]
  rfl

/-- If `p` lies outside a closed set `C`, some interval `[p, q[` with `q` rational misses `C`. -/
private theorem exists_Ico_disjoint_of_not_mem (C : Set SorgenfreyLine) (hC : IsClosed C)
    (p : SorgenfreyLine) (hp : p ∉ C) :
    ∃ q : ℚ, ofS_I1_5_D_sorgenfrey_normal p < q ∧ ∀ z : SorgenfreyLine, ofS_I1_5_D_sorgenfrey_normal p ≤ ofS_I1_5_D_sorgenfrey_normal z → ofS_I1_5_D_sorgenfrey_normal z < q → z ∉ C := by
  have hO : IsOpen Cᶜ := hC.isOpen_compl
  rw [isOpen_sorgenfreyLine_iff] at hO
  obtain ⟨S, hS, hcov⟩ := hO
  have hpU : ofS_I1_5_D_sorgenfrey_normal p ∈ ⋃₀ S := by
    rw [← hcov]
    exact hp
  obtain ⟨I, hI, hpI⟩ := Set.mem_sUnion.1 hpU
  obtain ⟨x, q, _, rfl⟩ := hS hI
  refine ⟨q, hpI.2, ?_⟩
  intro z hpz hzq hzC
  have hzI : ofS_I1_5_D_sorgenfrey_normal z ∈ Set.Ico x q := ⟨hpI.1.trans hpz, hzq⟩
  have hzU : ofS_I1_5_D_sorgenfrey_normal z ∈ ⋃₀ S := Set.mem_sUnion.2 ⟨_, hI, hzI⟩
  rw [← hcov] at hzU
  exact hzU hzC

/-- The Sorgenfrey line is `T₁`: every singleton is closed. -/
private theorem sorgenfrey_t1_I1_5_D_sorgenfrey_normal : T1Space SorgenfreyLine := by
  refine ⟨fun x => ?_⟩
  rw [← isOpen_compl_iff]
  refine isOpen_iff_forall_mem_open.2 fun y hy => ?_
  have hy' : ofS_I1_5_D_sorgenfrey_normal y ≠ ofS_I1_5_D_sorgenfrey_normal x := hy
  rcases lt_or_gt_of_ne hy' with h | h
  · obtain ⟨q, hyq, hqx⟩ := exists_rat_btwn h
    refine ⟨ivl (ofS_I1_5_D_sorgenfrey_normal y) q, fun z hz hzx => ?_,
      isOpen_ivl _ _ hyq, ⟨le_rfl, hyq⟩⟩
    have e : ofS_I1_5_D_sorgenfrey_normal z = ofS_I1_5_D_sorgenfrey_normal x := hzx
    have h1 : ofS_I1_5_D_sorgenfrey_normal z < (q : ℝ) := hz.2
    linarith
  · obtain ⟨q, hyq⟩ := exists_rat_gt (ofS_I1_5_D_sorgenfrey_normal y)
    refine ⟨ivl (ofS_I1_5_D_sorgenfrey_normal y) q, fun z hz hzx => ?_,
      isOpen_ivl _ _ hyq, ⟨le_rfl, hyq⟩⟩
    have e : ofS_I1_5_D_sorgenfrey_normal z = ofS_I1_5_D_sorgenfrey_normal x := hzx
    have h1 : ofS_I1_5_D_sorgenfrey_normal y ≤ ofS_I1_5_D_sorgenfrey_normal z := hz.1
    linarith

/-- Engelking 1.5.D.sorgenfrey-normal. The Sorgenfrey line is a normal space in the book's sense
(`T₁` together with the separation of disjoint closed sets by disjoint open sets). -/
theorem sorgenfreyLine_isNormalSpace : IsNormalSpace SorgenfreyLine := by
  refine ⟨sorgenfrey_t1_I1_5_D_sorgenfrey_normal, fun A B hA hB hAB => ?_⟩
  -- For each point of `A` choose a half-open interval `[a, q_a[` missing `B`, and symmetrically.
  have hA' : ∀ a ∈ A, ∃ q : ℚ, ofS_I1_5_D_sorgenfrey_normal a < q ∧
      ∀ z : SorgenfreyLine, ofS_I1_5_D_sorgenfrey_normal a ≤ ofS_I1_5_D_sorgenfrey_normal z → ofS_I1_5_D_sorgenfrey_normal z < q → z ∉ B := by
    intro a ha
    refine exists_Ico_disjoint_of_not_mem B hB a fun hb => ?_
    have : a ∈ A ∩ B := ⟨ha, hb⟩
    rw [hAB] at this
    exact this
  have hB' : ∀ b ∈ B, ∃ q : ℚ, ofS_I1_5_D_sorgenfrey_normal b < q ∧
      ∀ z : SorgenfreyLine, ofS_I1_5_D_sorgenfrey_normal b ≤ ofS_I1_5_D_sorgenfrey_normal z → ofS_I1_5_D_sorgenfrey_normal z < q → z ∉ A := by
    intro b hb
    refine exists_Ico_disjoint_of_not_mem A hA b fun ha => ?_
    have : b ∈ A ∩ B := ⟨ha, hb⟩
    rw [hAB] at this
    exact this
  choose! qA hqA using hA'
  choose! qB hqB using hB'
  -- `U` and `V` are the unions of these intervals.
  refine ⟨⋃ a ∈ A, ivl (ofS_I1_5_D_sorgenfrey_normal a) (qA a),
    ⋃ b ∈ B, ivl (ofS_I1_5_D_sorgenfrey_normal b) (qB b),
    isOpen_biUnion fun a ha => isOpen_ivl _ _ (hqA a ha).1,
    isOpen_biUnion fun b hb => isOpen_ivl _ _ (hqB b hb).1, ?_, ?_, ?_⟩
  · intro a ha
    simp only [Set.mem_iUnion₂]
    exact ⟨a, ha, le_rfl, (hqA a ha).1⟩
  · intro b hb
    simp only [Set.mem_iUnion₂]
    exact ⟨b, hb, le_rfl, (hqB b hb).1⟩
  · rw [Set.eq_empty_iff_forall_notMem]
    intro z hz
    obtain ⟨hzU, hzV⟩ := hz
    simp only [Set.mem_iUnion₂] at hzU hzV
    obtain ⟨a, ha, haz⟩ := hzU
    obtain ⟨b, hb, hbz⟩ := hzV
    have haz1 : ofS_I1_5_D_sorgenfrey_normal a ≤ ofS_I1_5_D_sorgenfrey_normal z := haz.1
    have haz2 : ofS_I1_5_D_sorgenfrey_normal z < (qA a : ℝ) := haz.2
    have hbz1 : ofS_I1_5_D_sorgenfrey_normal b ≤ ofS_I1_5_D_sorgenfrey_normal z := hbz.1
    have hbz2 : ofS_I1_5_D_sorgenfrey_normal z < (qB b : ℝ) := hbz.2
    rcases le_total (ofS_I1_5_D_sorgenfrey_normal a) (ofS_I1_5_D_sorgenfrey_normal b) with hab | hba
    · -- `b` lies in the interval `[a, q_a[`, which misses `B`
      exact (hqA a ha).2 b hab (hbz1.trans_lt haz2) hb
    · -- `a` lies in the interval `[b, q_b[`, which misses `A`
      exact (hqB b hb).2 a hba (haz1.trans_lt hbz2) ha

end Engelking

end I1_5_D_sorgenfrey_normal

section I1_5_D_sorgenfrey_perfectly_normal

open Set Topology
namespace Engelking

universe u

/-! ### Auxiliary facts about the Sorgenfrey line

Points of `SorgenfreyLine` are real numbers; we work with `Set ℝ` and transport to the Sorgenfrey
topology by defeq. The strategy follows the book: every open set `U` of the Sorgenfrey line is a
countable union of intervals `[p, q[` (`q` rational) contained in `U`; these intervals are clopen,
so the complement of a closed set is a countable union of closed sets, i.e. the closed set is a
`G_δ`. -/

/-- The intervals `[p, q[` with `q` rational are open in the Sorgenfrey line. -/
private theorem isOpen_Ico_sorgenfrey' (p : ℝ) (q : ℚ) (h : p < q) :
    IsOpen (X := SorgenfreyLine) ((Set.Ico p q : Set ℝ) : Set SorgenfreyLine) := by
  refine (isOpen_sorgenfreyLine_iff _).2 ⟨{Set.Ico p q}, Set.singleton_subset_iff.2 ⟨p, q, h, rfl⟩, ?_⟩
  exact (Set.sUnion_singleton _).symm

/-- The intervals `[a, r[` with `r` rational are closed in the Sorgenfrey line: the complement is
a union of intervals `[y, q[` with `q` rational. -/
private def ofS_I1_5_D_sorgenfrey_perfectly_normal (x : SorgenfreyLine) : ℝ := x

private theorem isClosed_Ico_sorgenfrey (a : ℝ) (r : ℚ) :
    IsClosed (X := SorgenfreyLine) ((Set.Ico a (r : ℝ) : Set ℝ) : Set SorgenfreyLine) := by
  refine isOpen_compl_iff.1 (isOpen_iff_forall_mem_open.2 fun y hy => ?_)
  have hy' : ¬ (a ≤ ofS_I1_5_D_sorgenfrey_perfectly_normal y ∧ ofS_I1_5_D_sorgenfrey_perfectly_normal y < (r : ℝ)) := hy
  by_cases hya : ofS_I1_5_D_sorgenfrey_perfectly_normal y < a
  · obtain ⟨q, hyq, hqa⟩ := exists_rat_btwn hya
    refine ⟨((Set.Ico (ofS_I1_5_D_sorgenfrey_perfectly_normal y) (q : ℝ) : Set ℝ) : Set SorgenfreyLine), fun z hz hzI => ?_,
      isOpen_Ico_sorgenfrey' _ _ hyq, ⟨le_rfl, hyq⟩⟩
    have hz1 : ofS_I1_5_D_sorgenfrey_perfectly_normal z < q := hz.2
    have hz2 : a ≤ ofS_I1_5_D_sorgenfrey_perfectly_normal z := hzI.1
    linarith
  · have hya' : a ≤ ofS_I1_5_D_sorgenfrey_perfectly_normal y := not_lt.1 hya
    obtain ⟨q, hyq⟩ := exists_rat_gt (ofS_I1_5_D_sorgenfrey_perfectly_normal y)
    refine ⟨((Set.Ico (ofS_I1_5_D_sorgenfrey_perfectly_normal y) (q : ℝ) : Set ℝ) : Set SorgenfreyLine), fun z hz hzI => ?_,
      isOpen_Ico_sorgenfrey' _ _ hyq, ⟨le_rfl, hyq⟩⟩
    have hz1 : ofS_I1_5_D_sorgenfrey_perfectly_normal y ≤ ofS_I1_5_D_sorgenfrey_perfectly_normal z := hz.1
    have hz2 : ofS_I1_5_D_sorgenfrey_perfectly_normal z < (r : ℝ) := hzI.2
    have hr : (r : ℝ) ≤ ofS_I1_5_D_sorgenfrey_perfectly_normal y := by
      by_contra hc
      exact hy' ⟨hya', lt_of_not_ge hc⟩
    linarith

/-- If `U` is open in the Sorgenfrey line and `y ∈ U`, then `[y, q[ ⊆ U` for some rational `q > y`. -/
private theorem exists_rat_Ico_subset_of_isOpen (U : Set SorgenfreyLine) (hU : IsOpen U)
    (y : ℝ) (hy : y ∈ (U : Set ℝ)) : ∃ q : ℚ, y < q ∧ Set.Ico y q ⊆ (U : Set ℝ) := by
  rw [isOpen_sorgenfreyLine_iff] at hU
  obtain ⟨A, hA, hUA⟩ := hU
  have hy2 : y ∈ ⋃₀ A := by
    rw [← hUA]
    exact hy
  obtain ⟨I, hI, hyI⟩ := Set.mem_sUnion.1 hy2
  obtain ⟨x, q, _, rfl⟩ := hA hI
  refine ⟨q, hyI.2, fun z hz => ?_⟩
  have hzI : z ∈ (⋃₀ A : Set ℝ) := Set.mem_sUnion.2 ⟨_, hI, ⟨hyI.1.trans hz.1, hz.2⟩⟩
  exact (congrArg (fun s : Set ℝ => z ∈ s) hUA).mpr hzI

/-- Covering lemma. Let `W ⊆ ℝ` be such that each `y ∈ W` has a rational `q > y` with
`[y, q[ ⊆ W`. Then `W` is the union of a countable family `S` of intervals `[p.1, p.2[` contained
in `W`, where `p.2` is rational and `p.1` is either rational or lies in
`A = W \ interior W`. -/
private theorem exists_countable_Ico_cover (W : Set ℝ)
    (hW : ∀ y ∈ W, ∃ q : ℚ, y < q ∧ Set.Ico y q ⊆ W) :
    ∃ S : Set (ℝ × ℚ), S.Countable ∧ W = ⋃ p ∈ S, Set.Ico p.1 p.2 ∧
      ∀ p ∈ S, Set.Ico p.1 p.2 ⊆ W := by
  -- the set `A` of points of `W` which are not interior points of `W` (in `ℝ`)
  set A : Set ℝ := {a | a ∈ W ∧ a ∉ interior W} with hAdef
  -- for `a ∈ W`, rationals `a < Q a < R a` with `[a, R a[ ⊆ W`
  have hQR : ∀ a ∈ W, ∃ q r : ℚ, a < q ∧ (q : ℝ) < r ∧ Set.Ico a r ⊆ W := by
    intro a ha
    obtain ⟨r, har, hsub⟩ := hW a ha
    obtain ⟨q, haq, hqr⟩ := exists_rat_btwn har
    exact ⟨q, r, haq, hqr, hsub⟩
  choose! Q R hQR using hQR
  -- if `a < b` are in `W` and `Q a = Q b`, then `b` is an interior point of `W`
  have key : ∀ a ∈ W, ∀ b ∈ W, a < b → (Q a : ℝ) = (Q b : ℝ) → b ∈ interior W := by
    intro a ha b hb hlt heq
    have hbQ : b < (Q b : ℝ) := (hQR b hb).1
    have hQa : (Q a : ℝ) < (R a : ℝ) := (hQR a ha).2.1
    have hbR : b < (R a : ℝ) := by linarith
    have hsubI : Set.Ioo a (R a) ⊆ interior W :=
      interior_maximal (fun x hx => (hQR a ha).2.2 ⟨hx.1.le, hx.2⟩) isOpen_Ioo
    exact hsubI ⟨hlt, hbR⟩
  -- `Q` is injective on `A`, hence `A` is countable
  have hinj : Set.InjOn Q A := by
    intro a ha b hb hab
    rcases lt_trichotomy a b with h | h | h
    · exact absurd (key a ha.1 b hb.1 h (by rw [hab])) hb.2
    · exact h
    · exact absurd (key b hb.1 a ha.1 h (by rw [hab])) ha.2
  have hAc : A.Countable :=
    Set.MapsTo.countable_of_injOn (Set.mapsTo_univ _ _) hinj Set.countable_univ
  -- the index set
  set S : Set (ℝ × ℚ) := {p | Set.Ico p.1 p.2 ⊆ W ∧ (p.1 ∈ A ∨ ∃ q : ℚ, p.1 = (q : ℝ))} with hSdef
  refine ⟨S, ?_, ?_, fun p hp => hp.1⟩
  · have hsub : S ⊆ (A ∪ Set.range (Rat.cast : ℚ → ℝ)) ×ˢ (Set.univ : Set ℚ) := by
      intro p hp
      refine ⟨?_, Set.mem_univ _⟩
      rcases hp.2 with h | ⟨q, hq⟩
      · exact Or.inl h
      · exact Or.inr ⟨q, hq.symm⟩
    exact Set.Countable.mono hsub ((hAc.union (Set.countable_range _)).prod Set.countable_univ)
  · ext y
    constructor
    · intro hy
      by_cases hyi : y ∈ interior W
      · rw [mem_interior_iff_mem_nhds, mem_nhds_iff_exists_Ioo_subset] at hyi
        obtain ⟨l, u, hyLU, hLU⟩ := hyi
        obtain ⟨q1, hl1, hq1y⟩ := exists_rat_btwn hyLU.1
        obtain ⟨q2, hyq2, hq2u⟩ := exists_rat_btwn hyLU.2
        have hsub : Set.Ico (q1 : ℝ) q2 ⊆ W := fun x hx =>
          hLU ⟨hl1.trans_le hx.1, hx.2.trans hq2u⟩
        refine Set.mem_iUnion₂.2 ⟨((q1 : ℝ), q2), ⟨hsub, Or.inr ⟨q1, rfl⟩⟩, ?_⟩
        exact ⟨hq1y.le, hyq2⟩
      · refine Set.mem_iUnion₂.2 ⟨(y, R y), ⟨(hQR y hy).2.2, Or.inl ⟨hy, hyi⟩⟩, ?_⟩
        exact ⟨le_rfl, (hQR y hy).1.trans (hQR y hy).2.1⟩
    · intro hy
      obtain ⟨p, hp, hyp⟩ := Set.mem_iUnion₂.1 hy
      exact hp.1 hyp

/-- Engelking 1.5.D.sorgenfrey-perfectly-normal. The Sorgenfrey line is perfectly normal, that is,
it is normal and every closed set is a `G_δ`-set. -/
theorem sorgenfreyLine_isPerfectlyNormal : IsPerfectlyNormal SorgenfreyLine := by
  refine ⟨sorgenfreyLine_isNormalSpace, fun C hC => ?_⟩
  -- the complement of `C`, as a set of reals, is a countable union of intervals `[p.1, p.2[`
  obtain ⟨S, hSc, hSeq, hSsub⟩ := exists_countable_Ico_cover {y : ℝ | (y : SorgenfreyLine) ∉ C}
    (fun y hy => exists_rat_Ico_subset_of_isOpen Cᶜ hC.isOpen_compl y hy)
  refine ⟨(fun p : ℝ × ℚ => (((Set.Ico p.1 (p.2 : ℝ) : Set ℝ) : Set SorgenfreyLine))ᶜ) '' S,
    ?_, ?_, ?_⟩
  · rintro _ ⟨p, _, rfl⟩
    exact (isClosed_Ico_sorgenfrey p.1 p.2).isOpen_compl
  · exact hSc.image _
  · ext y
    constructor
    · intro hyC t ht
      obtain ⟨p, hp, rfl⟩ := ht
      exact fun hyI => hSsub p hp hyI hyC
    · intro hyI
      by_contra hyC
      have hyW : (y : ℝ) ∈ {y : ℝ | (y : SorgenfreyLine) ∉ C} := hyC
      rw [hSeq] at hyW
      obtain ⟨p, hp, hyp⟩ := Set.mem_iUnion₂.1 hyW
      exact hyI _ ⟨p, hp, rfl⟩ hyp

end Engelking

end I1_5_D_sorgenfrey_perfectly_normal

section I1_5_D_urysohn_converse

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.urysohn-converse. Urysohn's lemma (cited as 1.5.11): in a normal space,
any two disjoint closed sets are completely separated. -/
theorem completelySeparated_of_isNormalSpace_disjoint_closed
    (X : Type u) [TopologicalSpace X] (hX : IsNormalSpace X)
    (A B : Set X) (hA : IsClosed A) (hB : IsClosed B) (hAB : A ∩ B = ∅) :
    CompletelySeparated A B :=
  -- Urysohn's lemma (1.5.11) gives the separating map directly; `CompletelySeparated` unfolds to it.
  exists_separates_of_isNormalSpace X hX A B hA hB hAB

/-- Engelking 1.5.D.urysohn-converse. Converse to Urysohn's lemma: in a `T₁` space, if every
pair of disjoint closed sets is completely separated, then the space is normal. -/
theorem isNormalSpace_of_disjoint_closed_completelySeparated
    (X : Type u) [TopologicalSpace X] [T1Space X]
    (h : ∀ A B : Set X, IsClosed A → IsClosed B → A ∩ B = ∅ → CompletelySeparated A B) :
    IsNormalSpace X := by
  -- `T₁` is assumed; the separation property follows from the hypothesis by cutting the
  -- separating map `f` at height `1/2`: `{f < 1/2}` and `{f > 1/2}` are open and separate `A`, `B`.
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  obtain ⟨f, hf, hfA, hfB⟩ := h A B hA hB hAB
  have hc : Continuous fun x => (f x : ℝ) := hf.subtypeVal
  refine ⟨{x | (f x : ℝ) < 1 / 2}, {x | 1 / 2 < (f x : ℝ)},
    isOpen_lt hc continuous_const, isOpen_lt continuous_const hc,
    fun x hx => ?_, fun x hx => ?_, ?_⟩
  · simp [hfA x hx]
  · norm_num [hfB x hx]
  · rw [Set.eq_empty_iff_forall_notMem]
    intro x hx
    exact lt_asymm (show (f x : ℝ) < 1 / 2 from hx.1) (show 1 / 2 < (f x : ℝ) from hx.2)

end Engelking

end I1_5_D_urysohn_converse

section I1_6_1

open Set Topology
namespace Engelking

universe u v w

variable {X : Type u} [TopologicalSpace X]

/-- Index set for the third part of 1.6.1: pairs `(σ, U)` with `U` a neighbourhood of the
cluster point `x` and `x_σ ∈ U`, ordered by `(σ₁, U₁) ≤ (σ₂, U₂)` iff `σ₁ ≤ σ₂` and `U₂ ⊆ U₁`. -/
def ClusterIndex (S : Net.{u, v} X) (x : X) : Type (max u v) :=
  {p : S.Idx × Set X // IsNbhd x p.2 ∧ S.pt p.1 ∈ p.2}

instance (S : Net.{u, v} X) (x : X) : Preorder (ClusterIndex S x) where
  le a b := a.1.1 ≤ b.1.1 ∧ b.1.2 ⊆ a.1.2
  le_refl a := ⟨le_refl _, subset_rfl⟩
  le_trans a b c h₁ h₂ := by
    obtain ⟨p₁, q₁⟩ := h₁
    obtain ⟨p₂, q₂⟩ := h₂
    exact ⟨p₁.trans p₂, q₂.trans q₁⟩

/-- The index set of the third part of 1.6.1 is directed, because a cluster point meets every
neighbourhood frequently. -/
theorem clusterIndex_directed (S : Net.{u, v} X) {x : X} (hc : S.IsCluster x) :
    IsDirected (ClusterIndex S x) (· ≤ ·) := by
  refine ⟨fun a b => ?_⟩
  obtain ⟨σ₀, h1, h2⟩ := exists_ge_ge a.1.1 b.1.1
  have hUn : IsNbhd x (a.1.2 ∩ b.1.2) :=
    ⟨a.2.1.1.inter b.2.1.1, ⟨a.2.1.2, b.2.1.2⟩⟩
  obtain ⟨σ, hσ₀, hσU⟩ := hc _ hUn σ₀
  refine ⟨⟨(σ, a.1.2 ∩ b.1.2), hUn, hσU⟩, ?_, ?_⟩
  · exact (show a.1.1 ≤ σ ∧ a.1.2 ∩ b.1.2 ⊆ a.1.2 from
      ⟨h1.trans hσ₀, inter_subset_left⟩)
  · exact (show b.1.1 ≤ σ ∧ a.1.2 ∩ b.1.2 ⊆ b.1.2 from
      ⟨h2.trans hσ₀, inter_subset_right⟩)

/-- The index set of the third part of 1.6.1 is non-empty, since a cluster point exists
(the whole space is a neighbourhood of `x`). -/
theorem clusterIndex_nonempty (S : Net.{u, v} X) {x : X} (hc : S.IsCluster x) :
    Nonempty (ClusterIndex S x) := by
  obtain ⟨σ₀⟩ := S.nonempty
  obtain ⟨σ, -, hσ⟩ := hc univ ⟨isOpen_univ, mem_univ x⟩ σ₀
  exact ⟨⟨(σ, univ), ⟨isOpen_univ, mem_univ x⟩, hσ⟩⟩

/-- The net of the third part of 1.6.1: indexed by pairs `(σ, U)`, with value `x_σ`. -/
def clusterNet (S : Net.{u, v} X) (x : X) (hc : S.IsCluster x) : Net.{u, max u v} X where
  Idx := ClusterIndex S x
  directed := clusterIndex_directed S hc
  nonempty := clusterIndex_nonempty S hc
  pt := fun a => S.pt a.1.1

/-- Engelking 1.6.1. A cluster point of a net `S'` that is finer than a net `S` is a cluster
point of `S`. -/
theorem Net.isCluster_of_isFiner_of_isCluster {S' : Net.{u, w} X} {S : Net.{u, v} X}
    (hf : S'.IsFiner S) {x : X} (hc : S'.IsCluster x) : S.IsCluster x := by
  obtain ⟨φ, hFN1, hFN2⟩ := hf
  intro U hU σ₀
  obtain ⟨σ₀', hσ₀'⟩ := hFN1 σ₀
  obtain ⟨σ'', h1, h2⟩ := hc U hU σ₀'
  refine ⟨φ σ'', hσ₀' σ'' h1, ?_⟩
  rw [hFN2]
  exact h2

/-- Engelking 1.6.1. A limit of a net `S` is a limit of every net `S'` finer than `S`. -/
theorem Net.isLimit_of_isFiner_of_isLimit {S' : Net.{u, w} X} {S : Net.{u, v} X}
    (hf : S'.IsFiner S) {x : X} (hl : S.IsLimit x) : S'.IsLimit x := by
  obtain ⟨φ, hFN1, hFN2⟩ := hf
  intro U hU
  obtain ⟨σ₀, hσ₀⟩ := hl U hU
  obtain ⟨σ₀', hσ₀'⟩ := hFN1 σ₀
  refine ⟨σ₀', fun σ' h => ?_⟩
  rw [← hFN2]
  exact hσ₀ _ (hσ₀' σ' h)

/-- Engelking 1.6.1. A cluster point of a net `S` is a limit of some net `S'` finer than `S`.
The finer net can be taken on pairs consisting of an index of `S` and a neighbourhood of
the cluster point that contains the corresponding value. -/
theorem Net.exists_isFiner_isLimit_of_isCluster {S : Net.{u, v} X} {x : X}
    (hc : S.IsCluster x) : ∃ S' : Net.{u, max u v} X, S'.IsFiner S ∧ S'.IsLimit x := by
  refine ⟨clusterNet S x hc, ⟨fun a => a.1.1, ?_, fun a => rfl⟩, ?_⟩
  · intro σ₀
    obtain ⟨σ, hσ, -⟩ := hc univ ⟨isOpen_univ, mem_univ x⟩ σ₀
    refine ⟨⟨(σ, univ), ⟨isOpen_univ, mem_univ x⟩, mem_univ _⟩, fun σ' h => ?_⟩
    have h' : σ ≤ σ'.1.1 := h.1
    exact hσ.trans h'
  · intro U hU
    obtain ⟨σ₀⟩ := S.nonempty
    obtain ⟨σ, -, hσ⟩ := hc U hU σ₀
    refine ⟨⟨(σ, U), hU, hσ⟩, fun σ' h => ?_⟩
    have h2 : σ'.1.2 ⊆ U := h.2
    exact h2 σ'.2.2

end Engelking

end I1_6_1

section I1_6_10

open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.6.10. If `𝓖` is a filter-base in `X` and `f : X → Y`, then the family
`f(𝓖) = {f(A) : A ∈ 𝓖}` is again a filter-base, now in `Y`. -/
theorem isEFilterBase_image_of_isEFilterBase {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) {G : Set (Set X)}
    (hG : IsEFilterBase G) : IsEFilterBase ((Set.image f) '' G) := by
  -- Images of the members of a filter-base form a filter-base: the inclusion
  -- `A₃ ⊆ A₁ ∩ A₂` in `X` gives `f(A₃) ⊆ f(A₁) ∩ f(A₂)` in `Y`.
  have hG' : IsFilterBaseIn univ G := hG
  show IsFilterBaseIn univ _
  refine ⟨fun _ _ => mem_univ _, ?_, ?_, ?_⟩
  · obtain ⟨A, hA⟩ := hG'.nonempty
    exact ⟨_, A, hA, rfl⟩
  · intro h
    obtain ⟨A, hA, hfA⟩ := h
    apply hG'.empty_notMem
    rw [image_eq_empty.1 hfA] at hA
    exact hA
  · rintro _ ⟨B₁, hB₁, rfl⟩ _ ⟨B₂, hB₂, rfl⟩
    obtain ⟨B₃, hB₃, hB₃s⟩ := hG'.fb B₁ hB₁ B₂ hB₂
    exact ⟨_, ⟨B₃, hB₃, rfl⟩,
      subset_inter (image_mono (hB₃s.trans inter_subset_left))
        (image_mono (hB₃s.trans inter_subset_right))⟩

/-- Engelking 1.6.10. A mapping `f : X → Y` is continuous if and only if for every filter-base
`𝓖` in `X` the image of the limit set of `𝓖` lies in the limit set of the filter-base `f(𝓖)`. -/
theorem continuous_iff_image_baseLim_subset {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) :
    Continuous f ↔
      ∀ G : Set (Set X), IsEFilterBase G → f '' baseLim G ⊆ baseLim ((Set.image f) '' G) := by
  constructor
  · -- Continuity: preimages of neighbourhoods of `f x` are neighbourhoods of `x`.
    intro hf G _
    rintro _ ⟨x, hx, rfl⟩
    have hx' : IsBaseLimit G x := hx
    refine isBaseLimit_iff.2 fun V hV => ?_
    -- `f⁻¹(V)` is a neighbourhood of `x`, so it contains some member of `G`.
    obtain ⟨B, hB, hBs⟩ := isBaseLimit_iff.1 hx' (f ⁻¹' V) ⟨hf.isOpen_preimage V hV.1, hV.2⟩
    exact ⟨f '' B, ⟨B, hB, rfl⟩, image_subset_iff.2 hBs⟩
  · intro H
    rw [continuous_iff_continuousAt]
    intro x
    refine tendsto_nhds.2 fun V hV hfx => ?_
    -- The neighbourhood filter of `x` is a filter-base converging to `x`.
    have hG : IsEFilterBase {U | IsNbhd x U} := by
      refine ⟨fun _ _ => mem_univ _, ⟨univ, isOpen_univ, mem_univ x⟩, ?_, ?_⟩
      · intro h
        exact (show IsNbhd x ∅ from h).2
      · rintro U₁ ⟨h₁o, h₁x⟩ U₂ ⟨h₂o, h₂x⟩
        exact ⟨U₁ ∩ U₂, ⟨h₁o.inter h₂o, h₁x, h₂x⟩, subset_rfl⟩
    have hxG : IsBaseLimit {U | IsNbhd x U} x :=
      isBaseLimit_iff.2 fun U hU => ⟨U, hU, subset_rfl⟩
    have hfx' : IsBaseLimit (Set.image f '' {U | IsNbhd x U}) (f x) :=
      H _ hG ⟨x, hxG, rfl⟩
    obtain ⟨B', ⟨B, hB, rfl⟩, hsub⟩ := isBaseLimit_iff.1 hfx' V ⟨hV, hfx⟩
    have hBx : IsNbhd x B := hB
    filter_upwards [hBx.mem_nhds] with y hy using hsub (mem_image_of_mem f hy)

end Engelking

end I1_6_10

section I1_6_11

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.11. A topological space is Hausdorff if and only if every filter in it has at
most one limit. The right-hand side uses `filterLim F`, the set of limits of the filter `F`. -/
theorem t2Space_iff_filter_limit_subsingleton {X : Type u} [TopologicalSpace X] :
    T2Space X ↔ ∀ F : Set (Set X), IsEFilter F → (filterLim F).Subsingleton := by
  constructor
  · -- Hausdorff: two distinct limits would be separated by disjoint open sets, which both lie
    -- in the filter, so their intersection, the empty set, would too.
    intro hT2 F hF x hx y hy
    by_contra hxy
    obtain ⟨u, v, hu, hv, hxu, hyv, hd⟩ := t2_separation hxy
    have hx' : IsFilterLimit F x := hx
    have hy' : IsFilterLimit F y := hy
    have hUu : u ∈ F := hx' u ⟨hu, hxu⟩
    have hVv : v ∈ F := hy' v ⟨hv, hyv⟩
    apply hF.empty_notMem
    have h0 : u ∩ v = ∅ := disjoint_iff_inter_eq_empty.1 hd
    rw [← h0]
    exact hF.inter_mem u hUu v hVv
  · -- Conversely, if two points x ≠ y had non-disjoint neighbourhood filters, the filter
    -- `𝓝 x ⊓ 𝓝 y` would be proper and both x and y would be limits of it.
    intro h
    rw [t2Space_iff_disjoint_nhds]
    intro x y hxy
    by_contra hne
    have hne' : (𝓝 x ⊓ 𝓝 y) ≠ ⊥ := fun h0 => hne (disjoint_iff.2 h0)
    have : (𝓝 x ⊓ 𝓝 y).NeBot := Filter.neBot_iff.2 hne'
    have hF := isEFilter_setOf_mem (𝓝 x ⊓ 𝓝 y)
    have memInf : ∀ U : Set X, U ∈ 𝓝 x → U ∈ 𝓝 x ⊓ 𝓝 y := fun U hU =>
      Filter.mem_inf_iff.2 ⟨U, hU, univ, Filter.univ_mem, by simp⟩
    have memInf' : ∀ U : Set X, U ∈ 𝓝 y → U ∈ 𝓝 x ⊓ 𝓝 y := fun U hU =>
      Filter.mem_inf_iff.2 ⟨univ, Filter.univ_mem, U, hU, by simp⟩
    have hxL : x ∈ filterLim {A | A ∈ 𝓝 x ⊓ 𝓝 y} := by
      show IsFilterLimit _ x
      intro U hU
      exact memInf U hU.mem_nhds
    have hyL : y ∈ filterLim {A | A ∈ 𝓝 x ⊓ 𝓝 y} := by
      show IsFilterLimit _ y
      intro U hU
      exact memInf' U hU.mem_nhds
    exact hxy (h {A | A ∈ 𝓝 x ⊓ 𝓝 y} hF hxL hyL)

end Engelking

end I1_6_11

section I1_6_12

open Set Topology
namespace Engelking

universe u v w

/-- Engelking 1.6.12. For a net `S` in a topological space `X`, the family `𝓕(S)` of sets that
eventually contain every point of the net is a filter in `X`. -/
theorem Net.isEFilter_filterOf {X : Type u} [TopologicalSpace X] (S : Net.{u, v} X) :
    IsEFilter S.filterOf := by
  -- Members of `𝓕(S)` are the sets eventually containing the net. `univ` is one, the
  -- empty set is not, and two members are intersected using a common upper bound
  -- of the two tails (the index set is directed). Supersets are trivially members.
  have key : ∀ A : Set X, A ∈ S.filterOf ↔ ∃ σ₀ : S.Idx, ∀ σ : S.Idx, σ₀ ≤ σ → S.pt σ ∈ A :=
    fun A => Iff.rfl
  refine ⟨fun _ _ => mem_univ _, ⟨univ, (key univ).2 ⟨Classical.arbitrary S.Idx, fun _ _ => mem_univ _⟩⟩, ?_, ?_, ?_⟩
  · intro hempty
    obtain ⟨σ₀, h⟩ := (key ∅).1 hempty
    exact (notMem_empty _ (h σ₀ le_rfl))
  · intro A₁ hA₁ A₂ hA₂
    obtain ⟨σ₁, h₁⟩ := (key A₁).1 hA₁
    obtain ⟨σ₂, h₂⟩ := (key A₂).1 hA₂
    obtain ⟨σ₃, h13, h23⟩ := exists_ge_ge σ₁ σ₂
    exact (key _).2 ⟨σ₃, fun σ hσ => ⟨h₁ σ (h13.trans hσ), h₂ σ (h23.trans hσ)⟩⟩
  · intro A hA A₁ _ hsub
    obtain ⟨σ₀, h⟩ := (key A).1 hA
    exact (key A₁).2 ⟨σ₀, fun σ hσ => hsub (h σ hσ)⟩

/-- Engelking 1.6.12. For a net `S` in a topological space `X`, the limits of the filter `𝓕(S)`
are exactly the limits of the net `S`. -/
theorem Net.filterLim_filterOf {X : Type u} [TopologicalSpace X] (S : Net.{u, v} X) :
    filterLim S.filterOf = S.lim := by
  -- Both sides unfold to "every neighbourhood of `x` is eventually hit by the net".
  ext x
  exact Iff.rfl

/-- Engelking 1.6.12. If a net `S'` is finer than a net `S` in a topological space `X`, then
the filter `𝓕(S')` is finer than the filter `𝓕(S)`, i.e. `𝓕(S)` is contained in `𝓕(S')`. -/
theorem Net.isFinerFilter_filterOf_of_isFiner {X : Type u} [TopologicalSpace X]
    (S : Net.{u, v} X) (S' : Net.{u, w} X) (h : S'.IsFiner S) :
    IsFinerFilter S'.filterOf S.filterOf := by
  -- Take `σ₀'` from (FN1) applied to the tail index `σ₀` of `A` in `S`. For `σ' ≥ σ₀'`,
  -- `φ σ' ≥ σ₀`, so `x_{φ σ'} ∈ A` and by (FN2) `x_{σ'} = x_{φ σ'} ∈ A`.
  obtain ⟨φ, hFN1, hFN2⟩ := h
  intro A hA
  change ∃ σ₀ : S.Idx, ∀ σ : S.Idx, σ₀ ≤ σ → S.pt σ ∈ A at hA
  change ∃ τ₀ : S'.Idx, ∀ τ : S'.Idx, τ₀ ≤ τ → S'.pt τ ∈ A
  obtain ⟨σ₀, hσ⟩ := hA
  obtain ⟨τ₀, hτ⟩ := hFN1 σ₀
  refine ⟨τ₀, fun τ hτ' => ?_⟩
  have h1 : S.pt (φ τ) ∈ A := hσ (φ τ) (hτ τ hτ')
  rwa [hFN2 τ] at h1

end Engelking

end I1_6_12

section I1_6_13

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.13. For a filter `𝓕` in a space `X`, the index set `Σ` of pairs `(x, A)`
with `x ∈ A ∈ 𝓕`, ordered by reverse inclusion of the second coordinate, is directed. -/
theorem filterIndex_isDirected {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (h : IsEFilter F) :
    IsDirected (FilterIndex F) (· ≤ ·) := by
  -- The glossary already proves directedness from the filter properties.
  exact h.filterIndex_directed

/-- Engelking 1.6.13. For a filter `𝓕` in a space `X`, the net `S(𝓕)` has as its
family of eventually-contained sets exactly `𝓕`, i.e. `𝓕(S(𝓕)) = 𝓕`. -/
theorem filterOf_ofFilter_eq {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (h : IsEFilter F) :
    (Net.ofFilter F h).filterOf = F := by
  ext A
  constructor
  · -- If `A` contains the tail of the net from `(x, B)`, then every `z ∈ B` lies in `A`,
    -- so `B ⊆ A` and `A ∈ 𝓕` by upward closure.
    rintro ⟨⟨⟨x, B⟩, hB, hx⟩, hσ⟩
    have key : B ⊆ A := fun z hz => hσ ⟨(z, B), hB, hz⟩ (show B ⊆ B from subset_rfl)
    exact IsFilterIn.superset_mem h B hB A (mem_univ _) key
  · -- If `A ∈ 𝓕`, pick `y ∈ A`; the index `(y, A)` bounds the tail inside `A`.
    intro hA
    have hne : A.Nonempty := by
      by_contra hne
      rw [not_nonempty_iff_eq_empty] at hne
      exact IsFilterIn.empty_notMem h (hne ▸ hA)
    obtain ⟨y, hy⟩ := hne
    refine ⟨⟨(y, A), hA, hy⟩, fun σ hσ => ?_⟩
    have hsub : σ.1.2 ⊆ A := hσ
    exact hsub σ.2.2

/-- Engelking 1.6.13. For a filter `𝓕` in a space `X`, the limit set of the net `S(𝓕)`
coincides with the limit set `lim 𝓕` of the filter. -/
theorem lim_ofFilter_eq_filterLim {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (h : IsEFilter F) :
    (Net.ofFilter F h).lim = filterLim F := by
  ext x
  constructor
  · intro hx
    have hx' : ∀ U : Set X, IsNbhd x U →
        ∃ σ₀ : FilterIndex F, ∀ σ : FilterIndex F, σ₀ ≤ σ → σ.1.1 ∈ U := hx
    show ∀ U : Set X, IsNbhd x U → U ∈ F
    intro U hU
    obtain ⟨⟨⟨y, B⟩, hB, hy⟩, hσ⟩ := hx' U hU
    -- Every point of `B` is a net value beyond `(y, B)`, so it lies in `U`.
    have hBU : B ⊆ U := fun z hz => hσ ⟨(z, B), hB, hz⟩ (show B ⊆ B from subset_rfl)
    exact IsFilterIn.superset_mem h B hB U (mem_univ _) hBU
  · intro hx
    have hx' : ∀ U : Set X, IsNbhd x U → U ∈ F := hx
    show ∀ U : Set X, IsNbhd x U → ∃ σ₀ : FilterIndex F, ∀ σ : FilterIndex F, σ₀ ≤ σ → σ.1.1 ∈ U
    intro U hU
    refine ⟨⟨(x, U), hx' U hU, hU.2⟩, fun σ hσ => ?_⟩
    have hsub : σ.1.2 ⊆ U := hσ
    exact hsub σ.2.2

end Engelking

end I1_6_13

section I1_6_14

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.14. Every first-countable space is a Fréchet space: whenever a point lies in
the closure of a set, some sequence of points of the set converges to it. -/
theorem isFrechetSpace_of_firstCountable {X : Type u} [TopologicalSpace X]
    (hX : FirstCountable X) : IsFrechetSpace X := by
  -- With a countable base at `x`, pick `x_i` in `A ∩ U₁ ∩ … ∩ U_i`; this gives the sequence
  -- (Mathlib: first-countable spaces are Fréchet–Urysohn).
  have : FirstCountableTopology X := firstCountable_iff.1 hX
  exact isFrechetSpace_iff.2 inferInstance

/-- Engelking 1.6.14. Every Fréchet space is a sequential space: a set is closed exactly when it
contains the limits of all sequences of its points. -/
theorem isSequentialSpace_of_isFrechetSpace {X : Type u} [TopologicalSpace X]
    (hX : IsFrechetSpace X) : IsSequentialSpace X := by
  -- A set is closed iff it is sequentially closed; this follows from the Fréchet property
  -- (Mathlib: Fréchet–Urysohn spaces are sequential).
  have : FrechetUrysohnSpace X := isFrechetSpace_iff.1 hX
  exact isSequentialSpace_iff.2 inferInstance

end Engelking

end I1_6_14

section I1_6_6

open Set Topology
namespace Engelking

universe u v w

/-- Index set of the net of neighbourhoods of a point `x`: a neighbourhood `U` is wrapped so
that it can live in `Type (max u v)`. Neighbourhoods are ordered by reverse inclusion. -/
structure NbhdIdx6 (X : Type u) [TopologicalSpace X] (x : X) : Type (max u v) where
  up ::
  nb : {U : Set X // IsNbhd x U}

/-- `a ≤ b` iff the neighbourhood of `b` is contained in that of `a`. -/
instance nbhdIdx6Preorder {X : Type u} [TopologicalSpace X] (x : X) :
    Preorder (NbhdIdx6.{u, v} X x) where
  le a b := b.nb.1 ⊆ a.nb.1
  le_refl _ := subset_rfl
  le_trans _ _ _ h₁ h₂ := h₂.trans h₁

/-- Any two neighbourhoods have their intersection as a common refinement. -/
instance nbhdIdx6Directed {X : Type u} [TopologicalSpace X] (x : X) :
    IsDirected (NbhdIdx6.{u, v} X x) (· ≤ ·) :=
  ⟨fun a b =>
    ⟨NbhdIdx6.up ⟨a.nb.1 ∩ b.nb.1, a.nb.2.1.inter b.nb.2.1, a.nb.2.2, b.nb.2.2⟩,
      inter_subset_left, inter_subset_right⟩⟩

instance nbhdIdx6Nonempty {X : Type u} [TopologicalSpace X] (x : X) :
    Nonempty (NbhdIdx6.{u, v} X x) :=
  ⟨NbhdIdx6.up ⟨univ, isOpen_univ, mem_univ x⟩⟩

/-- Engelking 1.6.6. A map `f` between topological spaces is continuous if and only if, for
every net `S` in the domain, the image under `f` of the limit set of `S` is contained in the
limit set of the image net `f ∘ S`. -/
theorem continuous_iff_image_lim_subset_lim_map {X : Type u} {Y : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) :
    Continuous f ↔ ∀ S : Net.{u, max u v} X, f '' S.lim ⊆ Net.lim.{w, max u v} (Net.map.{u, max u v, w} f S) := by
  constructor
  · -- Continuity transports neighbourhoods of a limit point to neighbourhoods of its image.
    intro hf S
    rintro _ ⟨x, hx, rfl⟩ U hU
    have hpre : IsNbhd x (f ⁻¹' U) := ⟨hf.isOpen_preimage U hU.1, hU.2⟩
    obtain ⟨σ₀, h⟩ := hx (f ⁻¹' U) hpre
    exact ⟨σ₀, fun σ hσ => h σ hσ⟩
  · intro h
    refine continuous_def.2 fun V hV => ?_
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    by_contra hc
    -- If no open set around `x` inside `f ⁻¹' V` exists, every neighbourhood of `x` contains
    -- a point whose image lies outside `V`. Choosing one such point for each neighbourhood
    -- gives a net converging to `x` whose image cannot converge to `f x`.
    have hbad : ∀ I : NbhdIdx6.{u, v} X x, ∃ a ∈ I.nb.1, f a ∉ V := by
      intro I
      by_contra hI
      simp only [not_exists, not_and, not_not] at hI
      exact hc ⟨I.nb.1, fun a ha => hI a ha, I.nb.2.1, I.nb.2.2⟩
    choose a ha hfa using hbad
    let S : Net.{u, max u v} X := { Idx := NbhdIdx6.{u, v} X x, pt := a }
    have hS : x ∈ S.lim := by
      intro U hU
      refine ⟨NbhdIdx6.up ⟨U, hU⟩, fun σ hσ => ?_⟩
      have hsub : σ.nb.1 ⊆ U := hσ
      exact hsub (ha σ)
    have hfx : f x ∈ Net.lim (Net.map f S) := h S (Set.mem_image_of_mem f hS)
    have hfV : IsNbhd (f x) V := ⟨hV, hx⟩
    obtain ⟨σ₀, hσ₀⟩ := hfx V hfV
    exact hfa σ₀ (hσ₀ σ₀ le_rfl)

end Engelking

end I1_6_6

section I1_6_15

open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.6.15. On a sequential space, a map is continuous exactly when it sends the
limits of every sequence into the limits of the image sequence. -/
theorem continuous_iff_image_seqLim_subset_seqLim {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (hX : IsSequentialSpace X) (f : X → Y) :
    Continuous f ↔ ∀ s : ℕ → X, f '' seqLim s ⊆ seqLim (fun i => f (s i)) := by
  constructor
  · -- Necessity: continuity transports convergent sequences.
    intro hf s y hy
    obtain ⟨x, hx, rfl⟩ := hy
    rw [mem_seqLim_iff] at hx ⊢
    exact hf.continuousAt.tendsto.comp hx
  · -- Sufficiency: the preimage of a closed set is sequentially closed, hence closed.
    intro H
    rw [continuous_iff_isClosed]
    intro B hB
    have hX' := hX
    unfold IsSequentialSpace at hX'
    apply (hX' (f ⁻¹' B)).2
    intro s hs x hx
    have hfx := H s ⟨x, hx, rfl⟩
    rw [mem_seqLim_iff] at hfx
    show f x ∈ B
    exact hB.mem_of_tendsto hfx (Filter.Eventually.of_forall fun n => hs n)

end Engelking

end I1_6_15

section I1_6_7

open Set Topology
namespace Engelking

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- Index for the converse direction: a pair of open sets, one containing `x₁` and one
containing `x₂`, ordered by reverse inclusion componentwise. -/
structure ConvIdx (x₁ x₂ : X) where
  U : Set X
  V : Set X
  hU : IsOpen U
  hx₁ : x₁ ∈ U
  hV : IsOpen V
  hx₂ : x₂ ∈ V

instance (x₁ x₂ : X) : Preorder (ConvIdx x₁ x₂) where
  le a b := b.U ⊆ a.U ∧ b.V ⊆ a.V
  le_refl _ := ⟨subset_rfl, subset_rfl⟩
  le_trans _ _ _ h₁ h₂ := ⟨h₂.1.trans h₁.1, h₂.2.trans h₁.2⟩

/-- Engelking 1.6.7. A topological space is Hausdorff if and only if every net in it has at
most one limit. The nets considered have index types in the universe `v`. -/
theorem t2Space_iff_forall_net_lim_subsingleton :
    T2Space X ↔ ∀ S : Net.{u, max u v} X, S.lim.Subsingleton := by
  constructor
  · -- Hausdorff: two limits of a net are separated by disjoint neighbourhoods, which the
    -- common upper bound of the two tails of the net would have to lie in.
    intro hT2 S x₁ hx₁ x₂ hx₂
    have hx₁' : S.IsLimit x₁ := hx₁
    have hx₂' : S.IsLimit x₂ := hx₂
    by_contra hne
    obtain ⟨U₁, U₂, hU₁, hU₂, h₁, h₂, hd⟩ :=
      t2Space_iff_exists_disjoint_open.1 hT2 x₁ x₂ hne
    obtain ⟨σ₁, hσ₁⟩ := hx₁' U₁ ⟨hU₁, h₁⟩
    obtain ⟨σ₂, hσ₂⟩ := hx₂' U₂ ⟨hU₂, h₂⟩
    obtain ⟨σ, h₁σ, h₂σ⟩ := @IsDirected.directed _ (· ≤ ·) S.directed σ₁ σ₂
    have hmem : S.pt σ ∈ U₁ ∩ U₂ := ⟨hσ₁ σ h₁σ, hσ₂ σ h₂σ⟩
    rw [hd] at hmem
    simp at hmem
  · -- Converse: if the space is not Hausdorff, index a net by pairs of open neighbourhoods
    -- of the two points, ordered by reverse inclusion; a point of each intersection gives a
    -- net converging to both points.
    intro h
    refine t2Space_iff_exists_disjoint_open.2 fun x₁ x₂ hne => ?_
    by_contra hnd
    -- every pair of open neighbourhoods meets, otherwise they would be disjoint
    have hmeet : ∀ p : ConvIdx x₁ x₂, (p.U ∩ p.V).Nonempty := by
      intro p
      by_contra hem
      apply hnd
      exact ⟨p.U, p.V, p.hU, p.hV, p.hx₁, p.hx₂, Set.not_nonempty_iff_eq_empty.1 hem⟩
    let S : Net.{u, max u v} X :=
      { Idx := ULift.{v} (ConvIdx x₁ x₂)
        directed := ⟨fun a b => ⟨ULift.up ⟨a.down.U ∩ b.down.U, a.down.V ∩ b.down.V,
          a.down.hU.inter b.down.hU, ⟨a.down.hx₁, b.down.hx₁⟩,
          a.down.hV.inter b.down.hV, ⟨a.down.hx₂, b.down.hx₂⟩⟩,
          (show _ ∧ _ from ⟨inter_subset_left, inter_subset_left⟩),
          (show _ ∧ _ from ⟨inter_subset_right, inter_subset_right⟩)⟩⟩
        nonempty := ⟨ULift.up ⟨univ, univ, isOpen_univ, mem_univ _, isOpen_univ, mem_univ _⟩⟩
        pt := fun σ => (hmeet σ.down).some }
    have key : ∀ σ : S.Idx, S.pt σ ∈ σ.down.U ∩ σ.down.V :=
      fun σ => (hmeet σ.down).some_mem
    have hL₁ : S.IsLimit x₁ := by
      intro U hU
      refine ⟨ULift.up ⟨U, univ, hU.1, hU.2, isOpen_univ, mem_univ _⟩, fun σ hσ => ?_⟩
      exact hσ.1 (key σ).1
    have hL₂ : S.IsLimit x₂ := by
      intro V hV
      refine ⟨ULift.up ⟨univ, V, isOpen_univ, mem_univ _, hV.1, hV.2⟩, fun σ hσ => ?_⟩
      exact hσ.2 (key σ).2
    have hm₁ : x₁ ∈ S.lim := hL₁
    have hm₂ : x₂ ∈ S.lim := hL₂
    exact hne (h S hm₁ hm₂)

end Engelking

end I1_6_7

section I1_6_16

open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.6.16. If every sequence in a space has at most one limit, then the space is
a T₁-space. -/
theorem t1Space_of_seqLim_subsingleton (h : ∀ s : ℕ → X, (seqLim s).Subsingleton) :
    T1Space X := by
  refine ⟨fun x => ?_⟩
  rw [← closure_subset_iff_isClosed]
  intro y hy
  -- The constant sequence at `x` converges to every point of `closure {x}`, and to `x`.
  have hconst : ∀ t ∈ 𝓝 y, x ∈ t := by
    intro t ht
    obtain ⟨z, hz, hzx⟩ := mem_closure_iff_nhds.1 hy t ht
    have : z = x := hzx
    exact this ▸ hz
  have hy' : y ∈ seqLim (fun _ : ℕ => x) :=
    mem_seqLim_iff.2 (Filter.tendsto_def.2 fun t ht => Filter.univ_mem' fun n => hconst t ht)
  have hx' : x ∈ seqLim (fun _ : ℕ => x) :=
    mem_seqLim_iff.2 tendsto_const_nhds
  exact h _ hy' hx'

/-- Engelking 1.6.16. If every sequence in a space has at most one limit and the space is
first-countable, then the space is Hausdorff. -/
theorem t2Space_of_firstCountable_of_seqLim_subsingleton
    (h : ∀ s : ℕ → X, (seqLim s).Subsingleton) (hfc : FirstCountable X) :
    T2Space X := by
  have : FirstCountableTopology X := firstCountable_iff.1 hfc
  rw [t2Space_iff_disjoint_nhds]
  intro x y hxy
  by_contra hnd
  -- Otherwise every neighbourhood of `x` meets every neighbourhood of `y`.
  have hne : ∀ s ∈ 𝓝 x, ∀ t ∈ 𝓝 y, (s ∩ t).Nonempty := by
    intro s hs t ht
    by_contra hc
    exact hnd (Filter.disjoint_iff.2 ⟨s, hs, t, ht,
      Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hc)⟩)
  obtain ⟨U, hUb⟩ := Filter.exists_antitone_basis (𝓝 x)
  obtain ⟨V, hVb⟩ := Filter.exists_antitone_basis (𝓝 y)
  -- Pick a point in each `U n ∩ V n`; this sequence converges to both `x` and `y`.
  have hz : ∀ n : ℕ, ∃ p : X, p ∈ U n ∧ p ∈ V n := fun n =>
    hne (U n) (hUb.mem n) (V n) (hVb.mem n)
  choose z hzU hzV using hz
  have hxlim : x ∈ seqLim z :=
    mem_seqLim_iff.2 (hUb.toHasBasis.tendsto_right_iff.2 fun n _ =>
      Filter.eventually_atTop.2 ⟨n, fun m hm => hUb.antitone hm (hzU m)⟩)
  have hylim : y ∈ seqLim z :=
    mem_seqLim_iff.2 (hVb.toHasBasis.tendsto_right_iff.2 fun n _ =>
      Filter.eventually_atTop.2 ⟨n, fun m hm => hVb.antitone hm (hzV m)⟩)
  exact hxy (h z hxlim hylim)

end Engelking

end I1_6_16

section I1_6_17

open Set Topology Filter
namespace Engelking

universe u

/-- Engelking 1.6.17. For a first-countable space, being Hausdorff is equivalent to every
sequence having at most one limit. -/
theorem t2Space_iff_seqLim_subsingleton {X : Type u} [TopologicalSpace X]
    (hfc : FirstCountable X) :
    T2Space X ↔ ∀ s : ℕ → X, (seqLim s).Subsingleton := by
  constructor
  · -- Hausdorff: two limits of a sequence have disjoint neighbourhoods, but the tail of the
    -- sequence eventually lies in both, which is impossible.
    intro hT2 s x hx y hy
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hd⟩ := T2Space.t2 hne
    have hU : U ∈ 𝓝 x := hUo.mem_nhds hxU
    have hV : V ∈ 𝓝 y := hVo.mem_nhds hyV
    have hxU' : ∀ᶠ n in atTop, s n ∈ U := (mem_seqLim_iff.1 hx).eventually hU
    have hyV' : ∀ᶠ n in atTop, s n ∈ V := (mem_seqLim_iff.1 hy).eventually hV
    obtain ⟨n, hn1, hn2⟩ := (hxU'.and hyV').exists
    exact Set.disjoint_left.1 hd hn1 hn2
  · -- Converse: a first-countable space in which sequences have at most one limit is
    -- Hausdorff by Engelking 1.6.16.
    intro h
    exact t2Space_of_firstCountable_of_seqLim_subsingleton h hfc

end Engelking

end I1_6_17

section I1_6_18

open Set Topology Filter
namespace Engelking

/-- Local copy of the value of `f` on `ℕ₊`: it is `y₀`. -/
theorem frechet1618_map_of_mem {x : ℝ} (h : x ∈ posIntegers) : example1417Map x = none := by
  exact dite_eq_left h

/-- Local copy of the value of `f` off `ℕ₊`: it is the point `x` itself. -/
theorem frechet1618_map_of_not_mem {x : ℝ} (h : x ∉ posIntegers) :
    example1417Map x = some ⟨x, h⟩ := by
  exact dite_eq_right h

/-- The set of positive integers is closed in `ℝ`. -/
theorem frechet1618_isClosed_posIntegers : IsClosed posIntegers := by
  have : posIntegers = (Nat.cast : ℕ → ℝ) '' {n | 0 < n} := by
    ext x
    simp only [posIntegers, mem_ofPred_eq, mem_image]
    constructor
    · rintro ⟨n, hn, rfl⟩
      exact ⟨n, hn, rfl⟩
    · rintro ⟨n, hn, rfl⟩
      exact ⟨n, hn, rfl⟩
  rw [this]
  exact Nat.isClosedEmbedding_coe_real.isClosedMap _ (isClosed_discrete _)

/-- The map `f` of Example 1.4.17 is continuous (its topology is the coinduced one). -/
theorem continuous_example1417Map : Continuous example1417Map := continuous_coinduced_rng

/-- `f x = y₀` exactly when `x` is a positive integer. -/
theorem example1417Map_eq_none_iff (u : ℝ) : example1417Map u = none ↔ u ∈ posIntegers := by
  constructor
  · intro h
    by_contra hn
    rw [frechet1618_map_of_not_mem hn] at h
    simp at h
  · exact fun h => frechet1618_map_of_mem h

/-- If `O ⊆ ℝ` contains a positive integer `t` exactly when it contains some positive integer,
then `f⁻¹(f(O)) = O`. -/
theorem example1417_preimage_image (O : Set ℝ)
    (hN : ∀ t ∈ posIntegers, t ∈ O ↔ ∃ u ∈ O, u ∈ posIntegers) :
    example1417Map ⁻¹' (example1417Map '' O) = O := by
  ext t
  by_cases ht : t ∈ posIntegers
  · rw [hN t ht]
    simp only [mem_preimage, mem_image]
    constructor
    · rintro ⟨u, huO, hu⟩
      exact ⟨u, huO, (example1417Map_eq_none_iff u).1 (hu.trans (frechet1618_map_of_mem ht))⟩
    · rintro ⟨u, huO, huN⟩
      exact ⟨u, huO, (frechet1618_map_of_mem huN).trans (frechet1618_map_of_mem ht).symm⟩
  · rw [mem_preimage, mem_image, frechet1618_map_of_not_mem ht]
    constructor
    · rintro ⟨u, huO, hu⟩
      by_cases hun : u ∈ posIntegers
      · rw [frechet1618_map_of_mem hun] at hu
        simp at hu
      · rw [frechet1618_map_of_not_mem hun] at hu
        have hut : u = t := congrArg Subtype.val (Option.some.inj hu)
        rw [← hut]
        exact huO
    · intro htO
      exact ⟨t, htO, frechet1618_map_of_not_mem ht⟩

/-- Key step: if `x` lies in the closure of `A` in `Y`, then `x = f t` for some `t` lying in the
closure of `f⁻¹(A)` in `ℝ`. -/
theorem example1417_exists_preimage_closure (A : Set Example1417Space) (x : Example1417Space)
    (hx : x ∈ closure A) :
    ∃ t : ℝ, example1417Map t = x ∧ t ∈ closure (example1417Map ⁻¹' A) := by
  cases x with
  | none =>
    -- Book's argument: if no positive integer lies in the closure of `S = f⁻¹(A)`, then the
    -- complement `O` of that closure is an open set containing `ℕ₊` whose image is a
    -- neighbourhood of `y₀` missing `A`.
    by_contra hcon
    push Not at hcon
    have hO : IsOpen (closure (example1417Map ⁻¹' A))ᶜ := isClosed_closure.isOpen_compl
    have hOmem : ∀ t ∈ posIntegers, t ∈ (closure (example1417Map ⁻¹' A))ᶜ :=
      fun t ht => hcon t (frechet1618_map_of_mem ht)
    have hpre : example1417Map ⁻¹' (example1417Map '' (closure (example1417Map ⁻¹' A))ᶜ)
        = (closure (example1417Map ⁻¹' A))ᶜ := by
      apply example1417_preimage_image
      intro t ht
      exact ⟨fun _ => ⟨t, hOmem t ht, ht⟩, fun _ => hOmem t ht⟩
    have hVopen : IsOpen (example1417Map '' (closure (example1417Map ⁻¹' A))ᶜ) :=
      isOpen_coinduced.2 (by rw [hpre]; exact hO)
    have h1 : (1 : ℝ) ∈ posIntegers := ⟨1, Nat.one_pos, Nat.cast_one.symm⟩
    have hnone : (none : Example1417Space) ∈
        example1417Map '' (closure (example1417Map ⁻¹' A))ᶜ :=
      ⟨1, hOmem 1 h1, frechet1618_map_of_mem h1⟩
    obtain ⟨y, ⟨u, huO, rfl⟩, hyA⟩ := mem_closure_iff.1 hx _ hVopen hnone
    exact huO (subset_closure hyA)
  | some z =>
    obtain ⟨a, ha⟩ := z
    refine ⟨a, frechet1618_map_of_not_mem ha, ?_⟩
    rw [mem_closure_iff]
    intro U hU haU
    have hOopen : IsOpen (U ∩ (posIntegers)ᶜ) := hU.inter frechet1618_isClosed_posIntegers.isOpen_compl
    have hpre : example1417Map ⁻¹' (example1417Map '' (U ∩ (posIntegers)ᶜ))
        = U ∩ (posIntegers)ᶜ := by
      apply example1417_preimage_image
      intro t ht
      exact ⟨fun h => absurd ht h.2, fun h => by
        obtain ⟨u, huO, huN⟩ := h
        exact absurd huN huO.2⟩
    have hVopen : IsOpen (example1417Map '' (U ∩ (posIntegers)ᶜ)) :=
      isOpen_coinduced.2 (by rw [hpre]; exact hOopen)
    have haO : a ∈ U ∩ (posIntegers)ᶜ := ⟨haU, ha⟩
    obtain ⟨y, ⟨u, huO, rfl⟩, hyA⟩ :=
      mem_closure_iff.1 hx _ hVopen ⟨a, haO, frechet1618_map_of_not_mem ha⟩
    exact ⟨u, huO.1, hyA⟩

/-- Engelking 1.6.18. The space `Y` of Example 1.4.17 is a Fréchet space. -/
theorem isFrechetSpace_example1417Space : IsFrechetSpace Example1417Space := by
  refine isFrechetSpace_iff.2 ⟨fun A x hx => ?_⟩
  obtain ⟨t, hft, ht⟩ := example1417_exists_preimage_closure A x hx
  obtain ⟨p, hpS, hp⟩ := mem_closure_iff_seq_limit.1 ht
  have h := (continuous_example1417Map.tendsto t).comp hp
  rw [hft] at h
  exact ⟨fun n => example1417Map (p n), fun n => hpS n, h⟩

/-- Engelking 1.6.18. The space `Y` of Example 1.4.17 is not first-countable. -/
theorem not_firstCountable_example1417Space : ¬ FirstCountable Example1417Space :=
  fun h => not_lt.2 (h : character Example1417Space ≤ Cardinal.aleph0)
    aleph0_lt_character_example1417

end Engelking

end I1_6_18

section I1_6_19

open Set Topology Filter
namespace Engelking

/-! ## Auxiliary facts about the space of Example 1.6.19

Notation used below: `X_i = example1619Col i`, `iso = example1619Iso` (points `1/i + 1/j` with
`j ≥ i²`), `B x = example1619Nbhd x`. `T19 i k = {w | w = 1/i or w = 1/i + 1/j, j ≥ k}` and
`V19 I P` is the type of neighbourhood of `0` obtained by removing the columns in `I` and the
finite sets `P i`. -/

section Aux

lemma e19_recip_pos {i : ℕ} (hi : 0 < i) : (0:ℝ) < 1 / (i:ℝ) := by
  have : (0:ℝ) < i := by exact_mod_cast hi
  positivity

lemma e19_recip_inj {i j : ℕ} (h : 1 / (i:ℝ) = 1 / (j:ℝ)) : i = j := by
  simp only [one_div] at h
  exact Nat.cast_injective (inv_inj.1 h)

lemma e19_ineq {m i : ℕ} (hm : 0 < m) (hmi : m < i) :
    1 / (i:ℝ) + 1 / (i:ℝ)^2 < 1 / (m:ℝ) := by
  have hm' : (0:ℝ) < m := by exact_mod_cast hm
  have hi' : (0:ℝ) < i := by exact_mod_cast (lt_trans hm hmi)
  have hi0 : (i:ℝ) ≠ 0 := hi'.ne'
  have hmi' : m + 1 ≤ i := hmi
  have h1 : (m:ℝ) + 1 ≤ i := by exact_mod_cast hmi'
  have e : 1 / (i:ℝ) + 1 / (i:ℝ)^2 = ((i:ℝ) + 1) / (i:ℝ)^2 := by
    field_simp
  rw [e, div_lt_div_iff₀ (by positivity) hm']
  nlinarith [mul_nonneg (by positivity : (0:ℝ) ≤ (i:ℝ) + 1) (sub_nonneg.2 h1)]

lemma e19_col_iff {i : ℕ} {y : ℝ} :
    y ∈ example1619Col i ↔ y = 1 / (i:ℝ) ∨ ∃ j : ℕ, i^2 ≤ j ∧ y = 1 / (i:ℝ) + 1 / (j:ℝ) :=
  Iff.rfl

lemma e19_iso_iff {y : ℝ} :
    y ∈ example1619Iso ↔ ∃ i j : ℕ, 0 < i ∧ i^2 ≤ j ∧ y = 1 / (i:ℝ) + 1 / (j:ℝ) :=
  Iff.rfl

lemma e19_col_bounds {i : ℕ} (hi : 0 < i) {y : ℝ} (hy : y ∈ example1619Col i) :
    1 / (i:ℝ) ≤ y ∧ y ≤ 1 / (i:ℝ) + 1 / (i:ℝ)^2 := by
  have hi' : (0:ℝ) < i := by exact_mod_cast hi
  have hsq : (0:ℝ) < (i:ℝ)^2 := pow_pos hi' 2
  rcases e19_col_iff.1 hy with h | ⟨j, hj, h⟩
  · rw [h]
    have : (0:ℝ) ≤ 1 / (i:ℝ)^2 := by positivity
    constructor <;> linarith
  · have hjr : (i:ℝ)^2 ≤ (j:ℝ) := by exact_mod_cast hj
    have h2 : 1 / (j:ℝ) ≤ 1 / (i:ℝ)^2 := one_div_le_one_div_of_le hsq hjr
    have h3 : (0:ℝ) ≤ 1 / (j:ℝ) := by positivity
    rw [h]
    constructor <;> linarith

lemma e19_iso_pos {y : ℝ} (hy : y ∈ example1619Iso) : 0 < y := by
  obtain ⟨i, j, hi, _, rfl⟩ := e19_iso_iff.1 hy
  have : (0:ℝ) ≤ 1 / (j:ℝ) := by positivity
  linarith [e19_recip_pos hi]

lemma e19_iso_ne_recip {y : ℝ} (hy : y ∈ example1619Iso) (m : ℕ) : y ≠ 1 / (m:ℝ) := by
  intro h
  have hpos := e19_iso_pos hy
  rcases Nat.eq_zero_or_pos m with hm | hm
  · subst hm
    rw [Nat.cast_zero, div_zero] at h
    linarith
  · obtain ⟨i, j, hi, hij, hyeq⟩ := e19_iso_iff.1 hy
    have hi' : (0:ℝ) < i := by exact_mod_cast hi
    have hjr : (i:ℝ)^2 ≤ (j:ℝ) := by exact_mod_cast hij
    have h2 : 1 / (j:ℝ) ≤ 1 / (i:ℝ)^2 := one_div_le_one_div_of_le (pow_pos hi' 2) hjr
    have hjpos : (0:ℝ) < j := lt_of_lt_of_le (pow_pos hi' 2) hjr
    have h3 : (0:ℝ) < 1 / (j:ℝ) := one_div_pos.2 hjpos
    have hlt : 1 / (i:ℝ) < 1 / (m:ℝ) := by linarith
    have hi'' : (0:ℝ) < i := by exact_mod_cast hi
    have hm'' : (0:ℝ) < m := by exact_mod_cast hm
    have hmi : m < i := by exact_mod_cast (one_div_lt_one_div hi'' hm'').1 hlt
  
    have := e19_ineq hm hmi
    linarith

lemma e19_col_disjoint {i k : ℕ} (hi : 0 < i) (hk : 0 < k) (hik : i ≠ k) :
    Disjoint (example1619Col i) (example1619Col k) := by
  rw [Set.disjoint_left]
  intro y hyi hyk
  rcases lt_or_gt_of_ne hik with h | h
  · have h1 := (e19_col_bounds hk hyk).2
    have h2 := (e19_col_bounds hi hyi).1
    have h3 := e19_ineq hi h
    linarith
  · have h1 := (e19_col_bounds hi hyi).2
    have h2 := (e19_col_bounds hk hyk).1
    have h3 := e19_ineq hk h
    linarith

lemma e19_recip_col_eq {m i : ℕ} (hm : 0 < m) (hi : 0 < i)
    (h : 1 / (m:ℝ) ∈ example1619Col i) : i = m := by
  by_contra hne
  exact Set.disjoint_left.1 (e19_col_disjoint hi hm hne) h (e19_col_iff.2 (Or.inl rfl))

lemma e19_iso_eq {a b i j : ℕ} (ha : 0 < a) (hi : 0 < i) (hb : a^2 ≤ b) (hj : i^2 ≤ j)
    (h : 1 / (a:ℝ) + 1 / (b:ℝ) = 1 / (i:ℝ) + 1 / (j:ℝ)) : a = i ∧ b = j := by
  have hA : 1 / (a:ℝ) + 1 / (b:ℝ) ∈ example1619Col a := e19_col_iff.2 (Or.inr ⟨b, hb, rfl⟩)
  have hI : 1 / (a:ℝ) + 1 / (b:ℝ) ∈ example1619Col i := by
    rw [h]; exact e19_col_iff.2 (Or.inr ⟨j, hj, rfl⟩)
  have hai : a = i := by
    by_contra hne
    exact Set.disjoint_left.1 (e19_col_disjoint ha hi hne) hA hI
  subst hai
  refine ⟨rfl, ?_⟩
  exact e19_recip_inj (add_left_cancel h)

lemma e19_col_subset {i : ℕ} (hi : 0 < i) : example1619Col i ⊆ example1619Set :=
  fun _ hy => Set.mem_union_right _ (Set.mem_iUnion.2 ⟨⟨i, hi⟩, hy⟩)

lemma e19_set_classify {y : ℝ} (hy : y ∈ example1619Set) :
    y = 0 ∨ ∃ i : ℕ, 0 < i ∧ y ∈ example1619Col i := by
  rcases hy with h | h
  · exact Or.inl h
  · obtain ⟨⟨i, hi⟩, hyi⟩ := Set.mem_iUnion.1 h
    exact Or.inr ⟨i, hi, hyi⟩

lemma e19_iso_of_set {y : ℝ} (hy : y ∈ example1619Set) (h0 : y ≠ 0)
    (h1 : ∀ m : ℕ, 0 < m → y ≠ 1 / (m:ℝ)) : y ∈ example1619Iso := by
  rcases e19_set_classify hy with h | ⟨i, hi, hyi⟩
  · exact absurd h h0
  · rcases e19_col_iff.1 hyi with h' | ⟨j, hj, h'⟩
    · exact absurd h' (h1 i hi)
    · exact e19_iso_iff.2 ⟨i, j, hi, hj, h'⟩

lemma e19_iso_mem_col {y : ℝ} (hy : y ∈ example1619Iso) :
    ∃ a : ℕ, 0 < a ∧ y ∈ example1619Col a := by
  obtain ⟨i, j, hi, hj, rfl⟩ := e19_iso_iff.1 hy
  exact ⟨i, hi, e19_col_iff.2 (Or.inr ⟨j, hj, rfl⟩)⟩

lemma e19_iso_col_pos {y : ℝ} {i : ℕ} (hy : y ∈ example1619Iso) (hi : y ∈ example1619Col i) :
    0 < i := by
  rcases Nat.eq_zero_or_pos i with h | h
  · subst h
    exfalso
    rcases e19_col_iff.1 hi with h' | ⟨j, _, h'⟩
    · simp only [Nat.cast_zero, div_zero] at h'
      linarith [e19_iso_pos hy]
    · simp only [Nat.cast_zero, div_zero, zero_add] at h'
      exact e19_iso_ne_recip hy j h'
  · exact h

lemma e19_iso_not_col_zero {y : ℝ} (hy : y ∈ example1619Iso) : y ∉ example1619Col 0 :=
  fun h => lt_irrefl 0 (e19_iso_col_pos hy h)

lemma e19_tail_avoid (m : ℕ) (P : Set ℝ) (hP : P.Finite) :
    ∃ N : ℕ, ∀ j : ℕ, N ≤ j → 1 / (m:ℝ) + 1 / (j:ℝ) ∉ P := by
  have hinj : Set.InjOn (fun j : ℕ => 1 / (m:ℝ) + 1 / (j:ℝ))
      ((fun j : ℕ => 1 / (m:ℝ) + 1 / (j:ℝ)) ⁻¹' P) := by
    intro a _ b _ hab
    have hab' : 1 / (m:ℝ) + 1 / (a:ℝ) = 1 / (m:ℝ) + 1 / (b:ℝ) := hab
    exact e19_recip_inj (add_left_cancel hab')
  obtain ⟨N, hN⟩ := (Set.Finite.preimage hinj hP).bddAbove
  refine ⟨N + 1, fun j hj hmem => ?_⟩
  have := hN (show j ∈ (fun j : ℕ => 1 / (m:ℝ) + 1 / (j:ℝ)) ⁻¹' P from hmem)
  omega

lemma e19_inter_empty {α : Type*} {A B : Set α} (h : ∀ w, w ∈ A → w ∈ B → False) :
    A ∩ B = ∅ := by
  ext w
  simp only [Set.mem_inter_iff, Set.mem_empty_iff_false, iff_false, not_and]
  exact fun hA hB => h w hA hB

end Aux

/-! ### The neighbourhood sets -/

section Nbhd

/-- `{1/i} ∪ {1/i + 1/j : j ≥ k}`. -/
def T19 (i k : ℕ) : Set Example1619Space :=
  {w | w.1 = 1 / (i:ℝ) ∨ ∃ j : ℕ, k ≤ j ∧ w.1 = 1 / (i:ℝ) + 1 / (j:ℝ)}

/-- Removing the columns `X_i` (`i ∈ I`) and the finite sets `P i` from `X`. -/
def V19 (I : Set ℕ) (P : ℕ → Set ℝ) : Set Example1619Space :=
  {w | (∀ i ∈ I, w.1 ∉ example1619Col i) ∧ ∀ i, w.1 ∉ P i}

lemma T19_mem_iff {i k : ℕ} {w : Example1619Space} :
    w ∈ T19 i k ↔ w.1 = 1 / (i:ℝ) ∨ ∃ j : ℕ, k ≤ j ∧ w.1 = 1 / (i:ℝ) + 1 / (j:ℝ) :=
  Iff.rfl

lemma V19_mem_iff {I : Set ℕ} {P : ℕ → Set ℝ} {w : Example1619Space} :
    w ∈ V19 I P ↔ (∀ i ∈ I, w.1 ∉ example1619Col i) ∧ ∀ i, w.1 ∉ P i :=
  Iff.rfl

lemma T19_col {i k : ℕ} (hk : i^2 ≤ k) {w : Example1619Space} (hw : w ∈ T19 i k) :
    w.1 ∈ example1619Col i := by
  rcases T19_mem_iff.1 hw with h | ⟨j, hj, h⟩
  · exact e19_col_iff.2 (Or.inl h)
  · exact e19_col_iff.2 (Or.inr ⟨j, le_trans hk hj, h⟩)

lemma T19_mono {i k₁ k₂ : ℕ} (h : k₁ ≤ k₂) : T19 i k₂ ⊆ T19 i k₁ := by
  intro w hw
  rcases T19_mem_iff.1 hw with h' | ⟨j, hj, h'⟩
  · exact T19_mem_iff.2 (Or.inl h')
  · exact T19_mem_iff.2 (Or.inr ⟨j, le_trans h hj, h'⟩)

lemma V19_not_col {I : Set ℕ} {P : ℕ → Set ℝ} {w : Example1619Space} (hw : w ∈ V19 I P)
    {i : ℕ} (hi : i ∈ I) : w.1 ∉ example1619Col i :=
  (V19_mem_iff.1 hw).1 i hi

lemma V19_not_P {I : Set ℕ} {P : ℕ → Set ℝ} {w : Example1619Space} (hw : w ∈ V19 I P)
    (i : ℕ) : w.1 ∉ P i :=
  (V19_mem_iff.1 hw).2 i

lemma V19_zero_mem {w : Example1619Space} {I : Set ℕ} {P : ℕ → Set ℝ} (h0 : w.1 = 0)
    (hIpos : ∀ i ∈ I, 0 < i)
    (hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i) :
    w ∈ V19 I P := by
  refine V19_mem_iff.2 ⟨fun i hi hcol => ?_, fun i hPi => ?_⟩
  · have h1 := (e19_col_bounds (hIpos i hi) hcol).1
    have h2 := e19_recip_pos (hIpos i hi)
    linarith
  · have h1 := e19_iso_pos ((hP i).2 hPi).1
    linarith

lemma nbhd_mem_V19 {z : Example1619Space} (hz : z.1 = 0) (I : Set ℕ) (hI : I.Finite)
    (hIpos : ∀ i ∈ I, 0 < i) (P : ℕ → Set ℝ)
    (hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i) :
    V19 I P ∈ example1619Nbhd z := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq]
  exact Or.inl ⟨hz, I, hI, hIpos, P, hP, rfl⟩

lemma nbhd_mem_T19 {z : Example1619Space} {i : ℕ} (hi : 0 < i) (hz : z.1 = 1 / (i:ℝ))
    (k : ℕ) (hk : i^2 ≤ k) : T19 i k ∈ example1619Nbhd z := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq]
  exact Or.inr (Or.inl ⟨i, hi, hz, k, hk, rfl⟩)

lemma nbhd_eq_single {z : Example1619Space} (h0 : z.1 ≠ 0)
    (h1 : ¬ ∃ m : ℕ, 0 < m ∧ z.1 = 1 / (m:ℝ)) :
    example1619Nbhd z = {({z} : Set Example1619Space)} := by
  ext U
  simp only [example1619Nbhd, Set.mem_ofPred_eq, Set.mem_singleton_iff]
  constructor
  · rintro (⟨h, -⟩ | ⟨i, hi, hzi, -⟩ | ⟨-, -, hU⟩)
    · exact absurd h h0
    · exact absurd ⟨i, hi, hzi⟩ h1
    · exact hU
  · rintro rfl
    exact Or.inr (Or.inr ⟨h0, h1, rfl⟩)

lemma nbhd_zero_form {x : Example1619Space} (hx : x.1 = 0) {V : Set Example1619Space}
    (hV : V ∈ example1619Nbhd x) :
    ∃ I : Set ℕ, I.Finite ∧ (∀ i ∈ I, 0 < i) ∧ ∃ P : ℕ → Set ℝ,
      (∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i) ∧ V = V19 I P := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq] at hV
  rcases hV with ⟨-, I, hI, hIpos, P, hP, hVeq⟩ | ⟨i, hi, hxi, -⟩ | ⟨h, -⟩
  · exact ⟨I, hI, hIpos, P, hP, hVeq⟩
  · exfalso
    linarith [e19_recip_pos hi]
  · exact absurd hx h

lemma nbhd_recip_form {x : Example1619Space} {m : ℕ} (hm : 0 < m) (hxm : x.1 = 1 / (m:ℝ))
    {U : Set Example1619Space} (hU : U ∈ example1619Nbhd x) :
    ∃ k : ℕ, m^2 ≤ k ∧ U = T19 m k := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq] at hU
  rcases hU with ⟨h0, -⟩ | ⟨i, hi, hxi, k, hk, hUeq⟩ | ⟨h0, h1, -⟩
  · exfalso
    linarith [e19_recip_pos hm]
  · have hii : i = m := e19_recip_inj (hxi.symm.trans hxm)
    subst hii
    exact ⟨k, hk, hUeq⟩
  · exact absurd ⟨m, hm, hxm⟩ h1

lemma T19_sub_of_nbhd {x : Example1619Space} {i : ℕ} (hi : 0 < i) (hxi : x.1 = 1 / (i:ℝ))
    {V : Set Example1619Space} (hV : V ∈ example1619Nbhd x) :
    ∃ k : ℕ, T19 i k ⊆ V := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq] at hV
  rcases hV with ⟨h0, -⟩ | ⟨i', hi', hxi', k, hk, hVeq⟩ | ⟨h0, h1, -⟩
  · exfalso
    linarith [e19_recip_pos hi]
  · have hii : i' = i := e19_recip_inj (hxi'.symm.trans hxi)
    subst hii
    exact ⟨k, fun w hw => by rw [hVeq]; exact hw⟩
  · exact absurd ⟨i, hi, hxi⟩ h1

lemma nbhd_mem_self {x : Example1619Space} {U : Set Example1619Space}
    (hU : U ∈ example1619Nbhd x) : x ∈ U := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq] at hU
  rcases hU with ⟨h0, I, hI, hIpos, P, hP, hUeq⟩ | ⟨i, hi, hxi, k, hk, hUeq⟩ | ⟨h0, h1, hUeq⟩
  · rw [hUeq]
    exact V19_zero_mem h0 hIpos hP
  · rw [hUeq]
    exact Or.inl hxi
  · rw [hUeq]
    exact Set.mem_singleton x

lemma nbhd_trans_aux (x y : Example1619Space) (U : Set Example1619Space) (hxU : x ∈ U)
    (hU : U ∈ example1619Nbhd y) : ∃ V ∈ example1619Nbhd x, V ⊆ U := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq] at hU
  rcases hU with ⟨hy0, I, hI, hIpos, P, hP, hUeq⟩ | ⟨i, hi, hyi, k, hk, hUeq⟩ | ⟨hy0, hy1, hUeq⟩
  · obtain rfl : U = V19 I P := hUeq
    have hxU' : (∀ i ∈ I, x.1 ∉ example1619Col i) ∧ ∀ i, x.1 ∉ P i := hxU
    by_cases hx0 : x.1 = 0
    · exact ⟨V19 I P, nbhd_mem_V19 hx0 I hI hIpos P hP, fun w hw => hw⟩
    · by_cases hr : ∃ m : ℕ, 0 < m ∧ x.1 = 1 / (m:ℝ)
      · obtain ⟨m, hm, hxm⟩ := hr
        obtain ⟨N, hN⟩ := e19_tail_avoid m (P m) (hP m).1
        refine ⟨T19 m (m^2 + N), nbhd_mem_T19 hm hxm (m^2 + N) (Nat.le_add_right _ _), ?_⟩
        intro w hw
        have hwcol : w.1 ∈ example1619Col m := T19_col (Nat.le_add_right _ _) hw
        refine V19_mem_iff.2 ⟨fun i hi hcol => ?_, fun i hPi => ?_⟩
        · have him : i ≠ m := fun h =>
            hxU'.1 i hi (by rw [hxm, h]; exact e19_col_iff.2 (Or.inl rfl))
          exact Set.disjoint_left.1 (e19_col_disjoint hm (hIpos i hi) (Ne.symm him)) hwcol hcol
        · by_cases him : i = m
          · rw [him] at hPi
            rcases T19_mem_iff.1 hw with hw1 | ⟨j, hj, hwj⟩
            · exact e19_iso_ne_recip ((hP m).2 hPi).1 m hw1
            · exact hN j (le_trans (Nat.le_add_left N (m^2)) hj) (by rw [← hwj]; exact hPi)
          · have hcolI := ((hP i).2 hPi).2
            have hi0 := e19_iso_col_pos ((hP i).2 hPi).1 hcolI
            exact Set.disjoint_left.1 (e19_col_disjoint hm hi0 (Ne.symm him)) hwcol hcolI
      · refine ⟨{x}, ?_, Set.singleton_subset_iff.2 hxU⟩
        rw [nbhd_eq_single hx0 hr]
        exact Set.mem_singleton _
  · obtain rfl : U = T19 i k := hUeq
    have hxU' : x.1 = 1 / (i:ℝ) ∨ ∃ j : ℕ, k ≤ j ∧ x.1 = 1 / (i:ℝ) + 1 / (j:ℝ) := hxU
    rcases hxU' with hxi | ⟨j, hj, hxj⟩
    · exact ⟨T19 i k, nbhd_mem_T19 hi hxi k hk, fun w hw => hw⟩
    · have hiso : x.1 ∈ example1619Iso := e19_iso_iff.2 ⟨i, j, hi, le_trans hk hj, hxj⟩
      have hn := nbhd_eq_single (e19_iso_pos hiso).ne'
        (fun ⟨m, _, hm⟩ => e19_iso_ne_recip hiso m hm)
      refine ⟨{x}, ?_, Set.singleton_subset_iff.2 hxU⟩
      rw [hn]
      exact Set.mem_singleton _
  · obtain rfl : U = {y} := hUeq
    have hxy : x = y := Set.mem_singleton_iff.1 hxU
    subst hxy
    refine ⟨{x}, ?_, subset_rfl⟩
    rw [nbhd_eq_single hy0 hy1]
    exact Set.mem_singleton _

lemma nbhd_inter_aux (x : Example1619Space) (U₁ U₂ : Set Example1619Space)
    (h₁ : U₁ ∈ example1619Nbhd x) (h₂ : U₂ ∈ example1619Nbhd x) :
    ∃ U ∈ example1619Nbhd x, U ⊆ U₁ ∩ U₂ := by
  by_cases hx0 : x.1 = 0
  · obtain ⟨I₁, hI₁, hpos₁, P₁, hP₁, rfl⟩ := nbhd_zero_form hx0 h₁
    obtain ⟨I₂, hI₂, hpos₂, P₂, hP₂, rfl⟩ := nbhd_zero_form hx0 h₂
    refine ⟨V19 (I₁ ∪ I₂) (fun i => P₁ i ∪ P₂ i),
      nbhd_mem_V19 hx0 (I₁ ∪ I₂) (hI₁.union hI₂) ?_ (fun i => P₁ i ∪ P₂ i) ?_, ?_⟩
    · intro i hi
      rcases hi with h | h
      · exact hpos₁ i h
      · exact hpos₂ i h
    · intro i
      exact ⟨(hP₁ i).1.union (hP₂ i).1, Set.union_subset (hP₁ i).2 (hP₂ i).2⟩
    · intro w hw
      obtain ⟨hw1, hw2⟩ := hw
      exact ⟨V19_mem_iff.2 ⟨fun i hi => hw1 i (Or.inl hi), fun i h => hw2 i (Or.inl h)⟩,
        V19_mem_iff.2 ⟨fun i hi => hw1 i (Or.inr hi), fun i h => hw2 i (Or.inr h)⟩⟩
  · by_cases hr : ∃ m : ℕ, 0 < m ∧ x.1 = 1 / (m:ℝ)
    · obtain ⟨m, hm, hxm⟩ := hr
      obtain ⟨k₁, hk₁, rfl⟩ := nbhd_recip_form hm hxm h₁
      obtain ⟨k₂, hk₂, rfl⟩ := nbhd_recip_form hm hxm h₂
      refine ⟨T19 m (max k₁ k₂), nbhd_mem_T19 hm hxm _ (le_trans hk₁ (le_max_left _ _)), ?_⟩
      exact Set.subset_inter (T19_mono (le_max_left _ _)) (T19_mono (le_max_right _ _))
    · have hn := nbhd_eq_single hx0 hr
      rw [hn, Set.mem_singleton_iff] at h₁ h₂
      refine ⟨{x}, ?_, ?_⟩
      · rw [hn]
        exact Set.mem_singleton _
      · rw [h₁, h₂]
        exact Set.subset_inter subset_rfl subset_rfl

lemma e19_sep_symm {x y : Example1619Space}
    (h : ∃ U ∈ example1619Nbhd y, ∃ V ∈ example1619Nbhd x, U ∩ V = ∅) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  obtain ⟨U, hU, V, hV, huv⟩ := h
  exact ⟨V, hV, U, hU, by rw [Set.inter_comm]; exact huv⟩

lemma e19_sep_zero_recip {x y : Example1619Space} (hx : x.1 = 0) {j : ℕ} (hj : 0 < j)
    (hy : y.1 = 1 / (j:ℝ)) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  refine ⟨V19 {j} (fun _ => ∅), nbhd_mem_V19 hx {j} (Set.finite_singleton j)
    (fun i hi => by rw [Set.mem_singleton_iff.1 hi]; exact hj) (fun _ => ∅)
    (fun _ => ⟨Set.finite_empty, Set.empty_subset _⟩),
    T19 j (j^2), nbhd_mem_T19 hj hy (j^2) le_rfl, ?_⟩
  refine e19_inter_empty (fun w hU hV => ?_)
  exact V19_not_col hU (Set.mem_singleton j) (T19_col le_rfl hV)

lemma e19_sep_zero_three {x y : Example1619Space} (hx : x.1 = 0) (hy0 : y.1 ≠ 0)
    (hy1 : ¬ ∃ j : ℕ, 0 < j ∧ y.1 = 1 / (j:ℝ)) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  have hyiso : y.1 ∈ example1619Iso :=
    e19_iso_of_set y.2 hy0 (fun m hm h => hy1 ⟨m, hm, h⟩)
  obtain ⟨a, ha, hya⟩ := e19_iso_mem_col hyiso
  have hP : ∀ m : ℕ, ({y.1} ∩ example1619Col m : Set ℝ).Finite ∧
      ({y.1} ∩ example1619Col m : Set ℝ) ⊆ example1619Iso ∩ example1619Col m := fun m =>
    ⟨(Set.finite_singleton y.1).subset Set.inter_subset_left,
      fun t ht => ⟨by rw [Set.mem_singleton_iff.1 ht.1]; exact hyiso, ht.2⟩⟩
  refine ⟨V19 ∅ (fun m => {y.1} ∩ example1619Col m),
    nbhd_mem_V19 hx ∅ Set.finite_empty (fun i hi => absurd hi (by simp))
      (fun m => {y.1} ∩ example1619Col m) hP,
    {y}, ?_, ?_⟩
  · rw [nbhd_eq_single hy0 hy1]
    exact Set.mem_singleton _
  · refine e19_inter_empty (fun w hU hV => ?_)
    have hwy : w = y := Set.mem_singleton_iff.1 hV
    exact V19_not_P hU a ⟨Set.mem_singleton_iff.2 (congrArg Subtype.val hwy), by rw [hwy]; exact hya⟩

lemma e19_sep_recip_recip {x y : Example1619Space} {i j : ℕ} (hi : 0 < i) (hj : 0 < j)
    (hij : i ≠ j) (hx : x.1 = 1 / (i:ℝ)) (hy : y.1 = 1 / (j:ℝ)) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  refine ⟨T19 i (i^2), nbhd_mem_T19 hi hx _ le_rfl, T19 j (j^2),
    nbhd_mem_T19 hj hy _ le_rfl, ?_⟩
  exact e19_inter_empty (fun w hU hV =>
    Set.disjoint_left.1 (e19_col_disjoint hi hj hij) (T19_col le_rfl hU) (T19_col le_rfl hV))

lemma e19_sep_recip_three {x y : Example1619Space} {i : ℕ} (hi : 0 < i) (hx : x.1 = 1 / (i:ℝ))
    (hy0 : y.1 ≠ 0) (hy1 : ¬ ∃ j : ℕ, 0 < j ∧ y.1 = 1 / (j:ℝ)) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  have hyiso : y.1 ∈ example1619Iso :=
    e19_iso_of_set y.2 hy0 (fun m hm h => hy1 ⟨m, hm, h⟩)
  obtain ⟨a, b, ha, hab, hyab⟩ := e19_iso_iff.1 hyiso
  have hk : i^2 ≤ i^2 + b + 1 := le_trans (Nat.le_add_right (i^2) b) (Nat.le_succ _)
  refine ⟨T19 i (i^2 + b + 1), nbhd_mem_T19 hi hx _ hk, {y}, ?_, ?_⟩
  · rw [nbhd_eq_single hy0 hy1]
    exact Set.mem_singleton _
  · refine e19_inter_empty (fun w hU hV => ?_)
    have hwy : w = y := Set.mem_singleton_iff.1 hV
    rcases T19_mem_iff.1 hU with h1 | ⟨j, hj, h2⟩
    · exact e19_iso_ne_recip hyiso i ((congrArg Subtype.val hwy).symm.trans h1)
    · have heq : 1 / (a:ℝ) + 1 / (b:ℝ) = 1 / (i:ℝ) + 1 / (j:ℝ) :=
        hyab.symm.trans ((congrArg Subtype.val hwy).symm.trans h2)
      have hij2 : i^2 ≤ j := le_trans hk hj
      have hbj := (e19_iso_eq ha hi hab hij2 heq).2
      rw [← hbj] at hj
      omega

lemma e19_sep_three_three {x y : Example1619Space} (hx0 : x.1 ≠ 0)
    (hx1 : ¬ ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i:ℝ)) (hy0 : y.1 ≠ 0)
    (hy1 : ¬ ∃ j : ℕ, 0 < j ∧ y.1 = 1 / (j:ℝ)) (hxy : x ≠ y) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  refine ⟨{x}, ?_, {y}, ?_, ?_⟩
  · rw [nbhd_eq_single hx0 hx1]
    exact Set.mem_singleton _
  · rw [nbhd_eq_single hy0 hy1]
    exact Set.mem_singleton _
  · refine e19_inter_empty (fun w hU hV => ?_)
    exact hxy ((Set.mem_singleton_iff.1 hU).symm.trans (Set.mem_singleton_iff.1 hV))

lemma nbhd_separated_aux' (x y : Example1619Space) (hxy : x ≠ y) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  by_cases hx0 : x.1 = 0
  · by_cases hy0 : y.1 = 0
    · exact absurd (Subtype.ext (hx0.trans hy0.symm)) hxy
    · by_cases hyr : ∃ j : ℕ, 0 < j ∧ y.1 = 1 / (j:ℝ)
      · obtain ⟨j, hj, hyj⟩ := hyr
        exact e19_sep_zero_recip hx0 hj hyj
      · exact e19_sep_zero_three hx0 hy0 hyr
  · by_cases hxr : ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i:ℝ)
    · obtain ⟨i, hi, hxi⟩ := hxr
      by_cases hy0 : y.1 = 0
      · exact e19_sep_symm (e19_sep_zero_recip hy0 hi hxi)
      · by_cases hyr : ∃ j : ℕ, 0 < j ∧ y.1 = 1 / (j:ℝ)
        · obtain ⟨j, hj, hyj⟩ := hyr
          by_cases hij : i = j
          · subst hij
            exact absurd (Subtype.ext (hxi.trans hyj.symm)) hxy
          · exact e19_sep_recip_recip hi hj hij hxi hyj
        · exact e19_sep_recip_three hi hxi hy0 hyr
    · by_cases hy0 : y.1 = 0
      · exact e19_sep_symm (e19_sep_zero_three hy0 hx0 hxr)
      · by_cases hyr : ∃ j : ℕ, 0 < j ∧ y.1 = 1 / (j:ℝ)
        · obtain ⟨j, hj, hyj⟩ := hyr
          exact e19_sep_symm (e19_sep_recip_three hj hyj hx0 hxr)
        · exact e19_sep_three_three hx0 hxr hy0 hyr hxy

end Nbhd

/-! ### Basic topology of the space -/

section Topo

lemma nbhdAx : NbhdSystemAxioms example1619Nbhd :=
  ⟨fun x => by
      by_cases h0 : x.1 = 0
      · exact ⟨_, nbhd_mem_V19 h0 ∅ Set.finite_empty (fun i hi => absurd hi (by simp))
          (fun _ => ∅) (fun _ => ⟨Set.finite_empty, Set.empty_subset _⟩)⟩
      · by_cases h1 : ∃ m : ℕ, 0 < m ∧ x.1 = 1 / (m:ℝ)
        · obtain ⟨m, hm, hxm⟩ := h1
          exact ⟨_, nbhd_mem_T19 hm hxm (m^2) le_rfl⟩
        · exact ⟨{x}, by rw [nbhd_eq_single h0 h1]; exact Set.mem_singleton _⟩,
    fun x U hU => nbhd_mem_self hU,
    fun x y U hxU hU => nbhd_trans_aux x y U hxU hU,
    fun x U₁ h₁ U₂ h₂ => nbhd_inter_aux x U₁ U₂ h₁ h₂⟩

lemma nbhd_isNbhd {x : Example1619Space} {U : Set Example1619Space}
    (hU : U ∈ example1619Nbhd x) : IsNbhd x U :=
  (nbhdAx.isNbhdSystem x).1 U hU

lemma isOpen_of_mem {x : Example1619Space} {U : Set Example1619Space}
    (hU : U ∈ example1619Nbhd x) : IsOpen U :=
  (nbhd_isNbhd hU).1

lemma nbhd_exists_sub {x : Example1619Space} {U : Set Example1619Space} (hU : IsNbhd x U) :
    ∃ V ∈ example1619Nbhd x, V ⊆ U := by
  obtain ⟨V, hV, -, hVU⟩ := (nbhdAx.isNbhdSystem x).2 U hU
  exact ⟨V, hV, hVU⟩

lemma nbhd_disj_aux (z : Example1619Space) {U : Set Example1619Space}
    (hU : U ∈ example1619Nbhd z) (w : Example1619Space) (hw : w ∉ U) :
    ∃ V ∈ example1619Nbhd w, V ∩ U = ∅ := by
  by_cases hz0 : z.1 = 0
  · obtain ⟨I, hI, hIpos, P, hP, rfl⟩ := nbhd_zero_form hz0 hU
    by_cases hw0 : w.1 = 0
    · exact absurd (V19_zero_mem hw0 hIpos hP) hw
    · by_cases hwr : ∃ m : ℕ, 0 < m ∧ w.1 = 1 / (m:ℝ)
      · obtain ⟨m, hm, hwm⟩ := hwr
        have hmI : m ∈ I := by
          by_contra hmI
          apply hw
          refine V19_mem_iff.2 ⟨fun i hi hcol => ?_, fun i hPi => ?_⟩
          · have him : i ≠ m := fun h => hmI (h ▸ hi)
            exact Set.disjoint_left.1 (e19_col_disjoint (hIpos i hi) hm him) hcol
              (e19_col_iff.2 (Or.inl hwm))
          · by_cases him : i = m
            · rw [him] at hPi
              exact e19_iso_ne_recip ((hP m).2 hPi).1 m hwm
            · have hcolI := ((hP i).2 hPi).2
              have hi0 := e19_iso_col_pos ((hP i).2 hPi).1 hcolI
              exact Set.disjoint_left.1 (e19_col_disjoint hm hi0 (Ne.symm him))
                (e19_col_iff.2 (Or.inl hwm)) hcolI
        refine ⟨T19 m (m^2), nbhd_mem_T19 hm hwm (m^2) le_rfl, e19_inter_empty (fun v hv hvU => ?_)⟩
        exact V19_not_col hvU hmI (T19_col le_rfl hv)
      · refine ⟨{w}, ?_, e19_inter_empty (fun v hv hvU => ?_)⟩
        · rw [nbhd_eq_single hw0 hwr]
          exact Set.mem_singleton _
        · have hvw : v = w := Set.mem_singleton_iff.1 hv
          rw [hvw] at hvU
          exact absurd hvU hw
  · simp only [example1619Nbhd, Set.mem_ofPred_eq] at hU
    by_cases hzr : ∃ i : ℕ, 0 < i ∧ z.1 = 1 / (i:ℝ)
    · obtain ⟨i, hi, hzi⟩ := hzr
      rcases hU with ⟨h0, -⟩ | ⟨i', hi', hzi', k, hk, hUeq⟩ | ⟨h0, h1, -⟩
      · exact absurd h0 hz0
      · obtain rfl : U = T19 i' k := hUeq
        have hii : i' = i := e19_recip_inj (hzi'.symm.trans hzi)
        subst hii
        by_cases hw0 : w.1 = 0
        · refine ⟨V19 {i'} (fun _ => ∅), nbhd_mem_V19 hw0 {i'} (Set.finite_singleton i')
            (fun m hm => by rw [Set.mem_singleton_iff.1 hm]; exact hi') (fun _ => ∅)
            (fun _ => ⟨Set.finite_empty, Set.empty_subset _⟩), ?_⟩
          exact e19_inter_empty (fun v hv hvT =>
            V19_not_col hv (Set.mem_singleton i') (T19_col hk hvT))
        · by_cases hwr : ∃ m : ℕ, 0 < m ∧ w.1 = 1 / (m:ℝ)
          · obtain ⟨m, hm, hwm⟩ := hwr
            have hmi : m ≠ i' := by
              rintro rfl
              exact hw (T19_mem_iff.2 (Or.inl hwm))
            refine ⟨T19 m (m^2), nbhd_mem_T19 hm hwm (m^2) le_rfl,
              e19_inter_empty (fun v hv hvT => ?_)⟩
            exact Set.disjoint_left.1 (e19_col_disjoint hm hi' hmi) (T19_col le_rfl hv)
              (T19_col hk hvT)
          · refine ⟨{w}, ?_, e19_inter_empty (fun v hv hvT => ?_)⟩
            · rw [nbhd_eq_single hw0 hwr]
              exact Set.mem_singleton _
            · have hvw : v = w := Set.mem_singleton_iff.1 hv
              rw [hvw] at hvT
              exact absurd hvT hw
      · exact absurd ⟨i, hi, hzi⟩ h1
    · rcases hU with ⟨h0, -⟩ | ⟨i, hi, hzi, -⟩ | ⟨-, -, hUeq⟩
      · exact absurd h0 hz0
      · exact absurd ⟨i, hi, hzi⟩ hzr
      · obtain rfl : U = {z} := hUeq
        have hwz : w ≠ z := fun h => hw (by rw [h]; exact Set.mem_singleton z)
        obtain ⟨U', hU', V', hV', hUV⟩ := nbhd_separated_aux' w z hwz
        refine ⟨U', hU', e19_inter_empty (fun v hv hvz => ?_)⟩
        have hvz' : v = z := Set.mem_singleton_iff.1 hvz
        have hzmem : z ∈ U' ∩ V' := ⟨by rw [← hvz']; exact hv, nbhd_mem_self hV'⟩
        rw [hUV] at hzmem
        simp at hzmem

lemma nbhd_isClosed_aux {z : Example1619Space} {U : Set Example1619Space}
    (hU : U ∈ example1619Nbhd z) : IsClosed U := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_exists_isNbhd_subset]
  intro w hw
  obtain ⟨V, hV, hVU⟩ := nbhd_disj_aux z hU w hw
  refine ⟨V, nbhd_isNbhd hV, fun v hv hvU => ?_⟩
  have hmem : v ∈ V ∩ U := ⟨hv, hvU⟩
  rw [hVU] at hmem
  simp at hmem

lemma t1_aux : T1Space Example1619Space := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  obtain ⟨U, hU, V, hV, hUV⟩ := nbhd_separated_aux' x y hxy
  refine ⟨U, isOpen_of_mem hU, nbhd_mem_self hU, ?_⟩
  intro hyU
  have hmem : y ∈ U ∩ V := ⟨hyU, nbhd_mem_self hV⟩
  rw [hUV] at hmem
  simp at hmem

lemma regular_aux : IsRegularSpace Example1619Space := by
  refine ⟨t1_aux, fun x F hF hx => ?_⟩
  obtain ⟨V, hV, hVF⟩ := nbhd_exists_sub (x := x) (U := Fᶜ) ⟨hF.isOpen_compl, hx⟩
  refine ⟨V, Vᶜ, isOpen_of_mem hV, (nbhd_isClosed_aux hV).isOpen_compl, nbhd_mem_self hV,
    fun y hy hyV => hVF hyV hy, ?_⟩
  exact e19_inter_empty (fun w h1 h2 => h2 h1)

lemma countable_col_aux (i : ℕ) : (example1619Col i).Countable := by
  refine Set.Countable.union (Set.countable_singleton _) ?_
  refine Set.Countable.mono ?_ (Set.countable_range (fun j : ℕ => 1 / (i:ℝ) + 1 / (j:ℝ)))
  rintro y ⟨j, _, rfl⟩
  exact ⟨j, rfl⟩

lemma countable_set_aux : example1619Set.Countable := by
  refine Set.Countable.union (Set.countable_singleton _) ?_
  exact Set.countable_iUnion fun i => countable_col_aux i.1

lemma countable_aux : Countable Example1619Space :=
  countable_set_aux.to_subtype

lemma perfectlyNormal_aux : IsPerfectlyNormal Example1619Space := by
  have := countable_aux
  refine ⟨isNormalSpace_of_countable_of_isRegularSpace Example1619Space inferInstance regular_aux,
    fun F hF => ?_⟩
  have hex : ∀ w : Example1619Space, ∃ G : Set Example1619Space,
      IsOpen G ∧ F ⊆ G ∧ (w ∉ F → w ∉ G) := by
    intro w
    by_cases hw : w ∈ F
    · exact ⟨univ, isOpen_univ, fun y _ => mem_univ y, fun h => absurd hw h⟩
    · obtain ⟨V, hV, hVF⟩ := nbhd_exists_sub (x := w) (U := Fᶜ) ⟨hF.isOpen_compl, hw⟩
      exact ⟨Vᶜ, (nbhd_isClosed_aux hV).isOpen_compl, fun y hy hyV => hVF hyV hy,
        fun _ hwV => hwV (nbhd_mem_self hV)⟩
  choose G hGo hFG hwG using hex
  have hEq : F = ⋂ w, G w := by
    apply Set.Subset.antisymm
    · intro y hy
      exact Set.mem_iInter.2 fun w => hFG w hy
    · intro y hy
      by_contra hyF
      exact hwG y hyF (Set.mem_iInter.1 hy y)
  rw [hEq]
  exact IsGδ.iInter_of_isOpen hGo

end Topo

/-! ### The point `0` and sequences -/

section Seq

lemma zero_closure_aux (z : Example1619Space) (hz : z.1 = 0) :
    z ∈ closure {w : Example1619Space | w.1 ≠ 0 ∧ ∀ i : ℕ, 0 < i → w.1 ≠ 1 / (i : ℝ)} := by
  rw [mem_closure_iff_forall_isNbhd]
  intro U hU
  obtain ⟨V, hV, hVU⟩ := nbhd_exists_sub hU
  obtain ⟨I, hI, hIpos, P, hP, rfl⟩ := nbhd_zero_form hz hV
  obtain ⟨N₁, hN₁⟩ := hI.bddAbove
  obtain ⟨m, hm_def⟩ : ∃ m : ℕ, m = N₁ + 1 := ⟨_, rfl⟩
  have hm : 0 < m := by omega
  have hmI : m ∉ I := fun h => by
    have := hN₁ h
    omega
  obtain ⟨N₂, hN₂⟩ := e19_tail_avoid m (P m) (hP m).1
  obtain ⟨j, hj_def⟩ : ∃ j : ℕ, j = m^2 + N₂ := ⟨_, rfl⟩
  have hjm : m^2 ≤ j := by
    rw [hj_def]
    exact Nat.le_add_right _ _
  have hjN : N₂ ≤ j := by
    rw [hj_def]
    exact Nat.le_add_left _ _
  have hwmem : (1:ℝ) / (m:ℝ) + 1 / (j:ℝ) ∈ example1619Col m :=
    e19_col_iff.2 (Or.inr ⟨j, hjm, rfl⟩)
  have hwiso : (1:ℝ) / (m:ℝ) + 1 / (j:ℝ) ∈ example1619Iso :=
    e19_iso_iff.2 ⟨m, j, hm, hjm, rfl⟩
  let w : Example1619Space := ⟨1 / (m:ℝ) + 1 / (j:ℝ), e19_col_subset hm hwmem⟩
  have hwV : w ∈ V19 I P := by
    refine V19_mem_iff.2 ⟨fun i hi hcol => ?_, fun i hPi => ?_⟩
    · have him : i ≠ m := fun h => hmI (h ▸ hi)
      exact Set.disjoint_left.1 (e19_col_disjoint (hIpos i hi) hm him) hcol hwmem
    · by_cases him : i = m
      · rw [him] at hPi
        exact hN₂ j hjN hPi
      · have hcolI := ((hP i).2 hPi).2
        have hi0 := e19_iso_col_pos ((hP i).2 hPi).1 hcolI
        exact Set.disjoint_left.1 (e19_col_disjoint hm hi0 (Ne.symm him)) hwmem hcolI
  refine ⟨w, hVU hwV, ?_⟩
  exact ⟨(e19_iso_pos hwiso).ne', fun i _ => e19_iso_ne_recip hwiso i⟩

lemma not_seqLim_aux (s : ℕ → Example1619Space)
    (hs : ∀ n, s n ∈ {w : Example1619Space | w.1 ≠ 0 ∧ ∀ i : ℕ, 0 < i → w.1 ≠ 1 / (i : ℝ)})
    (z : Example1619Space) (hz : z.1 = 0) : z ∉ seqLim s := by
  intro hlim
  have hT : Tendsto s atTop (𝓝 z) := mem_seqLim_iff.1 hlim
  have hisoS : ∀ n, (s n).1 ∈ example1619Iso := by
    intro n
    have hn : (s n).1 ≠ 0 ∧ ∀ i : ℕ, 0 < i → (s n).1 ≠ 1 / (i : ℝ) := hs n
    exact e19_iso_of_set (s n).2 hn.1 (fun m hm => hn.2 m hm)
  by_cases hA : ∃ m : ℕ, 0 < m ∧ {n | (s n).1 ∈ example1619Col m}.Infinite
  · obtain ⟨m, hm, hinf⟩ := hA
    have hU : V19 {m} (fun _ => ∅) ∈ example1619Nbhd z :=
      nbhd_mem_V19 hz {m} (Set.finite_singleton m)
        (fun i hi => by rw [Set.mem_singleton_iff.1 hi]; exact hm) (fun _ => ∅)
        (fun _ => ⟨Set.finite_empty, Set.empty_subset _⟩)
    have hzU : z ∈ V19 {m} (fun _ => ∅) := nbhd_mem_self hU
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (tendsto_nhds.1 hT _ (isOpen_of_mem hU) hzU)
    apply hinf
    refine (Set.finite_lt_nat N).subset ?_
    intro n hn
    show n < N
    by_contra hnN
    have hsn := hN n (Nat.le_of_not_lt hnN)
    exact V19_not_col hsn (Set.mem_singleton m) hn
  · have hfin : ∀ m : ℕ, {n | (s n).1 ∈ example1619Col m}.Finite := by
      intro m
      by_cases hm : 0 < m
      · by_contra hcon
        exact hA ⟨m, hm, hcon⟩
      · have hm0 : m = 0 := by omega
        subst hm0
        refine Set.finite_empty.subset ?_
        intro n hn
        exact (e19_iso_not_col_zero (hisoS n) hn).elim
    obtain ⟨Pf, hPf⟩ : ∃ Pf : ℕ → Set ℝ,
        ∀ m, Pf m = (fun n => (s n).1) '' {n | (s n).1 ∈ example1619Col m} :=
      ⟨_, fun m => rfl⟩
    have hPfin : ∀ m, (Pf m).Finite ∧ Pf m ⊆ example1619Iso ∩ example1619Col m := by
      intro m
      rw [hPf]
      refine ⟨(hfin m).image _, ?_⟩
      rintro y ⟨n, hn, rfl⟩
      exact ⟨hisoS n, hn⟩
    have hU2 : V19 ∅ Pf ∈ example1619Nbhd z :=
      nbhd_mem_V19 hz ∅ Set.finite_empty (fun i hi => absurd hi (by simp)) Pf hPfin
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1
      (tendsto_nhds.1 hT _ (isOpen_of_mem hU2) (nbhd_mem_self hU2))
    have hsN := hN N le_rfl
    obtain ⟨a, ha, hacol⟩ := e19_iso_mem_col (hisoS N)
    have hmemPf : (s N).1 ∈ Pf a := by
      rw [hPf]
      exact ⟨N, hacol, rfl⟩
    exact V19_not_P hsN a hmemPf

lemma not_frechet_aux : ¬ IsFrechetSpace Example1619Space := by
  intro h
  have h0 : (0:ℝ) ∈ example1619Set := Set.mem_union_left _ (Set.mem_singleton _)
  let z0 : Example1619Space := ⟨0, h0⟩
  obtain ⟨s, hs, hlim⟩ := h
    {w : Example1619Space | w.1 ≠ 0 ∧ ∀ i : ℕ, 0 < i → w.1 ≠ 1 / (i : ℝ)} z0
    (zero_closure_aux z0 rfl)
  exact not_seqLim_aux s hs z0 rfl hlim

lemma recip_mem_of_closure {A : Set Example1619Space}
    (H : ∀ s : ℕ → Example1619Space, (∀ n, s n ∈ A) → ∀ x ∈ seqLim s, x ∈ A)
    {x : Example1619Space} (hx : x ∈ closure A) {i : ℕ} (hi : 0 < i)
    (hxi : x.1 = 1 / (i:ℝ)) : x ∈ A := by
  have hex : ∀ n : ℕ, ∃ a : Example1619Space, a ∈ A ∧ a ∈ T19 i (i^2 + n) := by
    intro n
    obtain ⟨a, haT, haA⟩ := mem_closure_iff_forall_isNbhd.1 hx _
      (nbhd_isNbhd (nbhd_mem_T19 hi hxi (i^2 + n) (Nat.le_add_right _ _)))
    exact ⟨a, haA, haT⟩
  choose a haA haT using hex
  apply H a haA x
  rw [mem_seqLim_iff, tendsto_nhds]
  intro V hVo hxV
  obtain ⟨V', hV', hV'V⟩ := nbhd_exists_sub (⟨hVo, hxV⟩ : IsNbhd x V)
  obtain ⟨k, hk⟩ := T19_sub_of_nbhd hi hxi hV'
  show ∀ᶠ n in atTop, a n ∈ V
  refine Filter.eventually_atTop.2 ⟨k, fun n hn => hV'V (hk ?_)⟩
  rcases T19_mem_iff.1 (haT n) with h | ⟨j, hj, h⟩
  · exact T19_mem_iff.2 (Or.inl h)
  · exact T19_mem_iff.2 (Or.inr ⟨j, le_trans hn (le_trans (Nat.le_add_left n (i^2)) hj), h⟩)

lemma isSequential_aux : IsSequentialSpace Example1619Space := by
  intro A
  constructor
  · intro hA s hs x hx
    exact hA.mem_of_tendsto (mem_seqLim_iff.1 hx) (Filter.Eventually.of_forall hs)
  · intro H
    rw [← closure_subset_iff_isClosed]
    intro x hx
    by_cases hx0 : x.1 = 0
    · by_contra hxA
      obtain ⟨J, hJdef⟩ : ∃ J : Set ℕ,
          J = {i : ℕ | 0 < i ∧ ∃ w : Example1619Space, w ∈ closure A ∧ w.1 = 1 / (i:ℝ)} :=
        ⟨_, rfl⟩
      have hJ : ∀ i, i ∈ J ↔ (0 < i ∧ ∃ w : Example1619Space, w ∈ closure A ∧ w.1 = 1 / (i:ℝ)) := by
        intro i
        rw [hJdef]
        rfl
      by_cases hJf : J.Finite
      · obtain ⟨Pf, hPf⟩ : ∃ Pf : ℕ → Set ℝ, ∀ i, Pf i = {y | y ∈ example1619Iso ∧
            y ∈ example1619Col i ∧ (∃ w ∈ A, w.1 = y) ∧ i ∉ J} := ⟨_, fun i => rfl⟩
        have hPfin : ∀ i, (Pf i).Finite ∧ Pf i ⊆ example1619Iso ∩ example1619Col i := by
          intro i
          refine ⟨?_, fun y hy => ?_⟩
          · by_cases hiJ : i ∈ J
            · refine Set.finite_empty.subset (fun y hy => ?_)
              rw [hPf] at hy
              exact absurd hiJ hy.2.2.2
            · by_cases hi0 : i = 0
              · refine Set.finite_empty.subset (fun y hy => ?_)
                rw [hPf] at hy
                subst hi0
                exact (e19_iso_not_col_zero hy.1 hy.2.1).elim
              · have hpos : 0 < i := Nat.pos_of_ne_zero hi0
                obtain ⟨p, hp⟩ : ∃ p : Example1619Space, p.1 = 1 / (i:ℝ) :=
                  ⟨⟨_, e19_col_subset hpos (e19_col_iff.2 (Or.inl rfl))⟩, rfl⟩
                have hpc : p ∉ closure A := fun h => hiJ ((hJ i).2 ⟨hpos, p, h, hp⟩)
                have hsep : ∃ o, IsOpen o ∧ p ∈ o ∧ o ∩ A = ∅ := by
                  by_contra hcon
                  apply hpc
                  rw [mem_closure_iff]
                  intro o ho hpo
                  by_contra hne
                  exact hcon ⟨o, ho, hpo, Set.not_nonempty_iff_eq_empty.1 hne⟩
                obtain ⟨o, ho, hpo, hoA⟩ := hsep
                obtain ⟨V', hV', hV'o⟩ := nbhd_exists_sub (⟨ho, hpo⟩ : IsNbhd p o)
                obtain ⟨k, hk⟩ := T19_sub_of_nbhd hpos hp hV'
                refine Set.Finite.subset
                  ((Set.finite_Ico (i^2) k).image (fun j : ℕ => 1 / (i:ℝ) + 1 / (j:ℝ)))
                  (fun y hy => ?_)
                rw [hPf] at hy
                obtain ⟨hyiso, hycol, ⟨w, hwA, hwy⟩, -⟩ := hy
                have hwT : w ∉ T19 i k := fun h => by
                  have hwo : w ∈ o ∩ A := ⟨hV'o (hk h), hwA⟩
                  rw [hoA] at hwo
                  simp at hwo
                rcases e19_col_iff.1 hycol with h1 | ⟨j, hj, h2⟩
                · exact absurd h1 (e19_iso_ne_recip hyiso i)
                · refine ⟨j, ⟨hj, ?_⟩, h2.symm⟩
                  by_contra hjk
                  exact hwT (T19_mem_iff.2 (Or.inr ⟨j, not_lt.1 hjk, hwy.trans h2⟩))
          · rw [hPf] at hy
            exact ⟨hy.1, hy.2.1⟩
        have hVfin : V19 J Pf ∈ example1619Nbhd x :=
          nbhd_mem_V19 hx0 J hJf (fun i hi => ((hJ i).1 hi).1) Pf hPfin
        obtain ⟨w, hwV, hwA⟩ := mem_closure_iff_forall_isNbhd.1 hx _ (nbhd_isNbhd hVfin)
        by_cases hw0 : w.1 = 0
        · have hwx : w = x := Subtype.ext (hw0.trans hx0.symm)
          exact hxA (by rw [← hwx]; exact hwA)
        · rcases e19_set_classify w.2 with h | ⟨i, hi, hwi⟩
          · exact hw0 h
          · rcases e19_col_iff.1 hwi with h1 | ⟨j, hj, h2⟩
            · exact V19_not_col hwV ((hJ i).2 ⟨hi, w, subset_closure hwA, h1⟩) hwi
            · by_cases hiJ : i ∈ J
              · exact V19_not_col hwV hiJ hwi
              · have hiso : w.1 ∈ example1619Iso := e19_iso_iff.2 ⟨i, j, hi, hj, h2⟩
                have hmem : w.1 ∈ Pf i := by
                  rw [hPf]
                  exact ⟨hiso, hwi, ⟨w, hwA, rfl⟩, hiJ⟩
                exact V19_not_P hwV i hmem
      · have hJ' : (Set.ofPred fun i : ℕ => i ∈ J).Infinite := hJf
        obtain ⟨e, hemem, hstrict⟩ : ∃ e : ℕ → ℕ, (∀ n, e n ∈ J) ∧ StrictMono e :=
          ⟨Nat.nth (fun i => i ∈ J), Nat.nth_mem_of_infinite hJ', Nat.nth_strictMono hJ'⟩
        have hen : ∀ n, n ≤ e n := fun n => hstrict.id_le n
        have hsAll : ∀ n, ∃ w : Example1619Space, w ∈ A ∧ w.1 = 1 / ((e n : ℕ) : ℝ) := by
          intro n
          obtain ⟨hpos, w, hwc, hwv⟩ := (hJ (e n)).1 (hemem n)
          exact ⟨w, recip_mem_of_closure H hwc hpos hwv, hwv⟩
        choose s hsA hsv using hsAll
        apply hxA
        apply H s hsA x
        rw [mem_seqLim_iff, tendsto_nhds]
        intro V hVo hxV
        obtain ⟨V', hV', hV'V⟩ := nbhd_exists_sub (⟨hVo, hxV⟩ : IsNbhd x V)
        obtain ⟨I, hI, hIpos, P, hP, rfl⟩ := nbhd_zero_form hx0 hV'
        obtain ⟨M, hM⟩ := hI.bddAbove
        show ∀ᶠ n in atTop, s n ∈ V
        refine Filter.eventually_atTop.2 ⟨M + 1, fun n hn => hV'V ?_⟩
        have heI : e n ∉ I := fun h => by
          have h1 := hM h
          have h2 := hen n
          omega
        have hepos : 0 < e n := ((hJ (e n)).1 (hemem n)).1
        refine V19_mem_iff.2 ⟨fun i hi hcol => ?_, fun i hPi => ?_⟩
        · rw [hsv n] at hcol
          have h3 := e19_recip_col_eq hepos (hIpos i hi) hcol
          exact heI (h3 ▸ hi)
        · rw [hsv n] at hPi
          exact e19_iso_ne_recip ((hP i).2 hPi).1 (e n) rfl
    · by_cases hr : ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i:ℝ)
      · obtain ⟨i, hi, hxi⟩ := hr
        exact recip_mem_of_closure H hx hi hxi
      · have hn := nbhd_eq_single hx0 hr
        have hopen : IsOpen ({x} : Set Example1619Space) :=
          isOpen_of_mem (by rw [hn]; exact Set.mem_singleton _)
        obtain ⟨y, hyx, hyA⟩ := mem_closure_iff.1 hx {x} hopen (Set.mem_singleton x)
        rw [Set.mem_singleton_iff.1 hyx] at hyA
        exact hyA

end Seq

/-! ### The theorems of Engelking 1.6.19 -/


/-! ### The theorems of Engelking 1.6.19 -/

/-- Engelking 1.6.19. The columns `X_i` (for `i ≥ 1`) of the space of Example 1.6.19 are
pairwise disjoint. -/
theorem disjoint_example1619Col {i k : ℕ} (hi : 0 < i) (hk : 0 < k) (hik : i ≠ k) :
    Disjoint (example1619Col i) (example1619Col k) :=
  e19_col_disjoint hi hk hik

/-- Engelking 1.6.19. A point of the form `1/i + 1/j` has neighbourhood system `{{x}}`
(its only neighbourhood is the singleton). -/
theorem example1619Nbhd_of_mem_iso (z : Example1619Space) (hz : z.1 ∈ example1619Iso) :
    example1619Nbhd z = {({z} : Set Example1619Space)} :=
  nbhd_eq_single (e19_iso_pos hz).ne' (fun ⟨m, _, h⟩ => e19_iso_ne_recip hz m h)

/-- Engelking 1.6.19. A point of the form `1/i + 1/j` is an isolated point of the space,
i.e. its singleton is open. -/
theorem isOpen_singleton_of_mem_example1619Iso (z : Example1619Space)
    (hz : z.1 ∈ example1619Iso) :
    IsOpen ({z} : Set Example1619Space) :=
  isOpen_of_mem (by rw [example1619Nbhd_of_mem_iso z hz]; exact Set.mem_singleton _)

/-- Engelking 1.6.19. The neighbourhood system `example1619Nbhd` satisfies (BP1)-(BP3). -/
theorem nbhdSystemAxioms_example1619Nbhd : NbhdSystemAxioms example1619Nbhd :=
  nbhdAx

/-- Engelking 1.6.19. The neighbourhood system `example1619Nbhd` satisfies (BP4). -/
theorem nbhdSystemSeparated_example1619Nbhd : NbhdSystemSeparated example1619Nbhd :=
  fun x y hxy => nbhd_separated_aux' x y hxy

/-- Engelking 1.6.19. The space of Example 1.6.19 is Hausdorff. -/
theorem t2Space_example1619 : T2Space Example1619Space :=
  ⟨fun x y hxy => by
    obtain ⟨U, hU, V, hV, hUV⟩ := nbhd_separated_aux' x y hxy
    exact ⟨U, V, isOpen_of_mem hU, isOpen_of_mem hV, nbhd_mem_self hU, nbhd_mem_self hV,
      Set.disjoint_iff_inter_eq_empty.2 hUV⟩⟩

/-- Engelking 1.6.19. Every member of the neighbourhood system of every point of the space of
Example 1.6.19 is an open-and-closed set. -/
theorem isClopen_of_mem_example1619Nbhd (z : Example1619Space)
    (U : Set Example1619Space) (hU : U ∈ example1619Nbhd z) :
    IsClopen U :=
  ⟨nbhd_isClosed_aux hU, isOpen_of_mem hU⟩

/-- Engelking 1.6.19. The space of Example 1.6.19 is regular. -/
theorem isRegularSpace_example1619 : IsRegularSpace Example1619Space :=
  regular_aux

/-- Engelking 1.6.19. The space of Example 1.6.19 is perfectly normal. -/
theorem isPerfectlyNormal_example1619 : IsPerfectlyNormal Example1619Space :=
  perfectlyNormal_aux

/-- Engelking 1.6.19. The space of Example 1.6.19 is countable. -/
theorem countable_example1619 : Countable Example1619Space :=
  countable_aux

/-- Engelking 1.6.19. The space of Example 1.6.19 is not first-countable. -/
theorem not_firstCountable_example1619 : ¬ FirstCountable Example1619Space :=
  fun h => not_frechet_aux (isFrechetSpace_of_firstCountable h)

/-- Engelking 1.6.19. The point `0` of the space of Example 1.6.19 lies in the closure of the
set of points other than `0` and the points `1/i` (`i ≥ 1`). -/
theorem zero_mem_closure_example1619 (z : Example1619Space) (hz : z.1 = 0) :
    z ∈ closure {w : Example1619Space | w.1 ≠ 0 ∧ ∀ i : ℕ, 0 < i → w.1 ≠ 1 / (i : ℝ)} :=
  zero_closure_aux z hz

/-- Engelking 1.6.19. No sequence of points of the set of points other than `0` and the points
`1/i` (`i ≥ 1`) converges to `0` in the space of Example 1.6.19. -/
theorem not_seqLim_zero_example1619 (s : ℕ → Example1619Space)
    (hs : ∀ n, s n ∈ {w : Example1619Space | w.1 ≠ 0 ∧ ∀ i : ℕ, 0 < i → w.1 ≠ 1 / (i : ℝ)})
    (z : Example1619Space) (hz : z.1 = 0) :
    z ∉ seqLim s :=
  not_seqLim_aux s hs z hz

/-- Engelking 1.6.19. The space of Example 1.6.19 is not a Fréchet space. -/
theorem not_isFrechetSpace_example1619 : ¬ IsFrechetSpace Example1619Space :=
  not_frechet_aux

/-- Engelking 1.6.19. The space of Example 1.6.19 is a sequential space. -/
theorem isSequentialSpace_example1619 : IsSequentialSpace Example1619Space :=
  isSequential_aux

end Engelking

end I1_6_19

section I1_6_2

open Set Topology
namespace Engelking

-- LOCAL DEF: the index set Σ of 1.6.2 is the set of negative rationals, ordered by ≤ as a subtype of ℚ.
-- LOCAL DEF: the net S of 1.6.2, indexed by the negative rationals, with x_r = r.
/-- Engelking 1.6.2. The net `S = {x_r, r ∈ Σ}` in `ℝ`, where `Σ` is the set of negative rationals
directed by `≤` and `x_r = r`. -/
def ex162NegRatNet : Net.{0, 0} ℝ where
  Idx := {q : ℚ // q < 0}
  pt := fun r => (r.1 : ℝ)
  nonempty := ⟨⟨-1, by norm_num⟩⟩

-- LOCAL DEF: the net S' of 1.6.2, indexed by the positive integers, with x_n = -1/n.
/-- Engelking 1.6.2. The net `S' = {x_n, n ∈ Σ'}` in `ℝ`, where `Σ'` is the set of positive
integers directed by `≤` and `x_n = -1/n`. -/
noncomputable def ex162PosIntNet : Net.{0, 0} ℝ where
  Idx := ℕ+
  pt := fun n => -1 / ((n : ℕ) : ℝ)

-- LOCAL DEF: the map φ(n) = -1/n from Σ' into Σ used in 1.6.2 to compare S' with S.
/-- Engelking 1.6.2. The map `φ(n) = -1/n` from the positive integers into the negative rationals. -/
def ex162Phi (n : ℕ+) : {q : ℚ // q < 0} :=
  ⟨-1 / ((n : ℕ) : ℚ), div_neg_of_neg_of_pos (by norm_num) (Nat.cast_pos.mpr n.pos)⟩

/-- Engelking 1.6.2. The net `S` in `ℝ` (indexed by the negative rationals) converges to `0`. -/
theorem ex162NegRatNet_isLimit_zero : ex162NegRatNet.IsLimit 0 := by
  -- Given a neighbourhood of `0`, pick a negative rational `q` inside its ball; every index
  -- above `q` gives a value between `q` and `0`, hence inside the neighbourhood.
  intro U hU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU.1 0 hU.2
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show -ε < (0 : ℝ) by linarith)
  have hq : q < 0 := by exact_mod_cast hq2
  refine ⟨⟨q, hq⟩, fun σ hσ => ?_⟩
  have h1 : q ≤ σ.1 := hσ
  have h2 : (q : ℝ) ≤ (σ.1 : ℝ) := by exact_mod_cast h1
  have h3 : ((σ.1 : ℚ) : ℝ) < 0 := by exact_mod_cast σ.2
  show ((σ.1 : ℚ) : ℝ) ∈ U
  apply hball
  rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_lt]
  constructor <;> linarith

/-- Engelking 1.6.2. The limit of the net `S` is unique: the set of its limits is exactly `{0}`. -/
theorem ex162NegRatNet_lim_eq_singleton : ex162NegRatNet.lim = {0} := by
  ext x
  rw [mem_singleton_iff]
  constructor
  · intro hx
    -- uniqueness of limits in the Hausdorff space `ℝ`
    exact tendsto_nhds_unique (Net.mem_lim_iff.1 hx)
      (Net.mem_lim_iff.1 ex162NegRatNet_isLimit_zero)
  · rintro rfl
    exact ex162NegRatNet_isLimit_zero

/-- Engelking 1.6.2. The set consisting of the negative rationals together with their limit `0`
is not closed in `ℝ`. -/
theorem not_isClosed_insert_zero_negRat :
    ¬ IsClosed (insert (0 : ℝ) {x : ℝ | ∃ q : ℚ, q < 0 ∧ x = (q : ℝ)}) := by
  intro hA
  -- a negative irrational lies in the closure of the negative rationals but not in the set
  obtain ⟨y, hyneg, hyirr⟩ : ∃ y : ℝ, y < 0 ∧ Irrational y :=
    ⟨-Real.sqrt 2, by linarith [Real.sqrt_pos.2 (show (0 : ℝ) < 2 by norm_num)],
      irrational_sqrt_two.neg⟩
  have hsub : {x : ℝ | ∃ q : ℚ, q < 0 ∧ x = (q : ℝ)} ⊆
      insert (0 : ℝ) {x : ℝ | ∃ q : ℚ, q < 0 ∧ x = (q : ℝ)} :=
    fun x hx => Or.inr hx
  have hymem : y ∈ closure {x : ℝ | ∃ q : ℚ, q < 0 ∧ x = (q : ℝ)} := by
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show y - ε < y by linarith)
    have hq0 : q < 0 := by
      have : (q : ℝ) < 0 := by linarith
      exact_mod_cast this
    refine ⟨(q : ℝ), ⟨q, hq0, rfl⟩, ?_⟩
    rw [Real.dist_eq, abs_of_pos (show (0 : ℝ) < y - q by linarith)]
    linarith
  rcases closure_minimal hsub hA hymem with h | ⟨q, -, hqe⟩
  · linarith
  · exact hyirr ⟨q, hqe.symm⟩

/-- Engelking 1.6.2. The map `φ` from the positive integers to the negative rationals is
nondecreasing. -/
theorem ex162Phi_monotone : Monotone ex162Phi := by
  intro a b hab
  show -1 / ((a : ℕ) : ℚ) ≤ -1 / ((b : ℕ) : ℚ)
  have ha : (0 : ℚ) < ((a : ℕ) : ℚ) := by exact_mod_cast a.pos
  have hab' : ((a : ℕ) : ℚ) ≤ ((b : ℕ) : ℚ) := Nat.cast_le.2 (show (a : ℕ) ≤ (b : ℕ) from hab)
  have h1 : (1 : ℚ) / ((b : ℕ) : ℚ) ≤ 1 / ((a : ℕ) : ℚ) := one_div_le_one_div_of_le ha hab'
  rw [neg_div, neg_div]
  linarith

/-- Engelking 1.6.2. The image of `φ` is cofinal in the negative rationals: every negative
rational is below some value `φ(n)`. -/
theorem ex162Phi_range_cofinal :
    ∀ σ : {q : ℚ // q < 0}, ∃ τ ∈ Set.range ex162Phi, σ ≤ τ := by
  rintro ⟨q, hq⟩
  -- choose `n` with `1/(-q) < n`; then `φ(n+1) = -1/(n+1) ≥ q`
  have hpos : (0 : ℚ) < -q := by linarith
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / -q)
  have h1 : 1 < (n : ℚ) * (-q) := (div_lt_iff₀ hpos).1 hn
  refine ⟨ex162Phi n.succPNat, ⟨n.succPNat, rfl⟩, ?_⟩
  show q ≤ -1 / (((n.succPNat : ℕ+) : ℕ) : ℚ)
  rw [Nat.succPNat_coe, Nat.succ_eq_add_one]
  push_cast
  have hden : (0 : ℚ) < (n : ℚ) + 1 := by positivity
  rw [neg_div, le_neg, div_le_iff₀ hden]
  nlinarith

/-- Engelking 1.6.2. The net `S'` is finer than the net `S`. -/
theorem ex162PosIntNet_isFiner_negRat : ex162PosIntNet.IsFiner ex162NegRatNet := by
  refine ⟨ex162Phi, fun σ₀ => ?_, fun (n : ℕ+) => ?_⟩
  · obtain ⟨τ, ⟨m, rfl⟩, hm⟩ := ex162Phi_range_cofinal σ₀
    exact ⟨m, fun σ' hσ' => le_trans hm (ex162Phi_monotone hσ')⟩
  · show (((-1 / ((n : ℕ) : ℚ)) : ℚ) : ℝ) = -1 / ((n : ℕ) : ℝ)
    push_cast
    ring

/-- Engelking 1.6.2. The net `S'` converges to `0`, the same limit as `S`. -/
theorem ex162PosIntNet_isLimit_zero : ex162PosIntNet.IsLimit 0 :=
  Net.isLimit_of_isFiner_of_isLimit ex162PosIntNet_isFiner_negRat
    ex162NegRatNet_isLimit_zero

end Engelking

end I1_6_2

section I1_6_20

open Set Topology
namespace Engelking

-- LOCAL DEF
/-- Engelking 1.6.20. The points `1/i` (`i ≥ 1`) of the space of Example 1.6.19; these are the
points removed in the modification. -/
def example1620Removed : Set Example1619Space := {x | ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i : ℝ)}

-- LOCAL DEF
/-- Engelking 1.6.20. The modified space `Y = X \ {1, 1/2, 1/3, …}` of Example 1.6.19, carrying
the subspace topology (its open sets are the intersections `Y ∩ U` with `U` open in `X`). -/
abbrev Example1620Space : Type := ↥(example1620Removed)ᶜ

/-! ### Auxiliary facts about the space of Example 1.6.19 -/

section Aux

theorem ex1620_one_div_pos {i : ℕ} (hi : 0 < i) : (0:ℝ) < 1 / (i:ℝ) := by
  have : (0:ℝ) < i := by exact_mod_cast hi
  positivity

theorem ex1620_mem_removed {x : Example1619Space} :
    x ∈ example1620Removed ↔ ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i:ℝ) := Iff.rfl

theorem ex1620_le_of_mem_col {x : ℝ} {i : ℕ} (hx : x ∈ example1619Col i) :
    1 / (i:ℝ) ≤ x := by
  rcases hx with hx | ⟨j, -, rfl⟩
  · exact le_of_eq (Set.mem_singleton_iff.1 hx).symm
  · have : (0:ℝ) ≤ 1 / (j:ℝ) := by positivity
    linarith

theorem ex1620_col_le {k : ℕ} (hk : 0 < k) {x : ℝ} (hx : x ∈ example1619Col k) :
    x ≤ 1 / (k:ℝ) + 1 / ((k:ℝ))^2 := by
  have hk' : (0:ℝ) < k := by exact_mod_cast hk
  rcases hx with hx | ⟨j, hj, rfl⟩
  · have hx' := Set.mem_singleton_iff.1 hx
    rw [hx']
    have : (0:ℝ) ≤ 1 / ((k:ℝ))^2 := by positivity
    linarith
  · have hj' : ((k:ℝ))^2 ≤ (j:ℝ) := by exact_mod_cast hj
    have : 1 / (j:ℝ) ≤ 1 / ((k:ℝ))^2 := one_div_le_one_div_of_le (pow_pos hk' 2) hj'
    linarith

theorem ex1620_key {i k : ℕ} (hi : 0 < i) (hik : i < k) :
    1 / (k:ℝ) + 1 / ((k:ℝ))^2 < 1 / (i:ℝ) := by
  have hk : 0 < k := lt_trans hi hik
  have hi' : (0:ℝ) < i := by exact_mod_cast hi
  have hk' : (0:ℝ) < k := by exact_mod_cast hk
  have h3n : i + 1 ≤ k := hik
  have h3 : (i:ℝ) + 1 ≤ k := by exact_mod_cast h3n
  have h4 : (i:ℝ) < k := by exact_mod_cast hik
  have h5 : (0:ℝ) < (k:ℝ)^2 - k * i - i := by
    nlinarith [mul_le_mul_of_nonneg_left h3 hk'.le]
  rw [div_add_div _ _ hk'.ne' (pow_pos hk' 2).ne', div_lt_div_iff₀ (mul_pos hk' (pow_pos hk' 2)) hi']
  nlinarith [mul_pos hk' h5]

/-- Columns are pairwise disjoint. -/
theorem ex1620_col_disj {i k : ℕ} (hi : 0 < i) (hk : 0 < k) {x : ℝ}
    (hxi : x ∈ example1619Col i) (hxk : x ∈ example1619Col k) : i = k := by
  rcases lt_trichotomy i k with h | h | h
  · exfalso
    have h1 := ex1620_le_of_mem_col hxi
    have h2 := ex1620_col_le hk hxk
    have h3 := ex1620_key hi h
    linarith
  · exact h
  · exfalso
    have h1 := ex1620_le_of_mem_col hxk
    have h2 := ex1620_col_le hi hxi
    have h3 := ex1620_key hk h
    linarith

theorem ex1620_tail_avoid {i : ℕ} (_hi : 0 < i) {F : Set ℝ} (hF : F.Finite) :
    ∃ k : ℕ, i ^ 2 ≤ k ∧ ∀ j : ℕ, k ≤ j → (1 / (i:ℝ) + 1 / (j:ℝ)) ∉ F := by
  have hinj : Function.Injective (fun j : ℕ => 1 / (i:ℝ) + 1 / (j:ℝ)) := by
    intro a b hab
    have hab' : 1 / (i:ℝ) + 1 / (a:ℝ) = 1 / (i:ℝ) + 1 / (b:ℝ) := hab
    have h1 : (1:ℝ) / (a:ℝ) = 1 / (b:ℝ) := add_left_cancel hab'
    rcases Nat.eq_zero_or_pos a with rfl | ha <;> rcases Nat.eq_zero_or_pos b with rfl | hb
    · rfl
    · rw [Nat.cast_zero, div_zero] at h1
      have : (0:ℝ) < 1 / (b:ℝ) := ex1620_one_div_pos hb
      linarith
    · rw [Nat.cast_zero, div_zero] at h1
      have : (0:ℝ) < 1 / (a:ℝ) := ex1620_one_div_pos ha
      linarith
    · rw [one_div, one_div, inv_inj] at h1
      exact_mod_cast h1
  have hS : ((fun j : ℕ => 1 / (i:ℝ) + 1 / (j:ℝ)) ⁻¹' F).Finite := hF.preimage hinj.injOn
  obtain ⟨M, hM⟩ := hS.bddAbove
  refine ⟨max (i ^ 2) (M + 1), le_max_left _ _, fun j hj hjF => ?_⟩
  have h1 : j ≤ M := hM hjF
  have h2 : M + 1 ≤ j := le_trans (le_max_right _ _) hj
  omega

/-- Tail points `1/i + 1/j` (`j ≥ k`) of a column avoid the relevant removed sets. -/
theorem ex1620_tail {I : Set ℕ} {P : ℕ → Set ℝ} (hIpos : ∀ i ∈ I, 0 < i)
    (hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Col i) {i : ℕ} (hi : 0 < i)
    (hI : ∀ i' ∈ I, (1:ℝ) / (i:ℝ) ∉ example1619Col i') :
    ∃ k : ℕ, i ^ 2 ≤ k ∧ ∀ j : ℕ, k ≤ j →
      (∀ i' ∈ I, (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∉ example1619Col i') ∧
      ∀ i' : ℕ, (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∉ P i' := by
  have hFin : (P i ∪ P 0).Finite := ((hP i).1).union ((hP 0).1)
  obtain ⟨k, hk1, hk2⟩ := ex1620_tail_avoid hi hFin
  refine ⟨k, hk1, fun j hj => ⟨?_, fun i' hi'P => ?_⟩⟩
  · intro i' hi' hmem
    have hcolj : (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∈ example1619Col i :=
      Or.inr ⟨j, le_trans hk1 hj, rfl⟩
    have heq := ex1620_col_disj hi (hIpos i' hi') hcolj hmem
    rw [← heq] at hi'
    exact hI i hi' (Or.inl (Set.mem_singleton _))
  · by_cases hi'i : i' = i
    · rw [hi'i] at hi'P
      exact hk2 j hj (Or.inl hi'P)
    by_cases hi'0 : i' = 0
    · rw [hi'0] at hi'P
      exact hk2 j hj (Or.inr hi'P)
    have hpos : 0 < i' := Nat.pos_of_ne_zero hi'0
    have hcolj : (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∈ example1619Col i :=
      Or.inr ⟨j, le_trans hk1 hj, rfl⟩
    have hmem : (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∈ example1619Col i' := (hP i').2 hi'P
    have heq := ex1620_col_disj hi hpos hcolj hmem
    exact hi'i heq.symm

/-- Nonzero points of Example 1.6.19 lie in some column. -/
theorem ex1620_exists_col {x : Example1619Space} (hx : x.1 ≠ 0) :
    ∃ i : ℕ, 0 < i ∧ x.1 ∈ example1619Col i := by
  have h := x.2
  rcases h with h | h
  · exact absurd (Set.mem_singleton_iff.1 h) hx
  · obtain ⟨⟨i, hi⟩, hc⟩ := Set.mem_iUnion.1 h
    exact ⟨i, hi, hc⟩

theorem ex1620_iso_of_col {x : Example1619Space} (_hne : x.1 ≠ 0)
    (hnot : ¬ ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i:ℝ)) {i : ℕ} (hi : 0 < i)
    (hcol : x.1 ∈ example1619Col i) : x.1 ∈ example1619Iso := by
  rcases hcol with h | ⟨j, hj, hv⟩
  · exact absurd ⟨i, hi, Set.mem_singleton_iff.1 h⟩ hnot
  · rw [example1619Iso, Set.mem_ofPred_eq]
    exact ⟨i, j, hi, hj, hv⟩

theorem ex1620_not_head {i j : ℕ} (hi : 0 < i) (hj : i ^ 2 ≤ j) :
    ¬ ∃ i' : ℕ, 0 < i' ∧ (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) = 1 / (i':ℝ) := by
  rintro ⟨i', hi', heq⟩
  have hcolj : (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∈ example1619Col i :=
    Or.inr ⟨j, hj, rfl⟩
  have hcol' : (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∈ example1619Col i' := by
    rw [heq]; exact Or.inl (Set.mem_singleton _)
  have hii : i = i' := ex1620_col_disj hi hi' hcolj hcol'
  subst hii
  have hjpos : 0 < j := lt_of_lt_of_le (pow_pos hi 2) hj
  have : (0:ℝ) < 1 / (j:ℝ) := ex1620_one_div_pos hjpos
  linarith

theorem ex1620_iso_not_removed {x : Example1619Space}
    (hx : ∃ i j : ℕ, 0 < i ∧ i ^ 2 ≤ j ∧ x.1 = 1 / (i:ℝ) + 1 / (j:ℝ)) :
    x ∉ example1620Removed := by
  intro h
  obtain ⟨i', hi', hx'⟩ := ex1620_mem_removed.1 h
  obtain ⟨i, j, hi, hj, hv⟩ := hx
  exact ex1620_not_head hi hj ⟨i', hi', hv.symm.trans hx'⟩

theorem ex1620_not_head_of_Y (y : Example1620Space) :
    ¬ ∃ i : ℕ, 0 < i ∧ y.1.1 = 1 / (i:ℝ) :=
  fun h => y.2 (ex1620_mem_removed.2 h)

theorem ex1620_zero_not_col {i : ℕ} (hi : 0 < i) : (0:ℝ) ∉ example1619Col i := by
  intro h
  have hpos := ex1620_one_div_pos hi
  rcases h with h | ⟨j, -, h⟩
  · have h' := Set.mem_singleton_iff.1 h
    linarith
  · have : (0:ℝ) ≤ 1 / (j:ℝ) := by positivity
    linarith

/-- `{z | (∀ i ∈ I, z ∉ X_i) ∧ ∀ i, z ∉ P i}`. -/
def ex1620T (I : Set ℕ) (P : ℕ → Set ℝ) : Set Example1619Space :=
  {z | (∀ i ∈ I, z.1 ∉ example1619Col i) ∧ ∀ i, z.1 ∉ P i}

theorem mem_ex1620T {I : Set ℕ} {P : ℕ → Set ℝ} {z : Example1619Space} :
    z ∈ ex1620T I P ↔ (∀ i ∈ I, z.1 ∉ example1619Col i) ∧ ∀ i, z.1 ∉ P i := Iff.rfl

theorem ex1620T_mem_nbhd_zero {I : Set ℕ} {P : ℕ → Set ℝ} (hI : I.Finite)
    (hIpos : ∀ i ∈ I, 0 < i)
    (hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i)
    {z : Example1619Space} (hz : z.1 = 0) : ex1620T I P ∈ example1619Nbhd z := by
  rw [example1619Nbhd, Set.mem_ofPred_eq]
  exact Or.inl ⟨hz, I, hI, hIpos, P, hP, rfl⟩

/-- The neighbourhood-type set `{w | w = 1/i} ∪ {1/i + 1/j : j ≥ k}`. -/
def ex1620Tail (i k : ℕ) : Set Example1619Space :=
  {w | w.1 = 1 / (i:ℝ) ∨ ∃ j : ℕ, k ≤ j ∧ w.1 = 1 / (i:ℝ) + 1 / (j:ℝ)}

theorem ex1620Tail_mem_nbhd {i k : ℕ} (hi : 0 < i) (hk : i ^ 2 ≤ k) {z : Example1619Space}
    (hz : z.1 = 1 / (i:ℝ)) : ex1620Tail i k ∈ example1619Nbhd z := by
  rw [example1619Nbhd, Set.mem_ofPred_eq]
  exact Or.inr (Or.inl ⟨i, hi, hz, k, hk, rfl⟩)

theorem ex1620Single_mem_nbhd {z : Example1619Space} (hne : z.1 ≠ 0)
    (hnot : ¬ ∃ i : ℕ, 0 < i ∧ z.1 = 1 / (i:ℝ)) :
    ({z} : Set Example1619Space) ∈ example1619Nbhd z := by
  rw [example1619Nbhd, Set.mem_ofPred_eq]
  exact Or.inr (Or.inr ⟨hne, hnot, rfl⟩)

/-- A set is open in `X` as soon as each of its points has a neighbourhood inside it. -/
theorem ex1620_isOpen_of_nbhd (U : Set Example1619Space)
    (h : ∀ z ∈ U, ∃ V ∈ example1619Nbhd z, z ∈ V ∧ V ⊆ U) : IsOpen U := by
  have hU : U = ⋃₀ {V | (∃ x, V ∈ example1619Nbhd x) ∧ V ⊆ U} := by
    ext z
    constructor
    · intro hz
      obtain ⟨V, hV, hzV, hVU⟩ := h z hz
      exact ⟨V, ⟨⟨z, hV⟩, hVU⟩, hzV⟩
    · rintro ⟨V, ⟨-, hVU⟩, hzV⟩
      exact hVU hzV
  rw [hU]
  refine isOpen_sUnion fun V hV => ?_
  obtain ⟨⟨x, hx⟩, -⟩ := hV
  exact TopologicalSpace.isOpen_generateFrom_of_mem (Set.mem_iUnion.2 ⟨x, hx⟩)

/-- Every open set containing `0` contains a set of the form `ex1620T I P` with `I`, `P` as in
the neighbourhood system of `0`. -/
theorem ex1620_zero_of_isOpen (U : Set Example1619Space) (hU : IsOpen U) :
    ∀ z : Example1619Space, z.1 = 0 → z ∈ U → ∃ (I : Set ℕ) (P : ℕ → Set ℝ), I.Finite ∧
      (∀ i ∈ I, 0 < i) ∧ (∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i) ∧
      ex1620T I P ⊆ U := by
  have hU' : TopologicalSpace.GenerateOpen (⋃ x, example1619Nbhd x) U := hU
  clear hU
  induction hU' with
  | basic s hs =>
    obtain ⟨x, hx⟩ := Set.mem_iUnion.1 hs
    rw [example1619Nbhd, Set.mem_ofPred_eq] at hx
    rcases hx with ⟨hx0, I, hI, hIpos, P, hP, rfl⟩ | ⟨i, hi, hxi, k, hk, rfl⟩ |
      ⟨hxne, hxnot, rfl⟩
    · intro z _ hz
      exact ⟨I, P, hI, hIpos, hP, fun w hw => hw⟩
    · intro z hz0 hz
      exfalso
      have hpos := ex1620_one_div_pos hi
      rcases hz with h | ⟨j, -, h⟩
      · linarith
      · have : (0:ℝ) ≤ 1 / (j:ℝ) := by positivity
        linarith
    · intro z hz0 hz
      exfalso
      rw [Set.mem_singleton_iff] at hz
      subst hz
      exact hxne hz0
  | univ =>
    intro z _ _
    exact ⟨∅, fun _ => ∅, Set.finite_empty, fun i hi => by simp at hi,
      fun i => ⟨Set.finite_empty, Set.empty_subset _⟩, Set.subset_univ _⟩
  | inter s t _ _ ih1 ih2 =>
    intro z hz0 hz
    obtain ⟨I1, P1, hI1, hIpos1, hP1, hsub1⟩ := ih1 z hz0 hz.1
    obtain ⟨I2, P2, hI2, hIpos2, hP2, hsub2⟩ := ih2 z hz0 hz.2
    refine ⟨I1 ∪ I2, fun i => P1 i ∪ P2 i, hI1.union hI2, ?_,
      fun i => ⟨(hP1 i).1.union (hP2 i).1, Set.union_subset (hP1 i).2 (hP2 i).2⟩, ?_⟩
    · intro i hi
      rcases hi with hi | hi
      · exact hIpos1 i hi
      · exact hIpos2 i hi
    · intro w hw
      obtain ⟨hwI, hwP⟩ := mem_ex1620T.1 hw
      exact ⟨hsub1 (mem_ex1620T.2 ⟨fun i hi => hwI i (Or.inl hi), fun i h => hwP i (Or.inl h)⟩),
        hsub2 (mem_ex1620T.2 ⟨fun i hi => hwI i (Or.inr hi), fun i h => hwP i (Or.inr h)⟩)⟩
  | sUnion S _ ih =>
    intro z hz0 hz
    obtain ⟨s', hs'S, hzs'⟩ := hz
    obtain ⟨I, P, hI, hIpos, hP, hsub⟩ := ih s' hs'S z hz0 hzs'
    exact ⟨I, P, hI, hIpos, hP, hsub.trans (Set.subset_sUnion_of_mem hs'S)⟩

theorem ex1620T_isOpen {I : Set ℕ} {P : ℕ → Set ℝ} (hI : I.Finite) (hIpos : ∀ i ∈ I, 0 < i)
    (hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i) :
    IsOpen (ex1620T I P) := by
  apply ex1620_isOpen_of_nbhd
  intro z hz
  obtain ⟨hzI, hzP⟩ := mem_ex1620T.1 hz
  by_cases h0 : z.1 = 0
  · exact ⟨ex1620T I P, ex1620T_mem_nbhd_zero hI hIpos hP h0, hz, subset_rfl⟩
  · obtain ⟨i, hi, hcol⟩ := ex1620_exists_col (x := z) h0
    rcases hcol with hhead | ⟨j, hj, hval⟩
    · have hhead' := Set.mem_singleton_iff.1 hhead
      have hI' : ∀ i' ∈ I, (1:ℝ) / (i:ℝ) ∉ example1619Col i' := by
        intro i' hi' h
        rw [← hhead'] at h
        exact hzI i' hi' h
      have hP' : ∀ i', (P i').Finite ∧ P i' ⊆ example1619Col i' :=
        fun i' => ⟨(hP i').1, fun y hy => ((hP i').2 hy).2⟩
      obtain ⟨k, hk, hkT⟩ := ex1620_tail hIpos hP' hi hI'
      refine ⟨ex1620Tail i k, ex1620Tail_mem_nbhd hi hk hhead', ?_, ?_⟩
      · exact Or.inl hhead'
      · intro w hw
        rcases hw with hw | ⟨j, hj, hwj⟩
        · apply mem_ex1620T.2
          constructor
          · intro i' hi'
            rw [hw]
            exact hI' i' hi'
          · intro i'
            rw [hw, ← hhead']
            exact hzP i'
        · apply mem_ex1620T.2
          constructor
          · intro i' hi'
            rw [hwj]
            exact (hkT j hj).1 i' hi'
          · intro i'
            rw [hwj]
            exact (hkT j hj).2 i'
    · have hnot : ¬ ∃ i' : ℕ, 0 < i' ∧ z.1 = 1 / (i':ℝ) := by
        rw [hval]
        exact ex1620_not_head hi hj
      refine ⟨{z}, ex1620Single_mem_nbhd h0 hnot, Set.mem_singleton z,
        Set.singleton_subset_iff.2 hz⟩


theorem ex1620_isOpen_of_val {U : Set Example1619Space} (hU : IsOpen U) :
    IsOpen (Subtype.val ⁻¹' U : Set Example1620Space) :=
  hU.preimage continuous_subtypeVal

theorem ex1620_isOpen_singleton (y : Example1620Space) (hy : y.1.1 ≠ 0) :
    IsOpen ({y} : Set Example1620Space) := by
  have hnot : ¬ ∃ i : ℕ, 0 < i ∧ y.1.1 = 1 / (i:ℝ) := ex1620_not_head_of_Y y
  have hU : IsOpen ({y.1} : Set Example1619Space) := by
    apply ex1620_isOpen_of_nbhd
    intro z hz
    rw [Set.mem_singleton_iff] at hz
    subst hz
    exact ⟨{y.1}, ex1620Single_mem_nbhd hy hnot, rfl, subset_rfl⟩
  have hpre : (Subtype.val ⁻¹' ({y.1} : Set Example1619Space) : Set Example1620Space) = {y} := by
    ext w
    simp [Subtype.ext_iff]
  rw [← hpre]
  exact ex1620_isOpen_of_val hU

theorem ex1620_isOpen_of_nonzero {A : Set Example1620Space} (h : ∀ a ∈ A, a.1.1 ≠ 0) :
    IsOpen A :=
  isOpen_iff_forall_mem_open.2 fun a ha =>
    ⟨{a}, Set.singleton_subset_iff.2 ha, ex1620_isOpen_singleton a (h a ha), rfl⟩

theorem ex1620_eq_of_zero {y y' : Example1620Space} (h : y.1.1 = 0) (h' : y'.1.1 = 0) :
    y = y' :=
  Subtype.ext (Subtype.ext (h.trans h'.symm))

/-- The set `{c}` placed at column `i0`, empty elsewhere. -/
def ex1620Pt (i0 : ℕ) (c : ℝ) (i : ℕ) : Set ℝ := if i = i0 then {c} else ∅

theorem ex1620Pt_elim {i0 i : ℕ} {c x : ℝ} (h : x ∈ ex1620Pt i0 c i) : i = i0 ∧ x = c := by
  unfold ex1620Pt at h
  split_ifs at h with hii
  · exact ⟨hii, Set.mem_singleton_iff.1 h⟩
  · simp at h

theorem ex1620Pt_ok {i0 : ℕ} {c : ℝ} (hc : c ∈ example1619Iso ∩ example1619Col i0) (i : ℕ) :
    (ex1620Pt i0 c i).Finite ∧ ex1620Pt i0 c i ⊆ example1619Iso ∩ example1619Col i := by
  unfold ex1620Pt
  split_ifs with h
  · subst h
    exact ⟨Set.finite_singleton _, Set.singleton_subset_iff.2 hc⟩
  · exact ⟨Set.finite_empty, Set.empty_subset _⟩

theorem ex1620_isOpen_compl_singleton (y : Example1620Space) :
    IsOpen ({y}ᶜ : Set Example1620Space) := by
  rw [isOpen_iff_forall_mem_open]
  intro w hw
  have hwy : w ≠ y := hw
  by_cases hw0 : w.1.1 = 0
  · have hy0 : y.1.1 ≠ 0 := fun h => hwy (ex1620_eq_of_zero hw0 h)
    obtain ⟨i, hi, hcol⟩ := ex1620_exists_col (x := y.1) hy0
    have hiso := ex1620_iso_of_col (x := y.1) hy0 (ex1620_not_head_of_Y y) hi hcol
    have hP := ex1620Pt_ok (i0 := i) ⟨hiso, hcol⟩
    refine ⟨Subtype.val ⁻¹' ex1620T ∅ (ex1620Pt i y.1.1),
      ?_, ex1620_isOpen_of_val (ex1620T_isOpen Set.finite_empty (by simp) hP), ?_⟩
    · intro v hv hvy
      have hvy' : v = y := hvy
      rw [hvy'] at hv
      have hv' := mem_ex1620T.1 (Set.mem_preimage.1 hv)
      apply hv'.2 i
      unfold ex1620Pt
      rw [ite_eq_left rfl]
      exact Set.mem_singleton _
    · apply Set.mem_preimage.2
      apply mem_ex1620T.2
      constructor
      · intro i' hi'
        simp at hi'
      · intro i' hmem
        obtain ⟨_, hx⟩ := ex1620Pt_elim hmem
        rw [hw0] at hx
        exact hy0 hx.symm
  · exact ⟨{w}, Set.singleton_subset_iff.2 hw, ex1620_isOpen_singleton w hw0, rfl⟩

instance ex1620_t1 : T1Space Example1620Space :=
  ⟨fun y => isOpen_compl_iff.1 (ex1620_isOpen_compl_singleton y)⟩

theorem ex1620_normal : Engelking.IsNormalSpace Example1620Space := by
  refine ⟨inferInstance, ?_⟩
  intro A B hA hB hAB
  by_cases hA0 : ∀ a ∈ A, a.1.1 ≠ 0
  · refine ⟨A, Aᶜ, ex1620_isOpen_of_nonzero hA0, hA.isOpen_compl, subset_rfl, ?_,
      Set.inter_compl_self A⟩
    intro b hb hbA
    have hmem : b ∈ A ∩ B := ⟨hbA, hb⟩
    rw [hAB] at hmem
    simp at hmem
  · push Not at hA0
    obtain ⟨a0, ha0A, ha0⟩ := hA0
    have hB0 : ∀ b ∈ B, b.1.1 ≠ 0 := by
      intro b hb hb0
      have hba : b = a0 := ex1620_eq_of_zero hb0 ha0
      have hmem : a0 ∈ A ∩ B := ⟨ha0A, hba ▸ hb⟩
      rw [hAB] at hmem
      simp at hmem
    refine ⟨Bᶜ, B, hB.isOpen_compl, ex1620_isOpen_of_nonzero hB0, ?_, subset_rfl,
      Set.compl_inter_self B⟩
    intro a ha hab
    have hmem : a ∈ A ∩ B := ⟨ha, hab⟩
    rw [hAB] at hmem
    simp at hmem

theorem ex1620_countable_col (i : ℕ) : (example1619Col i).Countable := by
  refine Set.Countable.mono ?_ ((Set.countable_singleton (1 / (i:ℝ))).union
    (Set.countable_range fun j : ℕ => 1 / (i:ℝ) + 1 / (j:ℝ)))
  rintro y (hy | ⟨j, -, rfl⟩)
  · exact Or.inl hy
  · exact Or.inr ⟨j, rfl⟩

theorem ex1620_countable_set : example1619Set.Countable := by
  have h : example1619Set ⊆ ({0} : Set ℝ) ∪ ⋃ i : {i : ℕ // 0 < i}, example1619Col i.1 := subset_rfl
  exact Set.Countable.mono h ((Set.countable_singleton 0).union
    (Set.countable_iUnion fun i => ex1620_countable_col i.1))

theorem ex1620_countable_Z : Countable Example1619Space :=
  ex1620_countable_set.to_subtype

/-- The image of a sequence, placed at column `i`. -/
def ex1620Img (s : ℕ → Example1620Space) (i : ℕ) : Set ℝ :=
  if 0 < i then (fun n => (s n).1.1) '' {n : ℕ | (s n).1.1 ∈ example1619Col i} else ∅

theorem ex1620_zero_mem : (0:ℝ) ∈ example1619Set := Or.inl (Set.mem_singleton _)

/-- The point `0` of Example 1.6.19. -/
def ex1620Z0 : Example1619Space := Subtype.mk (0:ℝ) ex1620_zero_mem

theorem ex1620_zero_not_removed : ex1620Z0 ∉ example1620Removed := by
  intro h
  obtain ⟨i, hi, hh⟩ := ex1620_mem_removed.1 h
  have h0 : (0:ℝ) = 1 / (i:ℝ) := hh
  have := ex1620_one_div_pos hi
  linarith

/-- The point `0` of the modified space. -/
def ex1620Y0 : Example1620Space := ⟨ex1620Z0, ex1620_zero_not_removed⟩

theorem ex1620_exists_iso_in_T {I : Set ℕ} {P : ℕ → Set ℝ} (hI : I.Finite)
    (hIpos : ∀ i ∈ I, 0 < i) (hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Col i) :
    ∃ z : Example1619Space, z ∈ ex1620T I P ∧
      ∃ i j : ℕ, 0 < i ∧ i ^ 2 ≤ j ∧ z.1 = 1 / (i:ℝ) + 1 / (j:ℝ) := by
  obtain ⟨M, hM⟩ := hI.bddAbove
  obtain ⟨i, hi_eq⟩ : ∃ i : ℕ, i = M + 1 := ⟨_, rfl⟩
  have hi : 0 < i := by omega
  have hI' : ∀ i' ∈ I, (1:ℝ) / (i:ℝ) ∉ example1619Col i' := by
    intro i' hi' h
    have h1 := ex1620_col_disj hi (hIpos i' hi') (Or.inl (Set.mem_singleton _)) h
    have h2 : i' ≤ M := hM hi'
    omega
  obtain ⟨k, hk, hkT⟩ := ex1620_tail hIpos hP hi hI'
  have hmem : (1:ℝ) / (i:ℝ) + 1 / (k:ℝ) ∈ example1619Set :=
    Or.inr (Set.mem_iUnion.2 ⟨⟨i, hi⟩, Or.inr ⟨k, hk, rfl⟩⟩)
  exact ⟨Subtype.mk ((1:ℝ) / (i:ℝ) + 1 / (k:ℝ)) hmem, mem_ex1620T.2 (hkT k le_rfl),
    i, k, hi, hk, rfl⟩

theorem ex1620_zero_mem_closure :
    ex1620Y0 ∈ closure {y : Example1620Space | y.1.1 ≠ 0} := by
  rw [mem_closure_iff]
  intro O hO hy0O
  obtain ⟨U, hU, hUO⟩ := isOpen_induced_iff.1 hO
  have hy0U : ex1620Z0 ∈ U := by
    rw [← hUO] at hy0O
    exact hy0O
  obtain ⟨I, P, hI, hIpos, hP, hsub⟩ := ex1620_zero_of_isOpen U hU ex1620Z0 rfl hy0U
  obtain ⟨z, hzT, i, j, hi, hj, hz⟩ := ex1620_exists_iso_in_T hI hIpos
    (fun i' => ⟨(hP i').1, fun y hy => ((hP i').2 hy).2⟩)
  have hzU : z ∈ U := hsub hzT
  have hzY : z ∉ example1620Removed := ex1620_iso_not_removed ⟨i, j, hi, hj, hz⟩
  refine ⟨⟨z, hzY⟩, ?_, ?_⟩
  · rw [← hUO]
    exact hzU
  · show z.1 ≠ 0
    rw [hz]
    have h1 := ex1620_one_div_pos hi
    have h2 : (0:ℝ) ≤ 1 / (j:ℝ) := by positivity
    intro h
    linarith

theorem ex1620_no_seq_to_zero (s : ℕ → Example1620Space) (hs : ∀ n, (s n).1.1 ≠ 0)
    (x : Example1620Space) (hx0 : x.1.1 = 0)
    (ht : Filter.Tendsto s Filter.atTop (nhds x)) : False := by
  by_cases hA : ∃ i : ℕ, 0 < i ∧ {n : ℕ | (s n).1.1 ∈ example1619Col i}.Infinite
  · obtain ⟨i, hi, hinf⟩ := hA
    have hT : IsOpen (ex1620T {i} (fun _ => ∅)) :=
      ex1620T_isOpen (Set.finite_singleton i)
        (fun i' hi' => (Set.mem_singleton_iff.1 hi') ▸ hi)
        (fun _ => ⟨Set.finite_empty, Set.empty_subset _⟩)
    have hO := ex1620_isOpen_of_val hT
    have hxO : x ∈ (Subtype.val ⁻¹' ex1620T {i} (fun _ => ∅) : Set Example1620Space) := by
      apply Set.mem_preimage.2
      apply mem_ex1620T.2
      constructor
      · intro i' hi' hc
        rw [Set.mem_singleton_iff.1 hi'] at hc
        rw [hx0] at hc
        exact ex1620_zero_not_col hi hc
      · intro i' hmem
        simp at hmem
    have hev : ∀ᶠ n in Filter.atTop, s n ∈ (Subtype.val ⁻¹' ex1620T {i} (fun _ => ∅) :
        Set Example1620Space) := ht.eventually (hO.mem_nhds hxO)
    have hfreq : ∃ᶠ n in Filter.atTop, (s n).1.1 ∈ example1619Col i :=
      Nat.frequently_atTop_iff_infinite.2 hinf
    obtain ⟨n, hn1, hn2⟩ := (hfreq.and_eventually hev).exists
    have hn2' := mem_ex1620T.1 (Set.mem_preimage.1 hn2)
    exact hn2'.1 i (Set.mem_singleton i) hn1
  · have hfin : ∀ i : ℕ, 0 < i → {n : ℕ | (s n).1.1 ∈ example1619Col i}.Finite := by
      intro i hi
      by_contra hc
      exact hA ⟨i, hi, hc⟩
    have hPfin : ∀ i, (ex1620Img s i).Finite := by
      intro i
      unfold ex1620Img
      split_ifs with hi
      · exact (hfin i hi).image _
      · exact Set.finite_empty
    have hPsub : ∀ i, ex1620Img s i ⊆ example1619Iso ∩ example1619Col i := by
      intro i
      unfold ex1620Img
      split_ifs with hi
      · rintro _ ⟨n, hn, rfl⟩
        exact ⟨ex1620_iso_of_col (hs n) (ex1620_not_head_of_Y (s n)) hi hn, hn⟩
      · exact Set.empty_subset _
    have hT : IsOpen (ex1620T ∅ (ex1620Img s)) :=
      ex1620T_isOpen Set.finite_empty (by simp) (fun i => ⟨hPfin i, hPsub i⟩)
    have hO := ex1620_isOpen_of_val hT
    have hxO : x ∈ (Subtype.val ⁻¹' ex1620T ∅ (ex1620Img s) : Set Example1620Space) := by
      apply Set.mem_preimage.2
      apply mem_ex1620T.2
      constructor
      · intro i' hi'
        simp at hi'
      · intro i' hmem
        unfold ex1620Img at hmem
        split_ifs at hmem with hi'
        · obtain ⟨n, -, hn⟩ := hmem
          exact hs n (hn.trans hx0)
        · simp at hmem
    have hev : ∀ᶠ n in Filter.atTop, s n ∈ (Subtype.val ⁻¹' ex1620T ∅ (ex1620Img s) :
        Set Example1620Space) := ht.eventually (hO.mem_nhds hxO)
    obtain ⟨n, hn⟩ := hev.exists
    have hTn := mem_ex1620T.1 (Set.mem_preimage.1 hn)
    obtain ⟨i, hi, hcol⟩ := ex1620_exists_col (x := (s n).1) (hs n)
    have hmemP : (s n).1.1 ∈ ex1620Img s i := by
      unfold ex1620Img
      rw [ite_eq_left hi]
      exact ⟨n, hcol, rfl⟩
    exact hTn.2 i hmemP

theorem ex1620_not_closed_nonzero :
    ¬ IsClosed {y : Example1620Space | y.1.1 ≠ 0} := by
  intro hc
  have h0 := ex1620_zero_mem_closure
  rw [hc.closure_eq] at h0
  exact (show ex1620Y0.1.1 ≠ 0 from h0) rfl

/-- Engelking 1.6.20. The modified space is countable. -/
theorem countable_example1620Space : Countable Example1620Space := by
  have : Countable Example1619Space := ex1620_countable_Z
  infer_instance

/-- Engelking 1.6.20. The modified space is perfectly normal. -/
theorem isPerfectlyNormal_example1620Space : Engelking.IsPerfectlyNormal Example1620Space := by
  refine ⟨ex1620_normal, fun F _ => ?_⟩
  have := countable_example1620Space
  have := (Set.to_countable Fᶜ).isGδ_compl
  simpa using this

/-- Engelking 1.6.20. The modified space is not a sequential space. -/
theorem not_isSequentialSpace_example1620Space :
    ¬ Engelking.IsSequentialSpace Example1620Space := by
  intro hseq
  have hseqcl : ∀ s : ℕ → Example1620Space,
      (∀ n, s n ∈ {y : Example1620Space | y.1.1 ≠ 0}) →
        ∀ x ∈ Engelking.seqLim s, x ∈ {y : Example1620Space | y.1.1 ≠ 0} := by
    intro s hs x hx
    rw [Engelking.mem_seqLim_iff] at hx
    show x.1.1 ≠ 0
    intro hx0
    exact ex1620_no_seq_to_zero s hs x hx0 hx
  exact ex1620_not_closed_nonzero ((hseq _).2 hseqcl)

/-- Engelking 1.6.20. There exists a countable perfectly normal space that is not sequential. -/
theorem exists_countable_perfectlyNormal_not_sequentialSpace :
    ∃ (X : Type) (_ : TopologicalSpace X),
      Countable X ∧ Engelking.IsPerfectlyNormal X ∧ ¬ Engelking.IsSequentialSpace X :=
  ⟨Example1620Space, inferInstance, countable_example1620Space, isPerfectlyNormal_example1620Space,
    not_isSequentialSpace_example1620Space⟩

end Aux

end Engelking

end I1_6_20

section I1_6_3

open Set Topology
namespace Engelking

universe u v

/-- Index type for the forward direction: a neighbourhood of `x`, wrapped in a dedicated
structure (rather than `ULift`, which brings its own competing `≤`) and lifted to `max u v`. -/
structure NbhdIdx (X : Type u) [TopologicalSpace X] (x : X) : Type (max u v) where
  up ::
  nb : {U : Set X // IsNbhd x U}

/-- Neighbourhoods of `x` ordered by reverse inclusion: `U₁ ≤ U₂` iff `U₁ ⊇ U₂`. -/
instance nbhdPreorder {X : Type u} [TopologicalSpace X] (x : X) :
    Preorder (NbhdIdx.{u, v} X x) where
  le a b := b.nb.1 ⊆ a.nb.1
  le_refl _ := subset_rfl
  le_trans _ _ _ h₁ h₂ := h₂.trans h₁
  lt a b := b.nb.1 ⊆ a.nb.1 ∧ ¬ a.nb.1 ⊆ b.nb.1
  lt_iff_le_not_ge _ _ := Iff.rfl

theorem nbhd_le_iff {X : Type u} [TopologicalSpace X] {x : X} {a b : NbhdIdx.{u, v} X x} :
    a ≤ b ↔ b.nb.1 ⊆ a.nb.1 := Iff.rfl

instance nbhdNonempty {X : Type u} [TopologicalSpace X] (x : X) :
    Nonempty (NbhdIdx.{u, v} X x) :=
  ⟨NbhdIdx.up ⟨univ, isOpen_univ, mem_univ x⟩⟩

/-- Two neighbourhoods have their intersection as a common lower bound in the reverse order. -/
instance nbhdDirected {X : Type u} [TopologicalSpace X] (x : X) :
    IsDirected (NbhdIdx.{u, v} X x) (· ≤ ·) := by
  refine ⟨fun a b => ?_⟩
  have ha : IsOpen a.nb.1 ∧ x ∈ a.nb.1 := a.nb.2
  have hb : IsOpen b.nb.1 ∧ x ∈ b.nb.1 := b.nb.2
  refine ⟨NbhdIdx.up ⟨a.nb.1 ∩ b.nb.1, ha.1.inter hb.1, ha.2, hb.2⟩, ?_, ?_⟩
  · exact nbhd_le_iff.2 inter_subset_left
  · exact nbhd_le_iff.2 inter_subset_right

/-- Engelking 1.6.3. A point lies in the closure of a set `A` exactly when some net with all
its values in `A` converges to that point. -/
theorem mem_closure_iff_exists_net_in {X : Type u} [TopologicalSpace X] {A : Set X} {x : X} :
    x ∈ closure A ↔ ∃ S : Net.{u, max u v} X, (∀ σ : S.Idx, S.pt σ ∈ A) ∧ S.IsLimit x := by
  constructor
  · intro hx
    -- Every neighbourhood of `x` meets `A`, so we may pick a point of `A ∩ U` for each
    -- neighbourhood `U`. The neighbourhoods form the index set, which is directed by reverse
    -- inclusion, and the picked points form the net.
    have key : ∀ σ : NbhdIdx.{u, v} X x, (σ.nb.1 ∩ A).Nonempty :=
      fun σ => mem_closure_iff.1 hx σ.nb.1 σ.nb.2.1 σ.nb.2.2
    refine ⟨⟨NbhdIdx.{u, v} X x, fun σ => (key σ).choose⟩, ?_, ?_⟩
    · intro σ
      exact (key σ).choose_spec.2
    · intro U hU
      refine ⟨NbhdIdx.up ⟨U, hU⟩, fun σ hσ => ?_⟩
      exact nbhd_le_iff.1 hσ (key σ).choose_spec.1
  · rintro ⟨S, hA, hl⟩
    rw [mem_closure_iff]
    intro o ho hxo
    obtain ⟨σ₀, h⟩ := hl o ⟨ho, hxo⟩
    exact ⟨S.pt σ₀, h σ₀ le_rfl, hA σ₀⟩

end Engelking

end I1_6_3

section I1_6_4

open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.6.4. A set is closed exactly when, for every net whose values all lie in the
set, every limit of that net also lies in the set. -/
theorem isClosed_iff_forall_net_limit_mem {X : Type u} [TopologicalSpace X] {A : Set X} :
    IsClosed A ↔
      ∀ S : Net.{u, max u v} X, (∀ σ : S.Idx, S.pt σ ∈ A) → ∀ x : X, S.IsLimit x → x ∈ A := by
  constructor
  · -- A closed set contains the limits of its nets: a limit outside `A` would be trapped in the
    -- open set `Aᶜ`, which the net eventually enters, contradicting that every value lies in `A`.
    intro hA S hS x hx
    by_contra hxA
    obtain ⟨σ₀, hσ₀⟩ := hx Aᶜ ⟨hA.isOpen_compl, hxA⟩
    exact (hσ₀ σ₀ le_rfl) (hS σ₀)
  · -- Converse: it suffices to show `closure A ⊆ A`. For `x` in the closure, index a net by the
    -- neighbourhoods of `x` (smaller neighbourhoods come later) and pick a point of `A` in each.
    -- That net converges to `x`, so `x ∈ A` by hypothesis.
    intro h
    apply isClosed_of_closure_subset
    intro x hx
    have hpt : ∀ σ : NbhdIdx.{u, v} X x, ∃ y, y ∈ σ.nb.1 ∧ y ∈ A := by
      intro σ
      obtain ⟨hopen, hxo⟩ := σ.nb.2
      obtain ⟨y, hyo, hyA⟩ := mem_closure_iff.1 hx σ.nb.1 hopen hxo
      exact ⟨y, hyo, hyA⟩
    choose f hfU hfA using hpt
    refine h (Net.mk (NbhdIdx.{u, v} X x) f) hfA x ?_
    intro U hU
    refine ⟨NbhdIdx.up ⟨U, hU⟩, fun σ hσ => ?_⟩
    exact nbhd_le_iff.1 hσ (hfU σ)

end Engelking

end I1_6_4

section I1_6_5

open Set Topology
namespace Engelking

universe u v

/-- Index set for the net in 1.6.5: a neighbourhood `U` of `x` together with a point `y ∈ U ∩ A`
with `y ≠ x`. -/
structure DerIdx {X : Type u} [TopologicalSpace X] (A : Set X) (x : X) : Type u where
  U : Set X
  hU : IsNbhd x U
  y : X
  hyU : y ∈ U
  hyA : y ∈ A
  hyx : y ≠ x

/-- Index `σ ≤ τ` when the neighbourhood of `τ` is contained in that of `σ`. -/
instance derIdxPreorder {X : Type u} [TopologicalSpace X] (A : Set X) (x : X) :
    Preorder (DerIdx A x) where
  le σ τ := τ.U ⊆ σ.U
  le_refl σ := Subset.refl _
  le_trans _ _ _ h1 h2 := Subset.trans h2 h1

/-- The net of 1.6.5 built from a witness of `x ∈ A^d`. -/
def derNet {X : Type u} [TopologicalSpace X] {A : Set X} {x : X}
    (hx : ∀ U, IsNbhd x U → ∃ y ∈ U ∩ A, y ≠ x) : Net.{u, max u v} X :=
  @Net.mk.{u, max u v} X (ULift.{v} (DerIdx A x)) (Preorder.lift ULift.down)
    (by
      refine ⟨fun a b => ?_⟩
      obtain ⟨y, ⟨hyU, hyA⟩, hyx⟩ := hx (a.down.U ∩ b.down.U)
        ⟨a.down.hU.1.inter b.down.hU.1, a.down.hU.2, b.down.hU.2⟩
      exact ⟨ULift.up ⟨a.down.U ∩ b.down.U,
        ⟨a.down.hU.1.inter b.down.hU.1, a.down.hU.2, b.down.hU.2⟩, y, hyU, hyA, hyx⟩,
        inter_subset_left, inter_subset_right⟩)
    (by
      obtain ⟨y, ⟨hyU, hyA⟩, hyx⟩ := hx Set.univ ⟨isOpen_univ, mem_univ x⟩
      exact ⟨ULift.up ⟨Set.univ, ⟨isOpen_univ, mem_univ x⟩, y, hyU, hyA, hyx⟩⟩)
    (fun σ => σ.down.y)

/-- Engelking 1.6.5. A point belongs to the derived set `A^d` exactly when some net with values
in `A`, none of which equals the point, converges to that point. -/
theorem mem_derived_iff_exists_net_ne_limit {X : Type u} [TopologicalSpace X] {A : Set X}
    {x : X} :
    x ∈ derived A ↔
      ∃ S : Net.{u, max u v} X, (∀ σ : S.Idx, S.pt σ ∈ A) ∧ (∀ σ : S.Idx, S.pt σ ≠ x) ∧
        S.IsLimit x := by
  constructor
  · intro hx
    rw [mem_derived_iff_forall_isNbhd] at hx
    refine ⟨derNet hx, fun σ => σ.down.hyA, fun σ => σ.down.hyx, ?_⟩
    intro U hU
    obtain ⟨y, ⟨hyU, hyA⟩, hyx⟩ := hx U hU
    refine ⟨ULift.up ⟨U, hU, y, hyU, hyA, hyx⟩, ?_⟩
    intro σ hσ
    exact (show σ.down.U ⊆ U from hσ) σ.down.hyU
  · rintro ⟨S, hA, hne, hlim⟩
    rw [mem_derived_iff_forall_isNbhd]
    intro U hU
    obtain ⟨σ₀, h⟩ := hlim U hU
    exact ⟨S.pt σ₀, ⟨h σ₀ le_rfl, hA σ₀⟩, hne σ₀⟩

end Engelking

end I1_6_5

section I1_6_8

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.8. A cluster point of a finer filter `F'` is a cluster point of `F`. -/
theorem isFilterCluster_of_isFinerFilter_isFilterCluster {X : Type u} [TopologicalSpace X]
    {F F' : Set (Set X)} (_hF : IsEFilter F) (_hF' : IsEFilter F') (hfin : IsFinerFilter F' F)
    {x : X} (hx : IsFilterCluster F' x) : IsFilterCluster F x := by
  -- Every member of `F` is a member of the finer `F'`, so `x` lies in its closure.
  intro A hA
  exact hx A (hfin hA)

/-- Engelking 1.6.8. If `x` is a limit of a filter `F`, then `x` is a limit of every filter `F'`
finer than `F`. -/
theorem isFilterLimit_of_isFinerFilter_isFilterLimit {X : Type u} [TopologicalSpace X]
    {F F' : Set (Set X)} (_hF : IsEFilter F) (_hF' : IsEFilter F') (hfin : IsFinerFilter F' F)
    {x : X} (hx : IsFilterLimit F x) : IsFilterLimit F' x := by
  -- Each neighbourhood of `x` lies in `F`, hence in the finer `F'`.
  intro U hU
  exact hfin (hx U hU)

/-- Engelking 1.6.8. If `x` is a cluster point of a filter `F`, then there is a filter `F'`
finer than `F` having `x` as a limit. -/
theorem exists_isFinerFilter_isFilterLimit_of_isFilterCluster {X : Type u} [TopologicalSpace X]
    {F : Set (Set X)} (hF : IsEFilter F) {x : X} (hx : IsFilterCluster F x) :
    ∃ F' : Set (Set X), IsEFilter F' ∧ IsFinerFilter F' F ∧ IsFilterLimit F' x := by
  -- Work with the Mathlib filter `f` of `F`. The filter `f ⊓ 𝓝 x` is finer than `f`,
  -- consists of sets meeting the neighbourhood filter of `x`, and converges to `x`.
  obtain ⟨f, hf, rfl⟩ := isEFilter_iff.1 hF
  have hc : ClusterPt x f := (isFilterCluster_setOf_mem_iff f).1 hx
  have hc' : Filter.NeBot (f ⊓ nhds x) := by
    rw [inf_comm]
    exact hc
  refine ⟨{A | A ∈ f ⊓ nhds x}, isEFilter_setOf_mem _, ?_, ?_⟩
  · exact (isFinerFilter_setOf_mem_iff _ _).2 inf_le_left
  · exact (isFilterLimit_setOf_mem_iff _).2 inf_le_right

end Engelking

end I1_6_8

section I1_6_9

open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.6.9. A point lies in the closure of a set `A` exactly when some filter-base
of subsets of `X` contained in `A` converges to that point. -/
theorem mem_closure_iff_exists_isEFilterBase_subset_isBaseLimit {A : Set X} {x : X} :
    x ∈ closure A ↔
      ∃ G : Set (Set X), IsEFilterBase G ∧ (∀ B ∈ G, B ⊆ A) ∧ IsBaseLimit G x := by
  constructor
  · -- Forward: the traces `U ∩ A` of the neighbourhoods `U` of `x` form the filter-base.
    intro hx
    refine ⟨{B | ∃ U, IsNbhd x U ∧ B = U ∩ A}, ?_, ?_, ?_⟩
    · refine ⟨fun B _ => mem_univ _, ⟨A, univ, ⟨isOpen_univ, mem_univ x⟩, (univ_inter A).symm⟩, ?_, ?_⟩
      · rintro ⟨U, ⟨hUo, hxU⟩, hE⟩
        obtain ⟨y, hy⟩ := mem_closure_iff.1 hx U hUo hxU
        rw [← hE] at hy
        exact hy
      · rintro B₁ ⟨U₁, ⟨hU₁o, hxU₁⟩, rfl⟩ B₂ ⟨U₂, ⟨hU₂o, hxU₂⟩, rfl⟩
        refine ⟨(U₁ ∩ U₂) ∩ A, ⟨U₁ ∩ U₂, ⟨hU₁o.inter hU₂o, hxU₁, hxU₂⟩, rfl⟩, ?_⟩
        rintro y ⟨⟨h1, h2⟩, h3⟩
        exact ⟨⟨h1, h3⟩, ⟨h2, h3⟩⟩
    · rintro B ⟨U, -, rfl⟩
      exact inter_subset_right
    · refine isBaseLimit_iff.2 fun U hU => ⟨U ∩ A, ⟨U, hU, rfl⟩, inter_subset_left⟩
  · -- Backward: a base of subsets of `A` converging to `x` meets every neighbourhood of `x`.
    rintro ⟨G, hG, hsub, hlim⟩
    have hG' : IsFilterBaseIn univ G := hG
    rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨B, hBG, hBU⟩ := isBaseLimit_iff.1 hlim U ⟨hUo, hxU⟩
    have hne : B.Nonempty := by
      rw [← Set.ne_empty_iff_nonempty]
      rintro rfl
      exact hG'.empty_notMem hBG
    obtain ⟨y, hyB⟩ := hne
    exact ⟨y, hBU hyB, hsub B hBG hyB⟩

end Engelking

end I1_6_9

section I1_6_D_F_G_is_filter

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.F_G-is-filter. If `R` is closed under finite intersections and `G` is a
filter-base in `R`, then the family of members of `R` that contain some member of `G` is a
filter in `R`. -/
theorem isFilterIn_filterOfBase {X : Type u} (R G : Set (Set X)) (hR : IsInterClosed R)
    (hG : IsFilterBaseIn R G) : IsFilterIn R (filterOfBase R G) :=
  -- The book's argument, checked clause by clause in the glossary: members of `𝓕_𝓖` lie in `R`,
  -- `𝓕_𝓖` is non-empty and omits `∅` since `𝓖` does, intersections use `(FB)` together with the
  -- closure of `R` under `∩`, and supersets inside `R` stay in `𝓕_𝓖` by transitivity of `⊆`.
  IsFilterBaseIn.isFilterIn hR hG

end Engelking

end I1_6_D_F_G_is_filter

section I1_6_D_cluster_point_filter_characterization

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.cluster-point-filter-characterization. A point `x` is a cluster point of a
filter `F` if and only if every neighbourhood of `x` meets every member of `F`. -/
theorem filter_cluster_iff_nbhd_meets_members {X : Type u} [TopologicalSpace X] (F : Set (Set X)) (_hF : IsEFilter F)
    (x : X) :
    IsFilterCluster F x ↔ ∀ U : Set X, IsNbhd x U → ∀ A ∈ F, (U ∩ A).Nonempty :=
  -- The definition of a cluster point is a closure condition; the glossary bridge turns it into
  -- the neighbourhood-meeting condition. The filter hypothesis is not needed for this direction.
  isFilterCluster_iff

/-- Engelking 1.6.D.cluster-point-filter-characterization. A point `x` is a cluster point of a
filter-base `G` if and only if every neighbourhood of `x` meets every member of `G`. -/
theorem filterBase_cluster_iff_nbhd_meets_members {X : Type u} [TopologicalSpace X] (G : Set (Set X))
    (_hG : IsEFilterBase G) (x : X) :
    IsBaseCluster G x ↔ ∀ U : Set X, IsNbhd x U → ∀ A ∈ G, (U ∩ A).Nonempty :=
  -- A cluster point of a filter-base is the same notion as for a filter, so the same bridge applies.
  isFilterCluster_iff

/-- Engelking 1.6.D.cluster-point-filter-characterization. Every cluster point of an ultrafilter
is a limit of that ultrafilter. -/
theorem ultrafilter_cluster_point_isFilterLimit {X : Type u} [TopologicalSpace X] (F : Set (Set X))
    (hF : IsEUltrafilter F) (x : X) (hx : IsFilterCluster F x) : IsFilterLimit F x :=
  -- Passing to the Mathlib ultrafilter, a cluster point is a limit: a maximal filter that meets
  -- every neighbourhood of `x` must contain every neighbourhood of `x`.
  hF.isFilterLimit_of_cluster hx

end Engelking

end I1_6_D_cluster_point_filter_characterization

section I1_6_D_limit_filter_base_characterization

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.limit-filter-base-characterization. For a filter-base `G` in a space `X`, a
point `x` is a limit of `G` exactly when every neighbourhood of `x` contains a member of `G`. -/
theorem mem_baseLim_iff_forall_exists_subset {X : Type u} [TopologicalSpace X]
    {G : Set (Set X)} (_hG : IsEFilterBase G) {x : X} :
    x ∈ baseLim G ↔ ∀ U : Set X, IsNbhd x U → ∃ B ∈ G, B ⊆ U := by
  -- `baseLim G` is the set of `x` with `IsBaseLimit G x`, so this is the glossary bridge.
  exact isBaseLimit_iff

end Engelking

end I1_6_D_limit_filter_base_characterization

section I1_6_D_nondecreasing_implies_FN1

open Set Topology
namespace Engelking

universe u v w

/-- Engelking 1.6.D.nondecreasing-implies-FN1. If `φ` is a monotone map between the index sets
of two nets with cofinal image, then condition (FN1) from the definition of a finer net holds
for `φ`. -/
theorem fn1_of_monotone_of_cofinal {X : Type u} (S' : Net.{u, v} X) (S : Net.{u, w} X)
    (φ : S'.Idx → S.Idx) (hmono : Monotone φ)
    (hcof : ∀ σ : S.Idx, ∃ σ' : S'.Idx, σ ≤ φ σ') :
    ∀ σ₀ : S.Idx, ∃ σ₀' : S'.Idx, ∀ σ' : S'.Idx, σ₀' ≤ σ' → σ₀ ≤ φ σ' := by
  -- Cofinality gives a point `σ₀'` whose image lies above `σ₀`; monotonicity
  -- carries that bound to every later index.
  intro σ₀
  obtain ⟨σ₀', h⟩ := hcof σ₀
  exact ⟨σ₀', fun σ' hle => h.trans (hmono hle)⟩

end Engelking

end I1_6_D_nondecreasing_implies_FN1

section I1_6_D_sequence_is_net

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.sequence-is-net. The index set of the net `Net.ofSeq s` (the natural
numbers with their usual order) is directed by `≤`: any two indices have a common upper bound. -/
theorem sequence_net_directed {X : Type u} (s : ℕ → X) :
    ∀ a b : (Net.ofSeq s).Idx, ∃ c : (Net.ofSeq s).Idx, a ≤ c ∧ b ≤ c := by
  intro a b
  -- the index set is `ℕ`, so take the larger of the two indices
  let m : ℕ := max (a : ℕ) (b : ℕ)
  exact ⟨m, Nat.le_max_left _ _, Nat.le_max_right _ _⟩

/-- Engelking 1.6.D.sequence-is-net. The net associated with a sequence `s` has the sequence
itself as its assignment of points. -/
theorem sequence_net_pt {X : Type u} (s : ℕ → X) : (Net.ofSeq s).pt = s := by
  rfl

/-- Engelking 1.6.D.sequence-is-net. A point `x` is a limit of the sequence `s` (viewed as a net)
exactly when every neighbourhood of `x` contains all `s n` for `n` beyond some index. -/
theorem isSeqLimit_iff_forall_isNbhd {X : Type u} [TopologicalSpace X] (s : ℕ → X) (x : X) :
    IsSeqLimit s x ↔ ∀ U : Set X, IsNbhd x U → ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n → s n ∈ U := by
  -- the net's neighbourhood condition is literally the book's definition
  exact Iff.rfl

/-- Engelking 1.6.D.sequence-is-net. A point `x` is a cluster point of the sequence `s`
(viewed as a net) exactly when every neighbourhood of `x` contains `s n` for arbitrarily large `n`. -/
theorem isSeqCluster_iff_forall_isNbhd {X : Type u} [TopologicalSpace X] (s : ℕ → X) (x : X) :
    IsSeqCluster s x ↔ ∀ U : Set X, IsNbhd x U → ∀ n₀ : ℕ, ∃ n : ℕ, n₀ ≤ n ∧ s n ∈ U := by
  exact Iff.rfl

/-- Engelking 1.6.D.sequence-is-net. The set `lim x_i` of all limits of a sequence is the set of
points that are limits of the sequence. -/
theorem seqLim_eq_setOf_isSeqLimit {X : Type u} [TopologicalSpace X] (s : ℕ → X) :
    seqLim s = {x : X | IsSeqLimit s x} := by
  rfl

/-- Engelking 1.6.D.sequence-is-net. The sequence `s` has exactly one limit `x`
(the situation in which the book writes `x = lim x_i`) if and only if `lim x_i = {x}`,
that is, `x` is a limit and every limit of `s` equals `x`. -/
theorem seqLim_eq_singleton_iff {X : Type u} [TopologicalSpace X] (s : ℕ → X) (x : X) :
    seqLim s = {x} ↔ IsSeqLimit s x ∧ ∀ y : X, IsSeqLimit s y → y = x := by
  constructor
  · intro h
    -- `x` is a limit: it lies in the one-point set `lim x_i`
    have hx : x ∈ seqLim s := by rw [h]; exact mem_singleton x
    refine ⟨hx, fun y hy => ?_⟩
    -- every limit `y` lies in `lim x_i = {x}`
    have hy' : y ∈ seqLim s := by
      rw [seqLim_eq_setOf_isSeqLimit]; exact hy
    rw [h] at hy'
    exact hy'
  · rintro ⟨hx, huniq⟩
    ext y
    rw [seqLim_eq_setOf_isSeqLimit, mem_singleton_iff]
    constructor
    · intro hy
      exact huniq y hy
    · rintro rfl
      exact hx

end Engelking

end I1_6_D_sequence_is_net

section I1_6_D_subsequence_is_finer

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.subsequence-is-finer. For a strictly increasing index map `k`, the
subsequence `s ∘ k`, viewed as a net, is finer than the sequence `s` viewed as a net. -/
theorem isFiner_ofSeq_comp_of_strictMono {X : Type u} (s : ℕ → X) (k : ℕ → ℕ)
    (hk : StrictMono k) : (Net.ofSeq (s ∘ k)).IsFiner (Net.ofSeq s) := by
  -- The index map is `φ = k`. Since `k` is strictly increasing, `n ≤ k n` for all `n`,
  -- so `σ₀' = σ₀` works for (FN1). (FN2) holds by definition of `s ∘ k`.
  refine ⟨k, fun σ₀ => ⟨σ₀, fun σ' h => le_trans h (hk.id_le σ')⟩, fun σ' => rfl⟩

end Engelking

end I1_6_D_subsequence_is_finer

section I1_6_D_subsequence_limits_clusters

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.subsequence-limits-clusters. If `x` is a limit of the sequence `s`, then `x`
is also a limit of every subsequence `s ∘ k` (with `k` strictly increasing). -/
theorem isSeqLimit_comp_of_strictMono {X : Type u} [TopologicalSpace X] {s : ℕ → X} {x : X}
    {k : ℕ → ℕ} (hk : StrictMono k) (h : IsSeqLimit s x) : IsSeqLimit (s ∘ k) x := by
  -- The subsequence net is finer than the sequence net, and limits pass to finer nets (1.6.1).
  exact Net.isLimit_of_isFiner_of_isLimit (isFiner_ofSeq_comp_of_strictMono s k hk) h

/-- Engelking 1.6.D.subsequence-limits-clusters. Every cluster point of a subsequence `s ∘ k`
(with `k` strictly increasing) is a cluster point of the sequence `s`. -/
theorem isSeqCluster_of_comp_strictMono {X : Type u} [TopologicalSpace X] {s : ℕ → X} {x : X}
    {k : ℕ → ℕ} (hk : StrictMono k) (h : IsSeqCluster (s ∘ k) x) : IsSeqCluster s x := by
  -- Cluster points of a finer net are cluster points of the coarser net (1.6.1).
  exact Net.isCluster_of_isFiner_of_isCluster (isFiner_ofSeq_comp_of_strictMono s k hk) h

end Engelking

end I1_6_D_subsequence_limits_clusters

section I1_6_D_ultrafilter_cluster_point_is_limit

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.ultrafilter-cluster-point-is-limit. Every cluster point of an ultrafilter
in a space is a limit of that ultrafilter. -/
theorem ultrafilter_cluster_point_is_limit {X : Type u} [TopologicalSpace X] (F : Set (Set X))
    (hF : IsEUltrafilter F) (x : X) (hx : IsFilterCluster F x) : IsFilterLimit F x :=
  -- The glossary bridge: a cluster point of an ultrafilter is a limit of it.
  hF.isFilterLimit_of_cluster hx

end Engelking

end I1_6_D_ultrafilter_cluster_point_is_limit
