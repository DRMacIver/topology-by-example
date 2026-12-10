/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FedorchukDim.AnrExtend

/-!
# Correcting a map through a homotopy domination on its given domain

Let `L₁` be an ANR-compactum, and let `u : L₁ → L₂`, `v : L₂ → L₁` and a homotopy `H` from
`v ∘ u` to the identity of `L₁` be given. Let `X` be a normal space, `A ⊆ X` closed, `W ⊆ X` any
subset containing `A`, `f : A → L₁` continuous and `g : W → L₂` continuous with `g = u ∘ f` on `A`.
Then (`exists_correction`) there is a continuous `k : W → L₁` with `k = f` on `A`.

The proof does not use any normality of `W`, only that of `X`. Extend `f` to an open neighbourhood
of `A` through the cube `ℕ → ℝ` (`AnrExtend`), compare `v ∘ g` with this extension along the
straight segment in the cube followed by the homotopy `H`, and cut the resulting homotopy off with
an Urysohn function of `X` that equals `1` on `A` and vanishes outside a neighbourhood on which the
segment stays inside the neighbourhood retract of `L₁`.

This is the key step in the solution of V. V. Fedorchuk's Questions 8.3 and 8.5 of *Questions on
dimensions modulo simplicial complexes. I. Finite-dimensional spaces*, Questions Answers Gen.
Topology 28 (2010) 1–25 (whose Proposition 8.4 treats hereditarily normal spaces), and Question
3.3 of *III. Transfinite dimensions*, same volume, 109–132 (Proposition 3.4 there). The
correction-on-the-given-domain argument was proposed by an AI model (OpenAI's Codex, GPT-6.2
Astra) asked for help on this problem, and was checked by the agents and by Lean. It is not claimed
to be new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.FedorchukDim

open TopologyByExample.OpenProblems.QagtPartQ1

