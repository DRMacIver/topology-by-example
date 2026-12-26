/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeControl
import Mathlib.Tactic
import Mathlib.Topology.UniformSpace.HeineCantor
import TopologyByExample.OpenProblems.Resolved.CubeSqueeze

/-!
# `Z`-sets in the Hilbert cube

A closed subset `E` of the Hilbert cube is a `Z`-set if the identity map can be approximated by
continuous maps whose values do not belong to `E`. We show that finite unions of `Z`-sets and images
of `Z`-sets under homeomorphisms are `Z`-sets, that the faces of the cube are `Z`-sets, and that
every closed set is a `Z`-set whose points have infinitely many common coordinates different from
`1` and `-1`. For every `Z`-set and every coordinate there is a homeomorphism close to the identity
after which the coordinate is different from `1` and `-1` on the set.

The notion and these facts are due to R. D. Anderson.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.CubeUnknot

open CubeMatch

/-- The points are close to each other in the first `n` coordinates. -/
@[expose] def Close (n : ℕ) (δ : ℝ) (x y : Cube) : Prop :=
  ∀ j < n, |(x j : ℝ) - y j| ≤ δ

theorem Close.refl (n : ℕ) {δ : ℝ} (hδ : 0 ≤ δ) (x : Cube) : Close n δ x x :=
  fun j _ ↦ by rwa [sub_self, abs_zero]

theorem Close.symm {n : ℕ} {δ : ℝ} {x y : Cube} (h : Close n δ x y) : Close n δ y x :=
  fun j hj ↦ abs_sub_comm (x j : ℝ) (y j) ▸ h j hj

