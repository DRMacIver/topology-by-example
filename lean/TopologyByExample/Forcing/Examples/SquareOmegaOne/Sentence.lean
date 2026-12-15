/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AxiomConsistency
public import TopologyByExample.Forcing.Examples.HigherSouslinGCH

/-!
# A closure-free square principle on `ω₂` inside a transitive model: predicate and sentence

`SquareOmegaOneIn M` says that, inside the transitive model `M`, there is a sequence
`C : ω₂ → 𝒫(ω₂)` such that for every `β ∈ ω₂`

* `C β ⊆ β`;
* `C β` is cofinal in `β`, in the sense that every `ξ ∈ β` lies below some element of `C β`;
* every proper initial segment `C β ∩ c` with `c ∈ C β` is countable;
* `C μ = C β ∩ μ` for every accumulation point `μ ∈ β` of `C β`.

This is a closure-free variant of Jensen's `□_{ω₁}`: the sets `C β` are not required to be closed,
nor to be defined only at limit ordinals. The file defines the single-ordinal clause
`SqClause M C β`, the principle `SquareOmegaOneIn M`, a closed first-order sentence
`squareOmegaOneSentence`, and proves that the sentence holds in a transitive model exactly when
the principle holds in it. The clause formula `sqClauseF` is also used to prove that the
conditions of the forcing in `Forcing/Examples/SquareOmegaOne/Poset.lean` are definable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Predicate

/-- `μ` is an accumulation point of `x`: every `ν ∈ μ` lies below an element of `x` below `μ`.
The empty set is vacuously an accumulation point of every `x`. -/
def IsAccIn (x μ : ZFSet.{u}) : Prop :=
  ∀ ν ∈ μ, ∃ c ∈ x, ν ∈ c ∧ c ∈ μ

/-- The clause of the closure-free square principle at the ordinal `β`, for the function `C`:
`C β ⊆ β`, `C β` is cofinal in `β`, the proper initial segments of `C β` are countable in `M`,
and `C μ = C β ∩ μ` at every accumulation point `μ ∈ β` of `C β`. -/
def SqClause (M : Set ZFSet.{u}) (C β : ZFSet.{u}) : Prop :=
  apply C β ⊆ β ∧
  (∀ ξ ∈ β, ∃ c ∈ apply C β, ξ ⊆ c) ∧
  (∀ c ∈ apply C β, IsCountableIn M (apply C β ∩ c)) ∧
  (∀ μ ∈ β, IsAccIn (apply C β) μ → apply C μ = apply C β ∩ μ)

/-- The clause at `β` depends only on the values of `C` at `β` and below. -/
theorem sqClause_congr {M : Set ZFSet.{u}} {C D β : ZFSet.{u}}
    (h : ∀ μ ∈ zfSucc β, apply C μ = apply D μ) : SqClause M C β ↔ SqClause M D β := by
  have hβ : apply C β = apply D β := h β (mem_zfSucc_self β)
  have hμ : ∀ μ ∈ β, apply C μ = apply D μ := fun μ hμ => h μ (mem_zfSucc.mpr (Or.inr hμ))
  unfold SqClause
  rw [hβ]
  refine and_congr Iff.rfl (and_congr Iff.rfl (and_congr Iff.rfl ?_))
  refine forall_congr' fun μ => imp_congr_right fun hμβ => imp_congr_right fun _ => ?_
  rw [hμ μ hμβ]

/-- The closure-free square principle on `ω₂^M`, inside `M`. -/
def SquareOmegaOneIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ C ∈ M, ZFSet.IsFunc (aleph2In M) (TransitiveModel.powersetIn M (aleph2In M)) C ∧
    ∀ β ∈ aleph2In M, SqClause M C β

end Predicate

section Formula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The formula `sqClauseF w c b`: with `v_w = ω`, `SqClause M v_c v_b`. -/
def ZFFormula.sqClauseF (w c b : ℕ) : ZFFormula :=
  .ex <|
    .and (isApplyF (c + 1) (b + 1) 0) <|
    .and (subset 0 (b + 1)) <|
    .and (ball (b + 1) (bex 1 (subset 1 0))) <|
    .and (ball 0 (.ex (.and
      (all ((ZFFormula.mem 0 1).iff ((ZFFormula.mem 0 3).and (ZFFormula.mem 0 2))))
      (hasInjectionF 0 (w + 3))))) <|
    ball (b + 1)
      ((ball 0 (bex 2 ((ZFFormula.mem 1 0).and (ZFFormula.mem 0 2)))).imp
        (.ex (.and (isApplyF (c + 3) 1 0)
          (all ((ZFFormula.mem 0 1).iff ((ZFFormula.mem 0 3).and (ZFFormula.mem 0 2)))))))

