/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

import Mathlib.Analysis.Real.Cardinality

/-!
# A regular space that is compact in a Hausdorff space but not completely regular

Let `D` be the set of real numbers with the discrete topology and `C` a countably infinite subset.
In the power `(D ∪ {∞}) ^ ℕ` consider the closed set of all sequences whose even coordinates belong
to `C ∪ {∞}` and in which at most two coordinates, with consecutive places, differ from `∞`. For a
point other than the constant sequence `∞`, the level is the first place of a coordinate that
differs from `∞`. If a continuous function on this set without the constant sequence `∞` vanishes on
the points in which only the coordinate `0` differs from `∞`, then it is small at some points in
which only the coordinate `j` differs from `∞`, for every `j`. This follows from the usual argument
for the Tychonoff plank, applied `j` times.

The Hausdorff space consists of countably many copies of this compact set and of the points of the
unit interval. A neighbourhood of `t` contains the points of level near `t * n` in the `n`th copy
for large `n`, except for the constant sequence. The subspace consists of the points of the copies
other than the constant sequences and of the point `1` of the unit interval. It is regular, and
compact in the whole space by the compactness of the unit interval, but it is not completely
regular at the point `1`. This settles TBE-OP-2707. The answer to this question of S. Hechler is
due to K. P. Hart and J. Vermeer (*Non-Tychonoff e-compactifiable spaces*, 1983); the example here
is a different one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Function OnePoint

namespace TopologyByExample.OpenProblems.Resolved.RelativelyCompact

/-- The real numbers with the discrete topology. -/
private def D : Type := ℝ

private instance : TopologicalSpace D := ⊥

private instance : DiscreteTopology D := ⟨rfl⟩

private instance : Uncountable D := inferInstanceAs (Uncountable ℝ)

/-- The countable subset. -/
private def C : Set D := range fun n : ℕ => (n : ℝ)

private theorem countable_C : C.Countable := countable_range _

private theorem infinite_C : C.Infinite := 
  infinite_range_of_injective (Nat.cast_injective (R := ℝ))

/-- The one-point compactification. -/
private abbrev K : Type := OnePoint D

private theorem tendsto_coe : Tendsto ((↑) : D → K) cofinite (𝓝 ∞) := by
  have h := OnePoint.tendsto_coe_infty (X := D)
  rwa [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] at h

/-- The finite values that are allowed at a place. -/
private def allowed (j : ℕ) : Set D := if Even j then C else univ

/-- The sequences in the closed set. -/
private def good : Set (ℕ → K) :=
  {y | (∀ j, ∀ d : D, y j = ↑d → d ∈ allowed j) ∧ ∀ i j, y i ≠ ∞ → y j ≠ ∞ → j ≤ i + 1}

private theorem allowed_even {j : ℕ} (h : Even j) : allowed j = C := ite_eq_left h

private theorem allowed_odd {j : ℕ} (h : ¬ Even j) : allowed j = univ := ite_eq_right h

private theorem isClosed_good : IsClosed good := by
  have h1 : IsClosed {y : ℕ → K | ∀ j, ∀ d : D, y j = ↑d → d ∈ allowed j} := by
    have h (j : ℕ) : IsClosed {y : ℕ → K | ∀ d : D, y j = ↑d → d ∈ allowed j} := by
      have h2 : {y : ℕ → K | ∀ d : D, y j = ↑d → d ∈ allowed j} =
          (fun y => y j) ⁻¹' ((↑) '' (allowed j)ᶜ : Set K)ᶜ := by
        ext y
        simp only [mem_ofPred_eq, mem_preimage, mem_compl_iff, mem_image, not_exists, not_and]
        exact ⟨fun h d hd h' => hd (h d h'.symm), fun h d h' => by
          by_contra hd
          exact h d hd h'.symm⟩
      rw [h2]
      exact (isOpen_image_coe.mpr (isOpen_discrete _)).isClosed_compl.preimage
        (continuous_apply j)
    simpa only [ofPred_forall] using isClosed_iInter h
  have h2 : IsClosed {y : ℕ → K | ∀ i j, y i ≠ ∞ → y j ≠ ∞ → j ≤ i + 1} := by
    simp only [ofPred_forall]
    refine isClosed_iInter fun i => isClosed_iInter fun j => ?_
    by_cases hij : j ≤ i + 1
    · simp [hij]
    · have h : {y : ℕ → K | y i ≠ ∞ → y j ≠ ∞ → j ≤ i + 1} =
          ({y | y i ≠ ∞} ∩ {y | y j ≠ ∞})ᶜ := by
        ext y
        simp [hij, or_iff_not_imp_left]
      have h3 (i : ℕ) : IsOpen {y : ℕ → K | y i ≠ ∞} :=
        isOpen_ne_fun (continuous_apply i) continuous_const
      have h4 := ((h3 i).inter (h3 j)).isClosed_compl
      rw [← h] at h4
      simpa only [ofPred_forall] using h4
  exact h1.inter h2

/-- The compact set. -/
private abbrev Star : Type := good

private instance : CompactSpace Star := isCompact_iff_compactSpace.mp isClosed_good.isCompact

/-- The constant sequence. -/
private def top : Star :=
  ⟨fun _ => ∞, fun _ _ h => absurd h (infty_ne_coe _), fun _ _ h => absurd rfl h⟩

