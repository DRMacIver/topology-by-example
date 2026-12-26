/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Topology.MetricSpace.Thickening
import TopologyByExample.OpenProblems.Resolved.CwnRefine
import TopologyByExample.OpenProblems.Resolved.NearSelection

/-!
# Selections of maps that are continuous where the values are not compact

Let `X` be a collectionwise normal space, `E` a Banach space, and `Φ` a lower semicontinuous map
from `X` to the nonempty closed convex subsets of `E` that is upper semicontinuous at every point
with a noncompact value. Then `Φ` has a continuous selection.

For an approximate selection take a locally finite open cover of `E` by small sets, indexed by a
well-ordered set, and for each index the supremum over `Φ x` of a function supported by the member
of the cover. The jumps of the increasing transfinite sequence of the partial suprema are large for
finitely many indices only. The sets where the jump at an index is at least half of every other jump
form a point-finite family that covers a neighbourhood of the points with noncompact values. At the
remaining points the values are compact and meet finitely many members of the cover.

This answers Question 7 of V. Gutev's survey in Q&A Gen. Topology 38 (2020).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Resolved.OffCompactValues

open NearSelection

/-! ### Jumps of increasing suprema -/

section

variable {ι : Type} [LinearOrder ι]

/-- The supremum of the values at the indices in a set. -/
private noncomputable def top (a : ι → ℝ) (L : Set ι) : ℝ := sSup (insert 0 (a '' L))

/-- The jump at an index. -/
private noncomputable def jump (a : ι → ℝ) (i : ι) : ℝ := top a (Iic i) - top a (Iio i)

variable {a : ι → ℝ} (ha : ∀ i, a i ∈ Icc (0 : ℝ) 1)

include ha

omit [LinearOrder ι] in
private theorem bdd (L : Set ι) : BddAbove (insert 0 (a '' L)) := by
  refine ⟨1, ?_⟩
  rintro _ (rfl | ⟨i, -, rfl⟩)
  exacts [zero_le_one, (ha i).2]

omit [LinearOrder ι] in
private theorem le_top {L : Set ι} {i : ι} (hi : i ∈ L) : a i ≤ top a L :=
  le_csSup (bdd ha L) (.inr ⟨i, hi, rfl⟩)

omit [LinearOrder ι] in
private theorem top_nonneg (L : Set ι) : 0 ≤ top a L := le_csSup (bdd ha L) (.inl rfl)

omit [LinearOrder ι] ha in
private theorem top_le {L : Set ι} {c : ℝ} (hc : 0 ≤ c) (h : ∀ i ∈ L, a i ≤ c) : top a L ≤ c := by
  refine csSup_le (insert_nonempty _ _) ?_
  rintro _ (rfl | ⟨i, hi, rfl⟩)
  exacts [hc, h i hi]

private theorem top_Iic (i : ι) : top a (Iic i) = max (top a (Iio i)) (a i) := by
  refine le_antisymm (top_le ((top_nonneg ha _).trans (le_max_left _ _)) fun j hj ↦ ?_)
    (max_le (top_le (top_nonneg ha _) fun j hj ↦ le_top ha (le_of_lt hj)) (le_top ha self_mem_Iic))
  rcases (mem_Iic.mp hj).lt_or_eq with h | rfl
  · exact (le_top ha (mem_Iio.mpr h)).trans (le_max_left _ _)
  · exact le_max_right _ _

private theorem jump_nonneg (i : ι) : 0 ≤ jump a i := by
  rw [jump, top_Iic ha, sub_nonneg]
  exact le_max_left _ _

/-- A positive jump at `i` separates the value at `i` from the earlier ones. -/
private theorem add_jump_le {i : ι} (hi : 0 < jump a i) : top a (Iio i) + jump a i = a i := by
  rw [jump, top_Iic ha] at hi ⊢
  rcases le_total (a i) (top a (Iio i)) with h | h
  · rw [max_eq_left h, sub_self] at hi
    exact absurd hi (lt_irrefl _)
  · rw [max_eq_right h]
    ring

