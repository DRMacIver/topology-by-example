/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.SignedLevel
public import TopologyByExample.Forcing.CaptureSmall.VariableMaps
import Mathlib.Tactic.Linarith

/-!
# Rational-cut projections and finite approximation bounds

We extend `SignedLevel` with full linearity, monotonicity, weight,
nonconstant coefficient, and error-propagation lemmas for
`Walsh.ratioLimit` and `Walsh.project`. We also record the finite
rational-polynomial approximation lemma used to derive contradictions
from a hypothetical strictly negative tail bound, together with
composition properties of `Walsh.Distinct` and `Walsh.Covers`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open Filter Topology
open CaptureSmall CaptureSmall.Walsh CaptureSmall.Language

section RatioLimitAlgebra

variable {α : Type*} {F : Filter α} {f g : α → ℝ} {C C₁ C₂ L : ℝ}

/-- A decidable family of rational lower cuts for a real field `f` along `F`. -/
def CutDecides (F : Filter α) (f : α → ℝ) : Prop :=
  ∀ r, (∀ᶠ x in F, fraction r < f x) ∨ ∀ᶠ x in F, ¬fraction r < f x

/-- Monotonicity of `ratioLimit` on bounded decided fields. -/
theorem ratioLimit_mono [F.NeBot] (hb₁ : ∀ᶠ x in F, |f x| ≤ C₁)
    (hb₂ : ∀ᶠ x in F, |g x| ≤ C₂) (hd₁ : CutDecides F f) (hd₂ : CutDecides F g)
    (hle : ∀ᶠ x in F, f x ≤ g x) : ratioLimit F f ≤ ratioLimit F g :=
  le_of_tendsto_of_tendsto (ratioLimit_spec hb₁ hd₁) (ratioLimit_spec hb₂ hd₂) hle

