/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.PolyTransfer
public import TopologyByExample.Forcing.CaptureSmall.RepresentativeMaps
import Mathlib.Tactic.Linarith

/-!
# Coefficient transfer, canonicity, composition, and finite contradiction

We formalize the Walsh-coefficient transfer tools from
`notes/forcing/eight-models/transfer.md`:

1. `project_canonical_of_agree`: canonicity of `Walsh.project` across two
   representative substitutions that agree eventually on every monomial.
2. `project_reindex_eq`: equivariance of `Walsh.project` under any injective
   variable reindexing `π : ℕ → ℕ`.
3. `project_comp_fixed`: composition of `Walsh.project` with a variable map
   that fixes an inner injection modulo the filter.
4. `project_select_covers`: combines `Heavy.selectVar_finite` and
   `VariableMaps.Covers.tight` to give `Separates` and `Tight` from
   `Distinct` and `Covers`.
5. `exists_finite_rational_approx`: approximates any bounded `Series ℕ`
   uniformly within `ε > 0` by a finitely supported rational polynomial
   preserving degree and weight bounds.
6. `finite_rational_contra_of_error`: propagates a hypothetical uniform
   error bound `value f z ≤ -ε < 0` down to a contradiction on a finite
   rational polynomial with fixed variables.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open Filter Topology
open CaptureSmall CaptureSmall.Walsh

section CanonicityAndComposition

variable {α : Type*} {F : Filter α} {G : α → Series ℕ}
  {σ σ₁ σ₂ : α → Finset ℕ → Finset ℕ} {d : ℕ} {C L : ℝ}

/-- Canonicity: two substitutions agreeing eventually on every monomial produce
the exact same `Walsh.project` limit. -/
theorem project_canonical_of_agree [F.NeBot]
    (hb : ∀ᶠ x in F, Weight (G x) d C)
    (hd : ∀ s, CutDecides F (fun x ↦ G x (σ₁ x s)))
    (hag : ∀ s, ∀ᶠ x in F, σ₁ x s = σ₂ x s) :
    project F σ₁ G = project F σ₂ G := by
  ext s
  have he : ∀ᶠ x in F, G x (σ₁ x s) = G x (σ₂ x s) :=
    (hag s).mono fun _ h ↦ congrArg _ h
  exact ratioLimit_congr (hb.mono fun _ h ↦ h.abs_le _) (hd s) he

/-- Reindexing equivariance: if `v₂` realizes `v₁` via an injective map `π`, then
projecting along `v₂` at `s.image π` equals projecting along `v₁` at `s`. -/
theorem project_reindex_eq [F.NeBot] {v₁ v₂ : α → ℕ → ℕ} {π : ℕ → ℕ}
    (hb : ∀ᶠ x in F, Weight (G x) d C)
    (hd : ∀ s, CutDecides F (fun x ↦ G x (imageVar v₁ x s)))
    (hrep : ∀ j, ∀ᶠ x in F, v₂ x (π j) = v₁ x j) (s : Finset ℕ) :
    project F (imageVar v₂) G (s.image π) = project F (imageVar v₁) G s := by
  have he : ∀ᶠ x in F, G x (imageVar v₂ x (s.image π)) = G x (imageVar v₁ x s) := by
    filter_upwards [s.finite_toSet.eventually_all.mpr fun j _ ↦ hrep j] with x hx
    congr 1
    simp only [imageVar, Finset.image_image]
    exact Finset.image_congr fun j hj ↦ hx j hj
  exact (ratioLimit_congr (hb.mono fun _ h ↦ h.abs_le _) (hd s)
    (he.mono fun _ h ↦ h.symm)).symm

