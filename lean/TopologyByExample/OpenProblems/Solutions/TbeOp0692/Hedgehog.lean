/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# A completely metrizable hedgehog of covering dimension at most one

Use positive coordinate segments in ℓ¹, as in the countable hedgehog of
`Spaces.CountableMetricHedgehog`, with an arbitrary nonempty index type. Away from
zero each point of the ambient space has a neighbourhood meeting at most one spine,
so the union of the compact spines is closed. To refine a finite cover we shrink
it separately on each spine, forcing a common choice of label on a uniform ball
about the vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0692

noncomputable section

/-- Ambient space for a hedgehog with spines indexed by `ι`. -/
abbrev Ambient (ι : Type) := lp (fun _ : ι ↦ ℝ) 1

variable {ι : Type} [DecidableEq ι]

/-- Parametrization of the unit coordinate segment at index `i`. -/
def segment (i : ι) (t : I) : Ambient ι := lp.single 1 i (t : ℝ)

/-- The union of the positive unit coordinate segments, in the norm metric. -/
abbrev Hedgehog (ι : Type) [DecidableEq ι] := ↥(⋃ i : ι, range (segment i))

private theorem continuous_segment (i : ι) : Continuous (segment i) :=
  (lp.isometry_single (E := fun _ : ι ↦ ℝ) (p := 1) i).continuous.comp continuous_subtypeVal

omit [DecidableEq ι] in
private theorem continuous_coord (i : ι) : Continuous fun x : Ambient ι ↦ x i :=
  (lp.evalCLM ℝ (fun _ : ι ↦ ℝ) 1 i).continuous

private theorem segment_coord (i : ι) (t : I) : segment i t i = t :=
  lp.single_apply_self (E := fun _ : ι ↦ ℝ) 1 i _

private theorem index_eq {i j : ι} {t : I} (h : segment i t j ≠ 0) : j = i :=
  by_contra fun hji ↦ h (lp.single_apply_ne (E := fun _ : ι ↦ ℝ) 1 i _ hji)

/-- The metric hedgehog is closed in its ambient Banach space. -/
theorem closed_hedgehog [Zero ι] : IsClosed (⋃ i : ι, range (segment i)) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have hx' : ∃ i, x i ≠ 0 := by
    by_contra! h
    apply hx
    refine mem_iUnion.mpr ⟨0, 0, ?_⟩
    change lp.single (E := fun _ : ι ↦ ℝ) 1 0 0 = x
    rw [lp.single_zero]
    ext i
    exact (h i).symm
  obtain ⟨i, hi⟩ := hx'
  have hxi : x ∈ (range (segment i))ᶜ := fun h ↦ hx (mem_iUnion.mpr ⟨i, h⟩)
  have ho : IsOpen {y : Ambient ι | y i ≠ 0} := isOpen_ne_fun (continuous_coord i) continuous_const
  have hc : IsClosed (range (segment i)) := (isCompact_range (continuous_segment i)).isClosed
  refine mem_of_superset (inter_mem (ho.mem_nhds hi) (hc.isOpen_compl.mem_nhds hxi)) ?_
  rintro y ⟨hy, hy'⟩ hyu
  obtain ⟨j, t, rfl⟩ := mem_iUnion.mp hyu
  obtain rfl := index_eq hy
  exact hy' (mem_range_self t)

/-- Completeness of the metric induced from ℓ¹. -/
theorem complete_hedgehog [Zero ι] : CompleteSpace (Hedgehog ι) :=
  closed_hedgehog.isComplete.completeSpace_coe

/-- A spine including the vertex. -/
def spine (i : ι) (t : I) : Hedgehog ι :=
  ⟨segment i t, mem_iUnion.mpr ⟨i, mem_range_self t⟩⟩

/-- The common endpoint. -/
def vertex [Zero ι] : Hedgehog ι := spine 0 0

/-- All spines start at zero. -/
theorem spine_zero [Zero ι] (i : ι) : spine i 0 = vertex := by
  apply Subtype.ext
  change lp.single (E := fun _ : ι ↦ ℝ) 1 i 0 = lp.single 1 0 0
  rw [lp.single_zero, lp.single_zero]

/-- Each spine is continuously parametrized by the unit interval. -/
theorem continuous_spine (i : ι) : Continuous (spine i) :=
  (continuous_segment i).subtype_mk _

/-- Height on a spine is distance from the common endpoint. -/
theorem height [Zero ι] (i : ι) (t : I) : dist (spine i t) vertex = t := by
  rw [← spine_zero i]
  change dist (segment i t) (segment i 0) = _
  unfold segment
  rw [(lp.isometry_single (E := fun _ : ι ↦ ℝ) (p := 1) i).dist_eq]
  simp [abs_of_nonneg t.property.1]

private theorem on_spine (x : Hedgehog ι) : ∃ i t, x = spine i t := by
  obtain ⟨i, t, ht⟩ := mem_iUnion.mp x.property
  exact ⟨i, t, Subtype.ext ht.symm⟩

