/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeZset
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic
import Mathlib.Topology.UniformSpace.UniformApproximation

/-!
# The unknotting theorem for `Z`-sets in the Hilbert cube

A sequence of homeomorphisms of the Hilbert cube which are sufficiently close to each other
converges to a homeomorphism. We use this to show that every `Z`-set can be moved by a small
homeomorphism to a set of points which have no coordinates `1` and `-1`, except in finitely many
places. It follows that a homeomorphism between two `Z`-sets which is close to the identity extends
to a homeomorphism of the Hilbert cube which is close to the identity. This is the unknotting
theorem of R. D. Anderson.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.CubeUnknot

open CubeMatch

section Limit

private theorem exists_limit_map {F : ℕ → Cube → Cube} (hF : ∀ n, Continuous (F n))
    (h : ∀ n x, Close n (2 * (1 / 2) ^ n) (F (n + 1) x) (F n x)) :
    ∃ L : Cube → Cube, Continuous L ∧
      ∀ i, TendstoUniformly (fun n x ↦ F n x i) (fun x ↦ L x i) atTop := by
  have h1 (i : ℕ) (x : Cube) (m : ℕ) :
      dist (F (m + (i + 1)) x i) (F (m + 1 + (i + 1)) x i) ≤ 2 * (1 / 2) ^ m := by
    rw [dist_comm, Subtype.dist_eq, Real.dist_eq, show m + 1 + (i + 1) = m + (i + 1) + 1 by ring]
    refine (h (m + (i + 1)) x i (by omega)).trans ?_
    refine mul_le_mul_of_nonneg_left ?_ zero_le_two
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
  have h2 (i : ℕ) (x : Cube) : ∃ l, Tendsto (fun m ↦ F (m + (i + 1)) x i) atTop (𝓝 l) :=
    cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric _ _ (by norm_num) (h1 i x))
  choose L hL using h2
  have h3 (i : ℕ) : TendstoUniformly (fun n x ↦ F n x i) (fun x ↦ L i x) atTop := by
    rw [Metric.tendstoUniformly_iff]
    intro ε hε
    have h4 : Tendsto (fun m : ℕ ↦ 2 * (1 / 2 : ℝ) ^ m / (1 - 1 / 2)) atTop (𝓝 0) := by
      have := ((tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ))
        (by norm_num) (by norm_num)).const_mul 2).div_const (1 - 1 / 2)
      simpa only [mul_zero, zero_div] using this
    obtain ⟨M, hM⟩ := eventually_atTop.1 (h4.eventually_lt_const hε)
    refine eventually_atTop.2 ⟨M + (i + 1), fun n hn x ↦ ?_⟩
    obtain ⟨m, rfl⟩ : ∃ m, n = m + (i + 1) := ⟨n - (i + 1), by omega⟩
    rw [dist_comm]
    exact (dist_le_of_le_geometric_of_tendsto _ _ (by norm_num) (h1 i x) (hL i x) m).trans_lt
      (hM m (by omega))
  exact ⟨fun x i ↦ L i x, continuous_pi fun i ↦ (h3 i).continuous
    (.of_forall fun n ↦ (continuous_apply i).comp (hF n)), h3⟩

