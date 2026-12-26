/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubePush
import TopologyByExample.OpenProblems.Resolved.CubeBlock
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.Metrizable.Basic

/-!
# Extending homeomorphisms between compact sets in the Hilbert cube

Let `i₁` and `i₂` be two embeddings of a compact space into the Hilbert cube, let `R` be a set of
coordinates in which they agree, and let `P` be an infinite set of other coordinates which are never
end points for `i₁` and `i₂`. Then there is a homeomorphism `g` of the Hilbert cube which does not
change the coordinates in `R` and satisfies `g ∘ i₁ = i₂`. This is a special case of the
unknotting theorem of R. D. Anderson for `Z`-sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CubeMatch

/-- One coordinate of the first cube is grouped with infinitely many of the second. -/
private def group : Cube × Cube ≃ₜ (ℕ → Seg × Cube) where
  toFun x j := (x.1 j, fun k ↦ x.2 (Nat.pair j k))
  invFun q := (fun j ↦ (q j).1, fun n ↦ (q n.unpair.1).2 n.unpair.2)
  left_inv x := by simp only [Nat.pair_unpair]
  right_inv q := by simp only [Nat.unpair_pair]
  continuous_toFun := continuous_pi fun j ↦ ((continuous_apply j).comp continuous_fst).prodMk
    (continuous_pi fun k ↦ (continuous_apply _).comp continuous_snd)
  continuous_invFun := (continuous_pi fun j ↦ continuous_fst.comp (continuous_apply j)).prodMk
    (continuous_pi fun n ↦ (continuous_apply _).comp (continuous_snd.comp (continuous_apply _)))

private theorem exists_flat (M : ℕ → ℝ) : ∃ Θ : Cube × Cube ≃ₜ Cube × Cube,
    ∀ (p : Cube × Cube) (r : ℕ → ℝ), (∀ k, |r k| ≤ M k) → (∀ k, p.2 k = add (r k) mid) →
      ((Θ p).1 = fun _ ↦ mid) ∧ ∀ k, Inner ((Θ p).2 k) := by
  choose Ψ hΨ using fun j ↦ exists_block fun k ↦ M (Nat.pair j k)
  refine ⟨group.trans ((Homeomorph.piCongrRight Ψ).trans group.symm), fun p r hr hp ↦ ?_⟩
  have h (j : ℕ) := hΨ j (group p j) (fun k ↦ r (Nat.pair j k)) (fun k ↦ hr _) fun k ↦ hp _
  exact ⟨funext fun j ↦ (h j).1, fun n ↦ (h _).2 _⟩

variable {A κ : Type*} [TopologicalSpace A] [TopologicalSpace κ]

private noncomputable def shear (U : A × Cube → ℕ → ℝ) (hU : Continuous U) :
    A × (Cube × Cube) ≃ₜ A × (Cube × Cube) where
  toFun w := (w.1, (fun n ↦ add (U (w.1, w.2.2) n) (w.2.1 n), w.2.2))
  invFun w := (w.1, (fun n ↦ add (-U (w.1, w.2.2) n) (w.2.1 n), w.2.2))
  left_inv w := by simp only [add_add, neg_add_cancel, add_zero]
  right_inv w := by simp only [add_add, add_neg_cancel, add_zero]
  continuous_toFun := by
    have h1 : Continuous fun w : A × (Cube × Cube) ↦ U (w.1, w.2.2) := hU.comp
      (continuous_fst.prodMk (continuous_snd.comp continuous_snd))
    exact continuous_fst.prodMk ((continuous_pi fun n ↦ continuous_add.comp
      (((continuous_apply n).comp h1).prodMk ((continuous_apply n).comp
        (continuous_fst.comp continuous_snd)))).prodMk (continuous_snd.comp continuous_snd))
  continuous_invFun := by
    have h1 : Continuous fun w : A × (Cube × Cube) ↦ U (w.1, w.2.2) := hU.comp
      (continuous_fst.prodMk (continuous_snd.comp continuous_snd))
    exact continuous_fst.prodMk ((continuous_pi fun n ↦ continuous_add.comp
      (((continuous_apply n).comp h1).neg.prodMk ((continuous_apply n).comp
        (continuous_fst.comp continuous_snd)))).prodMk (continuous_snd.comp continuous_snd))

