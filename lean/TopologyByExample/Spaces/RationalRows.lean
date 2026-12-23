/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Instances.Rat
public import Mathlib.NumberTheory.Real.Irrational

/-!
# The rationals with an endpoint for countably many rows

For each `n` choose rationals between `1 / (n + 2)` and `1 / (n + 1)` converging to an irrational
number. Adjoin to the rationals one point to which all these sequences converge, with the finest
topology in which they do and the rationals are open. The space is sequential with unique
sequential limits and is nowhere locally compact. It is not Hausdorff, since the rows approach
zero.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- The rational numbers with one additional point. -/
inductive RationalRows
  /-- The rational numbers. -/
  | rat (q : ℚ)
  /-- The additional point. -/
  | endpoint

namespace RationalRows

/-- There is an irrational number between two consecutive reciprocals. -/
theorem exists_limit (n : ℕ) :
    ∃ r : ℝ, Irrational r ∧ (1 / (n + 2) : ℝ) < r ∧ r < 1 / (n + 1) :=
  exists_irrational_btwn (one_div_lt_one_div_of_lt (by positivity) (by linarith))

/-- The irrational limit of a row. -/
def limit (n : ℕ) : ℝ := (exists_limit n).choose

theorem irrational_limit (n : ℕ) : Irrational (limit n) := (exists_limit n).choose_spec.1

theorem lt_limit (n : ℕ) : (1 / (n + 2) : ℝ) < limit n := (exists_limit n).choose_spec.2.1

theorem limit_lt (n : ℕ) : limit n < 1 / (n + 1) := (exists_limit n).choose_spec.2.2

/-- There are rationals below the limit of a row and arbitrarily close to it. -/
theorem exists_row (n k : ℕ) :
    ∃ q : ℚ, max (1 / (n + 2) : ℝ) (limit n - 1 / (k + 1)) < (q : ℝ) ∧ (q : ℝ) < limit n :=
  exists_rat_btwn (max_lt (lt_limit n) (sub_lt_self _ (by positivity)))

/-- The points of the rows. -/
def row (n k : ℕ) : ℚ := (exists_row n k).choose

theorem lt_row (n k : ℕ) : (1 / (n + 2) : ℝ) < row n k :=
  (le_max_left _ _).trans_lt (exists_row n k).choose_spec.1

theorem row_lt (n k : ℕ) : (row n k : ℝ) < limit n := (exists_row n k).choose_spec.2

theorem tendsto_row (n : ℕ) : Tendsto (fun k ↦ (row n k : ℝ)) atTop (𝓝 (limit n)) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le (g := fun k : ℕ ↦ limit n - 1 / ((k : ℝ) + 1))
    (h := fun _ ↦ limit n) ?_ tendsto_const_nhds
    (fun k ↦ ((le_max_right _ _).trans_lt (exists_row n k).choose_spec.1).le)
    fun k ↦ (row_lt n k).le
  simpa using tendsto_const_nhds.sub (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))

/-- A neighbourhood of the endpoint contains almost all points of each row. -/
instance : TopologicalSpace RationalRows where
  IsOpen U := IsOpen (rat ⁻¹' U) ∧ (endpoint ∈ U → ∀ n, ∀ᶠ k in atTop, rat (row n k) ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun h n ↦ (hu.2 h.1 n).and (hv.2 h.2 n)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨U, hU, h⟩ n ↦ ((hS U hU).2 h n).mono fun _ hk ↦ ⟨U, hU, hk⟩⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hS U hU).1

theorem isOpen_iff {U : Set RationalRows} : IsOpen U ↔ IsOpen (rat ⁻¹' U) ∧
    (endpoint ∈ U → ∀ n, ∀ᶠ k in atTop, rat (row n k) ∈ U) := Iff.rfl

theorem rat_injective : Function.Injective rat := fun _ _ h ↦ rat.inj h

/-- The rationals form an open subspace. -/
theorem isOpenEmbedding_rat : IsOpenEmbedding rat := by
  refine .of_continuous_injective_isOpenMap
    (continuous_def.mpr fun U hU ↦ hU.1) rat_injective fun U hU ↦ isOpen_iff.mpr ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ rat_injective]
  · rintro ⟨_, _, h⟩
    exact absurd h nofun

instance : Nontrivial RationalRows := ⟨rat 0, endpoint, nofun⟩

instance : Countable RationalRows := by
  refine (show Function.Surjective (fun o : Option ℚ ↦ o.elim endpoint rat) from ?_).countable
  rintro (q | _)
  · exact ⟨some q, rfl⟩
  · exact ⟨none, rfl⟩

/-- Each row converges to the endpoint. -/
theorem tendsto_endpoint (n : ℕ) : Tendsto (fun k ↦ rat (row n k)) atTop (𝓝 endpoint) :=
  tendsto_nhds.mpr fun _ hU h ↦ hU.2 h n

/-- A set of rationals is closed if it is closed among the rationals and almost disjoint from
each row. -/
theorem isClosed_image_rat {C : Set ℚ} (hC : IsClosed C)
    (h : ∀ n, ∀ᶠ k in atTop, row n k ∉ C) : IsClosed (rat '' C) := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨?_, fun _ n ↦ (h n).mono fun k hk ↦ ?_⟩)
  · rw [preimage_compl, preimage_image_eq _ rat_injective]
    exact hC.isOpen_compl
  · rwa [mem_compl_iff, rat_injective.mem_set_image]