/-- `ratioLimit` commutes with negation on bounded decided fields. -/
theorem ratioLimit_neg [F.NeBot] (hb : ∀ᶠ x in F, |f x| ≤ C)
    (hd : CutDecides F f) (hdn : CutDecides F (fun x ↦ -f x)) :
    ratioLimit F (fun x ↦ -f x) = -ratioLimit F f := by
  have hb' : ∀ᶠ x in F, |-f x| ≤ C := hb.mono fun _ h ↦ by simpa only [abs_neg] using h
  exact tendsto_nhds_unique (ratioLimit_spec hb' hdn) (ratioLimit_spec hb hd).neg

/-- `ratioLimit` commutes with scalar multiplication on bounded decided fields. -/
theorem ratioLimit_smul [F.NeBot] (c : ℝ) (hb : ∀ᶠ x in F, |f x| ≤ C)
    (hd : CutDecides F f) (hdc : CutDecides F (fun x ↦ c * f x)) :
    ratioLimit F (fun x ↦ c * f x) = c * ratioLimit F f := by
  have hb' : ∀ᶠ x in F, |c * f x| ≤ |c| * C :=
    hb.mono fun _ h ↦ by rw [abs_mul]; exact mul_le_mul_of_nonneg_left h (abs_nonneg c)
  exact tendsto_nhds_unique (ratioLimit_spec hb' hdc) ((ratioLimit_spec hb hd).const_mul c)

/-- `ratioLimit` commutes with subtraction on bounded decided fields. -/
theorem ratioLimit_sub [F.NeBot] (hb₁ : ∀ᶠ x in F, |f x| ≤ C₁)
    (hb₂ : ∀ᶠ x in F, |g x| ≤ C₂) (hd₁ : CutDecides F f) (hd₂ : CutDecides F g)
    (hd : CutDecides F (fun x ↦ f x - g x)) :
    ratioLimit F (fun x ↦ f x - g x) = ratioLimit F f - ratioLimit F g := by
  have hb : ∀ᶠ x in F, |f x - g x| ≤ C₁ + C₂ :=
    (hb₁.and hb₂).mono fun _ ⟨h1, h2⟩ ↦ (abs_sub _ _).trans (add_le_add h1 h2)
  exact tendsto_nhds_unique (ratioLimit_spec hb hd)
    ((ratioLimit_spec hb₁ hd₁).sub (ratioLimit_spec hb₂ hd₂))

/-- Boundedness of a `ratioLimit` difference under a uniform eventual error bound. -/
theorem ratioLimit_abs_sub_le [F.NeBot] (hb₁ : ∀ᶠ x in F, |f x| ≤ C₁)
    (hb₂ : ∀ᶠ x in F, |g x| ≤ C₂) (hd₁ : CutDecides F f) (hd₂ : CutDecides F g)
    (herr : ∀ᶠ x in F, |f x - g x| ≤ L) : |ratioLimit F f - ratioLimit F g| ≤ L :=
  le_of_tendsto ((ratioLimit_spec hb₁ hd₁).sub (ratioLimit_spec hb₂ hd₂)).abs herr

end RatioLimitAlgebra

section ProjectAlgebra

variable {α : Type*} {F : Filter α} {G H : α → Series ℕ}
  {σ : α → Finset ℕ → Finset ℕ} {d : ℕ} {C C₁ C₂ L : ℝ}

/-- `Walsh.project` preserves degree and total-weight bounds. -/
theorem project_weight [F.NeBot] (hs : Separates F σ)
    (hb : ∀ᶠ x in F, Weight (G x) d C)
    (hd : ∀ s, CutDecides F (fun x ↦ G x (σ x s))) :
    Weight (project F σ G) d C :=
  (project_spec hb hd).weight hs hb

/-- `Walsh.project` preserves uniform bounds on all nonconstant coefficients. -/
theorem project_nonconst_abs_le [F.NeBot] (hs : Separates F σ)
    (hb : ∀ᶠ x in F, Weight (G x) d C)
    (hd : ∀ s, CutDecides F (fun x ↦ G x (σ x s)))
    (hbound : ∀ᶠ x in F, ∀ m, m ≠ ∅ → |G x m| ≤ L)
    (s : Finset ℕ) (hne : s ≠ ∅) :
    |project F σ G s| ≤ L :=
  (project_spec hb hd).abs_le hs hbound s hne

/-- `Walsh.project` preserves a constant series when the substitution is constant on images. -/
theorem project_const_eq [F.NeBot] {G₀ : Series ℕ}
    (hb : Weight G₀ d C) (hG : ∀ᶠ x in F, ∀ s, G x (σ x s) = G₀ s) :
    project F σ G = G₀ := by
  ext s
  have he : ∀ᶠ x in F, G x (σ x s) = G₀ s := hG.mono fun _ h ↦ h s
  have hbd : ∀ᶠ x in F, |G x (σ x s)| ≤ C := he.mono fun _ h ↦ h.symm ▸ hb.abs_le s
  have hd : CutDecides F (fun x ↦ G x (σ x s)) := fun r ↦ by
    by_cases hr : fraction r < G₀ s
    · exact .inl (he.mono fun _ h ↦ by dsimp only; rwa [h])
    · exact .inr (he.mono fun _ h ↦ by dsimp only; rwa [h])
  exact (ratioLimit_congr hbd hd he).trans (ratioLimit_const (G₀ s))

/-- `Walsh.project` commutes with scalar multiplication. -/
theorem project_smul [F.NeBot] (c : ℝ) (hb : ∀ᶠ x in F, Weight (G x) d C)
    (hd : ∀ s, CutDecides F (fun x ↦ G x (σ x s)))
    (hdc : ∀ s, CutDecides F (fun x ↦ c * G x (σ x s))) :
    project F σ (fun x s ↦ c * G x s) = fun s ↦ c * project F σ G s := by
  ext s
  exact ratioLimit_smul c (hb.mono fun _ h ↦ h.abs_le _) (hd s) (hdc s)

/-- `Walsh.project` commutes with pointwise addition. -/
theorem project_add [F.NeBot]
    (hb₁ : ∀ᶠ x in F, Weight (G x) d C₁) (hb₂ : ∀ᶠ x in F, Weight (H x) d C₂)
    (hd₁ : ∀ s, CutDecides F (fun x ↦ G x (σ x s)))
    (hd₂ : ∀ s, CutDecides F (fun x ↦ H x (σ x s)))
    (hd : ∀ s, CutDecides F (fun x ↦ G x (σ x s) + H x (σ x s))) :
    project F σ (fun x s ↦ G x s + H x s) = fun s ↦ project F σ G s + project F σ H s := by
  ext s
  exact ratioLimit_add (hb₁.mono fun _ h ↦ h.abs_le _) (hb₂.mono fun _ h ↦ h.abs_le _)
    (hd₁ s) (hd₂ s) (hd s)

/-- `Walsh.project` commutes with pointwise subtraction. -/
theorem project_sub [F.NeBot]
    (hb₁ : ∀ᶠ x in F, Weight (G x) d C₁) (hb₂ : ∀ᶠ x in F, Weight (H x) d C₂)
    (hd₁ : ∀ s, CutDecides F (fun x ↦ G x (σ x s)))
    (hd₂ : ∀ s, CutDecides F (fun x ↦ H x (σ x s)))
    (hd : ∀ s, CutDecides F (fun x ↦ G x (σ x s) - H x (σ x s))) :
    project F σ (fun x s ↦ G x s - H x s) = fun s ↦ project F σ G s - project F σ H s := by
  ext s
  exact ratioLimit_sub (hb₁.mono fun _ h ↦ h.abs_le _) (hb₂.mono fun _ h ↦ h.abs_le _)
    (hd₁ s) (hd₂ s) (hd s)

/-- Two bounded series with eventually equal images have equal projections. -/
theorem project_congr [F.NeBot] (hb : ∀ᶠ x in F, Weight (G x) d C)
    (hd : ∀ s, CutDecides F (fun x ↦ G x (σ x s)))
    (he : ∀ s, ∀ᶠ x in F, G x (σ x s) = H x (σ x s)) :
    project F σ G = project F σ H := by
  ext s
  exact ratioLimit_congr (hb.mono fun _ h ↦ h.abs_le _) (hd s) (he s)

/-- A uniform coefficientwise approximation error transfers directly through `Walsh.project`. -/
theorem project_abs_sub_le [F.NeBot]
    (hb₁ : ∀ᶠ x in F, Weight (G x) d C₁) (hb₂ : ∀ᶠ x in F, Weight (H x) d C₂)
    (hd₁ : ∀ s, CutDecides F (fun x ↦ G x (σ x s)))
    (hd₂ : ∀ s, CutDecides F (fun x ↦ H x (σ x s)))
    (herr : ∀ s, ∀ᶠ x in F, |G x (σ x s) - H x (σ x s)| ≤ L) (s : Finset ℕ) :
    |project F σ G s - project F σ H s| ≤ L :=
  ratioLimit_abs_sub_le (hb₁.mono fun _ h ↦ h.abs_le _) (hb₂.mono fun _ h ↦ h.abs_le _)
    (hd₁ s) (hd₂ s) (herr s)

/-- Uniform sup-norm approximation transfers a strict negative evaluation bound to a
finite approximating series. -/
theorem neg_bound_of_approx {ι : Type*} {f g : Series ι} {z : ι → Bool}
    {d : ℕ} {C₁ C₂ ε : ℝ}
    (hf : Weight f d C₁) (hg : Weight g d C₂)
    (happrox : ∀ w : ι → Bool, |value f w - value g w| ≤ ε / 2)
    (hneg : value f z ≤ -ε) : value g z ≤ -(ε / 2) := by
  have h1 := (abs_le.mp (happrox z)).1
  have := hf.bound z
  have := hg.bound z
  linarith

/-- Contradiction when a finite approximating series satisfies a nonnegative lower bound
while the target series is bounded above by `-ε < 0`. -/
theorem contradiction_of_approx {ι : Type*} {f g : Series ι} {z : ι → Bool}
    {d : ℕ} {C₁ C₂ ε : ℝ}
    (hf : Weight f d C₁) (hg : Weight g d C₂) (hε : 0 < ε)
    (happrox : ∀ w : ι → Bool, |value f w - value g w| ≤ ε / 2)
    (hneg : value f z ≤ -ε) (hpos : -(ε / 4) ≤ value g z) : False := by
  have h1 := neg_bound_of_approx hf hg happrox hneg
  linarith

end ProjectAlgebra

section VariableMapsComposition

variable {α : Type*} {F : Filter α} {u v w : α → ℕ → ℕ}

/-- Distinctness of a composed variable map when the outer map is distinct on the fiber
and the inner map is fixed modulo `F`. -/
theorem distinct_comp_fixed (hv : Distinct F v) {f : ℕ → ℕ} (hf : Function.Injective f)
    (hw : ∀ j, ∀ᶠ x in F, w x j = f j) :
    Distinct F (fun x j ↦ v x (w x j)) := by
  intro i j hne
  filter_upwards [hw i, hw j, hv (f i) (f j) (fun h ↦ hne (hf h))] with x hi hj hneq
  simpa only [hi, hj] using hneq

/-- `imageVar` respects composition of variable maps. -/
theorem imageVar_comp (v w : α → ℕ → ℕ) (x : α) (s : Finset ℕ) :
    imageVar (fun a i ↦ v a (w a i)) x s = imageVar v x (imageVar w x s) := by
  simp only [imageVar, Finset.image_image]; rfl

/-- A finite rational polynomial approximation preserves `Weight` up to the error bound
when restricted to a finite set of monomials. -/
theorem finset_trunc_weight {ι : Type*} [DecidableEq ι] (f : Series ι) (d : ℕ) (C : ℝ)
    (hf : Weight f d C) (T : Finset (Finset ι)) :
    Weight (fun s ↦ if s ∈ T then f s else 0) d C := by
  constructor
  · intro s hs
    split_ifs
    · exact hf.degree s hs
    · rfl
  · intro s
    calc ∑ a ∈ s, |if a ∈ T then f a else 0|
        ≤ ∑ a ∈ s, |f a| := Finset.sum_le_sum fun a _ ↦ by
            split_ifs
            · exact le_rfl
            · simp [abs_nonneg]
      _ ≤ C := hf.cost s

/-- Every bounded series admits a finite truncation approximating its evaluation uniformly
within any positive `ε`. -/
theorem exists_finset_trunc_approx {ι : Type*} [DecidableEq ι]
    {f : Series ι} {d : ℕ} {C ε : ℝ}
    (hf : Weight f d C) (hε : 0 < ε) :
    ∃ T : Finset (Finset ι),
      let g : Series ι := fun s ↦ if s ∈ T then f s else 0
      Weight g d C ∧ ∀ z : ι → Bool, |value f z - value g z| ≤ ε := by
  have ht : Tendsto (fun T : Finset (Finset ι) ↦ ∑ s ∈ T, |f s|)
      atTop (𝓝 (∑' s, |f s|)) :=
    hf.summable.hasSum
  have hlt : ∑' s, |f s| - ε < ∑' s, |f s| := sub_lt_self _ hε
  obtain ⟨T, hT⟩ := (ht.eventually (Ioi_mem_nhds hlt)).exists
  refine ⟨T, finset_trunc_weight f d C hf T, fun z ↦ ?_⟩
  let g : Series ι := fun s ↦ if s ∈ T then f s else 0
  have hg : Weight g d C := finset_trunc_weight f d C hf T
  have hdiff : value f z - value g z = ∑' s, (if s ∈ T then (0 : ℝ) else f s * char s z) := by
    rw [value, value, ← (hf.eval_sum z).tsum_sub (hg.eval_sum z)]
    congr 1; ext s
    by_cases hs : s ∈ T <;> simp [g, hs]
  rw [hdiff]
  have hsum_abs : Summable fun s ↦ if s ∈ T then (0 : ℝ) else |f s| :=
    hf.summable.of_nonneg_of_le (fun s ↦ by split_ifs <;> positivity)
      (fun s ↦ by split_ifs <;> simp [abs_nonneg])
  have hsum_norm : Summable fun s ↦ ‖if s ∈ T then (0 : ℝ) else f s * char s z‖ :=
    hsum_abs.congr fun s ↦ by split_ifs <;> simp [Real.norm_eq_abs, abs_mul, abs_char]
  have h1 : |∑' s, (if s ∈ T then (0 : ℝ) else f s * char s z)| ≤
      ∑' s, (if s ∈ T then (0 : ℝ) else |f s|) := by
    have := norm_tsum_le_tsum_norm hsum_norm
    rw [Real.norm_eq_abs] at this
    refine this.trans_eq (tsum_congr fun s ↦ ?_)
    split_ifs <;> simp [Real.norm_eq_abs, abs_mul, abs_char]
  have hsplit : (∑ s ∈ T, |f s|) + ∑' s, (if s ∈ T then (0 : ℝ) else |f s|) =
      ∑' s, |f s| := by
    have hT_sum : ∑ s ∈ T, |f s| = ∑' s, (if s ∈ T then |f s| else (0 : ℝ)) := by
      rw [tsum_eq_sum (s := T) fun s hs ↦ ite_eq_right hs]
      exact Finset.sum_congr rfl fun s hs ↦ (ite_eq_left hs).symm
    have hT_summ : Summable fun s ↦ if s ∈ T then |f s| else (0 : ℝ) :=
      summable_of_ne_finset_zero (s := T) fun s hs ↦ ite_eq_right hs
    rw [hT_sum, ← hT_summ.tsum_add hsum_abs]
    exact tsum_congr fun s ↦ by split_ifs <;> simp
  linarith [h1, hsplit, hT]

end VariableMapsComposition

end TopologyByExample.Forcing.CaptureSmallTransfer
