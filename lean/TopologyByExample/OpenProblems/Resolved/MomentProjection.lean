/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.SparseShrink
public import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.MetricSpace.Lipschitz
import Mathlib.Tactic

/-!
# Lipschitz sections of linear projections through sparse vectors

For `d ≤ N` let `proj d` be the projection of `Fin N → ℝ` onto the vectors supported on the first
`d` coordinates which preserves the sums `∑ i, v i * f i` for all polynomials `f` of degree less
than `d`. Its kernel contains no nonzero vector with at most `d` nonzero coordinates. If `2 * a ≤ d`
then there is a Lipschitz map `σ` which depends only on `proj d u`, with `proj d (σ u) = proj d u`,
whose values have at most `a + d` nonzero coordinates and which fixes all vectors with at most `a`
nonzero coordinates.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.MomentProjection

open SparseShrink Polynomial

variable {N : ℕ}

/-- The first `d` indices. -/
private def fst (N d : ℕ) : Finset (Fin N) := {i | i.val < d}

private theorem mem_fst {d : ℕ} {i : Fin N} : i ∈ fst N d ↔ i.val < d := by simp [fst]

private theorem card_fst {d : ℕ} (h : d ≤ N) : (fst N d).card = d := by
  have h1 : (fst N d).map Fin.valEmbedding = Finset.range d := by
    ext i
    simp only [Finset.mem_map, mem_fst, Fin.valEmbedding_apply, Finset.mem_range]
    exact ⟨fun ⟨j, hj, h⟩ ↦ h ▸ hj, fun hi ↦ ⟨⟨i, hi.trans_le h⟩, hi, rfl⟩⟩
  rw [← Finset.card_map Fin.valEmbedding, h1, Finset.card_range]

/-- The nodes. -/
private def node (i : Fin N) : ℝ := i.val

private theorem node_injective : Function.Injective (node (N := N)) := fun _ _ h ↦
  Fin.ext (Nat.cast_injective h)

private theorem injOn (s : Finset (Fin N)) : Set.InjOn node (s : Set (Fin N)) :=
  node_injective.injOn

/-- The Lagrange polynomials for the first nodes. -/
private noncomputable def bas (s : Finset (Fin N)) (i : Fin N) : ℝ[X] := Lagrange.basis s node i

private theorem eval_bas {s : Finset (Fin N)} {i j : Fin N} (hi : i ∈ s) (hj : j ∈ s) :
    (bas s i).eval (node j) = if j = i then 1 else 0 := by
  by_cases h : j = i
  · subst h
    simp only [ite_true]
    exact Lagrange.eval_basis_self (injOn s) hi
  · simp only [h, ite_false]
    exact Lagrange.eval_basis_of_ne (Ne.symm h) hj

private theorem degree_bas_lt {s : Finset (Fin N)} {i : Fin N} (hi : i ∈ s) :
    (bas s i).degree < s.card := by
  rw [bas, Lagrange.degree_basis (injOn s) hi]
  exact_mod_cast Nat.sub_lt (Finset.card_pos.2 ⟨i, hi⟩) one_pos

/-- The projection onto the first `d` coordinates which preserves the first `d` moments. -/
noncomputable def proj (d : ℕ) : (Fin N → ℝ) →ₗ[ℝ] (Fin N → ℝ) where
  toFun v i := if i.val < d then ∑ j, v j * (bas (fst N d) i).eval (node j) else 0
  map_add' v w := by
    ext i
    by_cases h : i.val < d
    · simp [h, add_mul, Finset.sum_add_distrib]
    · simp [h]
  map_smul' c v := by
    ext i
    by_cases h : i.val < d
    · simp [h, mul_assoc, Finset.mul_sum]
    · simp [h]

private theorem proj_apply {d : ℕ} (v : Fin N → ℝ) {i : Fin N} (h : i.val < d) :
    proj d v i = ∑ j, v j * (bas (fst N d) i).eval (node j) := ite_eq_left h

