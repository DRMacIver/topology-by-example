/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Bond

/-!
# Nesting over the scaled interval projections

If a compact interval maps to a proper part of one coordinate under an iterate,
its unfolded image has length at most twice the width of that coordinate. For
two intersecting continua with incomparable projected images, the bound applies
to both intervals at a common coordinate. The crookedness condition then rules
out lifting the pair through every iterate, as in the projection argument of
P. Minc, *A hereditarily indecomposable tree-like continuum without the fixed
point property*, Proposition 2.9.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike TopologyByExample.TreeLike.PeriodicPointFree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

variable (v : Scalar)

theorem atLevel_image (n i : ℕ) (C : Set core) :
    atLevel i '' ((perturb v)^[n] '' C) = saw i '' (v.u^[n] '' (atLevel i '' C)) := by
  simp only [image_image, atLevel_iterate]

theorem diam_unfolded {n i : ℕ} {C : Set core} (hc : IsConnected C)
    {t : ℝ} (ht : t ∈ Icc 0 (width i))
    (hm : t ∉ atLevel i '' ((perturb v)^[n] '' C)) :
    Metric.diam (v.u^[n] '' (atLevel i '' C)) ≤ 2 * width i := by
  rw [atLevel_image] at hm
  exact diam_le_of_saw_omits
    ((hc.image _ (atLevel i).continuous.continuousOn).image _
      (v.cont.iterate n).continuousOn) ht hm

theorem expand_iterate {I : Set ℝ} (hi : IsCompact I) (hc : IsConnected I) (n : ℕ) :
    (3 / 2) ^ n * Metric.diam I ≤ Metric.diam (v.u^[n] '' I) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', mul_assoc, iterate_succ', image_comp]
    exact (mul_le_mul_of_nonneg_left ih (by norm_num : (0 : ℝ) ≤ 3 / 2)).trans
      (v.expands _ (hi.image (v.cont.iterate n))
        (hc.image _ (v.cont.iterate n).continuousOn))

/-- A point of the base outside a projected compact set stays outside at all late levels. -/
theorem separate_levels {C : Set core} (hc : IsCompact C) {x : core} (h : base x ∉ base '' C) :
    ∃ k, ∀ i ≥ k, atLevel i x ∉ atLevel i '' C := by
  have hex : ∃ k, atLevel k x ∉ atLevel k '' C := by
    by_contra! hn
    exact h (exists_matching hc hn)
  obtain ⟨k, hk⟩ := hex
  refine ⟨k, fun i hi => ?_⟩
  rintro ⟨y, hy, he⟩
  exact hk ⟨y, hy, by rw [atLevel_le hi y, atLevel_le hi x, he]⟩

private theorem disallow_approx {i : ℕ} {V : Set core} {x : core}
    (hc : IsCompact V) (hx : atLevel i x ∉ atLevel i '' V) :
    ∃ ε > 0, ∀ I J : Set ℝ, ∀ δ : ℝ, δ < ε →
      atLevel i x ∈ saw i '' I → atLevel i '' V = saw i '' J →
      ¬ (∀ a ∈ I, ∃ b ∈ J, |a - b| ≤ δ) := by
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp
    (hc.image (atLevel i).continuous).isClosed.isOpen_compl _ hx
  refine ⟨ε, hε, ?_⟩
  rintro I J δ hd ⟨a, ha, he⟩ hJ h
  obtain ⟨b, hb', hab⟩ := h a ha
  have hm : saw i b ∈ atLevel i '' V := hJ.symm ▸ mem_image_of_mem _ hb'
  apply hb _ hm
  rw [Metric.mem_ball, ← he, Real.dist_eq, abs_sub_comm]
  exact (saw_lipschitz i a b).trans_lt (hab.trans_lt hd)