/-- A row is eventually outside a set of rationals whose real closure omits its limit. -/
theorem eventually_row_notMem {C : Set ℚ} {T : Set ℝ} (hT : IsClosed T)
    (hC : ∀ q ∈ C, (q : ℝ) ∈ T) {n : ℕ} (hn : limit n ∉ T) : ∀ᶠ k in atTop, row n k ∉ C :=
  ((tendsto_row n).eventually (hT.isOpen_compl.mem_nhds hn)).mono fun _ hk h ↦ hk (hC _ h)

/-- Compact sets of rationals are closed. -/
theorem isClosed_image_of_isCompact {C : Set ℚ} (hC : IsCompact C) : IsClosed (rat '' C) := by
  refine isClosed_image_rat hC.isClosed fun n ↦ eventually_row_notMem
    (hC.image Rat.continuous_coe_real).isClosed (fun q hq ↦ mem_image_of_mem _ hq) ?_
  rintro ⟨q, -, hq⟩
  exact irrational_limit n ⟨q, hq⟩

/-- The topology is determined by convergent sequences. -/
instance sequentialSpace : SequentialSpace RationalRows := by
  refine ⟨fun A hA ↦ isOpen_compl_iff.mp (isOpen_iff.mpr ⟨?_, fun h n ↦ ?_⟩)⟩
  · rw [preimage_compl]
    exact (hA.preimage isOpenEmbedding_rat.continuous.seqContinuous).isClosed.isOpen_compl
  · by_contra hf
    obtain ⟨φ, hφ, hm⟩ := extraction_of_frequently_atTop (not_eventually.mp hf)
    exact h (hA (fun k ↦ not_not.mp (hm k)) ((tendsto_endpoint n).comp hφ.tendsto_atTop))

private theorem no_common_limit {u : ℕ → RationalRows} {q : ℚ} (hq : Tendsto u atTop (𝓝 (rat q)))
    (he : Tendsto u atTop (𝓝 endpoint)) : False := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hq.eventually (isOpenEmbedding_rat.isOpen_range.mem_nhds (mem_range_self q)))
  choose v hv using fun j ↦ hN (j + N) (Nat.le_add_left _ _)
  have ht : Tendsto v atTop (𝓝 q) := by
    rw [isOpenEmbedding_rat.isInducing.tendsto_nhds_iff]
    exact (hq.comp (tendsto_add_atTop_nat N)).congr fun j ↦ (hv j).symm
  have hc := (isClosed_image_of_isCompact ht.isCompact_insert_range).isOpen_compl
  have hm : endpoint ∈ (rat '' insert q (range v))ᶜ := fun ⟨_, _, h⟩ ↦ nomatch h
  obtain ⟨j, hj⟩ := ((he.comp (tendsto_add_atTop_nat N)).eventually (hc.mem_nhds hm)).exists
  exact hj ⟨v j, Or.inr (mem_range_self j), hv j⟩

/-- Convergent sequences have unique limits. -/
theorem uniqueSequentialLimits : UniqueSequentialLimitsSpace RationalRows := by
  refine ⟨fun {u x y} hx hy ↦ ?_⟩
  cases x with
  | endpoint =>
    cases y with
    | endpoint => rfl
    | rat q => exact (no_common_limit hy hx).elim
  | rat p =>
    cases y with
    | endpoint => exact (no_common_limit hx hy).elim
    | rat q =>
      have hw (r : ℚ) (hr : Tendsto u atTop (𝓝 (rat r))) :
          Tendsto (fun k ↦ (u k : RationalRows).rec (fun q ↦ q) (0 : ℚ)) atTop (𝓝 r) := by
        rw [isOpenEmbedding_rat.isInducing.tendsto_nhds_iff]
        refine hr.congr' ?_
        filter_upwards [hr.eventually
          (isOpenEmbedding_rat.isOpen_range.mem_nhds (mem_range_self r))] with k ⟨s, hs⟩
        simp only [Function.comp_apply, ← hs]
      exact congrArg rat (tendsto_nhds_unique (hw p hx) (hw q hy))

