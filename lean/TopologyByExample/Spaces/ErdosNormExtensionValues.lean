/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
import Mathlib.Tactic.TypeStar

/-!
# Values of the Erdős norm-graph extension

The Erdős norm-graph extension `Y = g[E_d] ∪ {p}` is the norm graph of dyadic complete Erdős space
`E_d` with the point `p = (0, 1)` adjoined, in `ℝ^ℕ × ℝ`. This file proves:

* dyadic complete Erdős space is nowhere locally compact: a compact set with nonempty interior
  would contain a finitely supported point `x` together with the points `x + 2⁻ᵐ eₙ` for all large
  `n`, which are uniformly separated;
* `Y` is nowhere locally compact (hence has no isolated point): `p` is the limit of the points
  `g(eₖ)`, and `Y ∖ {p}` is an open copy of `E_d`;
* `Y` is not homogeneous: every point other than `p` and `g(0)` is separated from every other
  point by a clopen set, while `p` and `g(0)` are not (`ErdosNormExtension.zero_mem_of_isClopen`),
  so every homeomorphism maps `p` into `{p, g(0)}`;
* `Y` is not countable dense homogeneous: a countable dense set missing `{p, g(0)}` cannot be
  carried onto the same set with `p` added;
* `Y` has covering dimension at most one: `Y ∖ {p} ≅ E_d` has small inductive dimension at most
  one, so it is the union of two zero-dimensional subspaces, and so is `Y`.

The non-homogeneity argument (`exists_isClopen_sep`, `image_point_mem_pair`) and the dimension
argument come from the solutions of TBE-OP-5605 and TBE-OP-5604, which now apply the versions here
(`OpenProblems/Resolved/FrontierMinedNamedDEF.lean`).