/-- A pair admitting lifts through every iterate must have nested base images. -/
theorem nested_base_images {U V : Set core} (hu : IsCompact U) (hv : IsCompact V)
    (hl : CanLift (perturb v) U V) :
    base '' U ⊆ base '' V ∨ base '' V ⊆ base '' U := by
  by_contra! hn
  obtain ⟨_, ⟨x, hx, rfl⟩, hx'⟩ := not_subset.mp hn.1
  obtain ⟨_, ⟨y, hy, rfl⟩, hy'⟩ := not_subset.mp hn.2
  obtain ⟨k, hk⟩ := separate_levels hv hx'
  obtain ⟨l, hl'⟩ := separate_levels hu hy'
  let i := max k l
  have Hx := hk i (le_max_left _ _)
  have Hy := hl' i (le_max_right _ _)
  obtain ⟨ε, hε, h1⟩ := disallow_approx hv Hx
  obtain ⟨η, hη, h2⟩ := disallow_approx hu Hy
  let δ := min ε η / 2
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨n, hb⟩ := v.bends (4 * width i) δ (by linarith [width_pos i]) hδ
  obtain ⟨C, D, c, hc, d, hd, ⟨z, hz, hz'⟩, rfl, rfl⟩ := hl n
  let I := v.u^[n] '' (atLevel i '' C)
  let J := v.u^[n] '' (atLevel i '' D)
  have hIC : Metric.diam I ≤ 2 * width i := diam_unfolded v hc (atLevel_mem i y) Hy
  have hJD : Metric.diam J ≤ 2 * width i := diam_unfolded v hd (atLevel_mem i x) Hx
  have hm : Metric.diam (v.u^[n] '' (atLevel i '' C ∪ atLevel i '' D)) ≤ 4 * width i := by
    rw [image_union]
    have hs := Metric.diam_union
      (show v.u^[n] (atLevel i z) ∈ I from mem_image_of_mem _ (mem_image_of_mem _ hz))
      (show v.u^[n] (atLevel i z) ∈ J from mem_image_of_mem _ (mem_image_of_mem _ hz'))
    rw [dist_self] at hs
    exact hs.trans (by linarith)
  have hf := (atLevel i).continuous
  have hI : atLevel i x ∈ saw i '' I := by
    rw [show saw i '' I = _ from (atLevel_image v n i C).symm]
    exact mem_image_of_mem _ hx
  have hJ : atLevel i y ∈ saw i '' J := by
    rw [show saw i '' J = _ from (atLevel_image v n i D).symm]
    exact mem_image_of_mem _ hy
  rcases hb _ _ (c.image hf) (hc.image _ hf.continuousOn) (d.image hf)
    (hd.image _ hf.continuousOn)
    ⟨_, mem_image_of_mem _ hz, mem_image_of_mem _ hz'⟩ hm with h | h
  · exact h1 I J δ (by unfold δ; linarith [min_le_left ε η]) hI (atLevel_image v n i D) h
  · exact h2 J I δ (by unfold δ; linarith [min_le_right ε η]) hJ (atLevel_image v n i C) h

/-- The height span of all sufficiently late lifts of any proper subcontinuum is small. -/
theorem late_small {U : Set core} (hu : IsCompact U) (hne : U ≠ univ) :
    ∃ m : ℕ, ∀ n ≥ m, ∀ C : Set core, IsCompact C → IsConnected C →
      (perturb v)^[n] '' C = U → ∀ x ∈ C, ∀ y ∈ C, |height x.val - height y.val| < 1 / 8 := by
  have h : ¬ ∀ i, Icc 0 (width i) ⊆ atLevel i '' U := fun h =>
    hne (eq_univ_of_full hu h)
  push Not at h
  obtain ⟨i, hi⟩ := h
  obtain ⟨s, hs, hmiss⟩ := not_subset.mp hi
  obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt (16 * width i) (by norm_num : (1 : ℝ) < 3 / 2)
  refine ⟨m, fun n hn C hc cc he x hx y hy => ?_⟩
  rw [← he] at hmiss
  have hi := (expand_iterate v (hc.image (atLevel i).continuous)
    (cc.image _ (atLevel i).continuous.continuousOn) n).trans (diam_unfolded v cc hs hmiss)
  have hd : Metric.diam (atLevel i '' C) < 1 / 8 := by
    have hp := hm.trans_le (pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 3 / 2) hn)
    by_contra! hd
    nlinarith [width_pos i]
  rw [height_core, height_core, atLevel_le (Nat.zero_le i) x, atLevel_le (Nat.zero_le i) y]
  apply (saw_lipschitz _ _ _).trans_lt
  rw [← Real.dist_eq]
  exact (Metric.dist_le_diam_of_mem (hc.image (atLevel i).continuous).isBounded
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)).trans_lt hd