/-- **Correction lemma.** Let `H` be a homotopy from `v ∘ u` to the identity of the ANR-compactum
`L₁`. If `X` is normal, `A ⊆ W ⊆ X` with `A` closed, `f : A → L₁` is continuous and `g : W → L₂` is
continuous with `g = u ∘ f` on `A`, then some continuous `k : W → L₁` agrees with `f` on `A`. -/
theorem exists_correction {L₁ L₂ : Type} [TopologicalSpace L₁] [TopologicalSpace L₂]
    (hL₁ : IsANRCompact L₁) {u : L₁ → L₂} {v : L₂ → L₁} {H : L₁ × unitInterval → L₁}
    (hv : Continuous v) (hH : Continuous H)
    (hH0 : ∀ x, H (x, 0) = v (u x)) (hH1 : ∀ x, H (x, 1) = x)
    {X : Type} [TopologicalSpace X] [NormalSpace X] {A W : Set X} (hA : IsClosed A)
    (hAW : A ⊆ W) (f : A → L₁) (hf : Continuous f) (g : W → L₂) (hg : Continuous g)
    (hgf : ∀ (x : X) (hx : x ∈ A) (hw : x ∈ W), g ⟨x, hw⟩ = u (f ⟨x, hx⟩)) :
    ∃ k : W → L₁, Continuous k ∧
      ∀ (x : X) (hx : x ∈ A) (hw : x ∈ W), k ⟨x, hw⟩ = f ⟨x, hx⟩ := by
  obtain ⟨e, he, O, hO, hsub, r, hr, hre⟩ := exists_retraction_total hL₁
  obtain ⟨q, hq, hqA⟩ := exists_tietze hA (e ∘ f) (he.comp hf)
  -- the two maps to compare on `W`
  let b : W → L₁ := fun w => v (g w)
  have hb : Continuous b := hv.comp hg
  let hh : W → L₁ := fun w => r (q w)
  let OW : Set W := {w | q w ∈ O}
  have hOW : IsOpen OW := hO.preimage (hq.comp continuous_subtypeVal)
  have hhOn : ContinuousOn hh OW :=
    hr.comp (hq.comp continuous_subtypeVal).continuousOn fun _ hw => hw
  have hhA : ∀ (x : X) (hx : x ∈ A) (hw : x ∈ W), hh ⟨x, hw⟩ = f ⟨x, hx⟩ := by
    intro x hx _
    change r (q x) = _
    rw [show q x = e (f ⟨x, hx⟩) from hqA ⟨x, hx⟩, hre]
  have hqO : ∀ x ∈ A, q x ∈ O := fun x hx => by
    rw [show q x = e (f ⟨x, hx⟩) from hqA ⟨x, hx⟩]
    exact hsub (mem_range_self _)
  -- the set where the straight segment stays in `O`
  let Gs : Set ((ℕ → ℝ) × (ℕ → ℝ)) :=
    {p | ∀ s ∈ Icc (0 : ℝ) 1, (1 - s) • p.1 + s • p.2 ∈ O}
  let pr : W → (ℕ → ℝ) × (ℕ → ℝ) := fun w => (e (b w), e (H (hh w, 0)))
  have hprOn : ContinuousOn pr OW :=
    (he.comp hb).continuousOn.prodMk
      ((he.comp hH).comp_continuousOn (hhOn.prodMk continuousOn_const))
  let D : Set W := OW ∩ pr ⁻¹' Gs
  have hD : IsOpen D := hprOn.isOpen_inter_preimage hOW (isOpen_segmentSet hO)
  obtain ⟨N, hN, hND⟩ := isOpen_induced_iff.mp hD
  have hAN : A ⊆ N := by
    intro x hx
    have hw : (⟨x, hAW hx⟩ : W) ∈ D := by
      refine ⟨hqO x hx, ?_⟩
      change ∀ s ∈ Icc (0 : ℝ) 1, (1 - s) • e (b _) + s • e (H (hh _, 0)) ∈ O
      have hbx : b ⟨x, hAW hx⟩ = H (hh ⟨x, hAW hx⟩, 0) := by
        rw [hH0, hhA x hx]
        exact congrArg v (hgf x hx _)
      rw [hbx]
      exact mem_segmentSet_self (hsub (mem_range_self _))
    rw [← hND] at hw
    exact hw
  obtain ⟨U₁, hU₁, hAU₁, hU₁N⟩ := normal_exists_closure_subset hA hN hAN
  obtain ⟨lam, hlam0, hlam1, -⟩ := exists_continuous_zero_one_of_isClosed hU₁.isClosed_compl hA
    (disjoint_compl_left_iff_subset.mpr hAU₁)
  -- the cut-off parameters
  let s : W → ℝ := fun w => (projIcc (0 : ℝ) 1 zero_le_one (2 * lam w) : ℝ)
  let σ : W → unitInterval := fun w => projIcc (0 : ℝ) 1 zero_le_one (2 * lam w - 1)
  have hs : Continuous s := continuous_subtypeVal.comp
    (continuous_projIcc.comp (continuous_const.mul (lam.continuous.comp continuous_subtypeVal)))
  have hσ : Continuous σ := continuous_projIcc.comp
    ((continuous_const.mul (lam.continuous.comp continuous_subtypeVal)).sub continuous_const)
  let P : W → (ℕ → ℝ) := fun w => (1 - s w) • e (b w) + s w • e (H (hh w, σ w))
  let k : W → L₁ := fun w => r (P w)
  have hPO : ∀ w ∈ D, P w ∈ O := by
    rintro w ⟨-, hwG⟩
    by_cases hle : 2 * lam w - 1 ≤ 0
    · have hσ0 : σ w = 0 := by
        simp only [σ, projIcc_of_le_left _ hle]
        rfl
      change (1 - s w) • e (b w) + s w • e (H (hh w, σ w)) ∈ O
      rw [hσ0]
      exact hwG (s w) (projIcc (0 : ℝ) 1 zero_le_one (2 * lam w)).property
    · have hs1 : s w = 1 := by
        simp only [s, projIcc_of_right_le _ (by linarith : (1 : ℝ) ≤ 2 * lam w)]
      change (1 - s w) • e (b w) + s w • e (H (hh w, σ w)) ∈ O
      rw [hs1, sub_self, zero_smul, zero_add, one_smul]
      exact hsub (mem_range_self _)
  refine ⟨k, continuous_iff_continuousAt.mpr fun w => ?_, ?_⟩
  · by_cases hwc : (w : X) ∈ closure U₁
    · have hwD : w ∈ D := by
        rw [← hND]
        exact hU₁N hwc
      have hhw : ContinuousAt hh w := hhOn.continuousAt (hOW.mem_nhds hwD.1)
      have hPw : ContinuousAt P w := by
        refine ((continuous_const.sub hs).continuousAt.smul (he.comp hb).continuousAt).add
          (hs.continuousAt.smul ?_)
        exact he.continuousAt.comp (hH.continuousAt.comp (hhw.prodMk hσ.continuousAt))
      exact (hr.continuousAt (hO.mem_nhds (hPO w hwD))).comp hPw
    · have hT : IsOpen {w : W | (w : X) ∉ closure U₁} :=
        isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
      refine hb.continuousAt.congr (Filter.eventually_of_mem (hT.mem_nhds hwc) ?_)
      intro w' hw'
      have hl : lam w' = 0 := hlam0 fun h => hw' (subset_closure h)
      have hs0 : s w' = 0 := by
        simp only [s, hl, mul_zero, projIcc_left]
      change b w' = r ((1 - s w') • e (b w') + s w' • e (H (hh w', σ w')))
      rw [hs0, sub_zero, one_smul, zero_smul, add_zero, hre]
  · intro x hx hw
    have hl : lam x = 1 := hlam1 hx
    have hs1 : s ⟨x, hw⟩ = 1 := by
      simp only [s, hl]
      rw [projIcc_of_right_le _ (by norm_num : (1 : ℝ) ≤ 2 * 1)]
    have hσ1 : σ ⟨x, hw⟩ = 1 := by
      simp only [σ, hl]
      rw [projIcc_of_right_le _ (by norm_num : (1 : ℝ) ≤ 2 * 1 - 1)]
      rfl
    change r ((1 - s ⟨x, hw⟩) • e (b _) + s ⟨x, hw⟩ • e (H (hh _, σ ⟨x, hw⟩))) = _
    rw [hs1, hσ1, sub_self, zero_smul, zero_add, one_smul, hH1, hre, hhA x hx hw]

end TopologyByExample.OpenProblems.Solutions.FedorchukDim
