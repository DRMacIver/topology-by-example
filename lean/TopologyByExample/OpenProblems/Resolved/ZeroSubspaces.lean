/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.Resolved.GenericColouring
import TopologyByExample.OpenProblems.Resolved.SummableForms

/-!
# Zero subspaces of polynomials on `ℓ¹(𝔠)`

Under the continuum hypothesis there is a continuous homogeneous polynomial of degree 2 on the
complex Banach space `ℓ¹(𝔠)` such that each linear subspace on which it vanishes is separable.
A. Avilés and S. Todorcevic (*Zero subspaces of polynomials on `ℓ₁(Γ)`*, J. Math. Anal. Appl. 350
(2009), 427–435) constructed such a polynomial on `ℓ¹(ω₁)` without additional axioms. The polynomial
here is given by a generic colouring of the pairs of countable ordinals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ZeroSubspaces

open SummableForms

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The symmetric matrix of a colouring. -/
private noncomputable def matrix (c : Ω₁ → Ω₁ → Bool) (α β : Ω₁) : ℂ :=
  if α < β ∧ c α β = true ∨ β < α ∧ c β α = true then 1 else 0

private theorem matrix_comm (c : Ω₁ → Ω₁ → Bool) (α β : Ω₁) : matrix c α β = matrix c β α := by
  rw [matrix, matrix]
  exact ite_congr (propext or_comm) (fun _ ↦ rfl) fun _ ↦ rfl

private theorem norm_matrix_le (c : Ω₁ → Ω₁ → Bool) (α β : Ω₁) : ‖matrix c α β‖ ≤ 1 := by
  rw [matrix]
  split_ifs <;> simp

private theorem form_add_right (c : Ω₁ → Ω₁ → Bool) (x y z : L Ω₁) :
    form (matrix c) x (y + z) = form (matrix c) x y + form (matrix c) x z := by
  rw [form_comm (matrix_comm c), form_add_left (norm_matrix_le c), form_comm (matrix_comm c) y,
    form_comm (matrix_comm c) z]

