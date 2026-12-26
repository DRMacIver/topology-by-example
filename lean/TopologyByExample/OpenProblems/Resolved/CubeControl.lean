/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubePush
import TopologyByExample.OpenProblems.Resolved.CubeBlock
import TopologyByExample.OpenProblems.Resolved.CubeExact
import TopologyByExample.OpenProblems.Resolved.CubeSlide
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.Metrizable.Basic

/-!
# Extending homeomorphisms in the Hilbert cube with control

Let `i₁` and `i₂` be two embeddings of a compact space into the Hilbert cube which agree in the
coordinates in `R`, have no end points in the coordinates in the infinite set `P`, and differ by at
most `δ` in finitely many further coordinates. Then there is a homeomorphism `g` of the Hilbert cube
such that `g ∘ i₁ = i₂`, which does not change the coordinates in `R` and changes the finitely many
coordinates by not much more than `δ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.CubeMatch

/-- One coordinate and infinitely many others are separated from the rest. -/
private theorem exists_coordinates {P : Set ℕ} (hP : P.Infinite) {j₀ : ℕ} (hj₀ : j₀ ∉ P) :
    ∃ (Θ : Cube ≃ₜ (((insert j₀ P)ᶜ : Set ℕ) → Seg) × (Seg × Cube)) (π : ℕ ≃ P),
      (∀ x, ∀ j, (Θ x).1 j = x j) ∧ (∀ x, (Θ x).2.1 = x j₀) ∧
        ∀ x n, (Θ x).2.2 n = x (π n) := by
  classical
  have : Infinite P := hP.to_subtype
  let π : ℕ ≃ P := Classical.choice (nonempty_equiv_of_countable (α := ℕ) (β := P))
  let inv (p : (((insert j₀ P)ᶜ : Set ℕ) → Seg) × (Seg × Cube)) (j : ℕ) : Seg :=
    if h : j ∈ (insert j₀ P)ᶜ then p.1 ⟨j, h⟩ else
      if h : j ∈ P then p.2.2 (π.symm ⟨j, h⟩) else p.2.1
  have h1 (p) (j : ((insert j₀ P)ᶜ : Set ℕ)) : inv p j = p.1 j := dite_eq_left j.property
  have h2 (p) : inv p j₀ = p.2.1 := by
    simp only [inv, hj₀, mem_compl_iff, mem_insert_iff, true_or, not_true, dite_false]
  have h3 (p) (n : ℕ) : inv p (π n) = p.2.2 n := by
    have h4 : (π n : ℕ) ∉ (insert j₀ P)ᶜ := fun h ↦ h (.inr (π n).property)
    simp only [inv, h4, (π n).property, dite_true, dite_false, Subtype.coe_eta,
      Equiv.symm_apply_apply]
  have hcases (j : ℕ) : (∃ i : ((insert j₀ P)ᶜ : Set ℕ), i = j) ∨ j₀ = j ∨ ∃ n, (π n : ℕ) = j := by
    by_cases h : j ∈ (insert j₀ P)ᶜ
    · exact .inl ⟨⟨j, h⟩, rfl⟩
    · rcases not_not.1 h with h | h
      · exact .inr (.inl h.symm)
      · exact .inr (.inr ⟨π.symm ⟨j, h⟩, congrArg Subtype.val (π.apply_symm_apply ⟨j, h⟩)⟩)
  refine ⟨{
    toFun := fun x ↦ (fun j ↦ x j, (x j₀, fun n ↦ x (π n)))
    invFun := inv
    left_inv := fun x ↦ funext fun j ↦ ?_
    right_inv := fun p ↦ Prod.ext (funext (h1 p)) (Prod.ext (h2 p) (funext (h3 p)))
    continuous_toFun := (continuous_pi fun _ ↦ continuous_apply _).prodMk
      ((continuous_apply _).prodMk (continuous_pi fun _ ↦ continuous_apply _))
    continuous_invFun := continuous_pi fun j ↦ ?_ }, π, fun _ _ ↦ rfl, fun _ ↦ rfl, fun _ _ ↦ rfl⟩
  · rcases hcases j with ⟨i, rfl⟩ | rfl | ⟨n, rfl⟩
    · exact h1 _ i
    · exact h2 _
    · exact h3 _ n
  · rcases hcases j with ⟨i, rfl⟩ | rfl | ⟨n, rfl⟩
    · simp only [h1]
      exact (continuous_apply i).comp continuous_fst
    · simp only [h2]
      exact continuous_fst.comp continuous_snd
    · simp only [h3]
      exact (continuous_apply n).comp (continuous_snd.comp continuous_snd)

/-- One coordinate can be moved off the boundary for all points of a compact set. -/
private theorem exists_clear_coordinate {P : Set ℕ} (hP : P.Infinite) {j₀ : ℕ} (hj₀ : j₀ ∉ P)
    {K : Set Cube} (hK : IsCompact K) (h : ∀ x ∈ K, ∀ j ∈ P, Inner (x j)) {η : ℝ} (hη : 0 < η) :
    ∃ c : Cube ≃ₜ Cube, (∀ x j, j ≠ j₀ → j ∉ P → c x j = x j) ∧
      (∀ x, |(c x j₀ : ℝ) - x j₀| ≤ η) ∧ ∀ x ∈ K, Inner (c x j₀) ∧ ∀ j ∈ P, Inner (c x j) := by
  obtain ⟨Θ, π, h1, h2, h3⟩ := exists_coordinates hP hj₀
  choose M hM using fun n ↦ exists_bound hK (y := fun x : Cube ↦ x (π n)) (continuous_apply _)
    fun x hx ↦ h x hx _ (π n).property
  obtain ⟨Ψ, hΨ, hΨ'⟩ := exists_clear hη M
  let G := (Homeomorph.refl (((insert j₀ P)ᶜ : Set ℕ) → Seg)).prodCongr Ψ
  have hc (x : Cube) : Θ (Θ.symm (G (Θ x))) = G (Θ x) := Θ.apply_symm_apply _
  refine ⟨Θ.trans (G.trans Θ.symm), fun x j hj hj' ↦ ?_, fun x ↦ ?_, fun x hx ↦ ?_⟩
  · have h4 := h1 (Θ.symm (G (Θ x))) ⟨j, fun h ↦ h.elim hj hj'⟩
    rw [hc] at h4
    exact h4.symm.trans (h1 x _)
  · have h4 := h2 (Θ.symm (G (Θ x)))
    rw [hc] at h4
    change |((Θ.symm (G (Θ x)) j₀ : Seg) : ℝ) - x j₀| ≤ η
    rw [← h4, ← h2 x]
    exact hΨ _
  · choose r hr hr' using fun n ↦ hM n x hx
    obtain ⟨h5, h6⟩ := hΨ' (Θ x).2 r hr fun n ↦ (h3 x n).trans (hr' n)
    refine ⟨?_, fun j hj ↦ ?_⟩
    · have h4 := h2 (Θ.symm (G (Θ x)))
      rw [hc] at h4
      exact h4 ▸ h5
    · obtain ⟨n, hn⟩ := π.surjective ⟨j, hj⟩
      obtain rfl : (π n : ℕ) = j := congrArg Subtype.val hn
      have h4 := h3 (Θ.symm (G (Θ x))) n
      rw [hc] at h4
      exact h4 ▸ h6 n

private noncomputable def halve (y : Seg) : Seg :=
  ⟨y / 2, by linarith [y.property.1], by linarith [y.property.2]⟩

private theorem continuous_halve : Continuous halve :=
  (continuous_subtypeVal.div_const 2).subtype_mk _

private theorem inner_halve (y : Seg) : Inner (halve y) := by
  have h := y.property
  exact abs_lt.2 ⟨by change -1 < (y : ℝ) / 2; linarith [h.1],
    by change (y : ℝ) / 2 < 1; linarith [h.2]⟩

private theorem halve_injective : Injective halve := fun x y h ↦ by
  have h : (x : ℝ) / 2 = y / 2 := congrArg Subtype.val h
  exact Subtype.ext (by linarith)

variable {κ : Type*} [TopologicalSpace κ] [CompactSpace κ]

omit [CompactSpace κ] in
/-- A function on a compact subspace of a cube extends without increasing the bound. -/
private theorem exists_bounded {T : Type*} [TopologicalSpace T] [NormalSpace T] {w : κ → T}
    (hw : IsClosedEmbedding w) {a : κ → ℝ} (ha : Continuous a) {ρ : ℝ} (hρ : 0 ≤ ρ)
    (h : ∀ k, |a k| ≤ ρ) : ∃ α : T → ℝ, Continuous α ∧ (∀ t, |α t| ≤ ρ) ∧ ∀ k, α (w k) = a k := by
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension hw ⟨a, ha⟩
  refine ⟨fun t ↦ max (-ρ) (min ρ (g t)), continuous_const.max (continuous_const.min g.continuous),
    fun t ↦ abs_le.2 ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩, fun k ↦ ?_⟩
  have h1 : g (w k) = a k := DFunLike.congr_fun hg k
  have h2 := abs_le.1 (h k)
  dsimp only
  rw [h1, min_eq_right h2.2, max_eq_right h2.1]

private theorem exists_radius {a : κ → Seg} (ha : Continuous a) (h : ∀ k, Inner (a k)) :
    ∃ ρ : ℝ, 0 ≤ ρ ∧ ρ < 1 ∧ ∀ k, |(a k : ℝ)| ≤ ρ := by
  rcases isEmpty_or_nonempty κ with he | he
  · exact ⟨0, le_rfl, one_pos, fun k ↦ he.elim k⟩
  · obtain ⟨k, -, hk⟩ := isCompact_univ.exists_isMaxOn univ_nonempty
      (continuous_subtypeVal.comp ha).abs.continuousOn
    exact ⟨|(a k : ℝ)|, abs_nonneg _, h k, fun l ↦ hk (mem_univ l)⟩

/-- Two embeddings of a compact space which agree in the coordinates in `R` and are close to each
other in finitely many coordinates differ by a homeomorphism which preserves the coordinates in `R`
and is close to the identity in the finitely many coordinates. -/
theorem exists_control (F : Finset ℕ) : ∀ {R P : Set ℕ} {i₁ i₂ : κ → Cube}, Continuous i₁ →
    Continuous i₂ → Injective i₁ → Injective i₂ → P.Infinite → Disjoint R P → (∀ j ∈ F, j ∉ R) →
    (∀ j ∈ F, j ∉ P) → (∀ k, ∀ j ∈ R, i₁ k j = i₂ k j) → (∀ k, ∀ j ∈ P, Inner (i₁ k j)) →
    (∀ k, ∀ j ∈ P, Inner (i₂ k j)) → ∀ {δ η : ℝ}, 0 ≤ δ → 0 < η →
    (∀ k, ∀ j ∈ F, |(i₁ k j : ℝ) - i₂ k j| ≤ δ) →
    ∃ g : Cube ≃ₜ Cube, (∀ x, ∀ j ∈ R, g x j = x j) ∧ (∀ k, g (i₁ k) = i₂ k) ∧
      ∀ x, ∀ j ∈ F, |(g x j : ℝ) - x j| ≤ δ + η := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    intro R P i₁ i₂ h₁ h₂ hj₁ hj₂ hP hRP _ _ hR hP₁ hP₂ δ η _ _ _
    obtain ⟨g, hg, hg'⟩ := exists_extension h₁ h₂ hj₁ hj₂ hP hRP hR hP₁ hP₂
    exact ⟨g, hg, hg', fun x j hj ↦ absurd hj (Finset.notMem_empty j)⟩
  | insert j₀ F hj₀F ih =>
    intro R P i₁ i₂ h₁ h₂ hj₁ hj₂ hP hRP hFR hFP hR hP₁ hP₂ δ η hδ hη hFδ
    have hj₀R := hFR j₀ (Finset.mem_insert_self _ _)
    have hj₀P := hFP j₀ (Finset.mem_insert_self _ _)
    have hη' : 0 < η / 4 := by positivity
    -- first the coordinate `j₀` is moved off the boundary
    obtain ⟨c, hc, hcj, hcK⟩ := exists_clear_coordinate hP hj₀P
      ((isCompact_range h₁).union (isCompact_range h₂)) (by
        rintro _ (⟨k, rfl⟩ | ⟨k, rfl⟩) j hj
        · exact hP₁ k j hj
        · exact hP₂ k j hj) hη'
    have hK₁ (k) := hcK _ (.inl (mem_range_self (f := i₁) k))
    have hK₂ (k) := hcK _ (.inr (mem_range_self (f := i₂) k))
    have hcF (x : Cube) (j : ℕ) (hj : j ∈ F) : c x j = x j := hc x j
      (fun h ↦ hj₀F (h ▸ hj)) (hFP j (Finset.mem_insert_of_mem hj))
    have hcR (x : Cube) (j : ℕ) (hj : j ∈ R) : c x j = x j := hc x j
      (fun h ↦ hj₀R (h ▸ hj)) (disjoint_left.1 hRP hj)
    have hc₁ := c.continuous.comp h₁
    have hc₂ := c.continuous.comp h₂
    -- a code for the points in the coordinates in `P`
    have : Infinite P := hP.to_subtype
    let π : ℕ ≃ P := Classical.choice (nonempty_equiv_of_countable (α := ℕ) (β := P))
    let w (k : κ) (j : P) : Seg := halve (i₁ k (π.symm j))
    have hw : Continuous w := continuous_pi fun j ↦
      continuous_halve.comp ((continuous_apply _).comp h₁)
    have hwinj : Injective w := fun k l h ↦ hj₁ (funext fun n ↦ by
      have := halve_injective (congrFun h (π n))
      rwa [π.symm_apply_apply] at this)
    let u (s : κ → Seg) (k : κ) (j : ℕ) : Seg :=
      if h : j ∈ P then w k ⟨j, h⟩ else if j = j₀ then s k else c (i₁ k) j
    have huP (s : κ → Seg) (k : κ) (j : P) : u s k j = w k j := dite_eq_left j.property
    have huj (s : κ → Seg) (k : κ) : u s k j₀ = s k := by
      simp only [u, hj₀P, dite_false, ite_true]
    have hun (s : κ → Seg) (k : κ) {j : ℕ} (h : j ∉ P) (h' : j ≠ j₀) : u s k j = c (i₁ k) j := by
      simp only [u, h, h', dite_false, ite_false]
    have hu {s : κ → Seg} (hs : Continuous s) : Continuous (u s) := continuous_pi fun j ↦ by
      by_cases h : j ∈ P
      · simp only [u, h, dite_true]
        exact (continuous_apply _).comp hw
      · by_cases h' : j = j₀
        · subst h'
          simp only [huj]
          exact hs
        · simp only [u, h, h', dite_false, ite_false]
          exact (continuous_apply j).comp hc₁
    have huinj (s : κ → Seg) : Injective (u s) := fun k l h ↦ hwinj (funext fun j ↦ by
      rw [← huP s, ← huP s, h])
    let s₁ (k : κ) : Seg := c (i₁ k) j₀
    let s₂ (k : κ) : Seg := c (i₂ k) j₀
    have hs₁ : Continuous s₁ := (continuous_apply j₀).comp hc₁
    have hs₂ : Continuous s₂ := (continuous_apply j₀).comp hc₂
    have hR' : Disjoint (insert j₀ R) P := disjoint_insert_left.2 ⟨hj₀P, hRP⟩
    have hF' : ∀ j ∈ F, j ∉ insert j₀ R := by
      rintro j hj (rfl | h)
      · exact hj₀F hj
      · exact hFR j (Finset.mem_insert_of_mem hj) h
    have hFP' : ∀ j ∈ F, j ∉ P := fun j hj ↦ hFP j (Finset.mem_insert_of_mem hj)
    have hFj : ∀ j ∈ F, j ≠ j₀ := fun j hj h ↦ hj₀F (h ▸ hj)
    obtain ⟨g₁, hg₁, hg₁', hg₁F⟩ := ih hc₁ (hu hs₁) (c.injective.comp hj₁) (huinj s₁) hP hR' hF'
      hFP' (by
        rintro k j (rfl | hj)
        · exact (huj s₁ k).symm
        · exact (hun s₁ k (disjoint_left.1 hRP hj) fun h ↦ hj₀R (h ▸ hj)).symm)
      (fun k ↦ (hK₁ k).2) (fun k j hj ↦ huP s₁ k ⟨j, hj⟩ ▸ inner_halve _) le_rfl hη'
      fun k j hj ↦ by
        rw [hun s₁ k (hFP' j hj) (hFj j hj), Function.comp_apply, sub_self, abs_zero]
    obtain ⟨g₂, hg₂, hg₂', hg₂F⟩ := ih (hu hs₂) hc₂ (huinj s₂) (c.injective.comp hj₂) hP hR' hF'
      hFP' (by
        rintro k j (rfl | hj)
        · exact huj s₂ k
        · rw [hun s₂ k (disjoint_left.1 hRP hj) fun h ↦ hj₀R (h ▸ hj), Function.comp_apply,
            hcR _ j hj, hcR _ j hj, hR k j hj])
      (fun k j hj ↦ huP s₂ k ⟨j, hj⟩ ▸ inner_halve _) (fun k ↦ (hK₂ k).2) hδ hη'
      fun k j hj ↦ by
        rw [hun s₂ k (hFP' j hj) (hFj j hj), Function.comp_apply, hcF _ j hj, hcF _ j hj]
        exact hFδ k j (Finset.mem_insert_of_mem hj)
    -- the coordinate `j₀` is moved as a function of the code
    obtain ⟨ρ₁, hρ₁, hρ₁', hr₁⟩ := exists_radius hs₁ fun k ↦ (hK₁ k).1
    obtain ⟨ρ₂, hρ₂, hρ₂', hr₂⟩ := exists_radius hs₂ fun k ↦ (hK₂ k).1
    have hwe : IsClosedEmbedding w := hw.isClosedEmbedding hwinj
    have hsd (k : κ) : |(s₂ k : ℝ) - s₁ k| ≤ δ + η / 2 := by
      have h1 := abs_le.1 (hcj (i₁ k))
      have h2 := abs_le.1 (hcj (i₂ k))
      have h3 := abs_le.1 (hFδ k j₀ (Finset.mem_insert_self _ _))
      exact abs_le.2 ⟨by linarith [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2],
        by linarith [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2]⟩
    let ρ := max ρ₁ ρ₂
    have hρ : ρ < 1 := max_lt hρ₁' hρ₂'
    obtain ⟨α, hα, hαρ, hαw⟩ := exists_bounded hwe (continuous_subtypeVal.comp hs₁)
      (hρ₁.trans (le_max_left _ ρ₂)) fun k ↦ (hr₁ k).trans (le_max_left _ ρ₂)
    obtain ⟨d, hd, hdδ, hdw⟩ := exists_bounded hwe
      ((continuous_subtypeVal.comp hs₂).sub (continuous_subtypeVal.comp hs₁))
      (by positivity : 0 ≤ δ + η / 2) hsd
    let α' (t : P → Seg) : ℝ := max (-ρ) (min ρ (α t + d t))
    have hα' : Continuous α' := continuous_const.max (continuous_const.min (hα.add hd))
    have hα'ρ (t) : |α' t| ≤ ρ := by
      have h0 : 0 ≤ ρ := hρ₁.trans (le_max_left _ _)
      exact abs_le.2 ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩
    have hα'w (k) : α' (w k) = s₂ k := by
      have h1 : α (w k) + d (w k) = s₂ k := by
        rw [hαw, hdw]
        exact add_sub_cancel _ _
      have h2 := abs_le.1 ((hr₂ k).trans (le_max_right ρ₁ _))
      simp only [α']
      rw [h1, min_eq_right h2.2, max_eq_right h2.1]
    have hα'α (t) : |α' t - α t| ≤ δ + η / 2 := by
      have h1 := abs_le.1 (hαρ t)
      have h2 : α t = max (-ρ) (min ρ (α t)) := by rw [min_eq_right h1.2, max_eq_right h1.1]
      calc |α' t - α t| = |max (-ρ) (min ρ (α t + d t)) - max (-ρ) (min ρ (α t))| := by
            rw [← h2]
        _ ≤ |min ρ (α t + d t) - min ρ (α t)| := by
            refine (abs_max_sub_max_le_max _ _ _ _).trans (max_le ?_ le_rfl)
            rw [sub_self, abs_zero]
            exact abs_nonneg _
        _ ≤ |α t + d t - α t| := by
            refine (abs_min_sub_min_le_max _ _ _ _).trans (max_le ?_ le_rfl)
            rw [sub_self, abs_zero]
            exact abs_nonneg _
        _ ≤ δ + η / 2 := by
            rw [add_sub_cancel_left]
            exact hdδ t
    let rs (x : Cube) (j : P) : Seg := x j
    have hrs : Continuous rs := continuous_pi fun j ↦ continuous_apply _
    have hrsu (x : Cube) (s : Seg) : rs (update x j₀ s) = rs x := funext fun j ↦
      update_of_ne (fun h : (j : ℕ) = j₀ ↦ hj₀P (h ▸ j.property)) _ _
    have hrsw (s) (k) : rs (u s k) = w k := funext fun j ↦ huP s k j
    obtain ⟨m, hm, hmj, hmα⟩ := exists_slide (j := j₀) (hα.comp hrs) (hα'.comp hrs)
      (fun x ↦ (hαρ _).trans_lt hρ) (fun x ↦ (hα'ρ _).trans_lt hρ)
      (fun x s ↦ congrArg α (hrsu x s)) (fun x s ↦ congrArg α' (hrsu x s)) fun x ↦ hα'α _
    have hmu (k) : m (u s₁ k) = u s₂ k := by
      funext j
      by_cases h : j = j₀
      · subst h
        refine Subtype.ext ((hmα _ ?_).trans ?_)
        · rw [huj, Function.comp_apply, hrsw, hαw]
          rfl
        · rw [huj, Function.comp_apply, hrsw, hα'w]
      · rw [hm _ j h]
        by_cases h' : j ∈ P
        · exact (huP s₁ k ⟨j, h'⟩).trans (huP s₂ k ⟨j, h'⟩).symm
        · rw [hun s₁ k h' h, hun s₂ k h' h]
    refine ⟨c.trans (g₁.trans (m.trans (g₂.trans c.symm))), fun x j hj ↦ ?_, fun k ↦ ?_,
      fun x j hj ↦ ?_⟩
    · change c.symm (g₂ (m (g₁ (c x)))) j = x j
      have hjj : j ≠ j₀ := fun h ↦ hj₀R (h ▸ hj)
      rw [← hcR (c.symm _) j hj, c.apply_symm_apply, hg₂ _ j (.inr hj), hm _ j hjj,
        hg₁ _ j (.inr hj), hcR _ j hj]
    · change c.symm (g₂ (m (g₁ (c (i₁ k))))) = i₂ k
      rw [show g₁ (c (i₁ k)) = u s₁ k from hg₁' k, hmu, show g₂ (u s₂ k) = c (i₂ k) from hg₂' k,
        c.symm_apply_apply]
    · change |((c.symm (g₂ (m (g₁ (c x)))) j : Seg) : ℝ) - x j| ≤ δ + η
      set y := g₂ (m (g₁ (c x))) with hy
      rcases Finset.mem_insert.1 hj with rfl | hj
      · have h1 := abs_le.1 (hcj (c.symm y))
        rw [c.apply_symm_apply, hy, hg₂ _ _ (mem_insert _ _), ← hy] at h1
        have h2 := abs_le.1 (hmj (g₁ (c x)))
        rw [hg₁ _ _ (mem_insert _ _)] at h2
        have h3 := abs_le.1 (hcj x)
        exact abs_le.2 ⟨by linarith [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2],
          by linarith [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2]⟩
      · rw [← hcF (c.symm y) j hj, c.apply_symm_apply, hy]
        have h1 := abs_le.1 (hg₂F (m (g₁ (c x))) j hj)
        rw [hm _ j (hFj j hj)] at h1
        have h2 := abs_le.1 (hg₁F (c x) j hj)
        rw [hcF x j hj] at h2
        exact abs_le.2 ⟨by linarith [h1.1, h1.2, h2.1, h2.2],
          by linarith [h1.1, h1.2, h2.1, h2.2]⟩

end TopologyByExample.OpenProblems.Resolved.CubeMatch

end