/-- Zero cannot be separated from the endpoint. -/
theorem not_t2 : ¬T2Space RationalRows := by
  intro _
  obtain ⟨U, V, hU, hV, h0, he, hd⟩ := t2_separation (show rat 0 ≠ endpoint by nofun)
  obtain ⟨ε, hε, hs⟩ := Metric.isOpen_iff.mp hU.1 0 h0
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨k, hk⟩ := (hV.2 he n).exists
  refine disjoint_left.mp hd (hs ?_) hk
  have hpos : (0 : ℝ) < row n k := (by positivity : (0 : ℝ) < 1 / (n + 2)).trans (lt_row n k)
  rw [Metric.mem_ball, Rat.dist_eq, Rat.cast_zero, sub_zero, abs_of_pos hpos]
  exact ((row_lt n k).trans (limit_lt n)).trans hn

theorem tendsto_limit : Tendsto limit atTop (𝓝 0) :=
  squeeze_zero (fun n ↦ ((by positivity : (0 : ℝ) < 1 / (n + 2)).trans (lt_limit n)).le)
    (fun n ↦ (limit_lt n).le) tendsto_one_div_add_atTop_nhds_zero_nat

/-- Every nonempty open set contains a closed set which is an interval of rationals. -/
theorem exists_closed_interval {U : Set RationalRows} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ a b : ℚ, a < b ∧ rat '' Icc a b ⊆ U ∧ IsClosed (rat '' Icc a b) := by
  have h : (rat ⁻¹' U).Nonempty := by
    obtain ⟨q | _, hx⟩ := hne
    · exact ⟨q, hx⟩
    · obtain ⟨k, hk⟩ := (hU.2 hx 0).exists
      exact ⟨_, hk⟩
  obtain ⟨q, hq, hq0⟩ := (dense_compl_singleton (0 : ℚ)).inter_open_nonempty _ hU.1 h
  have hT := tendsto_limit.isCompact_insert_range.isClosed
  have hqT : (q : ℝ) ∉ insert 0 (range limit) := by
    rintro (h | ⟨n, hn⟩)
    · exact hq0 (by exact_mod_cast h)
    · exact irrational_limit n ⟨q, hn.symm⟩
  obtain ⟨ε, hε, hs⟩ := Metric.isOpen_iff.mp hT.isOpen_compl _ hqT
  obtain ⟨δ, hδ, hsδ⟩ := Metric.isOpen_iff.mp hU.1 q hq
  obtain ⟨r, hr0, hr⟩ := exists_rat_btwn (lt_min hε hδ)
  have hr0' : 0 < r := by exact_mod_cast hr0
  have hdist {x : ℝ} (h : x ∈ Icc ((q - r : ℚ) : ℝ) ((q + r : ℚ) : ℝ)) : |x - q| < min ε δ := by
    push_cast at h
    exact (abs_le.mpr ⟨by linarith [h.1], by linarith [h.2]⟩).trans_lt hr
  refine ⟨q - r, q + r, by linarith, ?_, isClosed_image_rat isClosed_Icc fun n ↦
    eventually_row_notMem (T := Icc ((q - r : ℚ) : ℝ) ((q + r : ℚ) : ℝ)) isClosed_Icc
      (fun x hx ↦ ⟨by exact_mod_cast hx.1, by exact_mod_cast hx.2⟩) fun h ↦ ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    refine hsδ ?_
    rw [Metric.mem_ball, Rat.dist_eq]
    exact (hdist ⟨by exact_mod_cast hx.1, by exact_mod_cast hx.2⟩).trans_le (min_le_right _ _)
  · refine hs ?_ (Or.inr (mem_range_self n))
    rw [Metric.mem_ball, Real.dist_eq]
    exact (hdist h).trans_le (min_le_left _ _)

/-- Compact sets have empty interior. -/
theorem nowhereLocallyCompactSpace : NowhereLocallyCompactSpace RationalRows := by
  refine ⟨fun K hK ↦ not_nonempty_iff_eq_empty.mp fun hne ↦ ?_⟩
  obtain ⟨a, b, hab, hs, hc⟩ := exists_closed_interval isOpen_interior hne
  have h := isOpenEmbedding_rat.isInducing.isCompact_iff.mpr
    (hK.of_isClosed_subset hc (hs.trans interior_subset))
  have hi := Rat.interior_compact_eq_empty h
  rw [interior_Icc] at hi
  exact (nonempty_Ioo.mpr hab).ne_empty hi

end RationalRows

end TopologyByExample