theorem proj_apply_of_le {d : ℕ} (v : Fin N → ℝ) {i : Fin N} (h : d ≤ i.val) :
    proj d v i = 0 := ite_eq_right h.not_gt

/-- The projection fixes the vectors supported on the first `d` coordinates. -/
theorem proj_eq_self {d : ℕ} {v : Fin N → ℝ} (h : ∀ i : Fin N, d ≤ i.val → v i = 0) :
    proj d v = v := by
  ext i
  rcases lt_or_ge i.val d with hi | hi
  · rw [proj_apply v hi, Finset.sum_eq_single i]
    · rw [eval_bas (mem_fst.2 hi) (mem_fst.2 hi)]
      simp
    · intro j _ hj
      rcases lt_or_ge j.val d with h' | h'
      · rw [eval_bas (mem_fst.2 hi) (mem_fst.2 h')]
        simp [hj]
      · rw [h j h', zero_mul]
    · simp
  · rw [proj_apply_of_le v hi, h i hi]

/-- The projection preserves moments. -/
private theorem sum_proj {d : ℕ} (v : Fin N → ℝ) {f : ℝ[X]} (hf : f.degree < (fst N d).card) :
    ∑ i, proj d v i * f.eval (node i) = ∑ j, v j * f.eval (node j) := by
  have h1 : ∀ x : ℝ, f.eval x = ∑ i ∈ fst N d, f.eval (node i) * (bas (fst N d) i).eval x := by
    intro x
    conv_lhs => rw [Lagrange.eq_interpolate (injOn (fst N d)) hf]
    rw [Lagrange.interpolate_apply, eval_finsetSum]
    exact Finset.sum_congr rfl fun i _ ↦ by rw [eval_mul, eval_C, bas]
  have h2 : ∑ i, proj d v i * f.eval (node i) =
      ∑ i ∈ fst N d, proj d v i * f.eval (node i) := by
    refine (Finset.sum_subset (Finset.subset_univ _) fun i _ hi ↦ ?_).symm
    rw [proj_apply_of_le v (not_lt.1 fun h ↦ hi (mem_fst.2 h)), zero_mul]
  rw [h2]
  have h3 : ∀ j, v j * f.eval (node j) =
      ∑ i ∈ fst N d, v j * (f.eval (node i) * (bas (fst N d) i).eval (node j)) := fun j ↦ by
    rw [← Finset.mul_sum, ← h1 (node j)]
  rw [Finset.sum_congr rfl fun j _ ↦ h3 j, Finset.sum_comm]
  refine Finset.sum_congr rfl fun i hi ↦ ?_
  rw [proj_apply v (mem_fst.1 hi), Finset.sum_mul]
  exact Finset.sum_congr rfl fun j _ ↦ by ring

theorem proj_proj {d e : ℕ} (h : d ≤ e) (v : Fin N → ℝ) : proj d (proj e v) = proj d v := by
  ext i
  rcases lt_or_ge i.val d with hi | hi
  · rw [proj_apply _ hi, proj_apply _ hi]
    refine sum_proj v ((degree_bas_lt (mem_fst.2 hi)).trans_le ?_)
    exact_mod_cast Finset.card_le_card fun j hj ↦ mem_fst.2 ((mem_fst.1 hj).trans_le h)
  · rw [proj_apply_of_le _ hi, proj_apply_of_le _ hi]

/-- Sparse vectors are controlled by their projections. -/
private theorem exists_bound {d : ℕ} (hd : d ≤ N) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ v ∈ Sparse (Fin N) d, ‖v‖ ≤ C * ‖proj d v‖ := by
  classical
  let c : Finset (Fin N) → Fin N → ℝ := fun s i ↦ ∑ j : Fin N, |(bas s i).eval (node j)|
  have hc : ∀ s i, 0 ≤ c s i := fun s i ↦ Finset.sum_nonneg fun j _ ↦ abs_nonneg _
  have h0 : 0 ≤ ∑ s, ∑ i, c s i := Finset.sum_nonneg fun s _ ↦ Finset.sum_nonneg fun i _ ↦ hc s i
  refine ⟨∑ s, ∑ i, c s i, h0, fun v hv ↦ ?_⟩
  refine (pi_norm_le_iff_of_nonneg (by positivity)).2 fun i ↦ ?_
  by_cases hi : v i = 0
  · rw [hi, norm_zero]
    positivity
  let s : Finset (Fin N) := {j | v j ≠ 0}
  have his : i ∈ s := by simpa [s] using hi
  have hs : s.card ≤ d := by
    have h1 : {j | v j ≠ 0} = (s : Set (Fin N)) := by ext; simp [s]
    have h2 : {j | v j ≠ 0}.encard ≤ d := hv
    rw [h1, encard_coe_eq_coe_finsetCard] at h2
    exact_mod_cast h2
  have h1 : v i = ∑ j, proj d v j * (bas s i).eval (node j) := by
    rw [sum_proj v ((degree_bas_lt his).trans_le
      (by rw [card_fst hd]; exact_mod_cast hs)), Finset.sum_eq_single i]
    · rw [eval_bas his his]
      simp
    · intro j _ hj
      by_cases h : v j = 0
      · rw [h, zero_mul]
      · rw [eval_bas his (by simpa [s] using h)]
        simp [hj]
    · simp
  calc ‖v i‖ ≤ ∑ j, ‖proj d v j * (bas s i).eval (node j)‖ := by
        conv_lhs => rw [h1]
        exact norm_sum_le _ _
    _ ≤ ∑ j, |(bas s i).eval (node j)| * ‖proj d v‖ := Finset.sum_le_sum fun j _ ↦ by
        rw [norm_mul, mul_comm, Real.norm_eq_abs (eval _ _)]
        exact mul_le_mul_of_nonneg_left (norm_le_pi_norm _ j) (abs_nonneg _)
    _ = c s i * ‖proj d v‖ := by rw [Finset.sum_mul]
    _ ≤ _ := by
        refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
        exact (Finset.single_le_sum (f := c s) (fun i _ ↦ hc s i) (Finset.mem_univ i)).trans
          (Finset.single_le_sum (f := fun s ↦ ∑ i, c s i)
            (fun s _ ↦ Finset.sum_nonneg fun i _ ↦ hc s i) (Finset.mem_univ s))

private theorem sparse_add {a b c : ℕ} (h : a + b ≤ c) {v w : Fin N → ℝ}
    (hv : v ∈ Sparse (Fin N) a) (hw : w ∈ Sparse (Fin N) b) : v + w ∈ Sparse (Fin N) c := by
  have h1 : {i | (v + w) i ≠ 0} ⊆ {i | v i ≠ 0} ∪ {i | w i ≠ 0} := fun i hi ↦ by
    by_contra hc
    refine hi ?_
    rw [Pi.add_apply, not_not.1 fun h ↦ hc (.inl h), not_not.1 fun h ↦ hc (.inr h), add_zero]
  refine (encard_le_encard h1).trans ((encard_union_le _ _).trans ((add_le_add hv hw).trans ?_))
  exact_mod_cast h

private theorem sparse_neg {a : ℕ} {v : Fin N → ℝ} (hv : v ∈ Sparse (Fin N) a) :
    -v ∈ Sparse (Fin N) a := by
  have h : {i | (-v) i ≠ 0} = {i | v i ≠ 0} := by ext; simp
  change {i | (-v) i ≠ 0}.encard ≤ a
  rw [h]
  exact hv

private theorem proj_mem_sparse {d : ℕ} (hd : d ≤ N) (v : Fin N → ℝ) :
    proj d v ∈ Sparse (Fin N) d := by
  have h : {i | proj d v i ≠ 0} ⊆ (fst N d : Set (Fin N)) := fun i hi ↦ by
    by_contra h
    exact hi (proj_apply_of_le v (not_lt.1 fun h' ↦ h (Finset.mem_coe.2 (mem_fst.2 h'))))
  refine (encard_le_encard h).trans ?_
  rw [encard_coe_eq_coe_finsetCard, card_fst hd]

private theorem exists_lipschitz_proj (d : ℕ) :
    ∃ K, LipschitzWith K (proj (N := N) d) :=
  ⟨_, (LinearMap.toContinuousLinearMap (proj (N := N) d)).lipschitzWith⟩

/-- A Lipschitz section of the projection through sparse vectors, composed with the projection. -/
theorem exists_section {a d : ℕ} (had : 2 * a ≤ d) (hd : d ≤ N) :
    ∃ σ : (Fin N → ℝ) → Fin N → ℝ, (∃ K, LipschitzWith K σ) ∧
      (∀ u, σ (proj d u) = σ u) ∧ (∀ u, proj d (σ u) = proj d u) ∧
      (∀ u ∈ Sparse (Fin N) a, σ u = u) ∧ ∀ u, σ u ∈ Sparse (Fin N) (a + d) := by
  obtain ⟨C, hC, hCv⟩ := exists_bound hd
  let s : Set (Fin N → ℝ) := proj d '' Sparse (Fin N) a
  let f : (Fin N → ℝ) → Fin N → ℝ := Function.invFunOn (proj d) (Sparse (Fin N) a)
  have hf : ∀ y ∈ s, f y ∈ Sparse (Fin N) a ∧ proj d (f y) = y := fun y hy ↦
    ⟨Function.invFunOn_mem hy, Function.invFunOn_eq hy⟩
  have key : ∀ v ∈ Sparse (Fin N) a, ∀ w ∈ Sparse (Fin N) a,
      ‖v - w‖ ≤ C * ‖proj d v - proj d w‖ := fun v hv w hw ↦ by
    rw [← map_sub]
    refine hCv _ ?_
    rw [sub_eq_add_neg]
    exact sparse_add (by omega) hv (sparse_neg hw)
  have hfL : LipschitzOnWith C.toNNReal f s := LipschitzOnWith.of_dist_le_mul fun y hy z hz ↦ by
    have h := key _ (hf y hy).1 _ (hf z hz).1
    rw [(hf y hy).2, (hf z hz).2] at h
    rwa [Real.coe_toNNReal C hC, dist_eq_norm, dist_eq_norm]
  obtain ⟨g, hg, hgf⟩ := hfL.extend_pi
  have hgv : ∀ v ∈ Sparse (Fin N) a, g (proj d v) = v := fun v hv ↦ by
    have hy : proj d v ∈ s := mem_image_of_mem _ hv
    rw [← hgf hy, ← sub_eq_zero, ← norm_le_zero_iff]
    refine (key _ (hf _ hy).1 _ hv).trans_eq ?_
    rw [(hf _ hy).2, sub_self, norm_zero, mul_zero]
  have hsh : LipschitzWith 3 (shrink (ι := Fin N) a) := LipschitzWith.of_dist_le_mul fun v w ↦ by
    rw [dist_eq_norm, dist_eq_norm]
    exact norm_shrink_sub_le a v w
  obtain ⟨K, hK⟩ := exists_lipschitz_proj (N := N) d
  let T : (Fin N → ℝ) → Fin N → ℝ := fun u ↦ shrink a (g (proj d u))
  have hT := hsh.comp (hg.comp hK)
  refine ⟨fun u ↦ T u + proj d (u - T u), ⟨_, hT.add (hK.comp (LipschitzWith.id.sub hT))⟩,
    fun u ↦ ?_, fun u ↦ ?_, fun u hu ↦ ?_, fun u ↦ ?_⟩
  · simp only [T, map_sub, proj_proj le_rfl]
  · rw [map_add, proj_proj le_rfl, map_sub, add_sub_cancel]
  · have h : T u = u := by
      simp only [T, hgv u hu]
      exact shrink_eq_self hu
    simp only [h, sub_self, map_zero, add_zero]
  · exact sparse_add le_rfl (shrink_mem _ _) (proj_mem_sparse hd _)

end TopologyByExample.OpenProblems.Resolved.MomentProjection

end