/-- Below height one the label varies continuously, so it is constant on
each connected set avoiding that height. -/
theorem same_tag {C : Set core} (hc : IsConnected C)
    (h : ∀ x ∈ C, height x.val < 1) {x y : core} (hx : x ∈ C) (hy : y ∈ C) :
    ∃ z, Tagged x.val z ∧ Tagged y.val z := by
  let tag : C → Hm := fun t => (exists_tag t.val.val).choose
  have tag_spec (t : C) : Tagged t.val.val (tag t) := (exists_tag _).choose_spec
  have cont : Continuous tag := by
    apply continuous_of_isClosed_graph
    let p : C × Hm → Xm × Hm := fun a => (a.1.val.val, a.2)
    have eq : graph tag = p ⁻¹' {a | Tagged a.1 a.2} := by
      ext ⟨t, z⟩
      change tag t = z ↔ Tagged t.val.val z
      exact ⟨fun he => he ▸ tag_spec t, fun hz => (tag_spec t).unique hz (h _ t.property)⟩
    rw [eq]
    exact closed_tagged.preimage
      ((continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_fst)).prodMk
        continuous_snd)
  have : ConnectedSpace C := isConnected_iff_connectedSpace.mp hc
  have he : tag ⟨x, hx⟩ = tag ⟨y, hy⟩ := by
    apply eq_of_forall_cell_eq
    intro k
    have H := (isConnected_range ((continuous_cell k).comp cont)).isPreconnected.subsingleton
    exact H (mem_range_self (⟨x, hx⟩ : C)) (mem_range_self (⟨y, hy⟩ : C))
  exact ⟨_, tag_spec ⟨x, hx⟩, he.symm ▸ tag_spec ⟨y, hy⟩⟩

/-- On a connected set of small height span, equality in the base determines
the next image, even when two labels above the same base point are possible. -/
theorem perturb_eq_of_small {C : Set core} (hc : IsConnected C)
    (hs : ∀ x ∈ C, ∀ y ∈ C, |height x.val - height y.val| < 1 / 4)
    {x y : core} (hx : x ∈ C) (hy : y ∈ C) (he : base x = base y) :
    perturb v x = perturb v y := by
  by_contra hn
  have ha := image_ambiguous v he (related_perturb v x) (related_perturb v y) hn
  have hu (w : core) (hw : w ∈ C) : height w.val < 1 := by
    linarith [abs_lt.mp ha, abs_le.mp (v.near (height x.val)), abs_lt.mp (hs w hw x hx)]
  obtain ⟨z, hz, hz'⟩ := same_tag hc hu hx hy
  exact hn (congrArg (perturb v) (Subtype.ext
    (central_ext (core_central x) (core_central y) he hz hz')))

theorem nested_perturb : NestedImages (perturb v) := by
  intro U V hu hv hl
  by_contra! hn
  obtain ⟨m, hm⟩ := late_small v hu (fun e => hn.2 (e.symm ▸ subset_univ _))
  obtain ⟨n, hn'⟩ := late_small v hv (fun e => hn.1 (e.symm ▸ subset_univ _))
  let k := max m n
  obtain ⟨C, D, c, hc, d, hd, ⟨z, hz, hz'⟩, can, hC, hD⟩ := hl (k + 1)
  have hcs := hm (k + 1) (by unfold k; omega) C c hc hC
  have hds := hn' (k + 1) (by unfold k; omega) D d hd hD
  have hb (x : core) (hx : x ∈ C ∪ D) : |height x.val - height z.val| < 1 / 8 := by
    rcases hx with hx | hx
    · exact hcs x hx z hz
    · exact hds x hx z hz'
  have hsmall (x : core) (hx : x ∈ C ∪ D) (y : core) (hy : y ∈ C ∪ D) :
      |height x.val - height y.val| < 1 / 4 := by
    rw [abs_lt]
    constructor <;> linarith [abs_lt.mp (hb x hx), abs_lt.mp (hb y hy)]
  have aux (x y : core) (hx : x ∈ C ∪ D) (hy : y ∈ C ∪ D) (he : base x = base y) :
      (perturb v)^[k + 1] x = (perturb v)^[k + 1] y := by
    rw [iterate_succ_apply, iterate_succ_apply,
      perturb_eq_of_small v (hc.union ⟨z, hz, hz'⟩ hd) hsmall hx hy he]
  rw [← hC, ← hD] at hn
  rcases nested_base_images v c d can with H | H
  · apply hn.1
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨y, hy, he⟩ := H (mem_image_of_mem _ hx)
    exact ⟨y, hy, aux y x (.inr hy) (.inl hx) he⟩
  · apply hn.2
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨y, hy, he⟩ := H (mem_image_of_mem _ hx)
    exact ⟨y, hy, aux y x (.inl hy) (.inr hx) he⟩

theorem hereditary_perturb :
    IsHereditarilyIndecomposable (natExt (perturb v)) :=
  hereditary_natExt _ (treeLike_natExt _ core_treeLike (perturb_surjective v)).1.1
    (nested_perturb v)

end TopologyByExample.OpenProblems.Solutions.TbeOp0502