private theorem exists_ne {y : Star} (h : y ≠ top) : ∃ j, y.val j ≠ ∞ := by
  by_contra! h1
  exact h (Subtype.ext (funext fun j => h1 j))

private theorem ne_top {y : Star} {j : ℕ} (h : y.val j ≠ ∞) : y ≠ top := by
  intro h1
  exact h (h1 ▸ rfl)

/-- The first place of a coordinate other than `∞`. -/
private noncomputable def level (y : ℕ → K) : ℕ := sInf {j | y j ≠ ∞}

private theorem level_near {y : Star} (h : y ≠ top) :
    ∀ᶠ z : Star in 𝓝 y, z ≠ top ∧ level z ≤ level y ∧ level y ≤ level z + 1 := by
  have hj : y.val (level y) ≠ ∞ :=
    Nat.sInf_mem (s := {j | y.val j ≠ ∞}) (exists_ne h)
  have h1 : IsOpen {z : Star | z.val (level y) ≠ ∞} :=
    isOpen_ne_fun ((continuous_apply _).comp continuous_subtypeVal) continuous_const
  filter_upwards [h1.mem_nhds hj] with z hz
  refine ⟨ne_top hz, Nat.sInf_le hz, z.property.2 _ _
    (Nat.sInf_mem (s := {j | z.val j ≠ ∞}) ⟨_, hz⟩) hz⟩

/-- The level divided by the number of the copy. -/
private noncomputable def lam (n : ℕ) (y : Star) : ℝ :=
  (min (level y) (n + 1) : ℕ) / ((n : ℝ) + 1)

private theorem lam_near (n : ℕ) {y : Star} (h : y ≠ top) :
    ∀ᶠ z in 𝓝 y, z ≠ top ∧ lam n z ≤ lam n y ∧ lam n y ≤ lam n z + 1 / ((n : ℝ) + 1) := by
  filter_upwards [level_near h] with z ⟨h1, h2, h3⟩
  have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  refine ⟨h1, ?_, ?_⟩
  · unfold lam
    gcongr
  · unfold lam
    rw [← add_div]
    gcongr
    exact_mod_cast (by omega : min (level y) (n + 1) ≤ min (level z) (n + 1) + 1)

private theorem lam_mem (n : ℕ) (y : Star) : lam n y ∈ unitInterval := by
  have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  refine ⟨by unfold lam; positivity, ?_⟩
  unfold lam
  rw [div_le_one hn]
  exact_mod_cast min_le_right _ _

/-! ### The plank argument -/

/-- The point with at most two coordinates other than `∞`. -/
private def pair (j : ℕ) (x z : K) (i : ℕ) : K :=
  if i = j then x else if i = j + 1 then z else ∞

private theorem continuous_pair_left (j : ℕ) (z : K) : Continuous fun x => pair j x z := by
  refine continuous_pi fun i => ?_
  by_cases h : i = j
  · simpa [pair, h] using continuous_id'
  · simpa [pair, h] using continuous_const

private theorem continuous_pair_right (j : ℕ) (x : K) : Continuous fun z => pair j x z := by
  refine continuous_pi fun i => ?_
  by_cases h : i = j
  · simpa [pair, h] using continuous_const
  · by_cases h1 : i = j + 1
    · simpa [pair, h1] using continuous_id'
    · simpa [pair, h, h1] using continuous_const

private theorem pair_mem {j : ℕ} {x z : K} (hx : ∀ d : D, x = ↑d → d ∈ allowed j)
    (hz : ∀ d : D, z = ↑d → d ∈ allowed (j + 1)) : pair j x z ∈ good := by
  have h1 (i : ℕ) (h : pair j x z i ≠ ∞) : i = j ∨ i = j + 1 := by
    by_contra! h2
    exact h (by simp [pair, h2.1, h2.2])
  refine ⟨fun i (d : D) h => ?_, fun i k hi hk => ?_⟩
  · rcases h1 i (h ▸ coe_ne_infty d) with rfl | rfl
    · exact hx d (by simpa [pair] using h)
    · exact hz d (by simpa [pair] using h)
  · rcases h1 i hi with rfl | rfl <;> rcases h1 k hk with rfl | rfl <;> omega

private theorem pair_infty (j : ℕ) (z : K) : pair j ∞ z = pair (j + 1) z ∞ := by
  ext1 i
  by_cases h : i = j
  · simp [pair, h]
  · by_cases h1 : i = j + 1
    · simp [pair, h1]
    · simp [pair, h, h1]