private theorem spine_injective (i : ι) : Function.Injective (spine i) := by
  intro s t h
  have he : (spine i s).val i = (spine i t).val i := congrArg (fun x ↦ x.val i) h
  exact Subtype.ext ((segment_coord i s).symm.trans (he.trans (segment_coord i t)))

private theorem open_on_spine {i : ι} {s : Set I} (hs : IsOpen s) {t : I}
    (ht : t ∈ s) (ht' : t ≠ 0) : spine i '' s ∈ 𝓝 (spine i t) := by
  have he := ((continuous_spine i).isClosedEmbedding (spine_injective i)).isEmbedding
  obtain ⟨U, hU, hsU⟩ := he.isInducing.isOpen_iff.mp hs
  have ho : IsOpen {x : Hedgehog ι | x.val i ≠ 0} :=
    isOpen_ne_fun ((continuous_coord i).comp continuous_subtypeVal) continuous_const
  have hti : (spine i t).val i ≠ 0 := by
    change segment i t i ≠ 0
    rw [segment_coord, unitInterval.coe_ne_zero]
    exact ht'
  have htU : spine i t ∈ U := by simpa only [← mem_preimage, hsU] using ht
  refine mem_of_superset (inter_mem (ho.mem_nhds hti) (hU.mem_nhds htU)) ?_
  rintro x ⟨hx, hxU⟩
  obtain ⟨j, u, rfl⟩ := on_spine x
  obtain rfl := index_eq hx
  exact ⟨u, hsU ▸ (show u ∈ spine i ⁻¹' U from hxU), rfl⟩

private theorem same_index {i j : ι} {t u : I} (ht : t ≠ 0)
    (h : spine i t = spine j u) : i = j := by
  apply index_eq (t := u)
  change (spine j u).val i ≠ 0
  rw [← h]
  exact (segment_coord i t).trans_ne (unitInterval.coe_ne_zero.mpr ht)

private theorem shrink_spine [Zero ι] {k : ℕ} (U : Fin k → Set (Hedgehog ι))
    (ho : ∀ a, IsOpen (U a)) (hc : (⋃ a, U a) = univ)
    (b : Fin k) (r : ℝ) (hr : 0 < r) (hball : ball vertex (2 * r) ⊆ U b) (i : ι) :
    ∃ V : Fin k → Set I, (∀ a, IsOpen (V a)) ∧ (∀ a, V a ⊆ spine i ⁻¹' U a) ∧
      (∀ t, ∃ a, t ∈ V a) ∧ (∀ t : I, (t : ℝ) < r → ∀ a, t ∈ V a ↔ a = b) ∧
      ∀ t, {a | t ∈ V a}.ncard ≤ 1 + 1 := by
  let W (a : Fin k) := (spine i ⁻¹' U a) ∩ {t : I | a = b ∨ r < (t : ℝ)}
  have hWo (a) : IsOpen (W a) := by
    apply ((ho a).preimage (continuous_spine i)).inter
    by_cases hab : a = b
    · simp [hab]
    · simp only [hab, false_or]
      exact isOpen_lt continuous_const continuous_subtypeVal
  have hWc : (⋃ a, W a) = univ := by
    refine eq_univ_of_forall fun t ↦ mem_iUnion.mpr ?_
    rcases lt_or_ge r (t : ℝ) with ht | ht
    · obtain ⟨a, ha⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (spine i t) : spine i t ∈ ⋃ a, U a)
      exact ⟨a, ha, Or.inr ht⟩
    · refine ⟨b, hball ?_, Or.inl rfl⟩
      rw [mem_ball, height]
      linarith
  obtain ⟨V, hVo, hVW, hVc, hord⟩ := PolishSpaces.unitInterval_dimAtMostOne.out k W hWo hWc
  have hcover (t) : ∃ a, t ∈ V a := mem_iUnion.mp (hVc.symm ▸ mem_univ t : t ∈ ⋃ a, V a)
  refine ⟨V, hVo, fun a _ ht ↦ (hVW a ht).1, hcover, ?_, hord⟩
  intro t ht a
  have key (j) (hj : t ∈ V j) : j = b := (hVW j hj).2.resolve_right ht.not_gt
  refine ⟨key a, fun ha ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcover t
  rwa [ha, ← key j hj]

/-- Each finite open cover admits a finite open refinement of multiplicity at most two. -/
theorem dim_hedgehog [Zero ι] : CoveringDimLe 1 (Hedgehog ι) := by
  intro k U ho hc
  obtain ⟨b, hb⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ vertex : vertex ∈ ⋃ a, U a)
  obtain ⟨ε, hε, hball⟩ := isOpen_iff.mp (ho b) _ hb
  let r := ε / 2
  have hr : 0 < r := half_pos hε
  have hsub : ball vertex (2 * r) ⊆ U b := by
    rwa [show 2 * r = ε from mul_div_cancel₀ _ two_ne_zero]
  choose V hVo hVU hVc hnear horder using shrink_spine U ho hc b r hr hsub
  let A (a : Fin k) := ⋃ i, spine i '' V i a
  have ha (i a t) (ht : t ∈ V i a) : spine i t ∈ A a := mem_iUnion.mpr ⟨i, t, ht, rfl⟩
  have hAo (a) : IsOpen (A a) := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.mp hx
    by_cases ht0 : t = 0
    · subst t
      rw [spine_zero]
      have hab := (hnear i 0 hr a).mp ht
      refine mem_of_superset (ball_mem_nhds vertex hr) ?_
      intro y hy
      obtain ⟨j, u, rfl⟩ := on_spine y
      rw [mem_ball, height] at hy
      exact ha j a u ((hnear j u hy a).mpr hab)
    · exact mem_of_superset (open_on_spine (hVo i a) ht ht0)
        (subset_iUnion (fun j ↦ spine j '' V j a) i)
  refine ⟨k, A, fun a ↦ ⟨hAo a, a, ?_⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.mp hx
    exact hVU i a ht
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    obtain ⟨i, t, rfl⟩ := on_spine x
    obtain ⟨a, ha'⟩ := hVc i t
    exact ⟨a, ha i a t ha'⟩
  · intro x
    obtain ⟨i, t, rfl⟩ := on_spine x
    refine le_trans (ncard_le_ncard ?_) (horder i t)
    intro a hx
    obtain ⟨j, u, hu, h⟩ := mem_iUnion.mp hx
    have hut : u = t := Subtype.ext ((height j u).symm.trans (by rw [h, height]))
    subst u
    by_cases ht0 : t = 0
    · subst t
      exact (hnear i 0 hr a).mpr ((hnear j 0 hr a).mp hu)
    · obtain rfl := same_index ht0 h
      exact hu

/-- A continuous map from a separable space to the hedgehog must miss
one entire spine except possibly at its initial point. -/
theorem misses_spine [Uncountable ι] {X : Type} [TopologicalSpace X] [SeparableSpace X]
    (g : X → Hedgehog ι) (hg : Continuous g) :
    ∃ i, ∀ t : I, t ≠ 0 → spine i t ∉ range g := by
  by_contra! h
  let U (i : ι) := {x : X | (g x).val i ≠ 0}
  have ho (i) : IsOpen (U i) :=
    isOpen_ne_fun ((continuous_coord i).comp (continuous_subtypeVal.comp hg)) continuous_const
  have hn (i) : (U i).Nonempty := by
    obtain ⟨t, ht, x, hx⟩ := h i
    refine ⟨x, ?_⟩
    change (g x).val i ≠ 0
    rw [hx]
    exact (segment_coord i t).trans_ne (unitInterval.coe_ne_zero.mpr ht)
  have hd : Pairwise (Function.onFun Disjoint U) := by
    intro i j hij
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    change (g x).val i ≠ 0 at hx
    change (g x).val j ≠ 0 at hy
    obtain ⟨k, t, he⟩ := on_spine (g x)
    rw [he] at hx hy
    exact hij ((index_eq hx).trans (index_eq hy).symm)
  exact not_countable (hd.countable_of_isOpen_disjoint ho hn)

/-- A countable family of spines gives a separable hedgehog. -/
theorem separable_hedgehog [Countable ι] : SeparableSpace (Hedgehog ι) := by
  apply isSeparable_univ_iff.mp
  have hc : (⋃ i : ι, range (spine i)) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    obtain ⟨i, t, rfl⟩ := on_spine x
    exact ⟨i, mem_range_self t⟩
  rw [← hc]
  exact IsSeparable.iUnion fun i ↦ isSeparable_range (continuous_spine i)

/-- With infinitely many spines no compact subset can contain a full positive level. -/
theorem misses_level [Zero ι] [Infinite ι] {K : Set (Hedgehog ι)} (hK : IsCompact K)
    (u : I) (hu : u ≠ 0) : ∃ i, spine i u ∉ K := by
  let U (i : ι) := ball vertex (u : ℝ) ∪ {x : Hedgehog ι | x.val i ≠ 0}
  have ho (i) : IsOpen (U i) := isOpen_ball.union
    (isOpen_ne_fun ((continuous_coord i).comp continuous_subtypeVal) continuous_const)
  have hc : K ⊆ ⋃ i, U i := by
    intro x _
    obtain ⟨i, t, rfl⟩ := on_spine x
    refine mem_iUnion.mpr ⟨i, ?_⟩
    by_cases ht : t = 0
    · left
      rw [mem_ball, height, ht]
      exact unitInterval.coe_pos.mpr (bot_lt_iff_ne_bot.mpr hu)
    · exact .inr ((segment_coord i t).trans_ne (unitInterval.coe_ne_zero.mpr ht))
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U ho hc
  obtain ⟨i, hi⟩ := s.finite_toSet.exists_notMem
  refine ⟨i, fun hx ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hs hx)
  obtain ⟨hjs, hjU⟩ := mem_iUnion.mp hj
  rcases hjU with h | h
  · rw [mem_ball, height] at h
    exact (lt_irrefl _ h)
  · exact hi (index_eq h ▸ hjs)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0692