private theorem finite_jump {r : ℝ} (hr : 0 < r) : {i | r ≤ jump a i}.Finite := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / r)
  have hsep {i j : ι} (hj : r ≤ jump a j) (hij : i < j) : a i + r ≤ a j := by
    have h1 := add_jump_le ha (hr.trans_le hj)
    have h2 := le_top ha (mem_Iio.mpr hij)
    linarith
  -- the values determine the index, and at most one value lies in each interval of length `r`
  refine Set.Finite.of_injOn (f := fun i ↦ ⌊a i / r⌋₊) (t := Iio (n + 1)) (fun i _ ↦ ?_)
    (fun i hi j hj hij ↦ ?_) (finite_Iio _)
  · refine Nat.lt_succ_of_le (Nat.floor_le_of_le (le_trans ?_ hn.le))
    exact div_le_div_of_nonneg_right (ha i).2 hr.le
  · by_contra hne
    have hlt {i j : ι} (hj : r ≤ jump a j) (h : i < j) : ⌊a i / r⌋₊ < ⌊a j / r⌋₊ := by
      have h1 : a i / r + 1 ≤ a j / r := by
        rw [div_add_one hr.ne']
        exact div_le_div_of_nonneg_right (hsep hj h) hr.le
      have h2 := Nat.floor_mono h1
      rwa [Nat.floor_add_one (div_nonneg (ha i).1 hr.le)] at h2
    rcases lt_or_gt_of_ne hne with h | h
    exacts [(hlt hj h).ne hij, (hlt hi h).ne' hij]

/-- Some jump is positive if some value is. -/
private theorem exists_jump_pos [WellFoundedLT ι] {i : ι} (hi : 0 < a i) : ∃ j, 0 < jump a j := by
  obtain ⟨j, hj, hmin⟩ := (wellFounded_lt (α := ι)).has_min {j | 0 < a j} ⟨i, hi⟩
  refine ⟨j, ?_⟩
  have h1 : top a (Iio j) ≤ 0 := top_le le_rfl fun k hk ↦ not_lt.mp fun h ↦ hmin k h hk
  rw [jump, top_Iic ha]
  have : a j ≤ max (top a (Iio j)) (a j) := le_max_right _ _
  linarith [show 0 < a j from hj]

/-- Some jump is maximal and positive. -/
private theorem exists_max_jump [WellFoundedLT ι] {i : ι} (hi : 0 < a i) :
    ∃ j, 0 < jump a j ∧ ∀ k, jump a k ≤ jump a j := by
  obtain ⟨l, hl⟩ := exists_jump_pos ha hi
  obtain ⟨j, hj, hmax⟩ := Set.exists_max_image _ (jump a) (finite_jump ha hl)
    ⟨l, le_refl (jump a l)⟩
  refine ⟨j, hl.trans_le hj, fun k ↦ ?_⟩
  by_cases hk : jump a l ≤ jump a k
  · exact hmax k hk
  · exact (not_le.mp hk).le.trans hj

end

/-! ### Approximate selections -/

variable {X E : Type} [TopologicalSpace X] [NormedAddCommGroup E]

/-- Near a point with a noncompact value the values lie close to it. -/
private def Tame (Φ : X → Set E) : Prop :=
  ∀ x, ¬ IsCompact (Φ x) → ∀ δ > 0, ∀ᶠ y in 𝓝 x, ∀ z ∈ Φ y, ∃ w ∈ Φ x, ‖z - w‖ < δ

section

variable {ι : Type} [LinearOrder ι]

/-- The supremum of `g` over the value at `x`. -/
private noncomputable def height (Φ : X → Set E) (g : ι → E → ℝ) (x : X) (i : ι) : ℝ :=
  sSup (g i '' Φ x)

variable {Φ : X → Set E} (hne : ∀ x, (Φ x).Nonempty) {g : ι → E → ℝ}
  (hg : ∀ i z, g i z ∈ Icc (0 : ℝ) 1)

include hne hg

omit [LinearOrder ι] [TopologicalSpace X] [NormedAddCommGroup E] in
private theorem height_mem (x : X) (i : ι) : height Φ g x i ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨z, hz⟩ := hne x
  refine ⟨(hg i z).1.trans (le_csSup ⟨1, ?_⟩ ⟨z, hz, rfl⟩), csSup_le ⟨_, z, hz, rfl⟩ ?_⟩ <;>
    rintro _ ⟨w, -, rfl⟩ <;> exact (hg i w).2

omit [LinearOrder ι] [TopologicalSpace X] [NormedAddCommGroup E] in
private theorem lt_height {x : X} {i : ι} {c : ℝ} :
    c < height Φ g x i ↔ ∃ z ∈ Φ x, c < g i z := by
  rw [height, lt_csSup_iff ⟨1, by rintro _ ⟨w, -, rfl⟩; exact (hg i w).2⟩ ((hne x).image _)]
  simp

/-- The partial suprema are lower semicontinuous, uniformly in the index. -/
private theorem eventually_top_gt [WellFoundedLT ι]
    (hΦ : ∀ V : Set E, IsOpen V → IsOpen {x | (Φ x ∩ V).Nonempty})
    (hgc : ∀ i, Continuous (g i)) (x : X) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ y in 𝓝 x, ∀ L : Set ι, IsLowerSet L →
      top (height Φ g x) L - η < top (height Φ g y) L := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / η)
  have h1 (k : ℕ) : ∀ᶠ y in 𝓝 x, ∀ i, k * η < height Φ g x i →
      ∃ j ≤ i, k * η < height Φ g y j := by
    by_cases hex : ∃ i, k * η < height Φ g x i
    · obtain ⟨j, hj, hmin⟩ := (wellFounded_lt (α := ι)).has_min
        {i | k * η < height Φ g x i} hex
      obtain ⟨z, hz, hzj⟩ := (lt_height hne hg).mp hj
      filter_upwards [(hΦ _ (isOpen_lt continuous_const (hgc j))).mem_nhds ⟨z, hz, hzj⟩]
        with y ⟨w, hw, hwj⟩ i hi
      exact ⟨j, not_lt.mp (hmin i hi), (lt_height hne hg).mpr ⟨w, hw, hwj⟩⟩
    · exact .of_forall fun y i hi ↦ absurd ⟨i, hi⟩ hex
  have h2 : ∀ᶠ y in 𝓝 x, ∀ k ∈ Finset.range (n + 1), ∀ i, k * η < height Φ g x i →
      ∃ j ≤ i, k * η < height Φ g y j := (Finset.eventually_all _).mpr fun k _ ↦ h1 k
  filter_upwards [h2] with y hy L hL
  have hx := height_mem hne hg x
  have hy' := height_mem hne hg y
  by_contra hcon
  rw [not_lt] at hcon
  set c := top (height Φ g y) L with hc
  have hc0 : 0 ≤ c := top_nonneg hy' L
  -- the multiple of `η` just above `c`
  let k := ⌊c / η⌋₊ + 1
  have hk1 : c < k * η := by
    have := Nat.lt_floor_add_one (c / η)
    rw [div_lt_iff₀ hη] at this
    exact_mod_cast this
  have hk2 : ((k : ℝ) - 1) * η ≤ c := by
    have := Nat.floor_le (div_nonneg hc0 hη.le)
    rw [le_div_iff₀ hη] at this
    simpa [k] using this
  by_cases hi : ∃ i ∈ L, k * η < height Φ g x i
  · obtain ⟨i, hiL, hi⟩ := hi
    have hkn : k ∈ Finset.range (n + 1) := by
      refine Finset.mem_range.mpr (Nat.lt_succ_of_lt ?_)
      have h3 : (k : ℝ) < n := by
        refine lt_trans ?_ hn
        rw [lt_div_iff₀ hη]
        exact hi.trans_le (hx i).2
      exact_mod_cast h3
    obtain ⟨j, hj, hjy⟩ := hy k hkn i hi
    linarith [le_top hy' (hL hj hiL)]
  · push Not at hi
    have h3 : top (height Φ g x) L ≤ k * η := top_le (by positivity) hi
    have h4 : top (height Φ g x) L = k * η := le_antisymm h3 (by linarith)
    have h5 : c = (k - 1) * η := le_antisymm (by linarith) hk2
    have h6 : (k : ℝ) - 1 = ((k - 1 : ℕ) : ℝ) := by simp [k]
    -- a value above the preceding multiple of `η`
    have h7 : ∃ i ∈ L, ((k - 1 : ℕ) : ℝ) * η < height Φ g x i := by
      by_contra! h8
      have := top_le (a := height Φ g x) (by positivity) h8
      rw [h4, ← h6] at this
      linarith
    obtain ⟨i, hiL, hi'⟩ := h7
    have hkn : k - 1 ∈ Finset.range (n + 1) := by
      refine Finset.mem_range.mpr (Nat.lt_succ_of_lt ?_)
      have h9 : ((k - 1 : ℕ) : ℝ) < n := by
        refine lt_trans ?_ hn
        rw [lt_div_iff₀ hη]
        exact hi'.trans_le (hx i).2
      exact_mod_cast h9
    obtain ⟨j, hj, hjy⟩ := hy _ hkn i hi'
    rw [← h6, ← h5] at hjy
    linarith [le_top hy' (hL hj hiL)]

omit [LinearOrder ι] in
/-- At the points with noncompact values the partial suprema are upper semicontinuous, uniformly in
the index. -/
private theorem eventually_top_lt (hT : Tame Φ) (hgl : ∀ i z w, g i z ≤ g i w + ‖z - w‖) {x : X}
    (hx : ¬ IsCompact (Φ x)) {η : ℝ} (hη : 0 < η) :
    ∀ᶠ y in 𝓝 x, ∀ L : Set ι, top (height Φ g y) L ≤ top (height Φ g x) L + η := by
  filter_upwards [hT x hx η hη] with y hy L
  refine top_le (add_nonneg (top_nonneg (height_mem hne hg x) L) hη.le) fun i hi ↦ ?_
  refine csSup_le ((hne y).image _) ?_
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨w, hw, hzw⟩ := hy z hz
  have h1 : g i w ≤ height Φ g x i :=
    le_csSup ⟨1, by rintro _ ⟨w, -, rfl⟩; exact (hg i w).2⟩ ⟨w, hw, rfl⟩
  linarith [hgl i z w, le_top (height_mem hne hg x) hi]

end

variable [NormedSpace ℝ E]

private theorem exists_approx (h : IsCollectionwiseNormal X) {Φ : X → Set E} (hΦ : Good Φ)
    (hT : Tame Φ) {ε : ℝ} (hε : 0 < ε) : ∃ f : X → E, Continuous f ∧ ∀ x, Near Φ ε (f x) x := by
  have := CwnRefine.normalSpace h
  have hne (x) := (hΦ.2 x).1
  rcases subsingleton_or_nontrivial E with hE | hE
  · refine ⟨fun _ ↦ 0, continuous_const, fun x ↦ ?_⟩
    obtain ⟨z, hz⟩ := hne x
    exact ⟨z, hz, by rw [Subsingleton.elim z 0]; simpa using hε⟩
  obtain ⟨V, hVo, hVc, hVf, hVs⟩ := precise_refinement (fun v : E ↦ ball v (ε / 2))
    (fun v ↦ isOpen_ball) (iUnion_eq_univ_iff.mpr fun v ↦ ⟨v, mem_ball_self (half_pos hε)⟩)
  obtain ⟨_, _⟩ := exists_wellFoundedLT E
  let g (i : E) (z : E) : ℝ := min 1 (infDist z (V i)ᶜ)
  have hg (i z) : g i z ∈ Icc (0 : ℝ) 1 := ⟨le_min zero_le_one infDist_nonneg, min_le_left _ _⟩
  have hgc (i) : Continuous (g i) := continuous_const.min (continuous_infDist_pt _)
  have hgl (i z w) : g i z ≤ g i w + ‖z - w‖ := by
    have h1 : infDist z (V i)ᶜ ≤ infDist w (V i)ᶜ + dist z w := infDist_le_infDist_add_dist
    rw [dist_eq_norm] at h1
    rcases min_choice 1 (infDist w (V i)ᶜ) with h2 | h2 <;> simp only [g]
    · rw [h2]
      exact (min_le_left _ _).trans (le_add_of_nonneg_right (norm_nonneg _))
    · rw [h2]
      exact (min_le_right _ _).trans h1
  have hgV (i z) (hz : 0 < g i z) : z ∈ V i := by
    by_contra hzV
    have : infDist z (V i)ᶜ = 0 := infDist_zero_of_mem hzV
    simp only [g, this] at hz
    exact absurd hz (by simp)
  have hVg (i z) (hz : z ∈ V i) : 0 < g i z := by
    have hVi : (V i)ᶜ.Nonempty := by
      obtain ⟨w, hw⟩ := NormedSpace.exists_lt_norm ℝ E (‖i‖ + ε / 2)
      refine ⟨w, fun hwV ↦ ?_⟩
      have h1 := mem_ball_iff_norm.mp (hVs i hwV)
      linarith [norm_sub_norm_le w i]
    exact lt_min one_pos (((hVo i).isClosed_compl.notMem_iff_infDist_pos hVi).mp
      fun hz' ↦ hz' hz)
  have hnear (x) (i) (hi : 0 < height Φ g x i) : Near Φ ε i x := by
    obtain ⟨z, hz, hzi⟩ := (lt_height hne hg).mp hi
    have h1 := mem_ball.mp (hVs i (hgV i z hzi))
    exact ⟨z, hz, by rw [← dist_eq_norm, dist_comm]; linarith⟩
  have hmem (x) := height_mem hne hg x
  let W (i : E) : Set X := interior {y | 0 < jump (height Φ g y) i ∧
    ∀ k, jump (height Φ g y) k ≤ 2 * jump (height Φ g y) i}
  have hcomp (x) (hx : x ∉ ⋃ i, W i) : IsCompact (Φ x) := by
    by_contra hc
    obtain ⟨z, hz⟩ := hne x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hVc.ge (mem_univ z))
    obtain ⟨j, hj, hmax⟩ := exists_max_jump (hmem x)
      ((lt_height (c := 0) hne hg).mpr ⟨z, hz, hVg i z hi⟩)
    refine hx (mem_iUnion.mpr ⟨j, mem_interior_iff_mem_nhds.mpr ?_⟩)
    set J := jump (height Φ g x) j
    have hη : 0 < J / 6 := by positivity
    filter_upwards [eventually_top_gt hne hg hΦ.1 hgc x hη,
      eventually_top_lt hne hg hT hgl hc hη] with y h1 h2
    have h3 (k) : |jump (height Φ g y) k - jump (height Φ g x) k| ≤ J / 3 := by
      have h4 := h1 _ (IsLowerSet.Iic k)
      have h5 := h1 _ (IsLowerSet.Iio k)
      have h6 := h2 (Iic k)
      have h7 := h2 (Iio k)
      simp only [jump]
      exact abs_le.mpr ⟨by linarith, by linarith⟩
    have h4 := (abs_le.mp (h3 j)).1
    refine ⟨by linarith, fun k ↦ ?_⟩
    linarith [(abs_le.mp (h3 k)).2, hmax k]
  obtain ⟨s, hs, hsn⟩ := hΦ.of_pointFinite h (A := (⋃ i, W i)ᶜ)
    (isOpen_iUnion fun i ↦ isOpen_interior).isClosed_compl
    (O := fun i ↦ {x | (Φ x ∩ V i).Nonempty}) (fun i ↦ hΦ.1 _ (hVo i)) (fun x _ ↦ by
      obtain ⟨z, hz⟩ := hne x
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hVc.ge (mem_univ z))
      exact mem_iUnion.mpr ⟨i, z, hz, hi⟩)
    (fun x hx ↦ (hVf.finite_nonempty_inter_compact (hcomp x hx)).subset
      fun i ⟨z, hz, hi⟩ ↦ ⟨z, hi, hz⟩) id
    (fun x _ i ⟨z, hz, hi⟩ ↦ hnear x i ((lt_height hne hg).mpr ⟨z, hz, hVg i z hi⟩))
  obtain ⟨t, ht, htn⟩ := hΦ.of_pointFinite h (A := {x | Near Φ ε (s x) x}ᶜ)
    (hΦ.isOpen_near hs ε).isClosed_compl (O := W) (fun i ↦ isOpen_interior)
    (fun x hx ↦ by_contra fun hx' ↦ hx (hsn x hx'))
    (fun x hx ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (by_contra fun hx' ↦ hx (hsn x hx') : x ∈ ⋃ i, W i)
      have hi' := (interior_subset hi).1
      refine (finite_jump (hmem x) (half_pos hi')).subset fun k hk ↦ ?_
      have := (interior_subset hk).2 i
      change _ / 2 ≤ _
      linarith) id
    (fun x _ i hi ↦ hnear x i (by
      have h1 := (interior_subset hi).1
      rw [← add_jump_le (hmem x) h1]
      exact add_pos_of_nonneg_of_pos (top_nonneg (hmem x) _) h1))
  obtain ⟨u, hu, hun⟩ := hΦ.glue isClosed_univ hs ht fun x _ hx ↦ htn x hx
  exact ⟨u, hu, fun x ↦ hun x (mem_univ x)⟩

/-- The hypothesis passes to the parts of the values close to an approximate selection. -/
private theorem tame_trim {Φ : X → Set E} (hΦ : Good Φ) (hT : Tame Φ) {f : X → E}
    (hf : Continuous f) {r : ℝ} (hn : ∀ x, Near Φ r (f x) x) : Tame (trim Φ f r) := by
  intro x hx δ hδ
  have hx' : ¬ IsCompact (Φ x) := fun hc ↦ hx (hc.of_isClosed_subset isClosed_closure
    (closure_minimal inter_subset_left (hΦ.2 x).2.1))
  obtain ⟨z₀, hz₀, hr⟩ := hn x
  rw [norm_sub_rev] at hr
  have hr0 : 0 < r := (norm_nonneg _).trans_lt hr
  set η := (r - ‖z₀ - f x‖) / 3 with hηdef
  have hη : 0 < η := by simp only [hηdef]; linarith
  set k := 1 + (2 * r + 2 * η) / η with hk
  have hk0 : 0 < k := by positivity
  set τ := min η (δ / (4 * k)) with hτdef
  have hτ : 0 < τ := lt_min hη (by positivity)
  have hτη : τ ≤ η := min_le_left _ _
  have hτk : τ * k ≤ δ / 4 := by
    calc τ * k ≤ δ / (4 * k) * k := mul_le_mul_of_nonneg_right (min_le_right _ _) hk0.le
      _ = δ / 4 := by field_simp
  filter_upwards [hf.continuousAt.eventually (ball_mem_nhds (f x) hτ), hT x hx' τ hτ]
    with y hy hyΦ z hz
  obtain ⟨z₁, ⟨hz₁, hz₁r⟩, hzz₁⟩ := Metric.mem_closure_iff.mp hz (δ / 4) (by positivity)
  obtain ⟨z₂, hz₂, h12⟩ := hyΦ z₁ hz₁
  have hyf : ‖f y - f x‖ < τ := by rw [← dist_eq_norm]; exact hy
  rw [mem_ball_iff_norm] at hz₁r
  have h2 : ‖z₂ - f x‖ ≤ r + 2 * τ := by
    have h3 : z₂ - f x = -(z₁ - z₂) + (z₁ - f y) + (f y - f x) := by abel
    rw [h3]
    refine norm_add₃_le.trans ?_
    rw [norm_neg]
    linarith
  set θ := τ / η with hθ
  have hθ0 : 0 < θ := div_pos hτ hη
  have hθ1 : θ ≤ 1 := (div_le_one hη).mpr hτη
  have hθη : θ * η = τ := div_mul_cancel₀ _ hη.ne'
  refine ⟨(1 - θ) • z₂ + θ • z₀, subset_closure ⟨(hΦ.2 x).2.2 hz₂ hz₀ (by linarith) hθ0.le
    (by ring), mem_ball_iff_norm.mpr ?_⟩, ?_⟩
  · have h3 : (1 - θ) • z₂ + θ • z₀ - f x = (1 - θ) • (z₂ - f x) + θ • (z₀ - f x) := by
      module
    rw [h3]
    refine (norm_add_le _ _).trans_lt ?_
    rw [norm_smul, norm_smul, Real.norm_of_nonneg hθ0.le, Real.norm_of_nonneg (by linarith)]
    have h4 : ‖z₀ - f x‖ = r - 3 * η := by simp only [hηdef]; ring
    rw [h4]
    have h5 := mul_le_mul_of_nonneg_left h2 (by linarith : 0 ≤ 1 - θ)
    have h6 := mul_pos hθ0 hτ
    calc _ ≤ (1 - θ) * (r + 2 * τ) + θ * (r - 3 * η) := by linarith
      _ = r + 2 * τ - 2 * (θ * τ) - 3 * (θ * η) := by ring
      _ < r := by rw [hθη]; linarith
  · have h3 : z - ((1 - θ) • z₂ + θ • z₀) = (z - z₁) + (z₁ - z₂) + θ • (z₂ - z₀) := by module
    have h4 : ‖z₂ - z₀‖ ≤ 2 * r + 2 * η := by
      have h5 : z₂ - z₀ = (z₂ - f x) - (z₀ - f x) := by abel
      rw [h5]
      exact (norm_sub_le _ _).trans (by linarith)
    rw [h3]
    refine norm_add₃_le.trans_lt ?_
    rw [norm_smul, Real.norm_of_nonneg hθ0.le]
    have h5 : θ * ‖z₂ - z₀‖ ≤ θ * (2 * r + 2 * η) := mul_le_mul_of_nonneg_left h4 hθ0.le
    have h6 : τ * k = τ + θ * (2 * r + 2 * η) := by
      rw [hk, hθ]
      ring
    rw [dist_eq_norm] at hzz₁
    linarith

/-- A lower semicontinuous map from a collectionwise normal space to the nonempty closed convex
subsets of a Banach space that is upper semicontinuous at the points with noncompact values has a
continuous selection. -/
public theorem op3085 : QagtPartQ2.GutevCwnBanachLscContinuousOffCompactValuesSelection := by
  intro X E _ _ _ _ hX _ Φ hΦ hv hu
  have hgood : Good Φ := ⟨hΦ, fun x ↦ ⟨(hv x).1, (hv x).2.1, fun a ha c hc s t hs ht hst ↦ by
    have := (hv x).2.2 a ha c hc s hs (by linarith)
    rwa [show 1 - s = t by linarith] at this⟩⟩
  have htame : Tame Φ := fun x hx δ hδ ↦ by
    obtain ⟨V, hV, hxV, hVU⟩ := hu x hx (thickening δ (Φ x)) isOpen_thickening
      (self_subset_thickening hδ _)
    filter_upwards [hV.mem_nhds hxV] with y hy z hz
    obtain ⟨w, hw, hzw⟩ := mem_thickening_iff.mp (hVU y hy hz)
    exact ⟨w, hw, by rwa [← dist_eq_norm]⟩
  exact exists_selection (fun Φ ↦ Good Φ ∧ Tame Φ) (fun _ h ↦ h.1)
    (fun Φ h ε hε ↦ exists_approx hX h.1 h.2 hε)
    (fun Φ f r h hf hn ↦ ⟨h.1.trim hf hn, tame_trim h.1 h.2 hf hn⟩) ⟨hgood, htame⟩

end TopologyByExample.OpenProblems.Resolved.OffCompactValues