/-- The plank argument for a function on pairs. -/
private theorem plank {g : K → K → ℝ}
    (h1 : ∀ k ∈ C, ∀ ε > 0, {d : D | ε ≤ |g d k - g ∞ k|}.Finite)
    (h2 : ∀ d : D, ∀ ε > 0, {k ∈ C | ε ≤ |g d k - g d ∞|}.Finite) :
    (∀ ε > 0, {k ∈ C | ε ≤ |g ∞ k|}.Finite) ↔ {d : D | g d ∞ ≠ 0}.Countable := by
  have hc : {d : D | ∃ k ∈ C, g d k ≠ g ∞ k}.Countable := by
    have h : {d : D | ∃ k ∈ C, g d k ≠ g ∞ k} ⊆
        ⋃ k ∈ C, ⋃ n : ℕ, {d : D | 1 / ((n : ℝ) + 1) ≤ |g d k - g ∞ k|} := by
      rintro d ⟨k, hk, hd⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr hd))
      exact mem_iUnion₂.mpr ⟨k, hk, mem_iUnion.mpr ⟨n, hn.le⟩⟩
    refine Countable.mono h (countable_C.biUnion fun k hk => countable_iUnion fun n => ?_)
    exact (h1 k hk _ (by positivity)).countable
  constructor
  · intro h
    refine hc.mono fun d hd => ?_
    by_contra h3
    have h3' (k : D) (hk : k ∈ C) : g d k = g ∞ k := by
      by_contra h4
      exact h3 ⟨k, hk, h4⟩
    have hd' : 0 < |g d ∞| / 2 := by
      have := abs_pos.mpr (show g d ∞ ≠ 0 from hd)
      positivity
    refine infinite_C (((h _ hd').union (h2 d _ hd')).subset fun k hk => ?_)
    by_contra h4
    simp only [mem_union, mem_ofPred_eq, not_or, not_and, not_le] at h4
    have h5 := h4.1 hk
    have h6 := h4.2 hk
    rw [h3' k hk, abs_sub_comm] at h6
    have h7 := abs_sub_abs_le_abs_sub (g d ∞) (g ∞ k)
    linarith
  · intro h ε hε
    obtain ⟨d, hd⟩ : ∃ d : D, d ∉ {d : D | g d ∞ ≠ 0} ∪ {d : D | ∃ k ∈ C, g d k ≠ g ∞ k} := by
      by_contra! h3
      exact not_countable_univ ((h.union hc).mono fun d _ => h3 d)
    simp only [mem_union, mem_ofPred_eq, not_or, not_not, not_exists, not_and] at hd
    refine (h2 d ε hε).subset fun k hk => ⟨hk.1, ?_⟩
    rw [hd.1, hd.2 k hk.1, sub_zero]
    exact hk.2

private theorem finite_left {F : (ℕ → K) → ℝ} (hF : ContinuousOn F (good \ {fun _ => ∞}))
    {j : ℕ} {e : D} (he : e ∈ allowed (j + 1)) {ε : ℝ} (hε : 0 < ε) :
    {d ∈ allowed j | ε ≤ |F (pair j d e) - F (pair j ∞ e)|}.Finite := by
  have hmem {x : K} (hx : ∀ d : D, x = ↑d → d ∈ allowed j) :
      pair j x e ∈ good \ {fun _ => ∞} := by
    refine ⟨pair_mem hx fun d h => coe_injective h ▸ he, fun h => ?_⟩
    have h1 := congrFun (mem_singleton_iff.mp h) (j + 1)
    simp [pair] at h1
  have h1 : Tendsto (fun d : D => pair j d e) (cofinite ⊓ 𝓟 (allowed j))
      (𝓝[good \ {fun _ => ∞}] pair j ∞ e) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, eventually_inf_principal.mpr ?_⟩
    · exact (((continuous_pair_left j e).tendsto ∞).comp tendsto_coe).mono_left inf_le_left
    · exact Eventually.of_forall fun d hd => hmem fun d' h => coe_injective h ▸ hd
  have h2 := (hF _ (hmem fun d h => absurd h (infty_ne_coe d))).tendsto.comp h1
  have h3 := eventually_inf_principal.mp (Metric.tendsto_nhds.mp h2 ε hε)
  refine (eventually_cofinite.mp h3).subset fun d hd h4 => ?_
  exact (h4 hd.1).not_ge hd.2

private theorem finite_right {F : (ℕ → K) → ℝ} (hF : ContinuousOn F (good \ {fun _ => ∞}))
    {j : ℕ} {e : D} (he : e ∈ allowed j) {ε : ℝ} (hε : 0 < ε) :
    {d ∈ allowed (j + 1) | ε ≤ |F (pair j e d) - F (pair j e ∞)|}.Finite := by
  have hmem {x : K} (hx : ∀ d : D, x = ↑d → d ∈ allowed (j + 1)) :
      pair j e x ∈ good \ {fun _ => ∞} := by
    refine ⟨pair_mem (fun d h => coe_injective h ▸ he) hx, fun h => ?_⟩
    have h1 := congrFun (mem_singleton_iff.mp h) j
    simp [pair] at h1
  have h1 : Tendsto (fun d : D => pair j e d) (cofinite ⊓ 𝓟 (allowed (j + 1)))
      (𝓝[good \ {fun _ => ∞}] pair j e ∞) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, eventually_inf_principal.mpr ?_⟩
    · exact (((continuous_pair_right j e).tendsto ∞).comp tendsto_coe).mono_left inf_le_left
    · exact Eventually.of_forall fun d hd => hmem fun d' h => coe_injective h ▸ hd
  have h2 := (hF _ (hmem fun d h => absurd h (infty_ne_coe d))).tendsto.comp h1
  have h3 := eventually_inf_principal.mp (Metric.tendsto_nhds.mp h2 ε hε)
  refine (eventually_cofinite.mp h3).subset fun d hd h4 => ?_
  exact (h4 hd.1).not_ge hd.2

private theorem edges {F : (ℕ → K) → ℝ} (hF : ContinuousOn F (good \ {fun _ => ∞}))
    (h0 : ∀ k ∈ C, F (pair 0 k ∞) = 0) (j : ℕ) :
    (Even j → ∀ ε > 0, {k ∈ C | ε ≤ |F (pair j k ∞)|}.Finite) ∧
      (¬ Even j → {d : D | F (pair j d ∞) ≠ 0}.Countable) := by
  induction j with
  | zero =>
    refine ⟨fun _ ε hε => finite_empty.subset fun k hk => ?_, fun h => absurd Even.zero h⟩
    have h := hk.2
    rw [h0 k hk.1, abs_zero] at h
    exact (hε.not_ge h).elim
  | succ j ih =>
    by_cases hj : Even j
    · have h1 : allowed j = C := ite_eq_left hj
      have h2 : allowed (j + 1) = univ := allowed_odd (by simpa [Nat.even_add_one] using hj)
      refine ⟨fun h => absurd hj (Nat.even_add_one.mp h), fun _ => ?_⟩
      have h := (plank (g := fun d k => F (pair j k d)) (fun k hk ε hε => ?_)
        (fun d ε hε => ?_)).mp (ih.1 hj)
      · simpa only [pair_infty] using h
      · simpa [h2] using finite_right hF (j := j) (h1 ▸ hk) hε
      · simpa [h1] using finite_left hF (j := j) (e := d) (h2 ▸ mem_univ d) hε
    · have h1 : allowed j = univ := ite_eq_right hj
      have h2 : allowed (j + 1) = C := allowed_even (Nat.even_add_one.mpr hj)
      refine ⟨fun _ => ?_, fun h => absurd (Nat.even_add_one.mpr hj) h⟩
      have h := (plank (g := fun d k => F (pair j d k)) (fun k hk ε hε => ?_)
        (fun d ε hε => ?_)).mpr (ih.2 hj)
      · simpa only [pair_infty] using h
      · simpa [h1] using finite_left hF (j := j) (h2 ▸ hk) hε
      · simpa [h2] using finite_right hF (j := j) (e := d) (h1 ▸ mem_univ d) hε

private theorem exists_small {F : (ℕ → K) → ℝ} (hF : ContinuousOn F (good \ {fun _ => ∞}))
    (h0 : ∀ k ∈ C, F (pair 0 k ∞) = 0) (j : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ d ∈ allowed j, |F (pair j d ∞)| < ε := by
  by_cases hj : Even j
  · obtain ⟨k, hk, h⟩ := infinite_C.exists_notMem_finite ((edges hF h0 j).1 hj ε hε)
    refine ⟨k, allowed_even hj ▸ hk, not_le.mp fun h1 => h ⟨hk, h1⟩⟩
  · obtain ⟨d, hd⟩ : ∃ d : D, d ∉ {d : D | F (pair j d ∞) ≠ 0} := by
      by_contra! h
      exact not_countable_univ (((edges hF h0 j).2 hj).mono fun d _ => h d)
    refine ⟨d, allowed_odd hj ▸ mem_univ d, ?_⟩
    rw [not_not.mp hd, abs_zero]
    exact hε

/-! ### The space -/

/-- The points of the Hausdorff space. -/
private inductive Pt : Type
  | low (n : ℕ) (y : Star) : Pt
  | lim (t : unitInterval) : Pt

/-- The condition at the points of the unit interval. -/
private def Near (U : Set Pt) (t : unitInterval) (ε : ℝ) : Prop :=
  ∀ (n : ℕ) (y : Star), 1 / ((n : ℝ) + 1) < ε → y ≠ top → |lam n y - t| < ε → Pt.low n y ∈ U

private theorem Near.mono {U V : Set Pt} {t : unitInterval} {ε δ : ℝ} (h : Near U t ε)
    (hU : U ⊆ V) (hδ : δ ≤ ε) : Near V t δ :=
  fun n y h1 h2 h3 => hU (h n y (h1.trans_le hδ) h2 (h3.trans_le hδ))

private instance : TopologicalSpace Pt where
  IsOpen U := (∀ n, IsOpen {y | Pt.low n y ∈ U}) ∧ ∀ t, Pt.lim t ∈ U → ∃ ε > 0, Near U t ε
  isOpen_univ := ⟨fun _ => isOpen_univ, fun _ _ => ⟨1, one_pos, fun _ _ _ _ _ => mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n => (hU.1 n).inter (hV.1 n), fun t ht => ?_⟩
    obtain ⟨ε, hε, h1⟩ := hU.2 t ht.1
    obtain ⟨δ, hδ, h2⟩ := hV.2 t ht.2
    exact ⟨min ε δ, lt_min hε hδ, fun n y h3 h4 h5 =>
      ⟨h1.mono subset_rfl (min_le_left _ _) n y h3 h4 h5,
        h2.mono subset_rfl (min_le_right _ _) n y h3 h4 h5⟩⟩
  isOpen_sUnion 𝒰 h := by
    refine ⟨fun n => ?_, fun t ⟨U, hU, ht⟩ => ?_⟩
    · have h1 : {y | Pt.low n y ∈ ⋃₀ 𝒰} = ⋃ U ∈ 𝒰, {y | Pt.low n y ∈ U} := by
        ext y
        simp
      rw [h1]
      exact isOpen_biUnion fun U hU => (h U hU).1 n
    · obtain ⟨ε, hε, h1⟩ := (h U hU).2 t ht
      exact ⟨ε, hε, h1.mono (subset_sUnion_of_mem hU) le_rfl⟩

private theorem isOpen_iff {U : Set Pt} : IsOpen U ↔
    (∀ n, IsOpen {y | Pt.low n y ∈ U}) ∧ ∀ t, Pt.lim t ∈ U → ∃ ε > 0, Near U t ε := Iff.rfl

private theorem continuous_low (n : ℕ) : Continuous (Pt.low n) :=
  continuous_def.mpr fun _ hU => hU.1 n

private theorem isOpen_low (n : ℕ) {V : Set Star} (hV : IsOpen V) : IsOpen (Pt.low n '' V) := by
  refine isOpen_iff.mpr ⟨fun m => ?_, ?_⟩
  · by_cases h : m = n
    · subst h
      convert hV using 1
      ext y
      simp
    · convert isOpen_empty using 1
      ext y
      simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      rintro z - h1
      cases h1
      exact h rfl
  · rintro t ⟨y, -, h⟩
    cases h

private theorem mem_nhds_lim {U : Set Pt} {t : unitInterval} {ε : ℝ} (hε : 0 < ε)
    (hU : Near U t ε) (ht : Pt.lim t ∈ U) : U ∈ 𝓝 (Pt.lim t) := by
  let W : Set Pt := {p | p = Pt.lim t ∨ ∃ n y, p = Pt.low n y ∧ 1 / ((n : ℝ) + 1) < ε ∧
    ∀ᶠ z in 𝓝 y, z ≠ top ∧ |lam n z - t| < ε}
  have hlow {n : ℕ} {y : Star} : Pt.low n y ∈ W ↔ 1 / ((n : ℝ) + 1) < ε ∧
      ∀ᶠ z in 𝓝 y, z ≠ top ∧ |lam n z - t| < ε := by
    constructor
    · rintro (h | ⟨m, z, h, h1⟩) <;> cases h
      exact h1
    · exact fun h => Or.inr ⟨n, y, rfl, h⟩
  refine mem_nhds_iff.mpr ⟨W, ?_, isOpen_iff.mpr ⟨fun n => ?_, fun s hs => ?_⟩, Or.inl rfl⟩
  · rintro _ (rfl | ⟨n, y, rfl, h1, h2⟩)
    · exact ht
    · exact hU n y h1 h2.self_of_nhds.1 h2.self_of_nhds.2
  · refine isOpen_iff_mem_nhds.mpr fun y hy => ?_
    have h := hlow.mp hy
    filter_upwards [eventually_eventually_nhds.mpr h.2] with z hz using hlow.mpr ⟨h.1, hz⟩
  · have hst : s = t := by
      rcases hs with h | ⟨n, y, h, -⟩ <;> cases h
      rfl
    subst hst
    refine ⟨ε / 2, half_pos hε, fun n y h1 h2 h3 => hlow.mpr ⟨by linarith, ?_⟩⟩
    filter_upwards [lam_near n h2] with z ⟨h4, h5, h6⟩
    refine ⟨h4, ?_⟩
    rw [abs_lt] at h3 ⊢
    constructor <;> linarith

private instance : T2Space Pt := by
  have hlow {n m : ℕ} {y z : Star} (h : Pt.low n y ≠ Pt.low m z) :
      ∃ U ∈ 𝓝 (Pt.low n y), ∃ V ∈ 𝓝 (Pt.low m z), Disjoint U V := by
    by_cases hnm : n = m
    · subst hnm
      have hyz : y ≠ z := fun h1 => h (congrArg _ h1)
      obtain ⟨U, V, hU, hV, hy, hz, hd⟩ := t2_separation hyz
      refine ⟨_, (isOpen_low n hU).mem_nhds ⟨y, hy, rfl⟩, _,
        (isOpen_low n hV).mem_nhds ⟨z, hz, rfl⟩, (disjoint_image_iff ?_).mpr hd⟩
      intro a b hab
      cases hab
      rfl
    · refine ⟨_, (isOpen_low n isOpen_univ).mem_nhds ⟨y, mem_univ _, rfl⟩, _,
        (isOpen_low m isOpen_univ).mem_nhds ⟨z, mem_univ _, rfl⟩, disjoint_left.mpr ?_⟩
      rintro _ ⟨a, -, rfl⟩ ⟨b, -, h1⟩
      cases h1
      exact hnm rfl
  have hmix (n : ℕ) (y : Star) (t : unitInterval) :
      ∃ U ∈ 𝓝 (Pt.low n y), ∃ V ∈ 𝓝 (Pt.lim t), Disjoint U V := by
    refine ⟨_, (isOpen_low n isOpen_univ).mem_nhds ⟨y, mem_univ _, rfl⟩,
      (Pt.low n '' univ)ᶜ, mem_nhds_lim (ε := 1 / ((n : ℝ) + 1)) (by positivity) ?_ ?_,
      disjoint_compl_right⟩
    · rintro m z h1 - - ⟨a, -, h2⟩
      cases h2
      exact h1.false
    · rintro ⟨a, -, h⟩
      cases h
  refine t2Space_iff_nhds.mpr ?_
  rintro (⟨n, y⟩ | t) (⟨m, z⟩ | s) h
  · exact hlow h
  · exact hmix n y s
  · obtain ⟨U, hU, V, hV, hd⟩ := hmix m z t
    exact ⟨V, hV, U, hU, hd.symm⟩
  · have hts : (t : ℝ) ≠ s := fun h1 => h (congrArg _ (Subtype.ext h1))
    have hε : 0 < |(t : ℝ) - s| / 2 := half_pos (abs_pos.mpr (sub_ne_zero.mpr hts))
    let B (r : unitInterval) : Set Pt :=
      insert (Pt.lim r) {p | ∃ n y, p = Pt.low n y ∧ |lam n y - r| < |(t : ℝ) - s| / 2}
    have hB (r : unitInterval) : B r ∈ 𝓝 (Pt.lim r) :=
      mem_nhds_lim hε (fun n y _ _ h1 => Or.inr ⟨n, y, rfl, h1⟩) (mem_insert _ _)
    refine ⟨B t, hB t, B s, hB s, disjoint_left.mpr ?_⟩
    rintro p (rfl | ⟨n, y, rfl, h1⟩) (h2 | ⟨m, z, h2, h3⟩)
    · exact h h2
    · cases h2
    · cases h2
    · cases h2
      rw [abs_lt] at h1 h3
      have h4 : |(t : ℝ) - s| < |(t : ℝ) - s| := abs_lt.mpr ⟨by linarith, by linarith⟩
      exact h4.false

/-- The subspace. -/
private def Y : Set Pt := {p | p = Pt.lim 1 ∨ ∃ n y, y ≠ top ∧ p = Pt.low n y}

private theorem isCompactIn_Y : QagtPartQ2.IsCompactIn Y := by
  classical
  intro 𝒰 hopen hcov
  have h (t : unitInterval) : ∃ U ∈ 𝒰, Pt.lim t ∈ U ∧ ∃ ε > 0, Near U t ε := by
    obtain ⟨U, hU, ht⟩ := mem_sUnion.mp (hcov ▸ mem_univ (Pt.lim t))
    exact ⟨U, hU, ht, (isOpen_iff.mp (hopen U hU)).2 t ht⟩
  choose U hU ht ε hε hN using h
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover
    (fun t : unitInterval => {s : unitInterval | |(s : ℝ) - t| < ε t})
    (fun t => isOpen_lt (by fun_prop) continuous_const)
    (fun t _ => mem_iUnion.mpr ⟨t, by simpa using hε t⟩)
  obtain ⟨N, hN'⟩ : ∃ N : ℕ, ∀ n ≥ N, ∀ t ∈ T, 1 / ((n : ℝ) + 1) < ε t := by
    have h1 : ∀ᶠ n : ℕ in atTop, ∀ t ∈ T, 1 / ((n : ℝ) + 1) < ε t :=
      (Finset.eventually_all T).mpr fun t _ =>
        (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds (hε t))
    exact eventually_atTop.mp h1
  have hc (n : ℕ) : ∃ F : Finset (Set Pt), (∀ V ∈ F, V ∈ 𝒰) ∧ range (Pt.low n) ⊆ ⋃ V ∈ F, V := by
    obtain ⟨F, hF, hF', h1⟩ := (isCompact_range (continuous_low n)).elim_finite_subcover_image
      (b := 𝒰) (c := id) hopen (by
        simp only [id, ← sUnion_eq_biUnion, hcov, subset_univ])
    refine ⟨hF'.toFinset, fun V hV => hF (hF'.mem_toFinset.mp hV), h1.trans ?_⟩
    simp
  choose F hF hF' using hc
  refine ⟨insert (U 1) (T.image U ∪ (Finset.range N).biUnion F), fun V hV => ?_, ?_⟩
  · rcases Finset.mem_insert.mp hV with rfl | hV
    · exact hU 1
    · rcases Finset.mem_union.mp hV with hV | hV
      · obtain ⟨t, -, rfl⟩ := Finset.mem_image.mp hV
        exact hU t
      · obtain ⟨n, -, hV⟩ := Finset.mem_biUnion.mp hV
        exact hF n V hV
  · rintro _ (rfl | ⟨n, y, hy, rfl⟩)
    · exact mem_biUnion (Finset.mem_insert_self _ _) (ht 1)
    · by_cases hn : n < N
      · obtain ⟨V, hV, h1⟩ := mem_iUnion₂.mp (hF' n ⟨y, rfl⟩)
        exact mem_biUnion (Finset.mem_insert_of_mem (Finset.mem_union_right _
          (Finset.mem_biUnion.mpr ⟨n, Finset.mem_range.mpr hn, hV⟩))) h1
      · obtain ⟨t, htT, h1⟩ := mem_iUnion₂.mp (hT (mem_univ ⟨lam n y, lam_mem n y⟩))
        exact mem_biUnion (Finset.mem_insert_of_mem (Finset.mem_union_left _
          (Finset.mem_image_of_mem U htT))) (hN t n y (hN' n (not_lt.mp hn) t htT) hy h1)

private theorem regularSpace_Y : RegularSpace Y := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset ?_
  rintro ⟨p, hp⟩ s hs
  obtain ⟨U, hU, hUs⟩ := (mem_nhds_subtype _ _ _).mp hs
  rcases id hp with rfl | ⟨n, y, hy, rfl⟩
  · obtain ⟨V, hVU, hV, hmV⟩ := mem_nhds_iff.mp hU
    obtain ⟨ε, hε, hN⟩ := (isOpen_iff.mp hV).2 1 hmV
    let O : Set Pt := {p | ∃ n y, p = Pt.low n y ∧ y ≠ top ∧
      ¬ (1 / ((n : ℝ) + 1) < ε / 2 ∧ 1 - ε / 2 ≤ lam n y)}
    have hO : IsOpen O := by
      refine isOpen_iff.mpr ⟨fun n => isOpen_iff_mem_nhds.mpr ?_, ?_⟩
      · rintro y ⟨m, z, h, h1, h2⟩
        cases h
        filter_upwards [lam_near n h1] with z h3
        exact ⟨n, z, rfl, h3.1, fun h5 => h2 ⟨h5.1, h5.2.trans h3.2.1⟩⟩
      · rintro t ⟨n, y, h, -⟩
        cases h
    refine ⟨(↑) ⁻¹' Oᶜ, ?_, hO.isClosed_compl.preimage continuous_subtypeVal, ?_⟩
    · refine continuous_subtypeVal.continuousAt.preimage_mem_nhds
        (mem_nhds_lim (half_pos hε) ?_ ?_)
      · rintro n y h1 h2 h3 ⟨m, z, h, -, h4⟩
        cases h
        refine h4 ⟨h1, ?_⟩
        have h5 := (abs_lt.mp h3).1
        rw [Icc.coe_one] at h5
        linarith
      · rintro ⟨n, y, h, -⟩
        cases h
    · rintro ⟨q, hq⟩ h1
      refine hUs (hVU ?_)
      rcases hq with rfl | ⟨n, y, hy, rfl⟩
      · exact hmV
      · have h2 : 1 / ((n : ℝ) + 1) < ε / 2 ∧ 1 - ε / 2 ≤ lam n y := by
          by_contra h2
          exact h1 ⟨n, y, rfl, hy, h2⟩
        refine hN n y (by linarith) hy (abs_lt.mpr ?_)
        have h3 := (lam_mem n y).2
        rw [Icc.coe_one]
        constructor <;> linarith
  · obtain ⟨T, hT, hTc, hTU⟩ :=
      exists_mem_nhds_isClosed_subset ((continuous_low n).continuousAt.preimage_mem_nhds hU)
    have hc : IsClosed (Pt.low n '' T) := (hTc.isCompact.image (continuous_low n)).isClosed
    refine ⟨(↑) ⁻¹' (Pt.low n '' T), ?_, hc.preimage continuous_subtypeVal, ?_⟩
    · refine continuous_subtypeVal.continuousAt.preimage_mem_nhds ?_
      obtain ⟨V, hVT, hV, hy'⟩ := mem_nhds_iff.mp hT
      exact mem_of_superset ((isOpen_low n hV).mem_nhds ⟨y, hy', rfl⟩) (image_mono hVT)
    · rintro ⟨q, hq⟩ ⟨z, hz, rfl⟩
      exact hUs (hTU hz)

/-- The points at which only the first coordinate differs from `∞`. -/
private def base : Set Pt := {p | ∃ n y, p = Pt.low n y ∧ ∀ j, 1 ≤ j → y.val j = ∞}

private theorem lam_eq_zero (n : ℕ) {y : Star} (hy : y ≠ top) (h : ∀ j, 1 ≤ j → y.val j = ∞) :
    lam n y = 0 := by
  have h0 : y.val 0 ≠ ∞ := fun h0 => hy (Subtype.ext (funext fun j => by
    rcases Nat.eq_zero_or_pos j with rfl | hj
    · exact h0
    · exact h j hj))
  have h1 : level y = 0 := Nat.le_zero.mp (Nat.sInf_le h0)
  simp [lam, h1]

private theorem isClosed_base : IsClosed ((↑) ⁻¹' base : Set Y) := by
  let O : Set Pt := insert (Pt.lim 1) {p | ∃ n y, p = Pt.low n y ∧ ∃ j, 1 ≤ j ∧ y.val j ≠ ∞}
  have hO : IsOpen O := by
    refine isOpen_iff.mpr ⟨fun n => ?_, fun t ht => ⟨1, one_pos, fun n y _ hy h2 => ?_⟩⟩
    · have h : {y | Pt.low n y ∈ O} = ⋃ j : ℕ, ⋃ _ : 1 ≤ j, {y : Star | y.val j ≠ ∞} := by
        ext y
        simp only [mem_ofPred_eq, mem_iUnion, exists_prop]
        constructor
        · rintro (h | ⟨m, z, h, h1⟩) <;> cases h
          exact h1
        · exact fun h1 => Or.inr ⟨n, y, rfl, h1⟩
      rw [h]
      exact isOpen_iUnion fun j => isOpen_iUnion fun _ =>
        isOpen_ne_fun ((continuous_apply j).comp continuous_subtypeVal) continuous_const
    · have ht1 : t = 1 := by
        rcases ht with h | ⟨m, z, h, -⟩ <;> cases h
        rfl
      subst ht1
      refine Or.inr ⟨n, y, rfl, ?_⟩
      by_contra! h3
      rw [lam_eq_zero n hy h3] at h2
      simp at h2
  have h : ((↑) ⁻¹' base : Set Y) = (↑) ⁻¹' Oᶜ := by
    ext ⟨p, hp⟩
    simp only [mem_preimage, mem_compl_iff]
    constructor
    · rintro ⟨n, y, rfl, h1⟩ (h2 | ⟨m, z, h2, j, hj, h3⟩) <;> cases h2
      exact h3 (h1 j hj)
    · intro h1
      rcases hp with rfl | ⟨n, y, -, rfl⟩
      · exact absurd (mem_insert _ _) h1
      · refine ⟨n, y, rfl, fun j hj => ?_⟩
        by_contra h2
        exact h1 (Or.inr ⟨n, y, rfl, j, hj, h2⟩)
  rw [h]
  exact hO.isClosed_compl.preimage continuous_subtypeVal

/-- **TBE-OP-2707.** A regular subspace `Y` of a Hausdorff space `X` need not be completely regular
if every open cover of `X` has a finite subfamily that covers `Y`. -/
theorem op2707 : ¬ QagtPartQ2.TartirHechlerRegularCompactInHausdorffIsTychonoff := by
  classical
  intro h
  have h1 := h Pt Y inferInstance regularSpace_Y isCompactIn_Y
  let x : Y := ⟨Pt.lim 1, Or.inl rfl⟩
  have hx : x ∉ ((↑) ⁻¹' base : Set Y) := by
    rintro ⟨n, y, h2, -⟩
    cases h2
  obtain ⟨f, hf, hfx, hfb⟩ := CompletelyRegularSpace.completely_regular x _ isClosed_base hx
  have hne {y : ℕ → K} (hy : y ∈ good \ {fun _ => ∞}) : (⟨y, hy.1⟩ : Star) ≠ top :=
    fun h2 => hy.2 (congrArg Subtype.val h2)
  have hpt (n : ℕ) {y : ℕ → K} (hy : y ∈ good \ {fun _ => ∞}) : Pt.low n ⟨y, hy.1⟩ ∈ Y :=
    Or.inr ⟨n, _, hne hy, rfl⟩
  let F (n : ℕ) (y : ℕ → K) : ℝ :=
    if hy : y ∈ good \ {fun _ => ∞} then 1 - f ⟨_, hpt n hy⟩ else 0
  have hF (n : ℕ) : ContinuousOn (F n) (good \ {fun _ => ∞}) := by
    rw [continuousOn_iff_continuous_domRestrict]
    have h2 : (good \ {fun _ => ∞}).domRestrict (F n) =
        fun y => 1 - (f ⟨_, hpt n y.property⟩ : ℝ) := by
      ext y
      exact dite_eq_left y.property
    rw [h2]
    refine continuous_const.sub (continuous_subtypeVal.comp (hf.comp
      (((continuous_low n).comp ?_).subtype_mk _)))
    exact continuous_subtypeVal.subtype_mk _
  have hpair {j : ℕ} {d : D} (hd : d ∈ allowed j) : pair j d ∞ ∈ good \ {fun _ => ∞} := by
    refine ⟨pair_mem (fun d' h => coe_injective h ▸ hd) fun d' h => absurd h (infty_ne_coe _),
      fun h => ?_⟩
    have h1 := congrFun (mem_singleton_iff.mp h) j
    simp [pair] at h1
  have h0 (n : ℕ) (k : D) (hk : k ∈ C) : F n (pair 0 k ∞) = 0 := by
    have hk' : k ∈ allowed 0 := allowed_even Even.zero ▸ hk
    have h2 : f ⟨_, hpt n (hpair hk')⟩ = 1 := hfb ⟨n, _, rfl, fun j hj => by
      simp [pair, (Nat.pos_iff_ne_zero.mp hj)]⟩
    exact (dite_eq_left (hpair hk')).trans (by rw [h2]; simp)
  have hnear : {y : Y | (f y : ℝ) < 1 / 2} ∈ 𝓝 x :=
    (isOpen_lt (continuous_subtypeVal.comp hf) continuous_const).mem_nhds (by simp [hfx])
  obtain ⟨U, hU, hU'⟩ := (mem_nhds_subtype _ _ _).mp hnear
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hU
  obtain ⟨ε, hε, hN⟩ := (isOpen_iff.mp hV).2 1 hxV
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨d, hd, h2⟩ := exists_small (hF n) (h0 n) (n + 1) (one_half_pos (α := ℝ))
  have h3 : F n (pair (n + 1) d ∞) = 1 - f ⟨_, hpt n (hpair hd)⟩ := dite_eq_left (hpair hd)
  have h4 : level (pair (n + 1) d ∞) = n + 1 := by
    have h5 (j : ℕ) : pair (n + 1) d ∞ j ≠ ∞ ↔ j = n + 1 := by
      by_cases hj : j = n + 1 <;> simp [pair, hj]
    refine (h5 _).mp (Nat.sInf_mem (s := {j | pair (n + 1) d ∞ j ≠ ∞}) ⟨n + 1, (h5 _).mpr rfl⟩)
  have h5 : lam n ⟨_, (hpair hd).1⟩ = 1 := by
    have hn : ((n : ℝ) + 1) ≠ 0 := by positivity
    simp [lam, h4, hn]
  have h6 : (f ⟨_, hpt n (hpair hd)⟩ : ℝ) < 1 / 2 :=
    hU' (hVU (hN n _ hn (hne (hpair hd)) (by rw [h5]; simpa using hε)))
  rw [h3, abs_lt] at h2
  linarith [h2.2]

end TopologyByExample.OpenProblems.Resolved.RelativelyCompact