theorem Close.trans {n : ℕ} {δ δ' : ℝ} {x y z : Cube} (h : Close n δ x y) (h' : Close n δ' y z) :
    Close n (δ + δ') x z :=
  fun j hj ↦ (abs_sub_le _ (y j : ℝ) _).trans (add_le_add (h j hj) (h' j hj))

theorem Close.mono {n m : ℕ} {δ δ' : ℝ} {x y : Cube} (h : Close n δ x y) (hm : m ≤ n)
    (hδ : δ ≤ δ') : Close m δ' x y :=
  fun j hj ↦ (h j (hj.trans_le hm)).trans hδ

theorem close_mem_uniformity (n : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    {p : Cube × Cube | Close n δ p.1 p.2} ∈ uniformity Cube := by
  have h1 : ∀ᶠ p : Cube × Cube in uniformity Cube, ∀ j < n, |(p.1 j : ℝ) - p.2 j| ≤ δ := by
    refine (finite_lt_nat n).eventually_all.2 fun j _ ↦ ?_
    have h2 := (Pi.uniformContinuous_proj (fun _ : ℕ ↦ Seg) j).eventually
      (Metric.dist_mem_uniformity hδ)
    exact h2.mono fun p hp ↦ le_of_lt hp
  exact h1

theorem exists_close {V : Set (Cube × Cube)} (hV : V ∈ uniformity Cube) :
    ∃ n, ∃ δ > 0, ∀ x y, Close n δ x y → (x, y) ∈ V := by
  by_contra! h
  choose x y hxy hV' using fun k : ℕ ↦ h k (1 / (k + 1)) (by positivity)
  have h1 : Tendsto (fun k ↦ (x k, y k)) atTop (uniformity Cube) := by
    rw [Pi.uniformity, tendsto_iInf]
    intro j
    rw [tendsto_comap_iff]
    refine tendsto_uniformity_iff_dist_tendsto_zero.2 ?_
    refine squeeze_zero' (.of_forall fun k ↦ dist_nonneg)
      ((eventually_gt_atTop j).mono fun k hk ↦ ?_) tendsto_one_div_add_atTop_nhds_zero_nat
    exact hxy k j hk
  obtain ⟨k, hk⟩ := (h1.eventually hV).exists
  exact hV' k hk

/-- Continuous maps of the cube are uniformly continuous. -/
theorem exists_modulus {G : Cube → Cube} (hG : Continuous G) (n : ℕ) {c : ℝ} (hc : 0 < c) :
    ∃ N, ∃ δ > 0, ∀ x y, Close N δ x y → Close n c (G x) (G y) :=
  exists_close (CompactSpace.uniformContinuous_of_continuous hG (close_mem_uniformity n hc))

/-- Points close to a compact set do not belong to a disjoint closed set. -/
theorem exists_margin {K E : Set Cube} (hK : IsCompact K) (hE : IsClosed E)
    (h : ∀ x ∈ K, x ∉ E) : ∃ n, ∃ δ > 0, ∀ x ∈ K, ∀ y, Close n δ x y → y ∉ E := by
  obtain ⟨V, hV, hd⟩ := (disjoint_left.2 h).exists_uniform_thickening hK hE
  obtain ⟨n, δ, hδ, hn⟩ := exists_close hV
  refine ⟨n, δ, hδ, fun x hx y hxy hy ↦ ?_⟩
  have h1 : y ∈ ⋃ x ∈ K, SetRel.ball V x := mem_iUnion₂.2 ⟨x, hx, hn y x hxy.symm⟩
  have h2 : y ∈ ⋃ x ∈ E, SetRel.ball V x := mem_iUnion₂.2 ⟨y, hy, hn y y (.refl n hδ.le y)⟩
  exact disjoint_left.1 hd h1 h2

/-- Closed sets which can be avoided by maps close to the identity. -/
@[expose] def Zset (E : Set Cube) : Prop :=
  IsClosed E ∧ ∀ n, ∀ δ > 0, ∃ g : Cube → Cube, Continuous g ∧ (∀ x, Close n δ (g x) x) ∧
    ∀ x, g x ∉ E

theorem Zset.mono {E E' : Set Cube} (h : Zset E) (hE' : IsClosed E') (hE : E' ⊆ E) : Zset E' :=
  ⟨hE', fun n δ hδ ↦ (h.2 n δ hδ).imp fun _ hg ↦ ⟨hg.1, hg.2.1, fun x hx ↦ hg.2.2 x (hE hx)⟩⟩

theorem Zset.union {E E' : Set Cube} (h : Zset E) (h' : Zset E') : Zset (E ∪ E') := by
  refine ⟨h.1.union h'.1, fun n δ hδ ↦ ?_⟩
  obtain ⟨g, hg, hgn, hgE⟩ := h.2 n (δ / 2) (half_pos hδ)
  obtain ⟨m, η, hη, hm⟩ := exists_margin (isCompact_range hg) h.1 (by
    rintro _ ⟨x, rfl⟩
    exact hgE x)
  obtain ⟨g', hg', hgn', hgE'⟩ := h'.2 (max n m) (min (δ / 2) η) (lt_min (half_pos hδ) hη)
  refine ⟨g' ∘ g, hg'.comp hg, fun x ↦ ?_, fun x hx ↦ ?_⟩
  · exact (((hgn' (g x)).mono (le_max_left _ _) (min_le_left _ _)).trans (hgn x)).mono le_rfl
      (add_halves δ).le
  · rcases hx with hx | hx
    · exact hm _ ⟨x, rfl⟩ _ ((hgn' (g x)).mono (le_max_right _ _) (min_le_right _ _)).symm hx
    · exact hgE' _ hx

theorem Zset.image {E : Set Cube} (h : Zset E) (H : Cube ≃ₜ Cube) : Zset (H '' E) := by
  refine ⟨H.isClosedMap _ h.1, fun n δ hδ ↦ ?_⟩
  obtain ⟨N, δ', hδ', hN⟩ := exists_modulus H.continuous n hδ
  obtain ⟨g, hg, hgn, hgE⟩ := h.2 N δ' hδ'
  refine ⟨fun x ↦ H (g (H.symm x)), H.continuous.comp (hg.comp H.symm.continuous), fun x ↦ ?_, ?_⟩
  · have h1 := hN _ _ (hgn (H.symm x))
    rwa [H.apply_symm_apply] at h1
  · rintro x ⟨y, hy, hyx⟩
    exact hgE _ (H.injective hyx ▸ hy)

theorem isClosed_face (a : ℕ) : IsClosed {x : Cube | ¬ Inner (x a)} := by
  have h1 : {x : Cube | ¬ Inner (x a)} = {x | 1 ≤ |(x a : ℝ)|} := by
    ext x
    exact not_lt
  rw [h1]
  exact isClosed_le continuous_const (continuous_subtypeVal.comp (continuous_apply a)).abs

theorem zset_face (a : ℕ) : Zset {x : Cube | ¬ Inner (x a)} := by
  refine ⟨isClosed_face a, fun n δ hδ ↦ ?_⟩
  let c := min δ (1 / 2)
  have hc : 0 < c := lt_min hδ (by norm_num)
  have hc' : c ≤ 1 / 2 := min_le_right _ _
  have h1 (y : Seg) : |(1 - c) * (y : ℝ)| ≤ 1 - c := by
    rw [abs_mul, abs_of_pos (by linarith)]
    exact mul_le_of_le_one_right (by linarith) (abs_le.2 y.property)
  refine ⟨fun x ↦ update x a ⟨(1 - c) * x a, abs_le.1 ((h1 _).trans (by linarith))⟩, ?_,
    fun x j _ ↦ ?_, fun x hx ↦ hx ?_⟩
  · refine continuous_id.update a (Continuous.subtype_mk ?_ _)
    exact continuous_const.mul (continuous_subtypeVal.comp (continuous_apply a))
  · by_cases hj : j = a
    · subst hj
      simp only [update_self]
      rw [show (1 - c) * (x j : ℝ) - x j = -(c * x j) by ring, abs_neg, abs_mul, abs_of_pos hc]
      exact (mul_le_of_le_one_right hc.le (abs_le.2 (x j).property)).trans (min_le_left _ _)
    · simp only [update_of_ne hj, sub_self, abs_zero]
      exact hδ.le
  · simp only [update_self]
    exact (h1 _).trans_lt (by linarith)

theorem zset_of_inner {E : Set Cube} (hE : IsClosed E)
    (h : ∀ n, ∃ j ≥ n, ∀ x ∈ E, Inner (x j)) : Zset E := by
  refine ⟨hE, fun n δ hδ ↦ ?_⟩
  obtain ⟨j, hj, hjE⟩ := h n
  refine ⟨fun x ↦ update x j ⟨1, by norm_num, le_rfl⟩, continuous_id.update j continuous_const,
    fun x i hi ↦ ?_, fun x hx ↦ ?_⟩
  · have h1 : i ≠ j := by omega
    simp only [update_of_ne h1, sub_self, abs_zero]
    exact hδ.le
  · have h1 := hjE _ hx
    simp only [update_self] at h1
    have h2 : |(1 : ℝ)| < 1 := h1
    norm_num at h2

/-- Half of a number. -/
noncomputable def halve (y : Seg) : Seg :=
  ⟨y / 2, by linarith [y.property.1], by linarith [y.property.2]⟩

theorem continuous_halve : Continuous halve :=
  (continuous_subtypeVal.div_const 2).subtype_mk _

theorem inner_halve (y : Seg) : Inner (halve y) := by
  have h := y.property
  exact abs_lt.2 ⟨by change -1 < (y : ℝ) / 2; linarith [h.1],
    by change (y : ℝ) / 2 < 1; linarith [h.2]⟩

theorem halve_injective : Injective halve := fun x y h ↦ by
  have h : (x : ℝ) / 2 = y / 2 := congrArg Subtype.val h
  exact Subtype.ext (by linarith)

/-- A `Z`-set can be moved off two opposite faces of the cube. -/
theorem Zset.exists_push {E : Set Cube} (hE : Zset E) (a n : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ ϑ : Cube ≃ₜ Cube, (∀ x, Close n δ (ϑ x) x) ∧ ∀ x ∈ E, Inner (ϑ x a) := by
  classical
  obtain ⟨ν, hν⟩ := exists_face a
  obtain ⟨N, δ₁, hδ₁, hN⟩ := exists_modulus ν.symm.continuous n hδ
  obtain ⟨g, hg, hgN, hgE⟩ := (hE.image ν).2 N (δ₁ / 2) (half_pos hδ₁)
  obtain ⟨m, η, hη, hm⟩ := exists_margin (isCompact_range hg) (hE.image ν).1 (by
    rintro _ ⟨x, rfl⟩
    exact hgE x)
  let κ := {x : Cube // ¬ Inner (x a)}
  have : CompactSpace κ := isCompact_iff_compactSpace.1 (isClosed_face a).isCompact
  let i₂ (w : κ) (j : ℕ) : Seg := if j < max N m then g (ν w) j else halve (w.val (j - max N m))
  have hi (w : κ) {j : ℕ} (hj : j < max N m) : i₂ w j = g (ν w) j := ite_eq_left hj
  have hi' (w : κ) {j : ℕ} (hj : max N m ≤ j) : i₂ w j = halve (w.val (j - max N m)) :=
    ite_eq_right hj.not_gt
  have hc : Continuous i₂ := continuous_pi fun j ↦ by
    rcases lt_or_ge j (max N m) with hj | hj
    · simp only [hi _ hj]
      exact (continuous_apply j).comp (hg.comp (ν.continuous.comp continuous_subtypeVal))
    · simp only [hi' _ hj]
      exact continuous_halve.comp ((continuous_apply _).comp continuous_subtypeVal)
  have hinj : Injective i₂ := fun w w' h ↦ Subtype.ext (funext fun k ↦ by
    have h1 := congrFun h (k + max N m)
    rw [hi' w (Nat.le_add_left _ _), hi' w' (Nat.le_add_left _ _), Nat.add_sub_cancel] at h1
    exact halve_injective h1)
  obtain ⟨g', -, hg', hgF⟩ := exists_control (Finset.range N) (R := ∅) (P := Ici (max N m))
    (i₁ := fun w : κ ↦ ν w) (i₂ := i₂) (ν.continuous.comp continuous_subtypeVal) hc
    (ν.injective.comp Subtype.val_injective) hinj (Ici_infinite _) (empty_disjoint _)
    (fun j _ ↦ notMem_empty j) (fun j hj hj' ↦ by
      have h1 := Finset.mem_range.1 hj
      have h2 : max N m ≤ j := hj'
      have h3 := le_max_left N m
      omega) (fun _ j hj ↦ hj.elim) (fun w j _ ↦ hν w w.property j)
    (fun w j hj ↦ hi' w hj ▸ inner_halve _) (δ := δ₁ / 2) (η := δ₁ / 2) (by positivity)
    (by positivity) fun w j hj ↦ by
      have h1 := Finset.mem_range.1 hj
      rw [hi w (h1.trans_le (le_max_left _ _))]
      exact (hgN (ν w)).symm j h1
  have hclose (y : Cube) : Close n δ (ν.symm (g' (ν y))) y := by
    have h1 : Close N δ₁ (g' (ν y)) (ν y) := fun j hj ↦
      (hgF (ν y) j (Finset.mem_range.2 hj)).trans_eq (add_halves δ₁)
    have h2 := hN _ _ h1
    rwa [ν.symm_apply_apply] at h2
  let ϑ : Cube ≃ₜ Cube := (ν.trans (g'.trans ν.symm)).symm
  have hϑ (x : Cube) : ν.symm (g' (ν (ϑ x))) = x :=
    (ν.trans (g'.trans ν.symm)).apply_symm_apply x
  refine ⟨ϑ, fun x ↦ ?_, fun x hx ↦ ?_⟩
  · have h1 := hclose (ϑ x)
    rw [hϑ] at h1
    exact h1.symm
  · by_contra h
    have h1 := hϑ x
    rw [show g' (ν (ϑ x)) = i₂ ⟨ϑ x, h⟩ from hg' ⟨ϑ x, h⟩, ν.symm_apply_eq] at h1
    refine hm _ ⟨ν (ϑ x), rfl⟩ (i₂ ⟨ϑ x, h⟩) (fun j hj ↦ ?_) (h1 ▸ ⟨x, hx, rfl⟩)
    rw [hi _ (hj.trans_le (le_max_right _ _)), sub_self, abs_zero]
    exact hη.le

end TopologyByExample.OpenProblems.Resolved.CubeUnknot

end