The non-homogeneity argument was written by Gemini (Google DeepMind's AI model, via Antigravity)
and the dimension argument by Claude (Anthropic's AI model), both working under the direction of
Lucas Wiman. The rest of this file was written, and those arguments moved here, by Claude Opus 5.5
(Anthropic's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped lp

namespace TopologyByExample

namespace CompleteErdosSpace

/-- The point of dyadic complete Erdős space obtained from a point `x` with `x i = 0` by setting
the coordinate `i` to `2⁻ᵐ`. -/
def insertDyadic (x : CompleteErdosSpace) (i : ℕ) (hi : x.val i = 0) (m : ℕ) :
    CompleteErdosSpace :=
  ⟨x.val + lp.single 2 i ((1 / 2 : ℝ) ^ m), fun k ↦ by
    by_cases hk : k = i
    · subst hk
      simp only [lp.coeFn_add, Pi.add_apply, hi, lp.single_apply, Pi.single_eq_same, zero_add]
      exact Or.inr ⟨m, rfl⟩
    · simp only [lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_of_ne hk, add_zero]
      exact x.property k⟩

theorem dist_insertDyadic (x : CompleteErdosSpace) (i : ℕ) (hi : x.val i = 0) (m : ℕ) :
    dist (insertDyadic x i hi m) x = (1 / 2 : ℝ) ^ m := by
  change dist (insertDyadic x i hi m).val x.val = _
  have he : (insertDyadic x i hi m).val = x.val + lp.single 2 i ((1 / 2 : ℝ) ^ m) := rfl
  rw [he, dist_eq_norm, add_sub_cancel_left, lp.norm_single (by norm_num : (0 : ENNReal) < 2),
    Real.norm_of_nonneg (by positivity)]

/-- Compact subsets of dyadic complete Erdős space have empty interior. -/
theorem interior_eq_empty_of_isCompact {K : Set CompleteErdosSpace} (hK : IsCompact K) :
    interior K = ∅ := by
  by_contra hne
  obtain ⟨y, hyK⟩ := ne_empty_iff_nonempty.1 hne
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (isOpen_interior.mem_nhds hyK)
  -- a finitely supported point near `y`
  obtain ⟨N, hN⟩ := ((tendsto_truncate y).eventually
    (Metric.ball_mem_nhds y (half_pos hε))).exists
  set x := truncate N y with hx
  have hx0 : ∀ k, N ≤ k → x.val k = 0 := fun k hk ↦ by
    simp only [hx, truncate_apply, not_lt.2 hk, ↓reduceIte]
  obtain ⟨m, hm⟩ : ∃ m : ℕ, (1 / 2 : ℝ) ^ m < ε / 2 :=
    exists_pow_lt_of_lt_one (half_pos hε) (by norm_num)
  let u : ℕ → CompleteErdosSpace := fun n ↦
    insertDyadic x (N + n) (hx0 _ (Nat.le_add_right N n)) m
  have huK : ∀ n, u n ∈ K := fun n ↦ interior_subset <| hball <| by
    rw [Metric.mem_ball]
    calc dist (u n) y ≤ dist (u n) x + dist x y := dist_triangle _ _ _
      _ < ε / 2 + ε / 2 := add_lt_add (by rw [dist_insertDyadic]; exact hm) (by
          rw [← Metric.mem_ball]; exact hN)
      _ = ε := add_halves ε
  refine CompleteErdos.no_compact_separated_sequence hK u huK ((1 / 2 : ℝ) ^ m) (by positivity)
    fun n k hnk ↦ ?_
  have h := lp.norm_apply_le_norm (by norm_num : (2 : ENNReal) ≠ 0) ((u n).val - (u k).val)
    (N + n)
  have hn : (u n).val (N + n) = (1 / 2 : ℝ) ^ m := by
    simp [u, insertDyadic, hx0 (N + n) (Nat.le_add_right N n)]
  have hk : (u k).val (N + n) = 0 := by
    simp only [u, insertDyadic, lp.coeFn_add, Pi.add_apply, lp.single_apply,
      Pi.single_eq_of_ne (show N + n ≠ N + k by omega), add_zero]
    exact hx0 _ (Nat.le_add_right N n)
  change ((1 / 2 : ℝ) ^ m) ≤ dist (u n).val (u k).val
  rw [dist_eq_norm]
  simpa only [lp.coeFn_sub, Pi.sub_apply, hn, hk, sub_zero, Real.norm_eq_abs,
    abs_of_pos (by positivity : (0 : ℝ) < (1 / 2) ^ m)] using h

theorem nowhereLocallyCompactSpace : NowhereLocallyCompactSpace CompleteErdosSpace :=
  ⟨fun _ hK ↦ interior_eq_empty_of_isCompact hK⟩

end CompleteErdosSpace

namespace ErdosNormExtension

theorem isEmbedding_ofErdos : IsEmbedding ofErdos :=
  isEmbedding_embed.codRestrict carrier fun x ↦ Or.inl ⟨x, rfl⟩

theorem range_ofErdos : range ofErdos = {point}ᶜ := by
  ext z
  refine ⟨?_, fun hz ↦ (eq_point_or_mem_range z).resolve_left hz⟩
  rintro ⟨x, rfl⟩
  exact ofErdos_ne_point x

/-- The `k`-th unit vector of dyadic complete Erdős space. -/
def unit (k : ℕ) : CompleteErdosSpace :=
  ⟨lp.single 2 k 1, fun n ↦ by
    by_cases hn : n = k
    · subst hn; simp only [lp.single_apply, Pi.single_eq_same]; exact Or.inr ⟨0, by norm_num⟩
    · simp only [lp.single_apply, Pi.single_eq_of_ne hn]; exact Or.inl rfl⟩

/-- The graph points over the unit vectors converge to the adjoined point. -/
theorem tendsto_ofErdos_unit : Tendsto (fun k ↦ ofErdos (unit k)) atTop (𝓝 point) := by
  refine tendsto_subtype_rng.2 (Tendsto.prodMk_nhds (tendsto_pi_nhds.2 fun n ↦ ?_) ?_)
  · refine tendsto_nhds_of_eventually_eq ((eventually_gt_atTop n).mono fun k hk ↦ ?_)
    change (lp.single 2 k (1 : ℝ) : ℓ²(ℕ, ℝ)) n = (0 : ℕ → ℝ) n
    simp only [lp.single_apply, Pi.single_eq_of_ne hk.ne, Pi.zero_apply]
  · refine tendsto_nhds_of_eventually_eq (Eventually.of_forall fun k ↦ ?_)
    change ‖(lp.single 2 k (1 : ℝ) : ℓ²(ℕ, ℝ))‖ = 1
    simp [lp.norm_single (by norm_num : (0 : ENNReal) < 2)]

theorem not_isOpen_singleton_point : ¬IsOpen ({point} : Set ErdosNormExtension) := fun h ↦ by
  obtain ⟨k, hk⟩ := (tendsto_ofErdos_unit.eventually (h.mem_nhds rfl)).exists
  exact ofErdos_ne_point _ hk

/-- The Erdős norm-graph extension is nowhere locally compact. -/
theorem nowhereLocallyCompactSpace : NowhereLocallyCompactSpace ErdosNormExtension := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hne
  obtain ⟨q, hqK⟩ := ne_empty_iff_nonempty.1 hne
  -- a point of the interior other than `p`
  obtain ⟨q, hqK, hqp⟩ : ∃ q ∈ interior K, q ≠ point := by
    by_contra h
    push Not at h
    have : interior K = {point} :=
      eq_singleton_iff_unique_mem.2 ⟨h q hqK ▸ hqK, h⟩
    exact not_isOpen_singleton_point (this ▸ isOpen_interior)
  obtain ⟨F, hF, hFc, hFp⟩ :=
    exists_mem_nhds_isClosed_subset (isClosed_singleton.isOpen_compl.mem_nhds hqp)
  obtain ⟨x, rfl⟩ := (eq_point_or_mem_range q).resolve_left hqp
  have hC : IsCompact (ofErdos ⁻¹' (K ∩ F)) :=
    (isEmbedding_ofErdos.isInducing.isCompact_preimage_iff (fun z hz ↦ by
      rw [range_ofErdos]; exact hFp hz.2)).2 (hK.inter_right hFc)
  have hx : x ∈ interior (ofErdos ⁻¹' (K ∩ F)) :=
    interior_maximal (preimage_mono (inter_subset_inter interior_subset interior_subset))
      ((isOpen_interior.inter isOpen_interior).preimage isEmbedding_ofErdos.continuous)
      ⟨hqK, mem_interior_iff_mem_nhds.2 hF⟩
  rw [CompleteErdosSpace.interior_eq_empty_of_isCompact hC] at hx
  exact hx

/-- The Erdős norm-graph extension has no isolated point. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint ErdosNormExtension := fun ⟨z, hz⟩ ↦ by
  have := nowhereLocallyCompactSpace.out {z} isCompact_singleton
  rw [hz.interior_eq] at this
  exact (singleton_nonempty z).ne_empty this

/-- Any point outside `{p, g(0)}` is separated from every other point by a clopen set. -/
theorem exists_isClopen_sep {z w : ErdosNormExtension}
    (hzp : z ≠ point) (hz0 : z ≠ ofErdos 0) (hzw : z ≠ w) :
    ∃ U : Set ErdosNormExtension, IsClopen U ∧ z ∈ U ∧ w ∉ U := by
  have hcoord_ne : coordinates z ≠ coordinates w := by
    intro hEq
    rcases eq_point_or_mem_range z with rfl | ⟨x, rfl⟩
    · exact hzp rfl
    rcases eq_point_or_mem_range w with rfl | ⟨y, rfl⟩
    · apply hz0
      congr 1
      apply Subtype.ext
      apply lp.ext
      funext n
      exact congrArg Subtype.val (congrFun hEq n)
    · exact hzw (congrArg ofErdos (original_eq_of_coordinates_eq hEq))
  have hd : dyadicValues.Countable := (Set.countable_range _).insert 0
  let _ : ZeroDimensionalSpace dyadicValues := hd.zeroDimensionalSpace
  obtain ⟨V, hVcl, hzV, hwV⟩ :=
    exists_isClopen_mem_of_isOpen (isOpen_ne (x := coordinates w)) hcoord_ne
  exact ⟨coordinates ⁻¹' V, hVcl.preimage continuous_coordinates, hzV, fun hw ↦ hwV hw rfl⟩

/-- Every homeomorphism maps the adjoined point into `{p, g(0)}`. -/
theorem image_point_mem_pair (h : ErdosNormExtension ≃ₜ ErdosNormExtension) :
    h point = point ∨ h point = ofErdos 0 := by
  by_contra hnot
  push Not at hnot
  have hne : h point ≠ h (ofErdos 0) := h.injective.ne (ofErdos_ne_point 0).symm
  obtain ⟨U, hUcl, hpU, h0U⟩ := exists_isClopen_sep hnot.1 hnot.2 hne
  exact h0U (zero_mem_of_isClopen (hUcl.preimage h.continuous) hpU)

/-- The Erdős norm-graph extension is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace ErdosNormExtension := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out point (ofErdos (unit 0))
  rcases image_point_mem_pair h with hp | h0
  · exact ofErdos_ne_point _ (hh.symm.trans hp)
  · have heq := congrArg (fun z : ErdosNormExtension ↦ z.val.1 0) (hh.symm.trans h0)
    change (lp.single 2 (0 : ℕ) (1 : ℝ) : ℓ²(ℕ, ℝ)) 0 = (0 : ℓ²(ℕ, ℝ)) 0 at heq
    simp only [lp.single_apply, Pi.single_eq_same, ZeroMemClass.coe_zero, PreLp.zero_apply,
      one_ne_zero] at heq

/-- The Erdős norm-graph extension is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace ErdosNormExtension := by
  intro hcdh
  have hd : ∀ z : ErdosNormExtension, Dense ({z}ᶜ : Set ErdosNormExtension) := fun z ↦
    dense_compl_singleton_iff_not_open.2 fun hz ↦ not_hasIsolatedPoint ⟨z, hz⟩
  have hOd : Dense (({point}ᶜ ∩ {ofErdos 0}ᶜ : Set ErdosNormExtension)) :=
    (hd point).inter_of_isOpen_left (hd _) isClosed_singleton.isOpen_compl
  obtain ⟨D, hDO, hDc, hDd⟩ := hOd.exists_countable_dense_subset
  obtain ⟨h, hh⟩ := hcdh.out D (insert point D) hDc hDd (hDc.insert point)
    (hDd.mono (subset_insert _ _))
  obtain ⟨d, hdD, hdp⟩ : point ∈ h '' D := hh ▸ mem_insert _ _
  have hd' : h.symm point = d := by rw [← hdp, Homeomorph.symm_apply_apply]
  rcases image_point_mem_pair h.symm with hp | h0
  · exact (hDO hdD).1 (hd' ▸ hp)
  · exact (hDO hdD).2 (hd' ▸ h0)

/-- The Erdős norm-graph extension has covering dimension at most one. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace ErdosNormExtension := by
  have hE : HasSmallInductiveDimensionLE CompleteErdosSpace 1 :=
    CompleteErdosSpace.isometry_inclusion.isEmbedding.isInducing.hasSmallInductiveDimensionLT
      ErdosSpace.smallInductiveDimensionLE_one
  let Y := {z : ErdosNormExtension // z ≠ point}
  have hmem : ∀ z : Y, z.val ∈ range ofErdos := fun z ↦
    (eq_point_or_mem_range z.val).resolve_left z.property
  let g : Y → range ofErdos := fun z ↦ ⟨z.val, hmem z⟩
  have hg : IsInducing g :=
    (IsInducing.of_comp_iff IsInducing.subtypeVal).mp
      (IsInducing.subtypeVal (t := {z | z ≠ point}))
  have hY : HasSmallInductiveDimensionLE Y 1 :=
    (isEmbedding_ofErdos.toHomeomorph.symm.isInducing.comp hg).hasSmallInductiveDimensionLE hE
  let _ := metrizableSpaceMetric ErdosNormExtension
  obtain ⟨T₁, T₂, hcov, h1, h2⟩ :=
    PolishSpaces.exists_two_zeroDimensional_cover_insert_point point
      (PolishSpaces.exists_two_zeroDimensional_cover_of_ind_le_one (X := Y))
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional T₁ T₂ hcov

end ErdosNormExtension

end TopologyByExample