/-- Canonicity for representative maps: two `Distinct` variable maps agreeing
eventually on a `Covers`-matched pair yield identical projections up to reindexing. -/
theorem project_canonical_of_covers [F.NeBot] {v₁ v₂ : α → ℕ → ℕ} {π : ℕ → ℕ}
    (hπ : ∀ j, ∀ᶠ x in F, v₂ x (π j) = v₁ x j)
    (hb : ∀ᶠ x in F, Weight (G x) d C)
    (hd : ∀ s, CutDecides F (fun x ↦ G x (imageVar v₁ x s))) :
    ∀ s, project F (imageVar v₂) G (s.image π) = project F (imageVar v₁) G s :=
  project_reindex_eq hb hd hπ

/-- Composition across cuts: composing a variable map `v` with an inner map `w`
that equals a fixed function `f` modulo `F` computes the projection along `v`
evaluated at `s.image f`. -/
theorem project_comp_fixed [F.NeBot] {v w : α → ℕ → ℕ} {f : ℕ → ℕ}
    (hb : ∀ᶠ x in F, Weight (G x) d C)
    (hd : ∀ s, CutDecides F (fun x ↦ G x (imageVar v x s)))
    (hw : ∀ j, ∀ᶠ x in F, w x j = f j) (s : Finset ℕ) :
    project F (imageVar (fun x j ↦ v x (w x j))) G s =
      project F (imageVar v) G (s.image f) := by
  have he : ∀ᶠ x in F,
      G x (imageVar (fun a j ↦ v a (w a j)) x s) = G x (imageVar v x (s.image f)) := by
    filter_upwards [s.finite_toSet.eventually_all.mpr fun j _ ↦ hw j] with x hx
    congr 1
    rw [imageVar_comp]
    congr 1
    exact Finset.image_congr fun j hj ↦ hx j hj
  have hbd : ∀ᶠ x in F, |G x (imageVar v x (s.image f))| ≤ C :=
    hb.mono fun _ h ↦ h.abs_le _
  exact (ratioLimit_congr hbd (hd (s.image f)) (he.mono fun _ h ↦ h.symm)).symm

/-- Iterated projection preserves `PolyBound` when the composed map is `Distinct`
and all cuts are decided. -/
theorem project_comp_polyBound [F.NeBot] {v w : α → ℕ → ℕ} {f : ℕ → ℕ}
    (hv : Distinct F v) (hf : Function.Injective f)
    (hw : ∀ j, ∀ᶠ x in F, w x j = f j) (hL : 0 ≤ L)
    (hb : ∀ᶠ x in F, PolyBound (G x) d C L)
    (hd : ∀ s, CutDecides F (fun x ↦ G x (imageVar (fun a j ↦ v a (w a j)) x s))) :
    PolyBound (project F (imageVar (fun x j ↦ v x (w x j))) G) d C L :=
  PolyBound.of_project (distinct_comp_fixed hv hf hw).separates hL hb hd

/-- Heavy-variable representative bundle: a `Distinct` variable map `v` covering
`selectVar u G` gives both `Separates` and `Tight` for every coordinate `n`. -/
theorem heavy_covers_separates_tight {G : α → ℕ → Series ℕ} {u v : α → ℕ → ℕ}
    (hdist : Distinct F v) (hcov : Covers F v fun x ↦ selectVar (u x) (G x))
    {n : ℕ} (hw : ∀ᶠ x in F, Weight (G x n) d C) :
    Separates F (imageVar v) ∧ Tight F (imageVar v) (fun x ↦ G x n) :=
  ⟨hdist.separates, hcov.tight hw⟩