private theorem limit_inverse {F G : ℕ → Cube → Cube} {L L' : Cube → Cube}
    (hL : ∀ i, TendstoUniformly (fun n x ↦ F n x i) (fun x ↦ L x i) atTop)
    (hL' : ∀ i, TendstoUniformly (fun n x ↦ G n x i) (fun x ↦ L' x i) atTop)
    (hc : Continuous L) (hFG : ∀ n x, F n (G n x) = x) (x : Cube) : L (L' x) = x := by
  funext i
  have h1 : Tendsto (fun n ↦ G n x) atTop (𝓝 (L' x)) :=
    tendsto_pi_nhds.2 fun j ↦ (hL' j).tendsto_at x
  have h2 := (hL i).tendsto_comp ((continuous_apply i).comp hc).continuousAt h1
  simp only [hFG] at h2
  exact tendsto_nhds_unique h2 tendsto_const_nhds

/-- A sequence of homeomorphisms whose consecutive members and their inverses are close to each
other converges to a homeomorphism. -/
theorem exists_limit (H : ℕ → Cube ≃ₜ Cube)
    (h : ∀ n x, Close n (2 * (1 / 2) ^ n) (H (n + 1) x) (H n x))
    (h' : ∀ n x, Close n (2 * (1 / 2) ^ n) ((H (n + 1)).symm x) ((H n).symm x)) :
    ∃ L : Cube ≃ₜ Cube, ∀ x i, Tendsto (fun n ↦ H n x i) atTop (𝓝 (L x i)) := by
  obtain ⟨L, hL, hLt⟩ := exists_limit_map (fun n ↦ (H n).continuous) h
  obtain ⟨L', hL', hLt'⟩ := exists_limit_map (fun n ↦ (H n).symm.continuous) h'
  exact ⟨{ toFun := L
           invFun := L'
           left_inv := limit_inverse hLt' hLt hL' fun n x ↦ (H n).symm_apply_apply x
           right_inv := limit_inverse hLt hLt' hL fun n x ↦ (H n).apply_symm_apply x
           continuous_toFun := hL
           continuous_invFun := hL' }, fun x i ↦ (hLt i).tendsto_at x⟩

end Limit

private def Ok (E : Set Cube) (n : ℕ) (δ : ℝ) (i : ℕ) (Ψ : Cube ≃ₜ Cube) (ρ : ℕ → ℝ) : Prop :=
  (∀ x, Close n (δ * (1 - (1 / 2) ^ i)) (Ψ x) x) ∧
    ∀ l < i, ρ l < 1 ∧ ∀ x ∈ E, |(Ψ x (n + l) : ℝ)| < ρ l

private theorem exists_step {E : Set Cube} (hE : Zset E) {n : ℕ} {δ : ℝ} (hδ : 0 < δ) {i : ℕ}
    {Ψ : Cube ≃ₜ Cube} {ρ : ℕ → ℝ} (h : Ok E n δ i Ψ ρ) : ∃ (Ψ' : Cube ≃ₜ Cube) (ρ' : ℕ → ℝ),
      Ok E n δ (i + 1) Ψ' ρ' ∧ (∀ l < i, ρ' l = ρ l) ∧
        (∀ x, Close i (2 * (1 / 2) ^ i) (Ψ' x) (Ψ x)) ∧
          ∀ x, Close i (2 * (1 / 2) ^ i) (Ψ'.symm x) (Ψ.symm x) := by
  have hi : (0 : ℝ) < (1 / 2) ^ i := by positivity
  obtain ⟨N, δ₁, hδ₁, hN⟩ := exists_modulus Ψ.symm.continuous i hi
  have hO : IsClosed {y : Cube | ∀ l < i, |(y (n + l) : ℝ)| < ρ l}ᶜ := by
    refine IsOpen.isClosed_compl ?_
    simp only [ofPred_forall]
    exact (finite_lt_nat i).isOpen_biInter fun l _ ↦ isOpen_lt
      (continuous_subtypeVal.comp (continuous_apply _)).abs continuous_const
  obtain ⟨m, η, hη, hm⟩ := exists_margin (hE.image Ψ).1.isCompact hO (by
    rintro _ ⟨x, hx, rfl⟩ h1
    exact h1 fun l hl ↦ (h.2 l hl).2 x hx)
  let δ₂ := min (min δ₁ η) (min (δ * (1 / 2) ^ (i + 1)) ((1 / 2) ^ i))
  have h1 : δ₂ ≤ δ₁ := (min_le_left _ _).trans (min_le_left _ _)
  have h2 : δ₂ ≤ η := (min_le_left _ _).trans (min_le_right _ _)
  have h3 : δ₂ ≤ δ * (1 / 2) ^ (i + 1) := (min_le_right _ _).trans (min_le_left _ _)
  have h4 : δ₂ ≤ (1 / 2) ^ i := (min_le_right _ _).trans (min_le_right _ _)
  have hδ₂ : 0 < δ₂ := lt_min (lt_min hδ₁ hη) (lt_min (by positivity) hi)
  obtain ⟨ϑ, hϑ, hϑE⟩ := (hE.image Ψ).exists_push (n + i) (max (max N m) (max n i)) hδ₂
  obtain ⟨r, hr, hrE⟩ : ∃ r < 1, ∀ x ∈ E, |(ϑ (Ψ x) (n + i) : ℝ)| < r := by
    rcases E.eq_empty_or_nonempty with rfl | hne
    · exact ⟨0, one_pos, fun x hx ↦ hx.elim⟩
    · obtain ⟨x, hx, hmax⟩ := hE.1.isCompact.exists_isMaxOn hne
        (f := fun x ↦ |(ϑ (Ψ x) (n + i) : ℝ)|)
        (continuous_subtypeVal.comp ((continuous_apply _).comp
          (ϑ.continuous.comp Ψ.continuous))).abs.continuousOn
      have h5 : |(ϑ (Ψ x) (n + i) : ℝ)| < 1 := hϑE _ ⟨x, hx, rfl⟩
      refine ⟨(|(ϑ (Ψ x) (n + i) : ℝ)| + 1) / 2, by linarith, fun y hy ↦ ?_⟩
      have h6 : |(ϑ (Ψ y) (n + i) : ℝ)| ≤ |(ϑ (Ψ x) (n + i) : ℝ)| := hmax hy
      linarith
  refine ⟨Ψ.trans ϑ, update ρ i r, ⟨fun x ↦ ?_, fun l hl ↦ ?_⟩, fun l hl ↦
    update_of_ne hl.ne _ _, fun x ↦ ?_, fun x ↦ ?_⟩
  · refine (((hϑ (Ψ x)).mono ((le_max_left n i).trans (le_max_right _ _)) h3).trans
      (h.1 x)).mono le_rfl (le_of_eq ?_)
    rw [pow_succ]
    ring
  · rcases Nat.lt_succ_iff_lt_or_eq.1 hl with hl | rfl
    · rw [update_of_ne hl.ne]
      refine ⟨(h.2 l hl).1, fun x hx ↦ ?_⟩
      have h5 := hm (Ψ x) ⟨x, hx, rfl⟩ (ϑ (Ψ x)) ((hϑ (Ψ x)).mono
        ((le_max_right N m).trans (le_max_left _ _)) h2).symm
      exact not_not.1 h5 l hl
    · rw [update_self]
      exact ⟨hr, hrE⟩
  · exact (hϑ (Ψ x)).mono ((le_max_right n i).trans (le_max_right _ _)) (h4.trans (by linarith))
  · have h5 := hϑ (ϑ.symm x)
    rw [ϑ.apply_symm_apply] at h5
    exact (hN _ _ (h5.mono ((le_max_left N m).trans (le_max_left _ _)) h1)).symm.mono le_rfl
      (by linarith)

/-- A `Z`-set can be moved to the interior in almost all coordinates. -/
theorem Zset.exists_inner {E : Set Cube} (hE : Zset E) (n : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ ϑ : Cube ≃ₜ Cube, (∀ x, Close n δ (ϑ x) x) ∧ ∀ x ∈ E, ∀ j ≥ n, Inner (ϑ x j) := by
  let St (i : ℕ) : Type := {q : (Cube ≃ₜ Cube) × (ℕ → ℝ) // Ok E n δ i q.1 q.2}
  have hstep (i : ℕ) (q : St i) : ∃ q' : St (i + 1), (∀ l < i, q'.val.2 l = q.val.2 l) ∧
      (∀ x, Close i (2 * (1 / 2) ^ i) (q'.val.1 x) (q.val.1 x)) ∧
        ∀ x, Close i (2 * (1 / 2) ^ i) (q'.val.1.symm x) (q.val.1.symm x) := by
    obtain ⟨Ψ', ρ', h, h'⟩ := exists_step hE hδ q.property
    exact ⟨⟨(Ψ', ρ'), h⟩, h'⟩
  choose nx h1 h2 h3 using hstep
  let q₀ : St 0 := ⟨(.refl Cube, 0), fun x j _ ↦ by simp, fun l hl ↦ absurd hl (Nat.not_lt_zero l)⟩
  let q (i : ℕ) : St i := Nat.rec q₀ (fun i s ↦ nx i s) i
  obtain ⟨L, hL⟩ := exists_limit (fun i ↦ (q i).val.1) (fun i ↦ h2 i (q i)) fun i ↦ h3 i (q i)
  have hρ (l k : ℕ) : (q (l + 1 + k)).val.2 l = (q (l + 1)).val.2 l := by
    induction k with
    | zero => rfl
    | succ k ih => exact (h1 (l + 1 + k) (q (l + 1 + k)) l (by omega)).trans ih
  refine ⟨L, fun x j hj ↦ ?_, fun x hx j hj ↦ ?_⟩
  · have h4 : Tendsto (fun i ↦ |((q i).val.1 x j : ℝ) - x j|) atTop (𝓝 |(L x j : ℝ) - x j|) :=
      (((continuous_subtypeVal.tendsto _).comp (hL x j)).sub tendsto_const_nhds).abs
    refine le_of_tendsto h4 (.of_forall fun i ↦ ((q i).property.1 x j hj).trans ?_)
    have h5 : (0 : ℝ) < (1 / 2) ^ i := by positivity
    nlinarith
  · obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le hj
    have h4 : Tendsto (fun i ↦ |((q i).val.1 x (n + l) : ℝ)|) atTop (𝓝 |(L x (n + l) : ℝ)|) :=
      ((continuous_subtypeVal.tendsto _).comp (hL x (n + l))).abs
    refine (le_of_tendsto h4 (eventually_atTop.2 ⟨l + 1, fun i hi ↦ ?_⟩)).trans_lt
      ((q (l + 1)).property.2 l (Nat.lt_succ_self l)).1
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hi
    rw [← hρ l k]
    exact (((q (l + 1 + k)).property.2 l (by omega)).2 x hx).le

/-- The unknotting theorem: two embeddings of a compact space into the Hilbert cube whose images are
`Z`-sets differ by a homeomorphism of the cube, which is close to the identity if the embeddings are
close to each other. -/
theorem exists_unknot {κ : Type*} [TopologicalSpace κ] [CompactSpace κ] {i₁ i₂ : κ → Cube}
    (h₁ : Continuous i₁) (h₂ : Continuous i₂) (hj₁ : Injective i₁) (hj₂ : Injective i₂)
    (hE₁ : Zset (range i₁)) (hE₂ : Zset (range i₂)) (n : ℕ) {δ : ℝ} (hδ : 0 < δ)
    (h : ∀ k, Close n δ (i₁ k) (i₂ k)) :
    ∃ g : Cube ≃ₜ Cube, (∀ k, g (i₁ k) = i₂ k) ∧ ∀ x, Close n (6 * δ) (g x) x := by
  obtain ⟨ϑ, hϑ, hϑE⟩ := (hE₁.union hE₂).exists_inner n hδ
  obtain ⟨g, -, hg, hgF⟩ := exists_control (Finset.range n) (R := ∅) (P := Ici n)
    (i₁ := fun k ↦ ϑ (i₁ k)) (i₂ := fun k ↦ ϑ (i₂ k)) (ϑ.continuous.comp h₁)
    (ϑ.continuous.comp h₂) (ϑ.injective.comp hj₁) (ϑ.injective.comp hj₂) (Ici_infinite _)
    (empty_disjoint _) (fun j _ ↦ notMem_empty j)
    (fun j hj hj' ↦ (Finset.mem_range.1 hj).not_ge hj') (fun _ j hj ↦ hj.elim)
    (fun k j hj ↦ hϑE _ (.inl ⟨k, rfl⟩) j hj) (fun k j hj ↦ hϑE _ (.inr ⟨k, rfl⟩) j hj)
    (δ := δ + δ + δ) (η := δ) (by positivity) hδ fun k j hj ↦
      ((hϑ (i₁ k)).trans (h k)).trans (hϑ (i₂ k)).symm j (Finset.mem_range.1 hj)
  refine ⟨ϑ.trans (g.trans ϑ.symm), fun k ↦ ?_, fun x ↦ ?_⟩
  · change ϑ.symm (g (ϑ (i₁ k))) = i₂ k
    rw [show g (ϑ (i₁ k)) = ϑ (i₂ k) from hg k, ϑ.symm_apply_apply]
  · have h1 : Close n δ (g (ϑ x)) (ϑ.symm (g (ϑ x))) := by
      have h2 := hϑ (ϑ.symm (g (ϑ x)))
      rwa [ϑ.apply_symm_apply] at h2
    have h2 : Close n (δ + δ + δ + δ) (g (ϑ x)) (ϑ x) := fun j hj ↦
      hgF (ϑ x) j (Finset.mem_range.2 hj)
    exact ((h1.symm.trans h2).trans (hϑ x)).mono le_rfl (by linarith)

end TopologyByExample.OpenProblems.Resolved.CubeUnknot

end