private theorem form_sub_sub (c : Ω₁ → Ω₁ → Bool) (x y x' y' : L Ω₁) :
    form (matrix c) x y - form (matrix c) x' y' =
      form (matrix c) (x - x') y + form (matrix c) x' (y - y') := by
  have h1 := form_add_left (norm_matrix_le c) (x - x') x' y
  have h2 := form_add_right c x' (y - y') y'
  rw [sub_add_cancel] at h1 h2
  rw [h1, h2]
  ring

/-- Zero subspaces are separable. -/
private theorem isSeparable {c : Ω₁ → Ω₁ → Bool} (hc : ∀ F I : Ω₁ → Finset Ω₁,
      (∀ ξ, ∀ α ∈ F ξ, ξ ≤ α) → ∃ ξ η, ∀ α ∈ F ξ, ∀ β ∈ F η,
        α < β ∧ (c α β = true ↔ α ∈ I ξ ∧ β ∈ I η))
    {S : Submodule ℂ (L Ω₁)} (hS : ∀ x ∈ S, form (matrix c) x x = 0) :
    IsSeparable (S : Set (L Ω₁)) := by
  classical
  by_contra hsep
  have hz (ξ : Ω₁) : ∃ z ∈ S, ‖z‖ = 1 ∧ ∃ F : Finset Ω₁, (∀ α ∈ F, ξ ≤ α) ∧
      ‖z - cut (F : Set Ω₁) z‖ < 1 / 50 := by
    obtain ⟨z, hzS, hz1, hz2⟩ := exists_unit hsep (A := Iio ξ) (to_countable _)
      (δ := 1 / 100) (by norm_num)
    obtain ⟨s, hs⟩ := exists_finset (z - cut (Iio ξ) z) (δ := 1 / 100) (by norm_num)
    refine ⟨z, hzS, hz1, s.filter (ξ ≤ ·), fun α hα ↦ (Finset.mem_filter.1 hα).2, ?_⟩
    have h : z - cut ((s.filter (ξ ≤ ·) : Finset Ω₁) : Set Ω₁) z =
        cut (Iio ξ) z + (z - cut (Iio ξ) z - cut (s : Set Ω₁) (z - cut (Iio ξ) z)) := by
      ext α
      by_cases h1 : α ∈ s <;> by_cases h2 : ξ ≤ α <;>
        simp [cut_apply, h1, h2, not_le.1, not_lt.2]
    rw [h]
    refine (norm_add_le _ _).trans_lt ?_
    linarith
  choose z hzS hz1 F hF hzF using hz
  have hI (ξ : Ω₁) := exists_part (F ξ) (z ξ)
  choose I hIF hI using hI
  obtain ⟨ξ, η, h⟩ := hc F I hF
  have h0 : form (matrix c) (z ξ) (z η) = 0 := by
    have h1 := hS _ (S.add_mem (hzS ξ) (hzS η))
    rw [form_add_left (norm_matrix_le c), form_add_right, form_add_right, hS _ (hzS ξ),
      hS _ (hzS η), form_comm (matrix_comm c) (z η)] at h1
    have h2 : 2 * form (matrix c) (z ξ) (z η) = 0 := by linear_combination h1
    simpa using h2
  have h1 : form (matrix c) (cut (F ξ : Set Ω₁) (z ξ)) (cut (F η : Set Ω₁) (z η)) =
      (∑ α ∈ I ξ, z ξ α) * ∑ β ∈ I η, z η β := by
    rw [form_cut, Finset.sum_mul_sum, ← Finset.sum_subset (hIF ξ)]
    · refine Finset.sum_congr rfl fun α hα ↦ ?_
      rw [← Finset.sum_subset (hIF η)]
      · refine Finset.sum_congr rfl fun β hβ ↦ ?_
        obtain ⟨h2, h3⟩ := h α (hIF ξ hα) β (hIF η hβ)
        rw [matrix, ite_eq_left (Or.inl ⟨h2, h3.2 ⟨hα, hβ⟩⟩), one_mul]
      · intro β hβ hβI
        obtain ⟨h2, h3⟩ := h α (hIF ξ hα) β hβ
        rw [matrix, ite_eq_right, zero_mul]
        rintro (h4 | h4)
        · exact hβI (h3.1 h4.2).2
        · exact h4.1.not_gt h2
    · intro α hα hαI
      refine Finset.sum_eq_zero fun β hβ ↦ ?_
      obtain ⟨h2, h3⟩ := h α hα β hβ
      rw [matrix, ite_eq_right, zero_mul]
      rintro (h4 | h4)
      · exact hαI (h3.1 h4.2).1
      · exact h4.1.not_gt h2
  have h2 (ζ : Ω₁) : 49 / 200 ≤ ‖∑ α ∈ I ζ, z ζ α‖ := by
    have h3 := hI ζ
    rw [← norm_cut_finset] at h3
    have h4 := norm_sub_norm_le (z ζ) (cut (F ζ : Set Ω₁) (z ζ))
    have h5 := hzF ζ
    have h6 := hz1 ζ
    linarith
  have h3 := form_sub_sub c (z ξ) (z η) (cut (F ξ : Set Ω₁) (z ξ)) (cut (F η : Set Ω₁) (z η))
  rw [h0, zero_sub, h1] at h3
  have h4 : ‖(∑ α ∈ I ξ, z ξ α) * ∑ β ∈ I η, z η β‖ ≤ 1 / 50 + 1 / 50 := by
    rw [← norm_neg, h3]
    refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
    · refine (norm_form_le (norm_matrix_le c) _ _).trans ?_
      rw [hz1 η, mul_one]
      exact (hzF ξ).le
    · refine (norm_form_le (norm_matrix_le c) _ _).trans ?_
      refine (mul_le_mul ((norm_cut_le _ _).trans_eq (hz1 ξ)) (hzF η).le (norm_nonneg _)
        zero_le_one).trans_eq (one_mul _)
  rw [norm_mul] at h4
  have h5 := mul_le_mul (h2 ξ) (h2 η) (by norm_num) (norm_nonneg _)
  norm_num at h4 h5
  linarith

/-- The space of families with bounded finite sums, as in the statement of the problem. -/
private abbrev L1 (Γ : Type) : Type :=
  {f : Γ → ℂ // ∃ M : ℝ, ∀ F : Finset Γ, F.sum (fun i ↦ ‖f i‖) ≤ M}

section Transfer

variable {Γ : Type} (e : Ω₁ ≃ Γ)

private noncomputable def toL (f : L1 Γ) : L Ω₁ := ⟨fun α ↦ f.val (e α), by
  obtain ⟨M, hM⟩ := f.property
  refine memℓp_gen' (C := M) fun s ↦ ?_
  simpa using hM (s.map e.toEmbedding)⟩

private theorem toL_apply (f : L1 Γ) (α : Ω₁) : toL e f α = f.val (e α) := rfl

private theorem sum_le (f g : L1 Γ) (F : Finset Γ) :
    F.sum (fun i ↦ ‖f.val i - g.val i‖) ≤ ‖toL e f - toL e g‖ := by
  rw [norm_eq]
  refine le_trans (le_of_eq ?_) ((summable _).sum_le_tsum (F.map e.symm.toEmbedding)
    fun _ _ ↦ norm_nonneg _)
  simp [toL_apply]

private theorem norm_le {f g : L1 Γ} {δ : ℝ}
    (h : ∀ F : Finset Γ, F.sum (fun i ↦ ‖f.val i - g.val i‖) < δ) :
    ‖toL e f - toL e g‖ ≤ δ := by
  rw [norm_eq]
  refine (summable _).tsum_le_of_sum_le fun s ↦ ?_
  simpa [toL_apply] using (h (s.map e.toEmbedding)).le

private theorem toL_surjective (x : L Ω₁) : ∃ f : L1 Γ, toL e f = x := by
  refine ⟨⟨fun i ↦ x (e.symm i), ‖x‖, fun F ↦ ?_⟩, ?_⟩
  · rw [norm_eq]
    refine le_trans (le_of_eq ?_) ((summable x).sum_le_tsum (F.map e.symm.toEmbedding)
      fun _ _ ↦ norm_nonneg _)
    simp
  · ext α
    simp [toL_apply]

end Transfer

/-- TBE-OP-3414: under the continuum hypothesis there is a continuous homogeneous polynomial of
degree 2 on `ℓ¹(𝔠)` all of whose zero subspaces are separable. -/
theorem op3414_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    PorterWoodsMonkSetTheory.HomogeneousPolynomialOnEllOneContinuumZeroSetSeparable := by
  intro Γ hΓ
  obtain ⟨c, hc⟩ := GenericColouring.exists_colouring hCH
  have hΩ : #Ω₁ = #Γ := by
    change #(RudinDowker.Index 0) = _
    rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add, hΓ, hCH]
  obtain ⟨e⟩ := Cardinal.eq.1 hΩ
  have hlin {a b : ℂ} {f g h : L1 Γ} (hh : ∀ i, h.val i = a * f.val i + b * g.val i) :
      toL e h = a • toL e f + b • toL e g := by
    ext α
    exact hh (e α)
  refine ⟨2, fun v ↦ form (matrix c) (toL e (v 0)) (toL e (v 1)), by norm_num, ?_, ?_, ?_, ?_⟩
  · intro σ v
    change form (matrix c) (toL e (v (σ 0))) (toL e (v (σ 1))) = _
    rcases Fin.exists_fin_two.1 ⟨σ 0, rfl⟩ with h | h
    · have h1 : σ 1 = 1 := by
        have := σ.injective.ne (show (0 : Fin 2) ≠ 1 by decide)
        omega
      rw [h, h1]
    · have h1 : σ 1 = 0 := by
        have := σ.injective.ne (show (0 : Fin 2) ≠ 1 by decide)
        omega
      rw [h, h1]
      exact form_comm (matrix_comm c) _ _
  · intro k v a b f g h hh
    rcases Fin.exists_fin_two.1 ⟨k, rfl⟩ with rfl | rfl
    · simp only [Function.update_self, ne_eq, one_ne_zero, not_false_eq_true,
        Function.update_of_ne]
      rw [hlin hh, form_add_left (norm_matrix_le c), form_smul_left, form_smul_left]
    · simp only [Function.update_self, ne_eq, zero_ne_one, not_false_eq_true,
        Function.update_of_ne]
      rw [hlin hh, form_comm (matrix_comm c), form_add_left (norm_matrix_le c), form_smul_left,
        form_smul_left, form_comm (matrix_comm c) (toL e f), form_comm (matrix_comm c) (toL e g)]
  · intro f ε hε
    refine ⟨min 1 (ε / (2 * (2 * ‖toL e f‖ + 2))), by positivity, fun g hg ↦ ?_⟩
    have h1 := norm_le e hg
    dsimp only
    rw [form_sub_sub]
    have h2 : ‖toL e g‖ ≤ ‖toL e f‖ + 1 := by
      have := norm_sub_norm_le (toL e g) (toL e f)
      rw [norm_sub_rev] at this
      linarith [min_le_left (1 : ℝ) (ε / (2 * (2 * ‖toL e f‖ + 2)))]
    have h3 := norm_form_le (norm_matrix_le c) (toL e f - toL e g) (toL e f)
    have h4 := norm_form_le (norm_matrix_le c) (toL e g) (toL e f - toL e g)
    refine (norm_add_le _ _).trans_lt ?_
    have h5 := h1.trans (min_le_right _ _)
    have h6 : ‖toL e f - toL e g‖ * (2 * ‖toL e f‖ + 2) ≤ ε / 2 := by
      rw [le_div_iff₀ (by positivity)] at h5
      linarith
    nlinarith [norm_nonneg (toL e f - toL e g), norm_nonneg (toL e f)]
  · intro S hS hadd hsmul
    rcases S.eq_empty_or_nonempty with rfl | ⟨f₀, hf₀⟩
    · exact ⟨∅, subset_rfl, countable_empty, fun f hf ↦ hf.elim⟩
    let T : Submodule ℂ (L Ω₁) :=
      { carrier := toL e '' S
        zero_mem' := by
          obtain ⟨h, hh⟩ := toL_surjective e 0
          refine ⟨h, hsmul 0 f₀ hf₀ h fun i ↦ ?_, hh⟩
          have := congrArg (fun x : L Ω₁ ↦ x (e.symm i)) hh
          simpa [toL_apply] using this
        add_mem' := by
          rintro _ _ ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩
          obtain ⟨h, hh⟩ := toL_surjective e (toL e f + toL e g)
          refine ⟨h, hadd f hf g hg h fun i ↦ ?_, hh⟩
          have := congrArg (fun x : L Ω₁ ↦ x (e.symm i)) hh
          simpa [toL_apply] using this
        smul_mem' := by
          rintro a _ ⟨f, hf, rfl⟩
          obtain ⟨h, hh⟩ := toL_surjective e (a • toL e f)
          refine ⟨h, hsmul a f hf h fun i ↦ ?_, hh⟩
          have := congrArg (fun x : L Ω₁ ↦ x (e.symm i)) hh
          simpa [toL_apply] using this }
    have hT : IsSeparable (toL e '' S) := isSeparable hc (S := T) (by
      rintro _ ⟨f, hf, rfl⟩
      exact hS f hf)
    obtain ⟨D, hDS, hD, hd⟩ := hT.exists_countable_dense_subset
    have hex (x : L Ω₁) : ∃ g : L1 Γ, x ∈ D → g ∈ S ∧ toL e g = x := by
      by_cases hx : x ∈ D
      · obtain ⟨g, hg, h⟩ := hDS hx
        exact ⟨g, fun _ ↦ ⟨hg, h⟩⟩
      · exact ⟨f₀, fun h ↦ (hx h).elim⟩
    choose u hu using hex
    refine ⟨u '' D, image_subset_iff.2 fun x hx ↦ (hu x hx).1, hD.image u, fun f hf ε hε ↦ ?_⟩
    obtain ⟨x, hxD, hx⟩ := Metric.mem_closure_iff.1 (hd (mem_image_of_mem _ hf)) ε hε
    refine ⟨u x, mem_image_of_mem _ hxD, _, hx, fun F ↦ ?_⟩
    have h := sum_le e f (u x) F
    rwa [(hu x hxD).2, ← dist_eq_norm] at h

end TopologyByExample.OpenProblems.Resolved.ZeroSubspaces