private theorem exists_shift [CompactSpace A] [T2Space A] [CompactSpace κ] {a : κ → A}
    (ha : Continuous a) {e e' : κ → Cube} (he : Continuous e) (he' : Continuous e')
    (hinj : Function.Injective fun k ↦ (a k, e k)) (h : ∀ k n, Inner (e' k n)) :
    ∃ U : A × Cube → ℕ → ℝ, Continuous U ∧ ∀ k n, U (a k, e k) n = val (e' k n) := by
  have hemb : IsClosedEmbedding fun k ↦ (a k, e k) := (ha.prodMk he).isClosedEmbedding hinj
  have h1 (n : ℕ) : ∃ u : C(A × Cube, ℝ), ∀ k, u (a k, e k) = val (e' k n) := by
    obtain ⟨g, hg⟩ := ContinuousMap.exists_extension hemb
      ⟨fun k ↦ val (e' k n), continuous_val ((continuous_apply n).comp he') fun k ↦ h k n⟩
    exact ⟨g, fun k ↦ DFunLike.congr_fun hg k⟩
  choose u hu using h1
  exact ⟨fun w n ↦ u n w, continuous_pi fun n ↦ (u n).continuous, fun k n ↦ hu n k⟩

private theorem exists_extension_prod [CompactSpace A] [T2Space A] [CompactSpace κ]
    {i₁ i₂ : κ → A × (Cube × Cube)} (h₁ : Continuous i₁) (h₂ : Continuous i₂)
    (hj₁ : Function.Injective i₁) (hj₂ : Function.Injective i₂) (h : ∀ k, (i₁ k).1 = (i₂ k).1)
    (hi₁ : ∀ k n, Inner ((i₁ k).2.2 n)) (hi₂ : ∀ k n, Inner ((i₂ k).2.2 n)) :
    ∃ g : A × (Cube × Cube) ≃ₜ A × (Cube × Cube), (∀ w, (g w).1 = w.1) ∧ ∀ k, g (i₁ k) = i₂ k := by
  have hb {i : κ → A × (Cube × Cube)} (hi : Continuous i) (hin : ∀ k n, Inner ((i k).2.2 n)) :
      ∃ M : ℕ → ℝ, ∀ k, ∃ r : ℕ → ℝ, (∀ n, |r n| ≤ M n) ∧ ∀ n, (i k).2.2 n = add (r n) mid := by
    choose M hM using fun n ↦ exists_bound isCompact_univ (y := fun k ↦ (i k).2.2 n)
      ((continuous_apply n).comp (continuous_snd.comp (continuous_snd.comp hi)))
      fun k _ ↦ hin k n
    refine ⟨M, fun k ↦ ?_⟩
    choose r hr hr' using fun n ↦ hM n k trivial
    exact ⟨r, hr, hr'⟩
  obtain ⟨M₁, hM₁⟩ := hb h₁ hi₁
  obtain ⟨M₂, hM₂⟩ := hb h₂ hi₂
  obtain ⟨T, hT⟩ := exists_flat fun n ↦ max (M₁ n) (M₂ n)
  let Θ : A × (Cube × Cube) ≃ₜ A × (Cube × Cube) := (Homeomorph.refl A).prodCongr T
  have hΘ (w) : (Θ w).1 = w.1 := rfl
  let a (k : κ) : A := (i₁ k).1
  let e₁ (k : κ) : Cube := (Θ (i₁ k)).2.2
  let e₂ (k : κ) : Cube := (Θ (i₂ k)).2.2
  have ha : Continuous a := continuous_fst.comp h₁
  have he₁ : Continuous e₁ := continuous_snd.comp (continuous_snd.comp (Θ.continuous.comp h₁))
  have he₂ : Continuous e₂ := continuous_snd.comp (continuous_snd.comp (Θ.continuous.comp h₂))
  have H₁ (k) : Θ (i₁ k) = (a k, (fun _ ↦ mid, e₁ k)) ∧ ∀ n, Inner (e₁ k n) := by
    obtain ⟨r, hr, hr'⟩ := hM₁ k
    obtain ⟨h1, h2⟩ := hT (i₁ k).2 r (fun n ↦ (hr n).trans (le_max_left _ _)) hr'
    exact ⟨Prod.ext rfl (Prod.ext h1 rfl), h2⟩
  have H₂ (k) : Θ (i₂ k) = (a k, (fun _ ↦ mid, e₂ k)) ∧ ∀ n, Inner (e₂ k n) := by
    obtain ⟨r, hr, hr'⟩ := hM₂ k
    obtain ⟨h1, h2⟩ := hT (i₂ k).2 r (fun n ↦ (hr n).trans (le_max_right _ _)) hr'
    exact ⟨Prod.ext (h k).symm (Prod.ext h1 rfl), h2⟩
  obtain ⟨U, hU, hUi⟩ := exists_shift ha he₁ he₂ (fun k l hkl ↦ hj₁ (Θ.injective (by
    have h1 : a k = a l := (Prod.ext_iff.1 hkl).1
    have h2 : e₁ k = e₁ l := (Prod.ext_iff.1 hkl).2
    rw [(H₁ k).1, (H₁ l).1, h1, h2]))) fun k ↦ (H₂ k).2
  obtain ⟨V, hV, hVi⟩ := exists_shift ha he₂ he₁ (fun k l hkl ↦ hj₂ (Θ.injective (by
    have h1 : a k = a l := (Prod.ext_iff.1 hkl).1
    have h2 : e₂ k = e₂ l := (Prod.ext_iff.1 hkl).2
    rw [(H₂ k).1, (H₂ l).1, h1, h2]))) fun k ↦ (H₁ k).2
  let σ : A × (Cube × Cube) ≃ₜ A × (Cube × Cube) :=
    (Homeomorph.refl A).prodCongr (Homeomorph.prodComm _ _)
  refine ⟨Θ.trans <| (shear U hU).trans <| σ.trans <| (shear V hV).symm.trans Θ.symm,
    fun w ↦ rfl, fun k ↦ ?_⟩
  change Θ.symm ((shear V hV).symm (σ (shear U hU (Θ (i₁ k))))) = i₂ k
  refine Θ.injective ?_
  rw [Θ.apply_symm_apply, (H₁ k).1, (H₂ k).1]
  have h1 : (fun n ↦ add (U (a k, e₁ k) n) mid) = e₂ k := funext fun n ↦ by
    rw [hUi, add_val ((H₂ k).2 n)]
  change (a k, ((fun n ↦ add (-V (a k, fun n ↦ add (U (a k, e₁ k) n) mid) n) (e₁ k n)),
    fun n ↦ add (U (a k, e₁ k) n) mid)) = _
  rw [h1]
  refine Prod.ext rfl (Prod.ext (funext fun n ↦ ?_) rfl)
  change add (-V (a k, e₂ k) n) (e₁ k n) = mid
  rw [hVi]
  nth_rewrite 2 [← add_val ((H₁ k).2 n)]
  rw [add_add, neg_add_cancel, add_zero]

/-- An infinite set of natural numbers contains an infinite set with infinite complement in it. -/
theorem exists_half {P : Set ℕ} (hP : P.Infinite) :
    ∃ P' ⊆ P, P'.Infinite ∧ (P \ P').Infinite := by
  let f := hP.natEmbedding
  have hf : Function.Injective fun n ↦ (f n : ℕ) := Subtype.val_injective.comp f.injective
  refine ⟨range fun n ↦ (f (2 * n) : ℕ), ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (f _).property
  · exact infinite_range_of_injective fun a b h ↦ by have := hf h; omega
  · refine (infinite_range_of_injective (f := fun n ↦ (f (2 * n + 1) : ℕ)) fun a b h ↦ by
      have := hf h
      omega).mono ?_
    rintro _ ⟨n, rfl⟩
    refine ⟨(f _).property, ?_⟩
    rintro ⟨m, hm⟩
    have := hf hm
    omega

/-- Splitting the cube with respect to three sets of coordinates. -/
private theorem exists_coordinates {R P : Set ℕ} (hP : P.Infinite) (hRP : Disjoint R P) :
    ∃ Θ : Cube ≃ₜ (R → Seg) × (Cube × Cube), (∀ x, ∀ j : R, (Θ x).1 j = x j) ∧
      ∀ n, ∃ j ∈ P, ∀ x, (Θ x).2.2 n = x j := by
  obtain ⟨P', hP', hinf, hinf'⟩ := exists_half hP
  let B : Set ℕ := (R ∪ P')ᶜ
  have hB : B.Infinite := by
    refine hinf'.mono ?_
    rintro j ⟨h1, h2⟩ (h | h)
    · exact disjoint_left.1 hRP h h1
    · exact h2 h
  have : Infinite P' := hinf.to_subtype
  have : Infinite B := hB.to_subtype
  let β : ℕ ≃ B := Classical.choice (nonempty_equiv_of_countable (α := ℕ) (β := B))
  let π : ℕ ≃ P' := Classical.choice (nonempty_equiv_of_countable (α := ℕ) (β := P'))
  let φ : R ⊕ (ℕ ⊕ ℕ) → ℕ := Sum.elim (fun j ↦ j) (Sum.elim (fun n ↦ β n) fun n ↦ π n)
  have hRP' {j : ℕ} (h : j ∈ R) (h' : j ∈ P') : False := disjoint_left.1 hRP h (hP' h')
  have hφ : Function.Bijective φ := by
    constructor
    · rintro (j | n | n) (j' | n' | n') h
      · exact congrArg Sum.inl (Subtype.ext h)
      · exact ((β n').property (.inl (by rw [← show (j : ℕ) = β n' from h]; exact j.property))).elim
      · exact (hRP' j.property (by rw [show (j : ℕ) = π n' from h]; exact (π n').property)).elim
      · exact ((β n).property (.inl (by rw [show (β n : ℕ) = j' from h]; exact j'.property))).elim
      · exact congrArg (Sum.inr ∘ Sum.inl) (β.injective (Subtype.ext h))
      · exact ((β n).property (.inr 
          (by rw [show (β n : ℕ) = π n' from h]; exact (π n').property))).elim
      · exact (hRP' j'.property (by rw [← show (π n : ℕ) = j' from h]; exact (π n).property)).elim
      · exact ((β n').property (.inr 
          (by rw [← show (π n : ℕ) = β n' from h]; exact (π n).property))).elim
      · exact congrArg (Sum.inr ∘ Sum.inr) (π.injective (Subtype.ext h))
    · intro j
      by_cases h1 : j ∈ R
      · exact ⟨.inl ⟨j, h1⟩, rfl⟩
      · by_cases h2 : j ∈ P'
        · exact ⟨.inr (.inr (π.symm ⟨j, h2⟩)), congrArg Subtype.val (π.apply_symm_apply ⟨j, h2⟩)⟩
        · exact ⟨.inr (.inl (β.symm ⟨j, fun h ↦ h.elim h1 h2⟩)),
            congrArg Subtype.val (β.apply_symm_apply ⟨j, fun h ↦ h.elim h1 h2⟩)⟩
  let e : R ⊕ (ℕ ⊕ ℕ) ≃ ℕ := .ofBijective φ hφ
  refine ⟨{
    toFun := fun x ↦ (fun j ↦ x (e (.inl j)), (fun n ↦ x (e (.inr (.inl n))),
      fun n ↦ x (e (.inr (.inr n)))))
    invFun := fun p j ↦ Sum.elim p.1 (Sum.elim p.2.1 p.2.2) (e.symm j)
    left_inv := fun x ↦ funext fun j ↦ ?_
    right_inv := fun p ↦ by simp only [Equiv.symm_apply_apply, Sum.elim_inl, Sum.elim_inr]
    continuous_toFun := (continuous_pi fun _ ↦ continuous_apply _).prodMk
      ((continuous_pi fun _ ↦ continuous_apply _).prodMk (continuous_pi fun _ ↦ continuous_apply _))
    continuous_invFun := continuous_pi fun j ↦ ?_ }, fun x j ↦ rfl, fun n ↦
      ⟨π n, hP' (π n).property, fun x ↦ rfl⟩⟩
  · obtain ⟨m, rfl⟩ := e.surjective j
    simp only [Equiv.symm_apply_apply]
    rcases m with j | n | n <;> rfl
  · rcases e.symm j with j | n | n
    · exact (continuous_apply j).comp continuous_fst
    · exact (continuous_apply n).comp (continuous_fst.comp continuous_snd)
    · exact (continuous_apply n).comp (continuous_snd.comp continuous_snd)

/-- Two embeddings of a compact space which agree in the coordinates in `R` and have no end points
in infinitely many other coordinates differ by a homeomorphism which preserves the coordinates
in `R`. -/
theorem exists_extension [CompactSpace κ] {i₁ i₂ : κ → Cube} (h₁ : Continuous i₁)
    (h₂ : Continuous i₂) (hj₁ : Function.Injective i₁) (hj₂ : Function.Injective i₂) {R P : Set ℕ}
    (hP : P.Infinite) (hRP : Disjoint R P) (hR : ∀ k, ∀ j ∈ R, i₁ k j = i₂ k j)
    (hP₁ : ∀ k, ∀ j ∈ P, Inner (i₁ k j)) (hP₂ : ∀ k, ∀ j ∈ P, Inner (i₂ k j)) :
    ∃ g : Cube ≃ₜ Cube, (∀ x, ∀ j ∈ R, g x j = x j) ∧ ∀ k, g (i₁ k) = i₂ k := by
  obtain ⟨Θ, h1, h2⟩ := exists_coordinates hP hRP
  obtain ⟨g, hg, hg'⟩ := exists_extension_prod (Θ.continuous.comp h₁) (Θ.continuous.comp h₂)
    (Θ.injective.comp hj₁) (Θ.injective.comp hj₂)
    (fun k ↦ funext fun j ↦ (h1 _ j).trans ((hR k j j.property).trans (h1 _ j).symm))
    (fun k n ↦ by
      obtain ⟨j, hj, h⟩ := h2 n
      rw [Function.comp_apply, h]
      exact hP₁ k j hj)
    (fun k n ↦ by
      obtain ⟨j, hj, h⟩ := h2 n
      rw [Function.comp_apply, h]
      exact hP₂ k j hj)
  refine ⟨Θ.trans (g.trans Θ.symm), fun x j hj ↦ ?_, fun k ↦ ?_⟩
  · have h3 := h1 (Θ.symm (g (Θ x))) ⟨j, hj⟩
    rw [Θ.apply_symm_apply, hg, h1] at h3
    exact h3.symm
  · exact (congrArg Θ.symm (hg' k)).trans (Θ.symm_apply_apply _)

end TopologyByExample.OpenProblems.Resolved.CubeMatch

end