/-- Inside a transitive class, `y = a ∩ b` can be tested by quantifying over the class. -/
theorem eq_inter_iff_forall {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {y a b : ZFSet.{u}} (hy : y ∈ M) (ha : a ∈ M) :
    (∀ z ∈ M, z ∈ y ↔ z ∈ a ∧ z ∈ b) ↔ y = a ∩ b := by
  constructor
  · intro h
    ext z
    rw [ZFSet.mem_inter]
    by_cases hz : z ∈ M
    · exact h z hz
    · exact ⟨fun hzy => (hz (hM hy hzy)).elim, fun hzab => (hz (hM ha hzab.1)).elim⟩
  · rintro rfl z _
    rw [ZFSet.mem_inter]

theorem realize_sqClauseF {w c b : ℕ} {ρ : ℕ → ZFSet.{u}} (hw : ρ w = ZFSet.omega)
    (hc : ρ c ∈ M) (hb : ρ b ∈ M) :
    Realize M (sqClauseF w c b) ρ ↔ SqClause M (ρ c) (ρ b) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hwM : ρ w ∈ M := hw ▸ hW
  have hxM : apply (ρ c) (ρ b) ∈ M := apply_mem hc hb
  rw [sqClauseF, realize_ex]
  constructor
  · rintro ⟨x, hxM', hApp, hSub, hCof, hCnt, hAcc⟩
    have hx : x = apply (ρ c) (ρ b) := by
      have := (realize_isApplyF (f := c + 1) (x := b + 1) (w := 0) (ρ := envCons x ρ)
        (by simpa using hc) (by simpa using hxM')).mp hApp
      simpa using this
    subst hx
    refine ⟨?_, ?_, ?_, ?_⟩
    · exact (realize_subset hT (i := 0) (j := b + 1) (ρ := envCons (apply (ρ c) (ρ b)) ρ)
        hxM').mp hSub
    · intro ξ hξ
      have h1 := (realize_ball_of_transitive hT (k := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hb)).mp hCof ξ hξ
      rw [realize_bex_of_transitive hT (k := 1) (by simpa using hxM')] at h1
      obtain ⟨c', hc', h2⟩ := h1
      refine ⟨c', by simpa using hc', ?_⟩
      have := (realize_subset hT (i := 1) (j := 0)
        (ρ := envCons c' (envCons ξ (envCons (apply (ρ c) (ρ b)) ρ)))
        (by simpa using hT hb hξ)).mp h2
      simpa using this
    · intro c' hc'
      have h1 := (realize_ball_of_transitive hT (k := 0)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hxM')).mp hCnt c' hc'
      rw [realize_ex] at h1
      obtain ⟨y, hyM, h2, h3⟩ := h1
      have hc'M : c' ∈ M := hT hxM hc'
      have hy : y = apply (ρ c) (ρ b) ∩ c' := by
        rw [realize_all] at h2
        refine (eq_inter_iff_forall hT hyM hxM).mp fun z hz => ?_
        have := h2 z hz
        rw [realize_iff] at this
        simpa using this
      subst hy
      have := (realize_hasInjectionF hT (a := 0) (b := w + 3)
        (ρ := envCons (apply (ρ c) (ρ b) ∩ c')
          (envCons c' (envCons (apply (ρ c) (ρ b)) ρ))) hyM (by simpa using hwM)).mp h3
      unfold IsCountableIn
      simpa [hw] using this
    · intro μ hμ hμacc
      have h1 := (realize_ball_of_transitive hT (k := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hb)).mp hAcc μ hμ
      rw [realize_imp] at h1
      have hμM : μ ∈ M := hT hb hμ
      have hacc : Realize M (ball 0 (bex 2 ((ZFFormula.mem 1 0).and (ZFFormula.mem 0 2))))
          (envCons μ (envCons (apply (ρ c) (ρ b)) ρ)) := by
        rw [realize_ball_of_transitive hT (k := 0) (by simpa using hμM)]
        intro ν hν
        rw [realize_bex_of_transitive hT (k := 2) (by simpa using hxM')]
        obtain ⟨c', hc', hνc', hc'μ⟩ := hμacc ν hν
        exact ⟨c', by simpa using hc', by simpa using ⟨hνc', hc'μ⟩⟩
      obtain ⟨y, hyM, h2, h3⟩ := (realize_ex _ _ _).mp (h1 hacc)
      have hy : y = apply (ρ c) μ := by
        have := (realize_isApplyF (f := c + 3) (x := 1) (w := 0)
          (ρ := envCons y (envCons μ (envCons (apply (ρ c) (ρ b)) ρ)))
          (by simpa using hc) (by simpa using hyM)).mp h2
        simpa using this
      subst hy
      rw [realize_all] at h3
      refine (eq_inter_iff_forall hT hyM hxM).mp fun z hz => ?_
      have := h3 z hz
      rw [realize_iff] at this
      simpa using this
  · rintro ⟨hSub, hCof, hCnt, hAcc⟩
    refine ⟨apply (ρ c) (ρ b), hxM, ?_, ?_, ?_, ?_, ?_⟩
    · have := (realize_isApplyF (f := c + 1) (x := b + 1) (w := 0)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hc) (by simpa using hxM)).mpr
        (by simp)
      exact this
    · exact (realize_subset hT (i := 0) (j := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) hxM).mpr hSub
    · rw [realize_ball_of_transitive hT (k := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hb)]
      intro ξ hξ
      rw [realize_bex_of_transitive hT (k := 1) (by simpa using hxM)]
      obtain ⟨c', hc', h⟩ := hCof ξ hξ
      refine ⟨c', by simpa using hc', ?_⟩
      exact (realize_subset hT (i := 1) (j := 0)
        (ρ := envCons c' (envCons ξ (envCons (apply (ρ c) (ρ b)) ρ)))
        (by simpa using hT hb hξ)).mpr (by simpa using h)
    · rw [realize_ball_of_transitive hT (k := 0)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hxM)]
      intro c' hc'
      have hc'M : c' ∈ M := hT hxM hc'
      have hyM : apply (ρ c) (ρ b) ∩ c' ∈ M := TransitiveModel.inter_mem hxM hc'M
      rw [realize_ex]
      refine ⟨_, hyM, ?_, ?_⟩
      · rw [realize_all]
        intro z hz
        rw [realize_iff]
        simp
      · refine (realize_hasInjectionF hT (a := 0) (b := w + 3)
          (ρ := envCons (apply (ρ c) (ρ b) ∩ c')
            (envCons c' (envCons (apply (ρ c) (ρ b)) ρ))) hyM (by simpa using hwM)).mpr ?_
        have := hCnt c' hc'
        unfold IsCountableIn at this
        simpa [hw] using this
    · rw [realize_ball_of_transitive hT (k := b + 1)
        (ρ := envCons (apply (ρ c) (ρ b)) ρ) (by simpa using hb)]
      intro μ hμ
      have hμM : μ ∈ M := hT hb hμ
      rw [realize_imp]
      intro hμacc
      have hacc : IsAccIn (apply (ρ c) (ρ b)) μ := by
        rw [realize_ball_of_transitive hT (k := 0) (by simpa using hμM)] at hμacc
        intro ν hν
        have := hμacc ν hν
        rw [realize_bex_of_transitive hT (k := 2) (by simpa using hxM)] at this
        obtain ⟨c', hc', h⟩ := this
        exact ⟨c', by simpa using hc', by simpa using h⟩
      have hyM : apply (ρ c) μ ∈ M := apply_mem hc hμM
      rw [realize_ex]
      refine ⟨apply (ρ c) μ, hyM, ?_, ?_⟩
      · exact (realize_isApplyF (f := c + 3) (x := 1) (w := 0)
          (ρ := envCons (apply (ρ c) μ) (envCons μ (envCons (apply (ρ c) (ρ b)) ρ)))
          (by simpa using hc) (by simpa using hyM)).mpr (by simp)
      · rw [realize_all]
        intro z hz
        rw [realize_iff]
        have := (eq_inter_iff_forall hT hyM hxM).mpr (hAcc μ hμ hacc) z hz
        simpa using this

/-- Closed sentence for `SquareOmegaOneIn`: there are `ω`, `ω₁`, `ω₂`, `𝒫(ω₂)` and a function
`C : ω₂ → 𝒫(ω₂)` satisfying the clause at every `β ∈ ω₂`. -/
def squareOmegaOneSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isCardSuccF 1 0)
        (.ex (.and (isPowersetF 1 0)
          (.ex (.and (isFunc 2 1 0) (ball 2 (sqClauseF 5 1 0)))))))))))

theorem isSentence_squareOmegaOneSentence : squareOmegaOneSentence.IsSentence := rfl

theorem satisfies_squareOmegaOneSentence_iff :
    Satisfies M squareOmegaOneSentence ↔ SquareOmegaOneIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP2 := TransitiveModel.powersetIn_mem (aleph2In_mem (M := M))
  unfold Satisfies squareOmegaOneSentence SquareOmegaOneIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, w2, hw2M, hW2, P, hPM, hP, C, hCM, hF, hAll⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isCardSuccF_aleph1 rfl hw2M] at hW2
    simp only [envCons_zero] at hW2; subst hW2
    rw [realize_isPowersetF (by simpa using hw2M) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isFunc hT (by simpa using hw2M) (by simpa using hP2) hCM] at hF
    refine ⟨C, hCM, hF, fun β hβ => ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using hw2M)] at hAll
    have h := hAll β hβ
    exact (realize_sqClauseF (w := 5) (c := 1) (b := 0) rfl (by simpa using hCM)
      (by simpa using hT aleph2In_mem hβ)).mp h
  · rintro ⟨C, hCM, hF, hAll⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, aleph1In M, aleph1In_mem,
      (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl, aleph2In M, aleph2In_mem,
      (realize_isCardSuccF_aleph1 rfl aleph2In_mem).mpr rfl,
      TransitiveModel.powersetIn M (aleph2In M), hP2,
      (realize_isPowersetF (by simpa using aleph2In_mem) hP2).mpr rfl, C, hCM,
      (realize_isFunc hT (by simpa using aleph2In_mem) (by simpa using hP2) hCM).mpr hF, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using aleph2In_mem)]
    intro β hβ
    exact (realize_sqClauseF (w := 5) (c := 1) (b := 0) rfl (by simpa using hCM)
      (by simpa using hT aleph2In_mem hβ)).mpr (hAll β hβ)

end Formula

end TopologyByExample.Forcing