/-- Commutation of `Walsh.project` with evaluation under `Distinct` and `Covers`
with a vanishing residual field (combining `Heavy` + `VariableMaps` + `project_spec`). -/
theorem project_eval_tendsto [F.NeBot] {G : α → ℕ → Series ℕ} {u v : α → ℕ → ℕ}
    {z z' : ℕ → Bool} {n : ℕ}
    (hdist : Distinct F v) (hcov : Covers F v fun x ↦ selectVar (u x) (G x))
    (hz : ∀ i, ∀ᶠ x in F, z (v x i) = z' i)
    (hw : ∀ᶠ x in F, Weight (G x n) d C)
    (hd : ∀ s, CutDecides F (fun x ↦ G x n (imageVar v x s)))
    (hres :
      (∀ᶠ a in F, Weight (residue (imageVar v a) (G a n)
        (project F (imageVar v) fun x ↦ G x n)) d (C + C)) →
      Diffuse F (fun a ↦ residue (imageVar v a) (G a n)
        (project F (imageVar v) fun x ↦ G x n)) →
      ∀ ε > 0, ∀ᶠ a in F, |value (residue (imageVar v a) (G a n)
        (project F (imageVar v) fun x ↦ G x n)) z| < ε) :
    Tendsto (fun x ↦ value (G x n) z) F
      (𝓝 (value (project F (imageVar v) (fun x ↦ G x n)) z')) :=
  (project_spec hw hd).commutes hdist.separates (hcov.tight hw) hw (hdist.agrees hz _) hres

end CanonicityAndComposition

section FiniteRationalApprox

/-- Truncating a series to a finite set of monomials and rounding each coefficient
to a rational within `δ / (T.card + 1)` gives a finite rational polynomial with
uniform evaluation error at most `δ` and identical degree bound. -/
theorem exists_finite_rational_approx {f : Series ℕ} {d : ℕ} {C ε : ℝ}
    (hf : Weight f d C) (hε : 0 < ε) :
    ∃ (T : Finset (Finset ℕ)) (q : Finset ℕ → ℚ),
      (∀ s, s ∉ T → q s = 0) ∧
      (∀ s, d < s.card → q s = 0) ∧
      (∑ s ∈ T, |(q s : ℝ)|) ≤ C ∧
      Weight (fun s ↦ (q s : ℝ)) d C ∧
      ∀ z : ℕ → Bool, |value f z - value (fun s ↦ (q s : ℝ)) z| ≤ ε := by
  obtain ⟨T, hT_w, hT_err⟩ := exists_finset_trunc_approx hf (half_pos hε)
  let δ : ℝ := (ε / 2) / (T.card + 1 : ℝ)
  have hδ : 0 < δ := div_pos (half_pos hε) (by positivity)
  have hex (s : Finset ℕ) : ∃ r : ℚ, |(r : ℝ)| ≤ |f s| ∧ |f s - (r : ℝ)| < δ := by
    by_cases hz : f s = 0
    · exact ⟨0, by simp [hz], by simpa [hz] using hδ⟩
    rcases lt_or_gt_of_ne hz with hlt | hgt
    · obtain ⟨r, hr₁, hr₂⟩ := exists_rat_btwn (lt_min hlt (by linarith : f s < f s + δ))
      refine ⟨r, ?_, ?_⟩
      · have h2 : (r : ℝ) < 0 := lt_of_lt_of_le hr₂ (min_le_left _ _)
        rw [abs_of_neg hlt, abs_of_neg h2]; linarith
      · have h2 : (r : ℝ) < f s + δ := lt_of_lt_of_le hr₂ (min_le_right _ _)
        rw [abs_sub_comm]; exact abs_lt.mpr ⟨by linarith, by linarith⟩
    · obtain ⟨r, hr₁, hr₂⟩ := exists_rat_btwn (max_lt (sub_lt_self (f s) hδ) hgt)
      refine ⟨r, ?_, ?_⟩
      · have h1 : (0 : ℝ) < (r : ℝ) := lt_of_le_of_lt (le_max_right _ _) hr₁
        rw [abs_of_pos hgt, abs_of_pos h1]; exact hr₂.le
      · have h2 : f s - δ < (r : ℝ) := lt_of_le_of_lt (le_max_left _ _) hr₁
        exact abs_lt.mpr ⟨by linarith, by linarith⟩
  choose q₀ hq₀_abs hq₀_err using hex
  let q : Finset ℕ → ℚ := fun s ↦ if s ∈ T ∧ s.card ≤ d then q₀ s else 0
  have hq_supp : ∀ s, s ∉ T → q s = 0 := fun s hs ↦ by simp [q, hs]
  have hq_deg : ∀ s, d < s.card → q s = 0 := fun s hs ↦ by
    simp [q, not_le_of_gt hs]
  have hq_sum : ∑ s ∈ T, |(q s : ℝ)| ≤ C := by
    calc ∑ s ∈ T, |(q s : ℝ)|
        ≤ ∑ s ∈ T, |f s| := Finset.sum_le_sum fun s _ ↦ by
            simp only [q]
            split_ifs
            · exact hq₀_abs s
            · simp [abs_nonneg]
      _ ≤ C := hf.cost T
  have hq_w : Weight (fun s ↦ (q s : ℝ)) d C := by
    constructor
    · intro s hs; simp [hq_deg s hs]
    · intro s
      have hsub : ∑ a ∈ s, |(q a : ℝ)| ≤ ∑ a ∈ s ∩ T, |(q a : ℝ)| := by
        rw [← Finset.sum_filter_add_sum_filter_not s (· ∈ T)]
        have hz : ∑ a ∈ s.filter (fun a ↦ a ∉ T), |(q a : ℝ)| = 0 :=
          Finset.sum_eq_zero fun a ha ↦ by simp [hq_supp a (Finset.mem_filter.mp ha).2]
        rw [hz, add_zero]
        exact le_of_eq (congrArg (fun u ↦ ∑ a ∈ u, |(q a : ℝ)|)
          (Finset.ext fun a ↦ by simp))
      exact hsub.trans ((Finset.sum_le_sum_of_subset_of_nonneg Finset.inter_subset_right
        fun _ _ _ ↦ abs_nonneg _).trans hq_sum)
  refine ⟨T, q, hq_supp, hq_deg, hq_sum, hq_w, fun z ↦ ?_⟩
  let g : Series ℕ := fun s ↦ if s ∈ T then f s else 0
  have hdiff1 : |value f z - value g z| ≤ ε / 2 := hT_err z
  have hdiff2 : |value g z - value (fun s ↦ (q s : ℝ)) z| ≤ ε / 2 := by
    have hval : value g z - value (fun s ↦ (q s : ℝ)) z =
        ∑ s ∈ T, (g s - (q s : ℝ)) * char s z := by
      rw [value, value, ← (hT_w.eval_sum z).tsum_sub (hq_w.eval_sum z)]
      rw [tsum_eq_sum (s := T)]
      · exact Finset.sum_congr rfl fun s _ ↦ by ring
      · intro s hs; simp [hs, hq_supp s hs]
    rw [hval]
    calc |∑ s ∈ T, (g s - (q s : ℝ)) * char s z|
        ≤ ∑ s ∈ T, |(g s - (q s : ℝ)) * char s z| := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ s ∈ T, |g s - (q s : ℝ)| := Finset.sum_congr rfl fun s _ ↦ by
            rw [abs_mul, abs_char, mul_one]
      _ ≤ ∑ _s ∈ T, δ := Finset.sum_le_sum fun s hs ↦ by
            simp only [g, hs, ↓reduceIte, q]
            by_cases hsd : s.card ≤ d
            · simp only [hsd, and_self, ↓reduceIte]; exact (hq₀_err s).le
            · simp only [hsd, and_false, ↓reduceIte, Rat.cast_zero, sub_zero]
              rw [hf.degree s (lt_of_not_ge hsd), abs_zero]; exact hδ.le
      _ = (T.card : ℝ) * δ := by simp
      _ ≤ ((T.card : ℝ) + 1) * δ := by nlinarith [hδ]
      _ = ε / 2 := by
            have hne : (T.card + 1 : ℝ) ≠ 0 := by positivity
            simp [δ, mul_div_cancel₀ _ hne]
  have htri : |value f z - value (fun s ↦ (q s : ℝ)) z| ≤
      |value f z - value g z| + |value g z - value (fun s ↦ (q s : ℝ)) z| := by
    simpa [sub_add_sub_cancel] using
      abs_add_le (value f z - value g z) (value g z - value (fun s ↦ (q s : ℝ)) z)
  linarith

/-- Contradiction on a finite rational polynomial with fixed variables: if a bounded
target series `f` evaluates to `≤ -ε < 0` at `z`, while every finite rational polynomial
of degree `≤ d` and weight `≤ C` evaluates to `≥ -(ε / 4)` at `z`, we get `False`. -/
theorem finite_rational_contra_of_error {f : Series ℕ} {z : ℕ → Bool}
    {d : ℕ} {C ε : ℝ} (hf : Weight f d C) (hε : 0 < ε)
    (hneg : value f z ≤ -ε)
    (hpos : ∀ (T : Finset (Finset ℕ)) (q : Finset ℕ → ℚ),
      (∀ s, s ∉ T → q s = 0) → (∀ s, d < s.card → q s = 0) →
      (∑ s ∈ T, |(q s : ℝ)|) ≤ C →
      -(ε / 4) ≤ value (fun s ↦ (q s : ℝ)) z) : False := by
  obtain ⟨T, q, hsupp, hdeg, hsum, hqw, herr⟩ := exists_finite_rational_approx hf (half_pos hε)
  have h1 := herr z
  have h2 := hpos T q hsupp hdeg hsum
  have h3 := (abs_le.mp h1).1
  linarith

/-- Transfer a hypothetical negative tail bound through `Walsh.project` directly to a
contradiction on a finite rational polynomial with fixed variables `z'`. -/
theorem project_contra_finite_rational {α : Type*} {F : Filter α} [F.NeBot]
    {G : α → ℕ → Series ℕ} {u v : α → ℕ → ℕ} {z z' : ℕ → Bool}
    {n d : ℕ} {C ε : ℝ}
    (hdist : Distinct F v) (hcov : Covers F v fun x ↦ selectVar (u x) (G x))
    (hz : ∀ i, ∀ᶠ x in F, z (v x i) = z' i)
    (hw : ∀ᶠ x in F, Weight (G x n) d C)
    (hd : ∀ s, CutDecides F (fun x ↦ G x n (imageVar v x s)))
    (hres :
      (∀ᶠ a in F, Weight (residue (imageVar v a) (G a n)
        (project F (imageVar v) fun x ↦ G x n)) d (C + C)) →
      Diffuse F (fun a ↦ residue (imageVar v a) (G a n)
        (project F (imageVar v) fun x ↦ G x n)) →
      ∀ δ > 0, ∀ᶠ a in F, |value (residue (imageVar v a) (G a n)
        (project F (imageVar v) fun x ↦ G x n)) z| < δ)
    (hε : 0 < ε)
    (hneg : ∀ᶠ x in F, value (G x n) z ≤ -ε)
    (hpos : ∀ (T : Finset (Finset ℕ)) (q : Finset ℕ → ℚ),
      (∀ s, s ∉ T → q s = 0) → (∀ s, d < s.card → q s = 0) →
      (∑ s ∈ T, |(q s : ℝ)|) ≤ C →
      -(ε / 4) ≤ value (fun s ↦ (q s : ℝ)) z') : False := by
  have ht := project_eval_tendsto hdist hcov hz hw hd hres
  have hle : value (project F (imageVar v) (fun x ↦ G x n)) z' ≤ -ε :=
    le_of_tendsto ht hneg
  have hpw : Weight (project F (imageVar v) (fun x ↦ G x n)) d C :=
    project_weight hdist.separates hw hd
  exact finite_rational_contra_of_error hpw hε hle hpos

end FiniteRationalApprox

end TopologyByExample.Forcing.CaptureSmallTransfer
