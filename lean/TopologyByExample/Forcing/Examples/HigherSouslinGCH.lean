/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart1
public import TopologyByExample.Forcing.Internal.HTheta
import Mathlib.Tactic.Lemma

/-!
# Consistency of `GCH` with Normal Binary `κ⁺`-Souslin Trees at `κ ∈ {ℵ₁, ℵ₂, ℵ₃}`

This module proves that `ZFC + GCH` together with the simultaneous existence of normal binary
`κ⁺`-Souslin trees at `κ = ℵ₁, ℵ₂, ℵ₃` is consistent with `ZFC`, by constructing a countable
transitive model `M : CTM.{u}` via three iterated forcing steps over Gödel's constructible model
`L` (`exists_ctm_constructible`):
`M₀ = L ⇝ M₁ = M₀[ℙ_{ℵ₃}] ⇝ M₂ = M₁[ℙ_{ℵ₂}] ⇝ M₃ = M₂[ℙ_{ℵ₁}]`.

For any regular infinite cardinal `κ ∈ M` in a model of `GCH`, the forcing poset
`higherSouslinPoset M κ` consists of `< κ`-closed normal binary trees of successor height `< κ⁺`
and size `≤ κ`, ordered by end-extension:
1. `|ℙ_κ| ≤ κ⁺` under `GCH`.
2. `ℙ_κ` is `< κ`-closed and `(κ, ∞)`-distributive (adds no new functions `κ → M`, hence no new
   subsets of any `μ ≤ κ`, preserving all cardinals `≤ κ⁺` and `2 ^ μ = μ⁺` for `μ ≤ κ`).
3. Because `|ℙ_κ| ≤ κ⁺`, `ℙ_κ` preserves all cardinals `> κ⁺` and `2 ^ λ = λ⁺` for all `λ ≥ κ⁺`
   (by `forcing_powersetIn_bound`), hence preserves full `GCHIn`.
4. The generic union `T = ⋃_{(α, t) ∈ G} t` is a normal binary `κ⁺`-Souslin tree (sealing every
   maximal antichain at a limit height of cofinality `κ`).
5. Any forcing poset of size `≤ λ` preserves existing `λ⁺`-Souslin trees by pigeonhole, so
   forcing in descending order `ℵ₃ → ℵ₂ → ℵ₁` yields all three trees simultaneously with `GCH`.

The module also defines the closed first-order sentences `gchSentence` and
`existsHigherSouslinTrees123Sentence` and proves their satisfaction equivalences in every
`[TransitiveModel M]`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ## Part 1: Internal Predicates and Closed First-Order Sentences -/

section InternalDefsAndSentences

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `T` is a normal binary `(cardSuccIn M κ)`-Souslin tree inside `M`: a nonempty set of binary
sequences of ordinal length `< κ⁺`, closed under initial segments, binary splitting, normality up
to every level `< κ⁺`, and having all antichains in `M` of cardinality `≤ κ`. -/
def IsHigherBinarySouslinTreeIn (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ T : ZFSet.{u}) : Prop :=
  let κp := cardSuccIn M κ
  (∀ t ∈ T, ∃ α ∈ κp, ZFSet.IsFunc α (zfNat.{u} 2) t) ∧
  T ≠ ∅ ∧
  (∀ t ∈ T, ∀ β ∈ dom t,
    ZFSet.sep (fun p => ∃ x ∈ β, ∃ y ∈ zfNat.{u} 2, p = ZFSet.pair x y) t ∈ T) ∧
  (∀ t ∈ T, ∀ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom t) b) t ∈ T) ∧
  (∀ t ∈ T, ∀ β ∈ κp, dom t ⊆ β → ∃ s ∈ T, dom s = β ∧ t ⊆ s) ∧
  (∀ A ∈ M, A ⊆ T → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) → HasInjectionIn M A κ)

/-- Existence of a normal binary `(cardSuccIn M κ)`-Souslin tree inside `M`. -/
def ExistsHigherBinarySouslinTreeIn (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ : ZFSet.{u}) : Prop :=
  ∃ T ∈ M, IsHigherBinarySouslinTreeIn M κ T

/-- Simultaneous existence of normal binary `κ⁺`-Souslin trees at `κ = ℵ₁, ℵ₂, ℵ₃` inside `M`. -/
def ExistsHigherSouslinTrees123In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ExistsHigherBinarySouslinTreeIn M (aleph1In M) ∧
  ExistsHigherBinarySouslinTreeIn M (aleph2In M) ∧
  ExistsHigherBinarySouslinTreeIn M (aleph3In M)

/-- First-order formula expressing `IsCardinalIn M v_κ`. -/
def ZFFormula.isCardInF (κ : ℕ) : ZFFormula :=
  .and (isOrdinal κ) (ball κ (.not (hasInjectionF (κ + 1) 0)))

theorem realize_isCardInF {κ : ℕ} {ρ : ℕ → ZFSet.{u}} (hκM : ρ κ ∈ M) :
    Realize M (isCardInF κ) ρ ↔ IsCardinalIn M (ρ κ) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isCardInF, realize_and, realize_isOrdinal hT hκM, realize_ball_of_transitive hT hκM,
    IsCardinalIn]
  refine and_congr_right fun _ => forall_congr' fun α => imp_congr_right fun hα => ?_
  rw [realize_not, realize_hasInjectionF hT (by simpa using hκM) (hT hκM hα)]
  simp only [envCons_zero, envCons_succ]

/-- Closed first-order sentence expressing the Generalized Continuum Hypothesis (`GCHIn M`). -/
def gchSentence : ZFFormula :=
  .all (.imp (isOmega 0)
    (.all (.imp (.and (isCardInF 0) (subset 1 0))
      (.ex (.ex (.and (isPowersetF 2 1) (.and (isCardSuccF 2 0) (hasInjectionF 1 0))))))))

theorem isSentence_gchSentence : gchSentence.IsSentence := rfl

theorem satisfies_gchSentence_iff :
    Satisfies M gchSentence ↔ GCHIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  rw [Satisfies, gchSentence, realize_all]
  constructor
  · intro h κ hκM hκCard hWκ
    have h1 := h ZFSet.omega hW
    rw [realize_imp, realize_isOmega_iff hT hW] at h1
    have h2 := (realize_all _ _ _).mp (h1 rfl) κ hκM
    rw [realize_imp, realize_and, realize_isCardInF hκM,
      realize_subset hT (by simpa using hW)] at h2
    obtain ⟨pκ, hpκM, h3⟩ := (realize_ex _ _ _).mp (h2 ⟨hκCard, hWκ⟩)
    obtain ⟨κp, hκpM, h4⟩ := (realize_ex _ _ _).mp h3
    rw [realize_and, realize_and] at h4
    obtain ⟨hpEq, hκpEq, hInj⟩ := h4
    rw [realize_isPowersetF (by simpa using hκM) (by simpa using hpκM)] at hpEq
    rw [realize_isCardSuccF (by simpa using hκM) hκpM] at hκpEq
    rw [realize_hasInjectionF hT (by simpa using hpκM) hκpM] at hInj
    simp only [envCons_zero, envCons_succ] at hpEq hκpEq hInj
    rw [← hpEq, ← hκpEq]
    exact hInj
  · intro hGCH w hwM
    rw [realize_imp, realize_isOmega_iff hT hwM]
    intro rfl
    rw [realize_all]
    intro κ hκM
    rw [realize_imp, realize_and, realize_isCardInF hκM,
      realize_subset hT (by simpa using hW)]
    rintro ⟨hκCard, hWκ⟩
    rw [realize_ex]
    refine ⟨TransitiveModel.powersetIn M κ, TransitiveModel.powersetIn_mem hκM, ?_⟩
    rw [realize_ex]
    refine ⟨cardSuccIn M κ, cardSuccIn_mem hκM, ?_⟩
    rw [realize_and, realize_and,
      realize_isPowersetF (by simpa using hκM) (by simpa using TransitiveModel.powersetIn_mem hκM),
      realize_isCardSuccF (by simpa using hκM) (cardSuccIn_mem hκM),
      realize_hasInjectionF hT (by simpa using TransitiveModel.powersetIn_mem hκM)
        (cardSuccIn_mem hκM)]
    simp only [envCons_zero, envCons_succ]
    exact ⟨trivial, trivial, hGCH κ hκM hκCard hWκ⟩

/-- General realization equivalence for `isBinarySouslinTreeF w w1 two T` at any cardinal `κ` and
its successor `cardSuccIn M κ`. -/
theorem realize_isBinarySouslinTreeF_general {w w1 two T : ℕ} {ρ : ℕ → ZFSet.{u}}
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hw : ρ w = κ) (hw1 : ρ w1 = cardSuccIn M κ)
    (htwo : ρ two = zfNat.{u} 2) (hTM : ρ T ∈ M) :
    Realize M (isBinarySouslinTreeF w w1 two T) ρ ↔ IsHigherBinarySouslinTreeIn M κ (ρ T) := by
  have hT := TransitiveModel.trans (M := M)
  have hκpM : cardSuccIn M κ ∈ M := cardSuccIn_mem hκM
  have hκpOrd : ZFSet.IsOrdinal (cardSuccIn M κ) := (isCardinalIn_cardSuccIn hκM).1
  have hwM : ρ w ∈ M := hw ▸ hκM
  have hw1M : ρ w1 ∈ M := hw1 ▸ hκpM
  have h2M : ρ two ∈ M := htwo ▸ hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  rw [isBinarySouslinTreeF, realize_and, realize_and, realize_and, realize_and, realize_and,
    realize_ball_of_transitive hT hTM, realize_not, realize_isEmpty hT hTM,
    IsHigherBinarySouslinTreeIn]
  have hC1 : (∀ t ∈ ρ T, Realize M (bex (w1 + 1) (isFunc 0 (two + 2) 1)) (envCons t ρ)) ↔
      ∀ t ∈ ρ T, ∃ α ∈ cardSuccIn M κ, ZFSet.IsFunc α (zfNat.{u} 2) t := by
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    rw [realize_bex_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    refine exists_congr fun α => and_congr_right fun hα => ?_
    rw [realize_isFunc hT (hT hκpM hα) (by simpa using h2M) (by simpa using hT hTM ht)]
    simp [htwo]
  rw [hC1]
  refine and_congr_right fun hNodes => and_congr_right fun _ =>
    and_congr ?_ (and_congr ?_ (and_congr ?_ ?_))
  · -- Clause 3: initial segments
    rw [realize_ball_of_transitive hT hTM]
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    obtain ⟨α, hαp, htF⟩ := hNodes t ht
    have hDomSub : dom t ⊆ cardSuccIn M κ := fun β hβ =>
      hκpOrd.isTransitive _ hαp ((dom_eq_of_isFunc htF) ▸ hβ)
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    constructor
    · intro h β hβt
      have h1 := h β (hDomSub hβt)
      rw [realize_imp, realize_memDomF (by simpa using hT hTM ht),
        realize_bex_of_transitive hT (by simpa using hTM)] at h1
      obtain ⟨s, hsT, hs⟩ := h1 hβt
      rw [realize_and, realize_ball_of_transitive hT (hT hTM hsT),
        realize_ball_of_transitive hT (by simpa using hT hTM ht)] at hs
      have hEq : s = ZFSet.sep (fun p => ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) t := by
        ext p; rw [ZFSet.mem_sep]; constructor
        · intro hps
          have hp := hs.1 p hps
          rw [realize_and, realize_mem,
            realize_bex_of_transitive hT (by simpa using hT hκpM (hDomSub hβt))] at hp
          obtain ⟨hpt, γ, hγβ, hγ⟩ := hp
          rw [realize_bex_of_transitive hT (by simpa using h2M)] at hγ
          obtain ⟨b, hb, hpair⟩ := hγ
          rw [realize_isPair hT (by simpa using hT (hT hTM hsT) hps)] at hpair
          exact ⟨hpt, γ, hγβ, b, htwo ▸ hb, hpair⟩
        · rintro ⟨hpt, γ, hγβ, b, hb, hpeq⟩
          have hp := hs.2 p hpt
          rw [realize_imp,
            realize_bex_of_transitive hT (by simpa using hT hκpM (hDomSub hβt)),
            realize_mem] at hp
          refine hp ⟨γ, hγβ, ?_⟩
          rw [realize_bex_of_transitive hT (by simpa using h2M)]; simp only [envCons_succ, htwo]
          exact ⟨b, hb, (realize_isPair hT (by simpa using hT (hT hTM ht) hpt)).mpr hpeq⟩
      exact hEq ▸ hsT
    · intro h β hβp
      rw [realize_imp, realize_memDomF (by simpa using hT hTM ht),
        realize_bex_of_transitive hT (by simpa using hTM)]
      intro hβt
      refine ⟨_, h β hβt, ?_⟩
      have hsM := hT hTM (h β hβt)
      rw [realize_and, realize_ball_of_transitive hT hsM,
        realize_ball_of_transitive hT (by simpa using hT hTM ht)]
      refine ⟨fun p hps => ?_, fun p hpt => ?_⟩
      · simp only [envCons_zero] at hps
        obtain ⟨hpt, γ, hγβ, b, hb, hpeq⟩ := ZFSet.mem_sep.mp hps
        rw [realize_and, realize_mem,
          realize_bex_of_transitive hT (by simpa using hT hκpM hβp)]
        refine ⟨hpt, γ, hγβ, ?_⟩
        rw [realize_bex_of_transitive hT (by simpa using h2M)]; simp only [envCons_succ, htwo]
        exact ⟨b, hb, (realize_isPair hT (by simpa using hT hsM hps)).mpr hpeq⟩
      · rw [realize_imp, realize_bex_of_transitive hT (by simpa using hT hκpM hβp), realize_mem]
        rintro ⟨γ, hγβ, hγ⟩
        rw [realize_bex_of_transitive hT (by simpa using h2M)] at hγ
        simp only [envCons_succ, htwo] at hγ
        obtain ⟨b, hb, hpair⟩ := hγ
        rw [realize_isPair hT (by simpa using hT (hT hTM ht) hpt)] at hpair
        simp only [envCons_zero, envCons_succ]
        exact ZFSet.mem_sep.mpr ⟨hpt, γ, hγβ, b, hb, hpair⟩
  · -- Clause 4: binary splitting
    rw [realize_ball_of_transitive hT hTM]
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    obtain ⟨α, hαp, htF⟩ := hNodes t ht
    have hDomEq : dom t = α := dom_eq_of_isFunc htF
    rw [realize_ball_of_transitive hT (by simpa using h2M)]
    simp only [envCons_succ, htwo]
    refine forall_congr' fun b => imp_congr_right fun hb => ?_
    rw [realize_bex_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    constructor
    · rintro ⟨d, hdp, hdom, hsEx⟩
      rw [realize_and, realize_ball_of_transitive hT (hT hκpM hdp),
        realize_ball_of_transitive hT (by simpa using hw1M)] at hdom
      simp only [envCons_succ, hw1] at hdom
      have hdEq : d = dom t := by
        ext x; constructor
        · intro hxd; exact (realize_memDomF (by simpa using hT hTM ht)).mp (hdom.1 x hxd)
        · intro hxt
          have hxp : x ∈ cardSuccIn M κ := hκpOrd.isTransitive _ hαp (hDomEq ▸ hxt)
          have h1 := hdom.2 x hxp
          rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem] at h1
          exact h1 hxt
      rw [realize_bex_of_transitive hT (by simpa using hTM)] at hsEx
      obtain ⟨s, hsT, hpair, hsub, hmem⟩ := hsEx
      rw [realize_pairMemF (hT hTM hsT)] at hpair
      rw [realize_subset hT (by simpa using hT hTM ht)] at hsub
      rw [realize_ball_of_transitive hT (hT hTM hsT)] at hmem
      have hsEq : s = insert (ZFSet.pair (dom t) b) t := by
        ext p; rw [ZFSet.mem_insert_iff]; constructor
        · intro hps
          have h1 := hmem p hps
          rw [realize_or, realize_isPair hT (hT (hT hTM hsT) hps), realize_mem] at h1
          simpa [hdEq] using h1
        · rintro (rfl | hpt)
          · exact (by simpa [hdEq] using hpair)
          · exact hsub hpt
      exact hsEq ▸ hsT
    · intro hIns
      refine ⟨dom t, hDomEq ▸ hαp, ?_, ?_⟩
      · rw [realize_and, realize_ball_of_transitive hT (hT hκpM (hDomEq ▸ hαp)),
          realize_ball_of_transitive hT (by simpa using hw1M)]
        refine ⟨fun x hx => (realize_memDomF (by simpa using hT hTM ht)).mpr hx, fun x _ => ?_⟩
        rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem]; exact id
      · rw [realize_bex_of_transitive hT (by simpa using hTM)]
        refine ⟨insert (ZFSet.pair (dom t) b) t, hIns, ?_⟩
        rw [realize_and, realize_and, realize_pairMemF (hT hTM hIns),
          realize_subset hT (by simpa using hT hTM ht),
          realize_ball_of_transitive hT (hT hTM hIns)]
        refine ⟨ZFSet.mem_insert _ _, fun _ hx => ZFSet.mem_insert_of_mem _ hx, fun p hp => ?_⟩
        rw [realize_or, realize_isPair hT (hT (hT hTM hIns) hp), realize_mem]
        exact ZFSet.mem_insert_iff.mp hp
  · -- Clause 5: normality
    rw [realize_ball_of_transitive hT hTM]
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    obtain ⟨α, hαp, htF⟩ := hNodes t ht
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]; simp only [envCons_succ, hw1]
    refine forall_congr' fun β => imp_congr_right fun hβp => ?_
    rw [realize_imp, realize_ball_of_transitive hT (by simpa using hw1M),
      realize_bex_of_transitive hT (by simpa using hTM)]
    have hPrem : (∀ x ∈ cardSuccIn M κ,
        Realize M ((memDomF 0 2).imp (.mem 0 1)) (envCons x (envCons β (envCons t ρ)))) ↔
        dom t ⊆ β := by
      constructor
      · intro h x hxt
        have hxp : x ∈ cardSuccIn M κ :=
          hκpOrd.isTransitive _ hαp ((dom_eq_of_isFunc htF) ▸ hxt)
        have h1 := h x hxp
        rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem] at h1
        exact h1 hxt
      · intro hsub x _
        rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem]
        exact fun hx => hsub hx
    rw [show (∀ x ∈ envCons β (envCons t ρ) (w1 + 2), _) ↔ dom t ⊆ β by
      simpa [hw1] using hPrem]
    refine imp_congr_right fun _ => exists_congr fun s => and_congr_right fun hsT => ?_
    obtain ⟨γ, hγp, hsF⟩ := hNodes s hsT
    have hSDomEq : dom s = γ := dom_eq_of_isFunc hsF
    rw [realize_and, realize_and,
      realize_ball_of_transitive hT (hT hκpM hβp),
      realize_ball_of_transitive hT (by simpa using hw1M),
      realize_subset hT (by simpa using hT hTM ht)]
    rw [← and_assoc]
    refine and_congr ?_ Iff.rfl
    constructor
    · rintro ⟨h1, h2⟩
      ext x; constructor
      · intro hxs
        have hxp : x ∈ cardSuccIn M κ := hκpOrd.isTransitive _ hγp (hSDomEq ▸ hxs)
        have hx := h2 x (by simpa [hw1] using hxp)
        rw [realize_imp, realize_memDomF (by simpa using hT hTM hsT), realize_mem] at hx
        exact hx hxs
      · intro hxβ
        have hx := h1 x hxβ
        rw [realize_memDomF (by simpa using hT hTM hsT)] at hx
        exact hx
    · intro hEq
      refine ⟨fun x hxβ => ?_, fun x _ => ?_⟩
      · rw [realize_memDomF (by simpa using hT hTM hsT)]; exact hEq.symm ▸ hxβ
      · rw [realize_imp, realize_memDomF (by simpa using hT hTM hsT), realize_mem]
        exact fun hx => hEq ▸ hx
  · -- Clause 6: antichains of size `≤ κ`
    rw [realize_all]
    refine forall_congr' fun A => imp_congr_right fun hAM => ?_
    rw [realize_imp, realize_subset hT hAM]
    refine imp_congr_right fun _ => ?_
    rw [realize_imp, realize_ball_of_transitive hT hAM,
      realize_hasInjectionF hT hAM (by simpa using hwM)]
    simp only [envCons_zero, envCons_succ, hw]
    refine imp_congr_left ?_
    refine forall_congr' fun s => imp_congr_right fun hsA => ?_
    rw [realize_ball_of_transitive hT (by simpa using hAM)]
    refine forall_congr' fun t => imp_congr_right fun htA => ?_
    rw [realize_imp, realize_not, realize_eq, realize_not,
      realize_subset hT (by simpa using hT hAM hsA)]
    simp only [envCons_zero, envCons_succ]

/-- Closed first-order sentence asserting the simultaneous existence of normal binary
`κ⁺`-Souslin trees at `κ = ℵ₁, ℵ₂, ℵ₃`. -/
def existsHigherSouslinTrees123Sentence : ZFFormula :=
  .ex (.ex (.ex (.ex (.ex (.ex
    (.and (isOmega 5)
      (.and (isCardSuccF 5 4)
        (.and (isCardSuccF 4 3)
          (.and (isCardSuccF 3 2)
            (.and (isCardSuccF 2 1)
              (.and (isTwoF 0)
                (.and (.ex (isBinarySouslinTreeF 5 4 1 0))
                  (.and (.ex (isBinarySouslinTreeF 4 3 1 0))
                    (.ex (isBinarySouslinTreeF 3 2 1 0)))))))))))))))

theorem isSentence_existsHigherSouslinTrees123Sentence :
    existsHigherSouslinTrees123Sentence.IsSentence := rfl

theorem satisfies_existsHigherSouslinTrees123Sentence_iff :
    Satisfies M existsHigherSouslinTrees123Sentence ↔ ExistsHigherSouslinTrees123In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hT hW (zfNat_mem_omega 2)
  rw [Satisfies, existsHigherSouslinTrees123Sentence]
  simp only [realize_ex, realize_and]
  constructor
  · rintro ⟨w, hwM, w1, hw1M, w2, hw2M, w3, hw3M, w4, hw4M, two, htwoM,
      hwEq, hw1Eq, hw2Eq, hw3Eq, hw4Eq, htwoEq, hT1, hT2, hT3⟩
    rw [realize_isOmega_iff hT hwM] at hwEq
    rw [realize_isCardSuccF (by simpa using hwM) (by simpa using hw1M)] at hw1Eq
    rw [realize_isCardSuccF (by simpa using hw1M) (by simpa using hw2M)] at hw2Eq
    rw [realize_isCardSuccF (by simpa using hw2M) (by simpa using hw3M)] at hw3Eq
    rw [realize_isCardSuccF (by simpa using hw3M) (by simpa using hw4M)] at hw4Eq
    rw [realize_isTwoF htwoM] at htwoEq
    simp only [envCons_zero, envCons_succ] at hwEq hw1Eq hw2Eq hw3Eq hw4Eq htwoEq
    subst hwEq; subst htwoEq
    have h1 : w1 = aleph1In M := hw1Eq
    subst h1
    have h2 : w2 = aleph2In M := hw2Eq
    subst h2
    have h3 : w3 = aleph3In M := hw3Eq
    subst h3
    have h4 : w4 = cardSuccIn M (aleph3In M) := hw4Eq
    subst h4
    refine ⟨?_, ?_, ?_⟩
    · obtain ⟨T, hTM, hT⟩ := hT1
      exact ⟨T, hTM,
        (realize_isBinarySouslinTreeF_general (w := 5) (w1 := 4) (two := 1) (T := 0)
          aleph1In_mem rfl rfl rfl hTM).mp hT⟩
    · obtain ⟨T, hTM, hT⟩ := hT2
      exact ⟨T, hTM,
        (realize_isBinarySouslinTreeF_general (w := 4) (w1 := 3) (two := 1) (T := 0)
          aleph2In_mem rfl rfl rfl hTM).mp hT⟩
    · obtain ⟨T, hTM, hT⟩ := hT3
      refine ⟨T, hTM, ?_⟩
      exact (realize_isBinarySouslinTreeF_general (M := M) (w := 3) (w1 := 2) (two := 1) (T := 0)
        (ρ := envCons T (envCons (zfNat 2) (envCons (cardSuccIn M (aleph3In M))
          (envCons (aleph3In M) (envCons (aleph2In M) (envCons (aleph1In M)
            (envCons ZFSet.omega (fun _ => ∅))))))))
        aleph3In_mem rfl rfl rfl hTM).mp hT
  · rintro ⟨⟨T1, hT1M, hT1⟩, ⟨T2, hT2M, hT2⟩, ⟨T3, hT3M, hT3⟩⟩
    refine ⟨ZFSet.omega, hW, aleph1In M, aleph1In_mem, aleph2In M, aleph2In_mem,
      aleph3In M, aleph3In_mem, cardSuccIn M (aleph3In M), cardSuccIn_mem aleph3In_mem,
      zfNat 2, h2M, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact (realize_isOmega_iff hT hW).mpr rfl
    · exact (realize_isCardSuccF (by simpa using hW) (by simpa using aleph1In_mem)).mpr rfl
    · exact (realize_isCardSuccF (by simpa using aleph1In_mem)
        (by simpa using aleph2In_mem)).mpr rfl
    · exact (realize_isCardSuccF (by simpa using aleph2In_mem)
        (by simpa using aleph3In_mem)).mpr rfl
    · exact (realize_isCardSuccF (by simpa using aleph3In_mem)
        (by simpa using cardSuccIn_mem aleph3In_mem)).mpr rfl
    · exact (realize_isTwoF h2M).mpr rfl
    · exact ⟨T1, hT1M,
        (realize_isBinarySouslinTreeF_general (M := M) (w := 5) (w1 := 4) (two := 1) (T := 0)
          aleph1In_mem rfl rfl rfl hT1M).mpr hT1⟩
    · exact ⟨T2, hT2M,
        (realize_isBinarySouslinTreeF_general (M := M) (w := 4) (w1 := 3) (two := 1) (T := 0)
          aleph2In_mem rfl rfl rfl hT2M).mpr hT2⟩
    · refine ⟨T3, hT3M, ?_⟩
      exact (realize_isBinarySouslinTreeF_general (M := M) (w := 3) (w1 := 2) (two := 1) (T := 0)
        (ρ := envCons T3 (envCons (zfNat 2) (envCons (cardSuccIn M (aleph3In M))
          (envCons (aleph3In M) (envCons (aleph2In M) (envCons (aleph1In M)
            (envCons ZFSet.omega (fun _ => ∅))))))))
        aleph3In_mem rfl rfl rfl hT3M).mpr hT3

end InternalDefsAndSentences

/-! ## Part 2: GCH Exponentiation, Small-Poset Cardinal & Tree Preservation -/

section GCHArithmeticAndSmallPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `A` injects into `B` in `M`, then `funsIn M θ A` injects into `funsIn M θ B`. -/
theorem hasInjectionIn_funsIn_right {θ A B : ZFSet.{u}}
    (hθM : θ ∈ M) (hAM : A ∈ M) (hBM : B ∈ M) (hAB : HasInjectionIn M A B) :
    HasInjectionIn M (TransitiveModel.funsIn M θ A) (TransitiveModel.funsIn M θ B) := by
  have hFA_M : TransitiveModel.funsIn M θ A ∈ M := TransitiveModel.funsIn_mem hθM hAM
  have hFB_M : TransitiveModel.funsIn M θ B ∈ M := TransitiveModel.funsIn_mem hθM hBM
  obtain ⟨e, heM, heInj⟩ := hAB
  let Φ := ZFSet.sep (fun p => ∃ f ∈ TransitiveModel.funsIn M θ A,
      ∃ g ∈ TransitiveModel.funsIn M θ B, p = ZFSet.pair f g ∧
      ∀ x ∈ θ, ∀ y ∈ A, ZFSet.pair x y ∈ f → ∃ z ∈ B, ZFSet.pair y z ∈ e ∧ ZFSet.pair x z ∈ g)
    (ZFSet.prod (TransitiveModel.funsIn M θ A) (TransitiveModel.funsIn M θ B))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair f g ∧
        ∀ x ∈ ρ 3, ∀ y ∈ ρ 4, ZFSet.pair x y ∈ f →
          ∃ z ∈ ρ 5, ZFSet.pair y z ∈ ρ 6 ∧ ZFSet.pair x z ∈ g) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.bex 9 ((PureDelta0.pair_mem 1 0 11).and
            (PureDelta0.pair_mem 2 0 3))))))))
    have hD := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M θ A, TransitiveModel.funsIn M θ B, θ, A, B, e]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFA_M hFB_M)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ g hg h1 h2 => ?_⟩
  · obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hθM hAM).mp hf
    let g := ZFSet.sep (fun pr => ∃ x ∈ θ, ∃ y ∈ A, ∃ z ∈ B,
        pr = ZFSet.pair x z ∧ ZFSet.pair x y ∈ f ∧ ZFSet.pair y z ∈ e) (ZFSet.prod θ B)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ z ∈ ρ 3,
            ρ 0 = ZFSet.pair x z ∧ ZFSet.pair x y ∈ ρ 4 ∧ ZFSet.pair y z ∈ ρ 5) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
          ((PureDelta0.isPair 2 0 3).and
            ((PureDelta0.pair_mem 2 1 7).and (PureDelta0.pair_mem 1 0 8)))))
      have hD := hRaw.toDefinable1 (M := M) [θ, A, B, f, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hθM hBM)
    have hgF : ZFSet.IsFunc θ B g := by
      refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
      obtain ⟨y, hxy, hyu⟩ := hfF.2 x hx
      have hyA : y ∈ A := (ZFSet.pair_mem_prod.mp (hfF.1 hxy)).2
      obtain ⟨z, hyz, hzu⟩ := heInj.1.2 y hyA
      have hzB : z ∈ B := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz)).2
      refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hzB⟩,
        x, hx, y, hyA, z, hzB, rfl, hxy, hyz⟩, fun z' hz' => ?_⟩
      obtain ⟨_, x', _, y', _, z'', _, hp, hx'y', hy'z''⟩ := ZFSet.mem_sep.mp hz'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hyEq : y' = y := hyu y' hx'y'
      exact hzu z' (hyEq ▸ hy'z'')
    have hgIn : g ∈ TransitiveModel.funsIn M θ B :=
      (TransitiveModel.mem_funsIn hθM hBM).mpr ⟨hgM, hgF⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgIn⟩,
      f, hf, g, hgIn, rfl, fun x hx y hy hxy => ?_⟩, fun g' hg' => ?_⟩
    · obtain ⟨z, hyz, _⟩ := heInj.1.2 y hy
      have hzB : z ∈ B := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz)).2
      exact ⟨z, hzB, hyz, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hzB⟩, x, hx, y, hy, z, hzB, rfl, hxy, hyz⟩⟩
    · obtain ⟨_, _, _, _, _, hp, hcomp⟩ := ZFSet.mem_sep.mp hg'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨_, hg'F⟩ := (TransitiveModel.mem_funsIn hθM hBM).mp
        (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hg')).2
      ext p; constructor
      · intro hpg'
        obtain ⟨x, hx, z', hz', rfl⟩ := ZFSet.mem_prod.mp (hg'F.1 hpg')
        obtain ⟨y, hxy, _⟩ := hfF.2 x hx
        have hyA : y ∈ A := (ZFSet.pair_mem_prod.mp (hfF.1 hxy)).2
        obtain ⟨z, hzB, hyz, hxzg'⟩ := hcomp x hx y hyA hxy
        have hzEq : z' = z := (isFunction_of_isFunc hg'F).2 x z' z hpg' hxzg'
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hzEq ▸ hzB⟩,
          x, hx, y, hyA, z, hzB, hzEq ▸ rfl, hxy, hyz⟩
      · intro hpg
        obtain ⟨_, x, hx, y, hyA, z, _, rfl, hxy, hyz⟩ := ZFSet.mem_sep.mp hpg
        obtain ⟨z', _, hyz', hxz'⟩ := hcomp x hx y hyA hxy
        have hzEq : z = z' := (isFunction_of_isFunc heInj.1).2 y z z' hyz hyz'
        exact hzEq ▸ hxz'
  · obtain ⟨_, _, _, _, _, hp1, hc1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, _, _, hp2, hc2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨_, hf₁F⟩ := (TransitiveModel.mem_funsIn hθM hAM).mp hf₁
    obtain ⟨_, hf₂F⟩ := (TransitiveModel.mem_funsIn hθM hAM).mp hf₂
    obtain ⟨_, hgF⟩ := (TransitiveModel.mem_funsIn hθM hBM).mp hg
    ext p; constructor
    · intro hp1
      obtain ⟨x, hx, y₁, hy₁, rfl⟩ := ZFSet.mem_prod.mp (hf₁F.1 hp1)
      obtain ⟨y₂, hxy₂, _⟩ := hf₂F.2 x hx
      have hy₂ : y₂ ∈ A := (ZFSet.pair_mem_prod.mp (hf₂F.1 hxy₂)).2
      obtain ⟨z₁, hz₁, hy₁z₁, hxz₁⟩ := hc1 x hx y₁ hy₁ hp1
      obtain ⟨z₂, _, hy₂z₂, hxz₂⟩ := hc2 x hx y₂ hy₂ hxy₂
      have hzEq : z₁ = z₂ := (isFunction_of_isFunc hgF).2 x z₁ z₂ hxz₁ hxz₂
      have hyEq : y₁ = y₂ := heInj.2 y₁ hy₁ y₂ hy₂ z₁ hz₁ hy₁z₁ (hzEq ▸ hy₂z₂)
      exact hyEq ▸ hxy₂
    · intro hp2
      obtain ⟨x, hx, y₂, hy₂, rfl⟩ := ZFSet.mem_prod.mp (hf₂F.1 hp2)
      obtain ⟨y₁, hxy₁, _⟩ := hf₁F.2 x hx
      have hy₁ : y₁ ∈ A := (ZFSet.pair_mem_prod.mp (hf₁F.1 hxy₁)).2
      obtain ⟨z₁, hz₁, hy₁z₁, hxz₁⟩ := hc1 x hx y₁ hy₁ hxy₁
      obtain ⟨z₂, _, hy₂z₂, hxz₂⟩ := hc2 x hx y₂ hy₂ hp2
      have hzEq : z₁ = z₂ := (isFunction_of_isFunc hgF).2 x z₁ z₂ hxz₁ hxz₂
      have hyEq : y₁ = y₂ := heInj.2 y₁ hy₁ y₂ hy₂ z₁ hz₁ hy₁z₁ (hzEq ▸ hy₂z₂)
      exact hyEq ▸ hxy₁

/-- If `κ` is a regular uncountable cardinal in `M` and `GCHIn M` holds, then for every
`θ ∈ κ` and every `A ∈ M` injecting into `κ`, `funsIn M θ A` injects into `κ`. -/
theorem hasInjectionIn_funsIn_of_gch_regular (hGCH : GCHIn M)
    {κ θ A : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hθκ : θ ∈ κ) (hAM : A ∈ M) (hAκ : HasInjectionIn M A κ) :
    HasInjectionIn M (TransitiveModel.funsIn M θ A) κ := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκOrd : ZFSet.IsOrdinal κ := hκReg.1.1
  have hWSubκ : ZFSet.omega.{u} ⊆ κ := hκOrd.isTransitive _ hWκ
  have hθM : θ ∈ M := hT hκM hθκ
  have hFA_M : TransitiveModel.funsIn M θ A ∈ M := TransitiveModel.funsIn_mem hθM hAM
  have hFκ_M : TransitiveModel.funsIn M θ κ ∈ M := TransitiveModel.funsIn_mem hθM hκM
  have hAtoκ := hasInjectionIn_funsIn_right hθM hAM hκM hAκ
  -- Step 2: `funsIn M θ κ = ⋃_{β ∈ κ} funsIn M θ β`, each of size `≤ κ` under GCH!
  let F := ZFSet.sep (fun p => ∃ β ∈ κ, p = ZFSet.pair β (TransitiveModel.funsIn M θ β))
    (ZFSet.prod κ (TransitiveModel.powersetIn M (TransitiveModel.funsIn M θ κ)))
  have hFM : F ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair β S ∧
          (∀ f ∈ S, ZFSet.IsFunc (ρ 3) β f) ∧
          (∀ f ∈ ρ 4, ZFSet.IsFunc (ρ 3) β f → f ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.isFunc 6 2 0)).and
          (PureDelta0.ball 6 ((PureDelta0.isFunc 6 2 0).imp (PureDelta0.mem 0 1))))))
    have hD := hRaw.toDefinable1 (M := M)
      [κ, TransitiveModel.powersetIn M (TransitiveModel.funsIn M θ κ), θ,
        TransitiveModel.funsIn M θ κ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;>
        first | assumption | exact TransitiveModel.powersetIn_mem hFκ_M)
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun p _ => ?_)
      (TransitiveModel.prod_mem hκM (TransitiveModel.powersetIn_mem hFκ_M))
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · rintro ⟨β, hβκ, S, hSP, hpeq, h1, h2⟩
      refine ⟨β, hβκ, ?_⟩
      rw [hpeq]; congr 1; ext f
      rw [TransitiveModel.mem_funsIn hθM (hT hκM hβκ)]
      constructor
      · intro hfS
        exact ⟨hT (hT (TransitiveModel.powersetIn_mem hFκ_M) hSP) hfS, h1 f hfS⟩
      · rintro ⟨hfM, hfF⟩
        have hfIn : f ∈ TransitiveModel.funsIn M θ κ :=
          (TransitiveModel.mem_funsIn hθM hκM).mpr ⟨hfM,
            ⟨fun pr hpr => by
              obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hpr)
              exact ZFSet.pair_mem_prod.mpr ⟨hx, hκOrd.isTransitive _ hβκ hy⟩, hfF.2⟩⟩
        exact h2 f hfIn hfF
    · rintro ⟨β, hβκ, hpeq⟩
      have hSub : TransitiveModel.funsIn M θ β ⊆ TransitiveModel.funsIn M θ κ := fun f hf => by
        obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hθM (hT hκM hβκ)).mp hf
        exact (TransitiveModel.mem_funsIn hθM hκM).mpr ⟨hfM,
          ⟨fun pr hpr => by
            obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨hx, hκOrd.isTransitive _ hβκ hy⟩, hfF.2⟩⟩
      have hInP : TransitiveModel.funsIn M θ β ∈
          TransitiveModel.powersetIn M (TransitiveModel.funsIn M θ κ) :=
        (TransitiveModel.mem_powersetIn hFκ_M).mpr
          ⟨TransitiveModel.funsIn_mem hθM (hT hκM hβκ), hSub⟩
      refine ⟨β, hβκ, TransitiveModel.funsIn M θ β, hInP, hpeq,
        fun f hf => ((TransitiveModel.mem_funsIn hθM (hT hκM hβκ)).mp hf).2,
        fun f hf hfF => (TransitiveModel.mem_funsIn hθM (hT hκM hβκ)).mpr
          ⟨((TransitiveModel.mem_funsIn hθM hκM).mp hf).1, hfF⟩⟩
  have hFFunc : ZFSet.IsFunc κ (TransitiveModel.powersetIn M (TransitiveModel.funsIn M θ κ)) F := by
    refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
    have hSub : TransitiveModel.funsIn M θ β ⊆ TransitiveModel.funsIn M θ κ := fun f hf => by
      obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hθM (hT hκM hβ)).mp hf
      exact (TransitiveModel.mem_funsIn hθM hκM).mpr ⟨hfM,
        ⟨fun pr hpr => by
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hx, hκOrd.isTransitive _ hβ hy⟩, hfF.2⟩⟩
    have hInP : TransitiveModel.funsIn M θ β ∈
        TransitiveModel.powersetIn M (TransitiveModel.funsIn M θ κ) :=
      (TransitiveModel.mem_powersetIn hFκ_M).mpr ⟨TransitiveModel.funsIn_mem hθM (hT hκM hβ), hSub⟩
    refine ⟨TransitiveModel.funsIn M θ β,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hInP⟩, β, hβ, rfl⟩, fun S hS => ?_⟩
    obtain ⟨_, _, _, hp⟩ := ZFSet.mem_sep.mp hS
    obtain ⟨rfl, hSEq⟩ := ZFSet.pair_inj.mp hp
    exact hSEq
  have hFSub : TransitiveModel.funsIn M θ κ ⊆ ZFSet.sUnion (ran F) := fun f hf => by
    obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hθM hκM).mp hf
    obtain ⟨β, hβκ, hbd⟩ := hκReg.2.2 θ hθκ f hfM hfF
    have hfβ : f ∈ TransitiveModel.funsIn M θ β :=
      (TransitiveModel.mem_funsIn hθM (hT hκM hβκ)).mpr ⟨hfM,
        ⟨fun pr hpr => by
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hpr)
          have hyEq : y = apply f x := (apply_eq_of_mem (isFunction_of_isFunc hfF) hpr).symm
          exact ZFSet.pair_mem_prod.mpr ⟨hx, hyEq ▸ hbd x hx⟩, hfF.2⟩⟩
    have hpair : ZFSet.pair β (TransitiveModel.funsIn M θ β) ∈ F := by
      have hSub : TransitiveModel.funsIn M θ β ⊆ TransitiveModel.funsIn M θ κ := fun g hg => by
        obtain ⟨hgM, hgF⟩ := (TransitiveModel.mem_funsIn hθM (hT hκM hβκ)).mp hg
        exact (TransitiveModel.mem_funsIn hθM hκM).mpr ⟨hgM,
          ⟨fun pr hpr => by
            obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgF.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨hx, hκOrd.isTransitive _ hβκ hy⟩, hgF.2⟩⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hβκ, (TransitiveModel.mem_powersetIn hFκ_M).mpr
          ⟨TransitiveModel.funsIn_mem hθM (hT hκM hβκ), hSub⟩⟩, β, hβκ, rfl⟩
    exact ZFSet.mem_sUnion.mpr ⟨TransitiveModel.funsIn M θ β, mem_ran.mpr ⟨β, hpair⟩, hfβ⟩
  have hEach : ∀ β ∈ κ, HasInjectionIn M (apply F β) κ := by
    intro β hβκ
    have hβM : β ∈ M := hT hκM hβκ
    have hApp : apply F β = TransitiveModel.funsIn M θ β := by
      have hSub : TransitiveModel.funsIn M θ β ⊆ TransitiveModel.funsIn M θ κ := fun g hg => by
        obtain ⟨hgM, hgF⟩ := (TransitiveModel.mem_funsIn hθM hβM).mp hg
        exact (TransitiveModel.mem_funsIn hθM hκM).mpr ⟨hgM,
          ⟨fun pr hpr => by
            obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgF.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨hx, hκOrd.isTransitive _ hβκ hy⟩, hgF.2⟩⟩
      have hpair : ZFSet.pair β (TransitiveModel.funsIn M θ β) ∈ F :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hβκ, (TransitiveModel.mem_powersetIn hFκ_M).mpr
            ⟨TransitiveModel.funsIn_mem hθM hβM, hSub⟩⟩, β, hβκ, rfl⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hFFunc) hpair
    rw [hApp]
    -- Let `γ = ω ∪ θ ∪ β ∈ κ` and `μ = cardIn M γ ∈ κ`.
    let γ := ZFSet.omega.{u} ∪ θ ∪ β
    have hγM : γ ∈ M := TransitiveModel.union_mem (TransitiveModel.union_mem hW hθM) hβM
    have hγκ : γ ∈ κ := union_mem_of_isOrdinal hκOrd (union_mem_of_isOrdinal hκOrd hWκ hθκ) hβκ
    let μ := cardIn M γ
    have hμM : μ ∈ M := cardIn_mem hγM
    have hμCard : IsCardinalIn M μ := isCardinalIn_cardIn hγM
    have hWSubγ : ZFSet.omega.{u} ⊆ γ := fun z hz =>
      ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hz)))
    have hWμ : ZFSet.omega.{u} ⊆ μ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | heq | hgt
      · exact hμCard.1.isTransitive _ hlt
      · exact heq ▸ fun _ h => h
      · exfalso
        have hWtoμ : HasInjectionIn M ZFSet.omega.{u} μ :=
          hasInjectionIn_trans hW hγM hμM (hasInjectionIn_of_subset hW hWSubγ)
            (hasInjectionIn_cardIn hγM)
        exact (isCardinalIn_alephNatIn (M := M) 0).2 μ hgt hWtoμ
    have hμκ : μ ∈ κ := (cardIn_mem_iff hγM hκM hκOrd).mpr ⟨γ, hγκ, hasInjectionIn_refl hγM⟩
    have hSuccSubκ : cardSuccIn M μ ⊆ κ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isCardinalIn_cardSuccIn hμM).1 hκOrd with
        hlt | heq | hgt
      · exact hκOrd.isTransitive _ hlt
      · exact heq ▸ fun _ h => h
      · exact (hκReg.1.2 μ hμκ (hasInjectionIn_of_mem_cardSuccIn hμM hgt)).elim
    have hθγ : θ ⊆ γ := fun z hz =>
      ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))
    have hβγ : β ⊆ γ := fun z hz => ZFSet.mem_union.mpr (Or.inr hz)
    have hProdInj : HasInjectionIn M (ZFSet.prod θ β) μ :=
      hasInjectionIn_trans (TransitiveModel.prod_mem hθM hβM)
        (TransitiveModel.prod_mem hμM hμM) hμM
        (hasInjectionIn_prod_map hθM hβM hμM hμM
          (hasInjectionIn_trans hθM hγM hμM
            (hasInjectionIn_of_subset hθM hθγ) (hasInjectionIn_cardIn hγM))
          (hasInjectionIn_trans hβM hγM hμM
            (hasInjectionIn_of_subset hβM hβγ) (hasInjectionIn_cardIn hγM)))
        (hasInjectionIn_card_prod_self hμM hμCard hWμ)
    have hFSubPow : TransitiveModel.funsIn M θ β ⊆
        TransitiveModel.powersetIn M (ZFSet.prod θ β) := fun f hf => by
      obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hθM hβM).mp hf
      exact (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hθM hβM)).mpr ⟨hfM, hfF.1⟩
    exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hθM hβM)
      (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hθM hβM)) hκM
      (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hθM hβM) hFSubPow)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hθM hβM))
        (TransitiveModel.powersetIn_mem hμM) hκM
        (hasInjectionIn_powersetIn_of_hasInjectionIn
          (TransitiveModel.prod_mem hθM hβM) hμM hProdInj)
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hμM) (cardSuccIn_mem hμM) hκM
          (hGCH μ hμM hμCard hWμ)
          (hasInjectionIn_of_subset (cardSuccIn_mem hμM) hSuccSubκ)))
  have hUnionInj : HasInjectionIn M (ZFSet.sUnion (ran F)) κ :=
    hasInjectionIn_sUnion_of_indexed_card hκM hκReg.1 hWSubκ hκM (hasInjectionIn_refl hκM)
      hFM (isFunction_of_isFunc hFFunc) (dom_eq_of_isFunc hFFunc) hEach
  exact hasInjectionIn_trans hFA_M hFκ_M hκM hAtoκ
    (hasInjectionIn_trans hFκ_M (TransitiveModel.sUnion_mem (ran_mem hFM)) hκM
      (hasInjectionIn_of_subset hFκ_M hFSub) hUnionInj)

/-- Helper: `ForcesMem poset q (check poset.one (ZFSet.pair x y)) τ` is definable in `M`. -/
theorem definable3_forcesCheckPairMem (poset : ForcingPoset M) {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    Definable3 M (fun q x y => ForcesMem poset q (check poset.one (ZFSet.pair x y)) τ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hCk := definable2_check (M := M) poset.one_mem
  have hFM := definable3_forcesMem poset
  have hFMτ : Definable2 M (fun q c => ForcesMem poset q c τ) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : DefinablePred M (fun ρ =>
      ∃ pr ∈ M, pr = ZFSet.pair (ρ 1) (ρ 2) ∧
      ∃ c ∈ M, c = check poset.one pr ∧ ForcesMem poset (ρ 0) c τ) :=
    (DefinablePred.ex ((Delta0Pred.isPair hT hNe 2 3 0).toDefinable.and
      (DefinablePred.ex ((hCk.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hFMτ.reindex (fun | 0 => 2 | 1 => 0 | n => n)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ =>
    ⟨fun ⟨_, _, h1, _, _, h2, hF⟩ => by dsimp only at h1 h2 hF ⊢; rw [← h1, ← h2]; exact hF,
     fun hF => by
       have hprM := TransitiveModel.pair_mem (hρ 1) (hρ 2)
       exact ⟨_, hprM, rfl, _, check_mem poset.one_mem hprM, rfl, hF⟩⟩

/-- Given a name `τ` whose evaluation `val G τ` is a function `A → B` (with `A, B ∈ M`) and a
condition `p₀ ∈ G`, construct in `M` a function `h : A → P × B` choosing for each `ξ ∈ A` a pair
`(p, y) ∈ P × B` with `p ≤ p₀` and `ForcesMem poset p (check (ξ, y)) τ`. -/
private lemma exists_forced_pair_selector (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {A B τ p₀ : ZFSet.{u}} (hAM : A ∈ M.carrier) (hBM : B ∈ M.carrier)
    (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hp₀G : p₀ ∈ G) (hfFunc : ZFSet.IsFunc A B (val G τ)) :
    ∃ h ∈ M.carrier, ZFSet.IsFunc A (ZFSet.prod poset.P B) h ∧
      ∀ ξ ∈ A, ∀ pr ∈ ZFSet.prod poset.P B, ZFSet.pair ξ pr ∈ h →
        ∃ p ∈ poset.P, ∃ y ∈ B, pr = ZFSet.pair p y ∧ poset.Le p p₀ ∧
          ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hT poset.P_mem hp₀P
  let PB := ZFSet.prod poset.P B
  have hPBM : PB ∈ M.carrier := TransitiveModel.prod_mem poset.P_mem hBM
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hPBM
  have hFPM := definable3_forcesCheckPairMem poset hτM
  have hLe : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) p₀) :=
    ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable.reindex
      (fun | 0 => 1 | 1 => 0 | n => n)).spec hp₀M |>.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
  have hG2 : Definable2 M.carrier (fun ξ pr =>
      ∃ p ∈ poset.P, ∃ y ∈ B, pr = ZFSet.pair p y ∧ poset.Le p p₀ ∧
        ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ) :=
    (DefinablePred.bex_const hT poset.P_mem
      (DefinablePred.bex_const hT hBM
        ((Delta0Pred.isPair hT hNe 1 0 3).toDefinable.and
          ((hLe.reindex (fun | 0 => 1 | n => n)).and
            (hFPM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  let h := ZFSet.sep (fun z =>
      ∃ ξ ∈ A, ∃ pr ∈ PB, z = ZFSet.pair ξ pr ∧
        ∃ ι ∈ θ, ZFSet.pair ι pr ∈ W ∧
          (∃ p ∈ poset.P, ∃ y ∈ B, pr = ZFSet.pair p y ∧ poset.Le p p₀ ∧
            ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ) ∧
          ∀ ι' ∈ ι, ∀ pr' ∈ PB, ZFSet.pair ι' pr' ∈ W →
            ¬ (∃ p ∈ poset.P, ∃ y ∈ B, pr' = ZFSet.pair p y ∧ poset.Le p p₀ ∧
              ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ))
    (ZFSet.prod A PB)
  have hhM : h ∈ M.carrier := by
    have hD1 : Definable1 M.carrier (fun z =>
        ∃ ξ ∈ A, ∃ pr ∈ PB, z = ZFSet.pair ξ pr ∧
          ∃ ι ∈ θ, ZFSet.pair ι pr ∈ W ∧
            (∃ p ∈ poset.P, ∃ y ∈ B, pr = ZFSet.pair p y ∧ poset.Le p p₀ ∧
              ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ) ∧
            ∀ ι' ∈ ι, ∀ pr' ∈ PB, ZFSet.pair ι' pr' ∈ W →
              ¬ (∃ p ∈ poset.P, ∃ y ∈ B, pr' = ZFSet.pair p y ∧ poset.Le p p₀ ∧
                ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ)) :=
      (DefinablePred.bex_const hT hAM
        (DefinablePred.bex_const hT hPBM
          ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hT hθM
              ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).toDefinable.and
                ((hG2.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
                  (DefinablePred.ball hT 0
                    (DefinablePred.ball_const hT hPBM
                      ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.imp
                        (hG2.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hAM hPBM)
  have hExGood : ∀ ξ ∈ A, ∃ pr ∈ PB, ∃ p ∈ poset.P, ∃ y ∈ B, pr = ZFSet.pair p y ∧
      poset.Le p p₀ ∧ ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ := by
    intro ξ hξ
    obtain ⟨y, hξy, _⟩ := hfFunc.2 ξ hξ
    have hyB : y ∈ B := (ZFSet.pair_mem_prod.mp (hfFunc.1 hξy)).2
    have hprM : ZFSet.pair ξ y ∈ M.carrier :=
      TransitiveModel.pair_mem (hT hAM hξ) (hT hBM hyB)
    have hValMem : val G (check poset.one (ZFSet.pair ξ y)) ∈ val G τ := by
      rw [val_check hG.one_mem]; exact hξy
    obtain ⟨q, hqG, hqF⟩ := (truth_mem hG (check_mem poset.one_mem hprM) hτM
      (isName_check poset.one_mem_P _) hτName).mp hValMem
    obtain ⟨p, hpP, hpq, hpp₀⟩ := hG.compat hqG hp₀G
    exact ⟨ZFSet.pair p y, ZFSet.pair_mem_prod.mpr ⟨hpP, hyB⟩, p, hpP, y, hyB, rfl, hpp₀,
      hqF.mono hpq⟩
  refine ⟨h, hhM, ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩, fun ξ _ pr _ hmem => ?_⟩
  · obtain ⟨pr₀, hpr₀PB, hGood₀⟩ := hExGood ξ hξ
    obtain ⟨ι₀, hι₀θ, hι₀pr₀⟩ := hWSurj pr₀ hpr₀PB
    let S : Set ZFSet.{u} := {ι | ι ∈ θ ∧ ∃ pr ∈ PB, ZFSet.pair ι pr ∈ W ∧
      ∃ p ∈ poset.P, ∃ y ∈ B, pr = ZFSet.pair p y ∧ poset.Le p p₀ ∧
        ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ}
    have hSne : S.Nonempty := ⟨ι₀, hι₀θ, pr₀, hpr₀PB, hι₀pr₀, hGood₀⟩
    let ι := ZFSet.mem_wf.min S hSne
    obtain ⟨hιθ, pr, hprPB, hιpr, hGood⟩ := ZFSet.mem_wf.min_mem S hSne
    have hMin : ∀ ι' ∈ ι, ∀ pr' ∈ PB, ZFSet.pair ι' pr' ∈ W →
        ¬ (∃ p ∈ poset.P, ∃ y ∈ B, pr' = ZFSet.pair p y ∧ poset.Le p p₀ ∧
          ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ) :=
      fun ι' hι' pr' hpr' hW' hG' =>
        ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hιθ hι', pr', hpr', hW', hG'⟩ hι'
    refine ⟨pr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hprPB⟩,
      ξ, hξ, pr, hprPB, rfl, ι, hιθ, hιpr, hGood, hMin⟩, fun pr' hpr' => ?_⟩
    obtain ⟨_, _, _, _, _, hp', ι', hι'θ, hι'pr', hGood', hMin'⟩ := ZFSet.mem_sep.mp hpr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hιEq : ι' = ι := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι'θ) (hθOrd.mem hιθ) with
        hlt | heq | hgt
      · exact (hMin ι' hlt pr'
          (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hpr')).2 hι'pr' hGood').elim
      · exact heq
      · exact (hMin' ι hgt pr hprPB hιpr hGood).elim
    exact (isFunction_of_isFunc hWFunc).2 ι pr' pr (hιEq ▸ hι'pr') hιpr
  · obtain ⟨_, _, _, _, _, hp', _, _, _, hGood, _⟩ := ZFSet.mem_sep.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact hGood

/-- Any forcing poset `poset` in `M` with `|poset.P| ≤ μ` (for an infinite cardinal `μ` in `M`)
preserves every cardinal `lam > μ` of `M`. -/
theorem small_poset_preserves_cardinals_gt (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {μ : ZFSet.{u}} (hμM : μ ∈ M.carrier) (hμCard : IsCardinalIn M.carrier μ)
    (hWμ : ZFSet.omega.{u} ⊆ μ) (hPμ : HasInjectionIn M.carrier poset.P μ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {lam : ZFSet.{u}} (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam)
    (hμlt : μ ∈ lam) :
    IsCardinalIn (M.extend poset hG).carrier lam := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  refine ⟨hlamCard.1, fun α hαlam ⟨f, hfMG, hfInj⟩ => ?_⟩
  have hαM : α ∈ M.carrier := hT hlamM hαlam
  have hfMG' : f ∈ MG := hfMG
  obtain ⟨τ, hτM, hτName, hvalτ⟩ := hfMG
  have hInjForm : ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      IsInjection lam α (val G' τ) := by
    let φ : ZFFormula :=
      ZFFormula.and (isFunc 0 1 2)
        (ball 0 (ball 1 (ball 3
          ((ZFFormula.and (pairMemF 2 0 5) (pairMemF 1 0 5)).imp (.eq 2 1)))))
    have hReal : ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {ρ : ℕ → ZFSet.{u}},
        ρ 0 ∈ N → ρ 1 ∈ N → ρ 2 ∈ N → (Realize N φ ρ ↔ IsInjection (ρ 0) (ρ 1) (ρ 2)) := by
      intro N _ ρ h0 h1 h2
      have hTN := TransitiveModel.trans (M := N)
      dsimp only [φ]
      rw [realize_and, realize_isFunc hTN h0 h1 h2,
        realize_ball_of_transitive hTN h0, IsInjection]
      refine and_congr_right fun _ => forall_congr' fun x₁ => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTN (by simpa using h0)]
      refine forall_congr' fun x₂ => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTN (by simpa using h1)]
      refine forall_congr' fun y => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_and, realize_pairMemF (by simpa using h2),
        realize_pairMemF (by simpa using h2), realize_eq]
      simp only [envCons_zero, envCons_succ, and_imp]
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => check poset.one lam
      | 1 => check poset.one α
      | 2 => τ
      | _ => ∅
    have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact check_mem poset.one_mem hlamM | exact check_mem poset.one_mem hαM
              | exact hτM | exact TransitiveModel.empty_mem M.carrier
    have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact isName_check poset.one_mem_P _ | exact hτName
              | exact isName_empty poset.P
    have hEval : Realize MG φ (val G ∘ σ) := by
      rw [hReal (by simp [σ, val_check hG.one_mem, hSub hlamM])
        (by simp [σ, val_check hG.one_mem, hSub hαM]) (by simpa [σ, hvalτ] using hfMG')]
      simpa [σ, val_check hG.one_mem, hvalτ] using hfInj
    obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
    refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
    have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
      (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
    have : TransitiveModel (M.extend poset hG').carrier := (M.extend poset hG').model
    have hSub' : M.carrier ⊆ (M.extend poset hG').carrier :=
      subset_genericExtension poset hG'.one_mem
    have hτG' : val G' τ ∈ (M.extend poset hG').carrier := ⟨τ, hτM, hτName, rfl⟩
    rw [hReal (by simp [σ, val_check hG'.one_mem, hSub' hlamM])
      (by simp [σ, val_check hG'.one_mem, hSub' hαM]) (by simpa [σ] using hτG')] at hEval'
    simpa [σ, val_check hG'.one_mem] using hEval'
  obtain ⟨p₀, hp₀G, hp₀Inj⟩ := hInjForm
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  let PA := ZFSet.prod poset.P α
  have hPAM : PA ∈ M.carrier := TransitiveModel.prod_mem poset.P_mem hαM
  obtain ⟨h, hhM, hhFunc, hhSpec⟩ := exists_forced_pair_selector M poset hG hlamM hαM
    hτM hτName hp₀G (hvalτ ▸ hfInj.1)
  have hhInj : IsInjection lam PA h := by
    refine ⟨hhFunc, fun ξ₁ hξ₁ ξ₂ hξ₂ pr hpr h1 h2 => ?_⟩
    obtain ⟨p, hpP, y, hyα, rfl, hpp₀, hpF1⟩ := hhSpec ξ₁ hξ₁ pr hpr h1
    obtain ⟨p', _, y', _, hpeq, _, hpF2⟩ := hhSpec ξ₂ hξ₂ (ZFSet.pair p y) hpr h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hpP
    have hInjG' := hp₀Inj hG' (hG'.upward hpG' hp₀P hpp₀)
    have hpr1M := TransitiveModel.pair_mem (hT hlamM hξ₁) (hT hαM hyα)
    have hpr2M := TransitiveModel.pair_mem (hT hlamM hξ₂) (hT hαM hyα)
    have hm1 : ZFSet.pair ξ₁ y ∈ val G' τ := by
      rw [← val_check hG'.one_mem (x := ZFSet.pair ξ₁ y)]
      exact (truth_mem hG' (check_mem poset.one_mem hpr1M) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG', hpF1⟩
    have hm2 : ZFSet.pair ξ₂ y ∈ val G' τ := by
      rw [← val_check hG'.one_mem (x := ZFSet.pair ξ₂ y)]
      exact (truth_mem hG' (check_mem poset.one_mem hpr2M) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG', hpF2⟩
    exact hInjG'.2 ξ₁ hξ₁ ξ₂ hξ₂ y hyα hm1 hm2
  let γ := μ ∪ α
  have hγM : γ ∈ M.carrier := TransitiveModel.union_mem hμM hαM
  have hγlam : γ ∈ lam := union_mem_of_isOrdinal hlamCard.1 hμlt hαlam
  let ν := cardIn M.carrier γ
  have hνM : ν ∈ M.carrier := cardIn_mem hγM
  have hνCard : IsCardinalIn M.carrier ν := isCardinalIn_cardIn hγM
  have hνlam : ν ∈ lam :=
    (cardIn_mem_iff hγM hlamM hlamCard.1).mpr ⟨γ, hγlam, hasInjectionIn_refl hγM⟩
  have hWν : ZFSet.omega.{u} ⊆ ν := by
    have hμSubγ : μ ⊆ γ := fun z hz => ZFSet.mem_union.mpr (Or.inl hz)
    have hμν : HasInjectionIn M.carrier μ ν :=
      hasInjectionIn_trans hμM hγM hνM (hasInjectionIn_of_subset hμM hμSubγ)
        (hasInjectionIn_cardIn hγM)
    rcases ZFSet.IsOrdinal.mem_trichotomous hμCard.1 hνCard.1 with hlt | heq | hgt
    · exact fun z hz => hνCard.1.isTransitive _ hlt (hWμ hz)
    · exact heq ▸ hWμ
    · exact (hμCard.2 ν hgt hμν).elim
  have hPAν : HasInjectionIn M.carrier PA ν :=
    hasInjectionIn_trans hPAM (TransitiveModel.prod_mem hνM hνM) hνM
      (hasInjectionIn_prod_map poset.P_mem hαM hνM hνM
        (hasInjectionIn_trans poset.P_mem hμM hνM hPμ
          (hasInjectionIn_trans hμM hγM hνM
            (hasInjectionIn_of_subset hμM fun z hz => ZFSet.mem_union.mpr (Or.inl hz))
            (hasInjectionIn_cardIn hγM)))
        (hasInjectionIn_trans hαM hγM hνM
          (hasInjectionIn_of_subset hαM fun z hz => ZFSet.mem_union.mpr (Or.inr hz))
          (hasInjectionIn_cardIn hγM)))
      (hasInjectionIn_card_prod_self hνM hνCard hWν)
  exact hlamCard.2 ν hνlam (hasInjectionIn_trans hlamM hPAM hνM ⟨h, hhM, hhInj⟩ hPAν)

/-- Extract a condition `p₀ ∈ G` forcing that `val G' τ` is an injection `lamp → S` with pairwise
incomparable range. -/
private lemma exists_p0_forces_antichain_inj (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {lamp S τ : ZFSet.{u}} (hlampM : lamp ∈ M.carrier) (hSM : S ∈ M.carrier)
    (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hfS : IsInjection lamp S (val G τ) ∧
      ∀ ξ₁ ∈ lamp, ∀ ξ₂ ∈ lamp, ξ₁ ≠ ξ₂ →
        ∀ s₁ ∈ S, ∀ s₂ ∈ S, ZFSet.pair ξ₁ s₁ ∈ val G τ → ZFSet.pair ξ₂ s₂ ∈ val G τ →
          ¬ s₁ ⊆ s₂) :
    ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      IsInjection lamp S (val G' τ) ∧
      ∀ ξ₁ ∈ lamp, ∀ ξ₂ ∈ lamp, ξ₁ ≠ ξ₂ →
        ∀ s₁ ∈ S, ∀ s₂ ∈ S, ZFSet.pair ξ₁ s₁ ∈ val G' τ → ZFSet.pair ξ₂ s₂ ∈ val G' τ →
          ¬ s₁ ⊆ s₂ := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  let φ : ZFFormula :=
    ZFFormula.and (ZFFormula.and (isFunc 0 1 2)
      (ball 0 (ball 1 (ball 3
        ((ZFFormula.and (pairMemF 2 0 5) (pairMemF 1 0 5)).imp (.eq 2 1))))))
      (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
        (ball 3 (ball 4 ((ZFFormula.and (pairMemF 3 1 6) (pairMemF 2 0 6)).imp
          (ZFFormula.not (subset 1 0))))))))
  have hReal : ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {ρ : ℕ → ZFSet.{u}},
      ρ 0 ∈ N → ρ 1 ∈ N → ρ 2 ∈ N →
      (Realize N φ ρ ↔ IsInjection (ρ 0) (ρ 1) (ρ 2) ∧
        ∀ ξ₁ ∈ ρ 0, ∀ ξ₂ ∈ ρ 0, ξ₁ ≠ ξ₂ →
          ∀ s₁ ∈ ρ 1, ∀ s₂ ∈ ρ 1, ZFSet.pair ξ₁ s₁ ∈ ρ 2 → ZFSet.pair ξ₂ s₂ ∈ ρ 2 →
            ¬ s₁ ⊆ s₂) := by
    intro N _ ρ h0 h1 h2
    have hTN := TransitiveModel.trans (M := N)
    dsimp only [φ]
    rw [realize_and, realize_and, realize_isFunc hTN h0 h1 h2,
      realize_ball_of_transitive hTN h0, realize_ball_of_transitive hTN h0, IsInjection]
    refine and_congr (and_congr_right fun _ => ?_) ?_
    · refine forall_congr' fun x₁ => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTN (by simpa using h0)]
      refine forall_congr' fun x₂ => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTN (by simpa using h1)]
      refine forall_congr' fun y => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_and, realize_pairMemF (by simpa using h2),
        realize_pairMemF (by simpa using h2), realize_eq]
      simp only [envCons_zero, envCons_succ, and_imp]
    · refine forall_congr' fun ξ₁ => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTN (by simpa using h0)]
      refine forall_congr' fun ξ₂ => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_not, realize_eq, realize_ball_of_transitive hTN (by simpa using h1)]
      refine imp_congr_right fun _ => forall_congr' fun s₁ => imp_congr_right fun hs₁ => ?_
      rw [realize_ball_of_transitive hTN (by simpa using h1)]
      refine forall_congr' fun s₂ => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_and, realize_pairMemF (by simpa using h2),
        realize_pairMemF (by simpa using h2), realize_not,
        realize_subset hTN (by simpa using hTN h1 hs₁)]
      simp only [envCons_zero, envCons_succ, and_imp]
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => check poset.one lamp
    | 1 => check poset.one S
    | 2 => τ
    | _ => ∅
  have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _ | _ <;>
      first | exact check_mem poset.one_mem hlampM | exact check_mem poset.one_mem hSM
            | exact hτM | exact TransitiveModel.empty_mem M.carrier
  have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
    rcases i with _ | _ | _ | _ <;>
      first | exact isName_check poset.one_mem_P _ | exact hτName | exact isName_empty poset.P
  have hτG : val G τ ∈ MG := ⟨τ, hτM, hτName, rfl⟩
  have hEval : Realize MG φ (val G ∘ σ) := by
    rw [hReal (by simp [σ, val_check hG.one_mem, hSub hlampM])
      (by simp [σ, val_check hG.one_mem, hSub hSM]) (by simpa [σ] using hτG)]
    simpa [σ, val_check hG.one_mem] using hfS
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
  refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
  have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
    (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
  have : TransitiveModel (M.extend poset hG').carrier := (M.extend poset hG').model
  have hSub' : M.carrier ⊆ (M.extend poset hG').carrier :=
    subset_genericExtension poset hG'.one_mem
  have hτG' : val G' τ ∈ (M.extend poset hG').carrier := ⟨τ, hτM, hτName, rfl⟩
  rw [hReal (by simp [σ, val_check hG'.one_mem, hSub' hlampM])
    (by simp [σ, val_check hG'.one_mem, hSub' hSM]) (by simpa [σ] using hτG')] at hEval'
  simpa [σ, val_check hG'.one_mem] using hEval'

/-- Second-coordinate projection of a fiber `B ⊆ {p} × S` into `Sp = {s ∈ S | (p, s) ∈ B}`. -/
private lemma hasInjectionIn_pair_fiber {M : Set ZFSet.{u}} [TransitiveModel M]
    {p S B Sp : ZFSet.{u}} (hpM : p ∈ M) (hBM : B ∈ M) (hSpM : Sp ∈ M)
    (hBSub : ∀ pr ∈ B, ∃ s ∈ S, pr = ZFSet.pair p s)
    (hSpMem : ∀ s, s ∈ Sp ↔ s ∈ S ∧ ZFSet.pair p s ∈ B) :
    HasInjectionIn M B Sp := by
  let proj := ZFSet.sep (fun z => ∃ s ∈ Sp, z = ZFSet.pair (ZFSet.pair p s) s) (ZFSet.prod B Sp)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ ps ∈ ρ 2, ps = ZFSet.pair (ρ 3) s ∧ ρ 0 = ZFSet.pair ps s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 5 1 0).and (PureDelta0.isPair 0 1 2)))
    have hD := hRaw.toDefinable1 (M := M) [Sp, B, p] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hSpM
      · exact hBM
      · exact hpM)
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun z _ => ?_)
      (TransitiveModel.prod_mem hBM hSpM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · rintro ⟨s, hs, _, _, rfl, hz⟩; exact ⟨s, hs, hz⟩
    · rintro ⟨s, hs, hz⟩; exact ⟨s, hs, ZFSet.pair p s, (hSpMem s).mp hs |>.2, rfl, hz⟩
  refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩, fun pr₁ _ pr₂ _ s _ h1 h2 => ?_⟩
  · obtain ⟨s, hsS, rfl⟩ := hBSub pr hpr
    have hsSp : s ∈ Sp := (hSpMem s).mpr ⟨hsS, hpr⟩
    refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hsSp⟩, s, hsSp, rfl⟩,
      fun s' hs' => ?_⟩
    obtain ⟨_, _, _, hp''⟩ := ZFSet.mem_sep.mp hs'
    obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hp''
    exact hp2.trans (ZFSet.pair_inj.mp hp1).2.symm
  · obtain ⟨_, s₁, _, hp1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, s₂, _, hp2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    rfl

/-- Any forcing poset `poset` in `M` with `|poset.P| ≤ lam` (where `lam` is an infinite cardinal in
`M` and `cardSuccIn M[G] lam = cardSuccIn M lam`) preserves any normal binary `lam⁺`-Souslin tree
`S ∈ M`. -/
theorem small_poset_preserves_higherSouslinTree (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {lam S : ZFSet.{u}} (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam)
    (hWlam : ZFSet.omega.{u} ⊆ lam) (hPlam : HasInjectionIn M.carrier poset.P lam)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hSuccEq : cardSuccIn (M.extend poset hG).carrier lam = cardSuccIn M.carrier lam)
    (hSM : S ∈ M.carrier) (hS : IsHigherBinarySouslinTreeIn M.carrier lam S) :
    IsHigherBinarySouslinTreeIn (M.extend poset hG).carrier lam S := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  let lamp := cardSuccIn M.carrier lam
  have hlampM : lamp ∈ M.carrier := cardSuccIn_mem hlamM
  obtain ⟨hNodes, hNeS, hInit, hSplit, hNorm, hAnti⟩ := hS
  refine ⟨hSuccEq ▸ hNodes, hNeS, hInit, hSplit, hSuccEq ▸ hNorm, ?_⟩
  intro A hAMG hASub hAAnti
  by_contra hNotInj
  have hLampInjA : HasInjectionIn MG lamp A := by
    have h := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (M := MG) hAMG (hSub hlamM) hNotInj
    rwa [hSuccEq] at h
  obtain ⟨f, hfMG, hfInj⟩ := hLampInjA
  have hfS : IsInjection lamp S f ∧ ∀ ξ₁ ∈ lamp, ∀ ξ₂ ∈ lamp, ξ₁ ≠ ξ₂ →
      ∀ s₁ ∈ S, ∀ s₂ ∈ S, ZFSet.pair ξ₁ s₁ ∈ f → ZFSet.pair ξ₂ s₂ ∈ f → ¬ s₁ ⊆ s₂ := by
    refine ⟨⟨⟨fun pr hpr => by
      obtain ⟨ξ, hξ, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, hASub hs⟩, hfInj.1.2⟩,
      fun x₁ hx₁ x₂ hx₂ y _ h1 h2 =>
        hfInj.2 x₁ hx₁ x₂ hx₂ y (ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)).2 h1 h2⟩,
      fun ξ₁ hξ₁ ξ₂ hξ₂ hne s₁ _ s₂ _ h1 h2 => by
        have hs₁A := (ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)).2
        have hs₂A := (ZFSet.pair_mem_prod.mp (hfInj.1.1 h2)).2
        refine hAAnti s₁ hs₁A s₂ hs₂A (fun heq => hne ?_)
        exact hfInj.2 ξ₁ hξ₁ ξ₂ hξ₂ s₁ hs₁A h1 (heq ▸ h2)⟩
  obtain ⟨τ, hτM, hτName, hvalτ⟩ := hfMG
  obtain ⟨p₀, hp₀G, hp₀Spec⟩ := exists_p0_forces_antichain_inj M poset hG hlampM hSM hτM hτName
    (hvalτ ▸ hfS)
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  obtain ⟨h, hhM, hhFunc, hhSpec⟩ := exists_forced_pair_selector M poset hG hlampM hSM
    hτM hτName hp₀G (hvalτ ▸ hfS.1.1)
  have hhInj : IsInjection lamp (ran h) h := by
    refine ⟨⟨fun z hz => by
      obtain ⟨ξ, hξ, pr, _, rfl⟩ := ZFSet.mem_prod.mp (hhFunc.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_ran.mpr ⟨ξ, hz⟩⟩, hhFunc.2⟩,
      fun ξ₁ hξ₁ ξ₂ hξ₂ pr _ h1 h2 => ?_⟩
    have hprPS : pr ∈ ZFSet.prod poset.P S := (ZFSet.pair_mem_prod.mp (hhFunc.1 h1)).2
    obtain ⟨p, hpP, s, hsS, rfl, hpp₀, hpF1⟩ := hhSpec ξ₁ hξ₁ pr hprPS h1
    obtain ⟨p', _, s', _, hpeq, _, hpF2⟩ := hhSpec ξ₂ hξ₂ (ZFSet.pair p s) hprPS h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hpP
    have hSpecG' := hp₀Spec hG' (hG'.upward hpG' hp₀P hpp₀)
    have hpr1M := TransitiveModel.pair_mem (hT hlampM hξ₁) (hT hSM hsS)
    have hpr2M := TransitiveModel.pair_mem (hT hlampM hξ₂) (hT hSM hsS)
    have hm1 : ZFSet.pair ξ₁ s ∈ val G' τ := by
      rw [← val_check hG'.one_mem (x := ZFSet.pair ξ₁ s)]
      exact (truth_mem hG' (check_mem poset.one_mem hpr1M) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG', hpF1⟩
    have hm2 : ZFSet.pair ξ₂ s ∈ val G' τ := by
      rw [← val_check hG'.one_mem (x := ZFSet.pair ξ₂ s)]
      exact (truth_mem hG' (check_mem poset.one_mem hpr2M) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG', hpF2⟩
    exact hSpecG'.1.2 ξ₁ hξ₁ ξ₂ hξ₂ s hsS hm1 hm2
  let F := ZFSet.sep (fun z =>
      ∃ p ∈ poset.P, ∃ B ∈ TransitiveModel.powersetIn M.carrier (ran h), z = ZFSet.pair p B ∧
        ∀ pr ∈ ran h, (pr ∈ B ↔ ∃ s ∈ S, pr = ZFSet.pair p s))
    (ZFSet.prod poset.P (TransitiveModel.powersetIn M.carrier (ran h)))
  have hRanM : ran h ∈ M.carrier := ran_mem hhM
  have hPowRanM : TransitiveModel.powersetIn M.carrier (ran h) ∈ M.carrier :=
    TransitiveModel.powersetIn_mem hRanM
  have hFM : F ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair p B ∧
          ∀ pr ∈ ρ 3, (pr ∈ B ↔ ∃ s ∈ ρ 4, pr = ZFSet.pair p s)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 7 (PureDelta0.isPair 3 0 1))))))
    have hD := hRaw.toDefinable1 (M := M.carrier)
      [poset.P, TransitiveModel.powersetIn M.carrier (ran h), ran h, S] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact poset.P_mem
      · exact hPowRanM
      · exact hRanM
      · exact hSM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem poset.P_mem hPowRanM)
  have hFFunc : ZFSet.IsFunc poset.P (TransitiveModel.powersetIn M.carrier (ran h)) F := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    let B := ZFSet.sep (fun pr => ∃ s ∈ S, pr = ZFSet.pair p s) (ran h)
    have hBM : B ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ s ∈ ρ 1, ρ 0 = ZFSet.pair (ρ 2) s) :=
        PureDelta0.bex 1 (PureDelta0.isPair 3 0 1)
      have hD := hRaw.toDefinable1 (M := M.carrier) [S, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hSM
        · exact hT poset.P_mem hp)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hRanM
    have hBIn : B ∈ TransitiveModel.powersetIn M.carrier (ran h) :=
      (TransitiveModel.mem_powersetIn hRanM).mpr ⟨hBM, ZFSet.sep_subset⟩
    refine ⟨B, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hBIn⟩,
      p, hp, B, hBIn, rfl, fun pr hpr => by simp [B, ZFSet.mem_sep, hpr]⟩, fun B' hB' => ?_⟩
    obtain ⟨_, _, _, _, hB'In, hp', hiff⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hB'Sub := ((TransitiveModel.mem_powersetIn hRanM).mp hB'In).2
    ext pr; constructor
    · intro hpr
      exact ZFSet.mem_sep.mpr ⟨hB'Sub hpr, (hiff pr (hB'Sub hpr)).mp hpr⟩
    · intro hpr
      obtain ⟨hprRan, hex⟩ := ZFSet.mem_sep.mp hpr
      exact (hiff pr hprRan).mpr hex
  have hRanSub : ran h ⊆ ZFSet.sUnion (ran F) := fun pr hpr => by
    obtain ⟨ξ, hξpr⟩ := mem_ran.mp hpr
    have hξL := (ZFSet.pair_mem_prod.mp (hhFunc.1 hξpr)).1
    have hprPS := (ZFSet.pair_mem_prod.mp (hhFunc.1 hξpr)).2
    obtain ⟨p, hpP, s, hsS, rfl, _, _⟩ := hhSpec ξ hξL pr hprPS hξpr
    obtain ⟨B, hpB, _⟩ := hFFunc.2 p hpP
    obtain ⟨_, _, _, _, _, hp'', hiff⟩ := ZFSet.mem_sep.mp hpB
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp''
    exact ZFSet.mem_sUnion.mpr ⟨B, mem_ran.mpr ⟨p, hpB⟩, (hiff _ hpr).mpr ⟨s, hsS, rfl⟩⟩
  have hEachLam : ∀ p ∈ poset.P, HasInjectionIn M.carrier (apply F p) lam := by
    intro p hpP
    have hpB : ZFSet.pair p (apply F p) ∈ F :=
      pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hpP)
    obtain ⟨_, _, _, _, hBIn, hp', hiff⟩ := ZFSet.mem_sep.mp hpB
    obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hp'
    have hBM : apply F p ∈ M.carrier :=
      ((TransitiveModel.mem_powersetIn hRanM).mp (hBEq ▸ hBIn)).1
    have hBSub : apply F p ⊆ ran h :=
      ((TransitiveModel.mem_powersetIn hRanM).mp (hBEq ▸ hBIn)).2
    let Sp := ZFSet.sep (fun s => ZFSet.pair p s ∈ apply F p) S
    have hSpM : Sp ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) :=
        PureDelta0.pair_mem 1 0 2
      have hD := hRaw.toDefinable1 (M := M.carrier) [p, apply F p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hT poset.P_mem hpP
        · exact hBM)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hSM
    have hSpAnti : ∀ s₁ ∈ Sp, ∀ s₂ ∈ Sp, s₁ ≠ s₂ → ¬ s₁ ⊆ s₂ := by
      intro s₁ hs₁ s₂ hs₂ hne
      obtain ⟨hs₁S, hps₁⟩ := ZFSet.mem_sep.mp hs₁
      obtain ⟨hs₂S, hps₂⟩ := ZFSet.mem_sep.mp hs₂
      obtain ⟨ξ₁, hξ₁⟩ := mem_ran.mp (hBSub hps₁)
      obtain ⟨ξ₂, hξ₂⟩ := mem_ran.mp (hBSub hps₂)
      have hξ₁L := (ZFSet.pair_mem_prod.mp (hhFunc.1 hξ₁)).1
      have hξ₂L := (ZFSet.pair_mem_prod.mp (hhFunc.1 hξ₂)).1
      obtain ⟨p1, _, s1', _, hpeq1, hpp₀, hpF1⟩ :=
        hhSpec ξ₁ hξ₁L _ (ZFSet.pair_mem_prod.mpr ⟨hpP, hs₁S⟩) hξ₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq1
      obtain ⟨p2, _, s2', _, hpeq2, _, hpF2⟩ :=
        hhSpec ξ₂ hξ₂L _ (ZFSet.pair_mem_prod.mpr ⟨hpP, hs₂S⟩) hξ₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq2
      obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hpP
      have hSpecG' := hp₀Spec hG' (hG'.upward hpG' hp₀P hpp₀)
      have hm1 : ZFSet.pair ξ₁ s₁ ∈ val G' τ := by
        rw [← val_check hG'.one_mem (x := ZFSet.pair ξ₁ s₁)]
        exact (truth_mem hG'
          (check_mem poset.one_mem (TransitiveModel.pair_mem (hT hlampM hξ₁L) (hT hSM hs₁S)))
          hτM (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG', hpF1⟩
      have hm2 : ZFSet.pair ξ₂ s₂ ∈ val G' τ := by
        rw [← val_check hG'.one_mem (x := ZFSet.pair ξ₂ s₂)]
        exact (truth_mem hG'
          (check_mem poset.one_mem (TransitiveModel.pair_mem (hT hlampM hξ₂L) (hT hSM hs₂S)))
          hτM (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG', hpF2⟩
      have hξne : ξ₁ ≠ ξ₂ := fun hEq =>
        hne ((isFunction_of_isFunc hSpecG'.1.1).2 ξ₁ s₁ s₂ hm1 (hEq ▸ hm2))
      exact hSpecG'.2 ξ₁ hξ₁L ξ₂ hξ₂L hξne s₁ hs₁S s₂ hs₂S hm1 hm2
    have hSpLam : HasInjectionIn M.carrier Sp lam := hAnti Sp hSpM ZFSet.sep_subset hSpAnti
    have hProj : HasInjectionIn M.carrier (apply F p) Sp :=
      hasInjectionIn_pair_fiber (hT poset.P_mem hpP) hBM hSpM
        (fun pr hpr => (hiff pr (hBSub hpr)).mp (hBEq ▸ hpr))
        (fun s => ZFSet.mem_sep)
    exact hasInjectionIn_trans hBM hSpM hlamM hProj hSpLam
  have hRanLam : HasInjectionIn M.carrier (ran h) lam :=
    hasInjectionIn_trans hRanM (TransitiveModel.sUnion_mem (ran_mem hFM)) hlamM
      (hasInjectionIn_of_subset hRanM hRanSub)
      (hasInjectionIn_sUnion_of_indexed_card hlamM hlamCard hWlam poset.P_mem hPlam
        hFM (isFunction_of_isFunc hFFunc) (dom_eq_of_isFunc hFFunc) hEachLam)
  exact not_hasInjectionIn_cardSuccIn hlamM
    (hasInjectionIn_trans hlampM hRanM hlamM ⟨h, hhM, hhInj⟩ hRanLam)

end GCHArithmeticAndSmallPoset

/-!
## Part 3: Forcing a Normal Binary `κ⁺`-Souslin Tree Preserving Cardinals and `GCH`

Given a regular uncountable cardinal `κ ∈ M` in a model of `GCH`, we define the forcing poset
`higherSouslinPoset M κ` whose conditions are normal binary trees of height `α + 1 < κ⁺`, size
`≤ κ`, and closed under cofinal branches of cofinality `< κ` at every limit level `γ ≤ α`.
-/

section HigherSouslinPoset

/-- Von Neumann ordinal successor `x + 1 = insert x x`. -/
def zfSucc (x : ZFSet.{u}) : ZFSet.{u} := insert x x

lemma mem_zfSucc {x z : ZFSet.{u}} : z ∈ zfSucc x ↔ z = x ∨ z ∈ x := ZFSet.mem_insert_iff

lemma mem_zfSucc_self (x : ZFSet.{u}) : x ∈ zfSucc x := ZFSet.mem_insert_iff.mpr (Or.inl rfl)

lemma isOrdinal_zfSucc {x : ZFSet.{u}} (hx : ZFSet.IsOrdinal x) : ZFSet.IsOrdinal (zfSucc x) :=
  ZFSet.isOrdinal_succ hx

lemma zfSucc_mem_of_isCard {M : Set ZFSet.{u}} [TransitiveModel M] {κ α : ZFSet.{u}}
    (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ) (hα : α ∈ κ) :
    zfSucc α ∈ κ := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hαOrd : ZFSet.IsOrdinal α := hκCard.1.mem hα
  have hsOrd : ZFSet.IsOrdinal (zfSucc α) := isOrdinal_zfSucc hαOrd
  rcases ZFSet.IsOrdinal.mem_trichotomous hsOrd hκCard.1 with hlt | heq | hgt
  · exact hlt
  · exfalso
    have hWα : ZFSet.omega.{u} ⊆ α := by
      intro n hn
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hnsκ : zfSucc (zfNat.{u} k) ∈ zfSucc α := heq ▸ hWκ (zfNat_mem_omega (k + 1))
      rcases mem_zfSucc.mp hnsκ with hEq | hIn
      · exact hEq ▸ mem_zfSucc_self (zfNat.{u} k)
      · exact hαOrd.isTransitive _ hIn (mem_zfSucc_self (zfNat.{u} k))
    have hαM : α ∈ M := hT hκM hα
    have hWM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    let f := ZFSet.sep (fun z =>
        ∃ x ∈ zfSucc α, ∃ y ∈ α, z = ZFSet.pair x y ∧
          ((x = α ∧ y = ∅) ∨
           (x ∈ ZFSet.omega.{u} ∧ y = zfSucc x) ∨
           (x ≠ α ∧ x ∉ ZFSet.omega.{u} ∧ y = x)))
      (ZFSet.prod (zfSucc α) α)
    have hfM : f ∈ M := by
      have hIsSucc : Delta0Pred M (fun ρ => ρ 0 = zfSucc (ρ 1)) :=
        ((Delta0Pred.mem hNe 1 0).and
          ((Delta0Pred.ball hT 1 (Delta0Pred.mem hNe 0 1)).and
            (Delta0Pred.ball hT 0 ((Delta0Pred.mem hNe 0 2).or (Delta0Pred.eq hNe 0 2))))).of_iff
          fun ρ _ => by
            simp only [envCons_zero, envCons_succ]
            constructor
            · rintro ⟨h10, hsub, hsup⟩
              ext z; rw [mem_zfSucc]
              exact ⟨fun hz => (hsup z hz).elim Or.inr Or.inl,
                fun h => h.elim (fun h => h ▸ h10) (fun h => hsub z h)⟩
            · intro h; rw [h]
              exact ⟨mem_zfSucc_self _, fun z hz => mem_zfSucc.mpr (Or.inr hz),
                fun z hz => (mem_zfSucc.mp hz).elim Or.inr Or.inl⟩
      have hD : Definable1 M (fun z =>
          ∃ x ∈ zfSucc α, ∃ y ∈ α, z = ZFSet.pair x y ∧
            ((x = α ∧ y = ∅) ∨
             (x ∈ ZFSet.omega.{u} ∧ y = zfSucc x) ∨
             (x ≠ α ∧ x ∉ ZFSet.omega.{u} ∧ y = x))) :=
        (Delta0Pred.bex_const hT (heq ▸ hκM)
          (Delta0Pred.bex_const hT hαM
            ((Delta0Pred.isPair hT hNe 1 0 2).and
              ((((Delta0Pred.eq hNe 2 0).spec hαM).and ((Delta0Pred.eq hNe 1 0).spec h0M)).or
               (((Delta0Pred.mem_const hWM 1).and hIsSucc).or
                ((((Delta0Pred.eq hNe 2 0).spec hαM).not).and
                  (((Delta0Pred.mem_const hWM 1).not).and
                    (Delta0Pred.eq hNe 0 1)))))))).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem (heq ▸ hκM) hαM)
    have hfInj : IsInjection (zfSucc α) α f := by
      refine ⟨⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
      · by_cases hxα : x = α
        · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hWα (zfNat_mem_omega 0)⟩,
            x, hx, ∅, hWα (zfNat_mem_omega 0), rfl, Or.inl ⟨hxα, rfl⟩⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rcases hc with ⟨_, rfl⟩ | ⟨hxw, _⟩ | ⟨hne, _⟩
          · rfl
          · exact (ZFSet.mem_irrefl α (hWα (hxα ▸ hxw))).elim
          · exact (hne hxα).elim
        · by_cases hxw : x ∈ ZFSet.omega.{u}
          · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hxw
            have hsα : zfSucc (zfNat.{u} k) ∈ α := hWα (zfNat_mem_omega (k + 1))
            refine ⟨zfSucc (zfNat.{u} k), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hsα⟩,
              zfNat.{u} k, hx, zfSucc (zfNat.{u} k), hsα, rfl,
              Or.inr (Or.inl ⟨zfNat_mem_omega k, rfl⟩)⟩, fun y' hy' => ?_⟩
            obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hy'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
            rcases hc with ⟨h1, _⟩ | ⟨_, rfl⟩ | ⟨_, hnw, _⟩
            · exact (hxα h1).elim
            · rfl
            · exact (hnw (zfNat_mem_omega k)).elim
          · have hxIn : x ∈ α := (mem_zfSucc.mp hx).resolve_left hxα
            refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hxIn⟩,
              x, hx, x, hxIn, rfl, Or.inr (Or.inr ⟨hxα, hxw, rfl⟩)⟩, fun y' hy' => ?_⟩
            obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hy'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
            rcases hc with ⟨h1, _⟩ | ⟨hw, _⟩ | ⟨_, _, rfl⟩
            · exact (hxα h1).elim
            · exact (hxw hw).elim
            · rfl
      · obtain ⟨_, _, _, _, _, hp1, hc1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, _, _, _, hp2, hc2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        rcases hc1 with ⟨rfl, rfl⟩ | ⟨hw1, rfl⟩ | ⟨hne1, hnw1, rfl⟩
        · rcases hc2 with ⟨rfl, _⟩ | ⟨_, h0⟩ | ⟨_, hnw2, rfl⟩
          · rfl
          · exact (ZFSet.notMem_empty x₂ (h0.symm ▸ mem_zfSucc_self x₂)).elim
          · exact (hnw2 (zfNat_mem_omega 0)).elim
        · rcases hc2 with ⟨_, h0⟩ | ⟨hw2, hEq⟩ | ⟨_, hnw2, hEq⟩
          · exact (ZFSet.notMem_empty x₁ (h0 ▸ mem_zfSucc_self x₁)).elim
          · have h1 := isOrdinal_omega.mem hw1
            have h2 := isOrdinal_omega.mem hw2
            rcases ZFSet.IsOrdinal.mem_trichotomous h1 h2 with hlt | heq' | hgt
            · have : x₂ ∈ zfSucc x₁ := hEq ▸ mem_zfSucc_self x₂
              rcases mem_zfSucc.mp this with rfl | hgt'
              · exact (ZFSet.mem_irrefl _ hlt).elim
              · exact (ZFSet.mem_asymm hlt hgt').elim
            · exact heq'
            · have : x₁ ∈ zfSucc x₂ := hEq.symm ▸ mem_zfSucc_self x₁
              rcases mem_zfSucc.mp this with rfl | hlt'
              · exact (ZFSet.mem_irrefl _ hgt).elim
              · exact (ZFSet.mem_asymm hgt hlt').elim
          · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw1
            exact (hnw2 (hEq ▸ zfNat_mem_omega (k + 1))).elim
        · rcases hc2 with ⟨_, h0⟩ | ⟨hw2, hEq⟩ | ⟨_, _, hEq⟩
          · exact (hnw1 (h0 ▸ zfNat_mem_omega 0)).elim
          · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw2
            exact (hnw1 (hEq.symm ▸ zfNat_mem_omega (k + 1))).elim
          · exact hEq
    exact hκCard.2 α hα ⟨f, hfM, heq ▸ hfInj⟩
  · exact (ZFSet.mem_irrefl κ (by
      rcases mem_zfSucc.mp hgt with hEq | hIn
      · exact hEq ▸ hα
      · exact hκCard.1.isTransitive _ hα hIn)).elim

/-- Monotonicity of `powersetIn M` under injections in `M`. -/
lemma hasInjectionIn_powersetIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hinj : HasInjectionIn M a b) :
    HasInjectionIn M (TransitiveModel.powersetIn M a) (TransitiveModel.powersetIn M b) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨f, hfM, hfInj⟩ := hinj
  have hPowA : TransitiveModel.powersetIn M a ∈ M := TransitiveModel.powersetIn_mem ha
  have hPowB : TransitiveModel.powersetIn M b ∈ M := TransitiveModel.powersetIn_mem hb
  let g := ZFSet.sep (fun z =>
      ∃ s ∈ TransitiveModel.powersetIn M a, ∃ t ∈ TransitiveModel.powersetIn M b,
        z = ZFSet.pair s t ∧
        (∀ y ∈ t, ∃ x ∈ s, ZFSet.pair x y ∈ f) ∧
        (∀ x ∈ s, ∀ y ∈ b, ZFSet.pair x y ∈ f → y ∈ t))
    (ZFSet.prod (TransitiveModel.powersetIn M a) (TransitiveModel.powersetIn M b))
  have hgM : g ∈ M := by
    have hD : Definable1 M (fun z =>
        ∃ s ∈ TransitiveModel.powersetIn M a, ∃ t ∈ TransitiveModel.powersetIn M b,
          z = ZFSet.pair s t ∧
          (∀ y ∈ t, ∃ x ∈ s, ZFSet.pair x y ∈ f) ∧
          (∀ x ∈ s, ∀ y ∈ b, ZFSet.pair x y ∈ f → y ∈ t)) :=
      (Delta0Pred.bex_const hT hPowA
        (Delta0Pred.bex_const hT hPowB
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            ((Delta0Pred.ball hT 0
              (Delta0Pred.bex hT 2 (Delta0Pred.pair_mem_const hT hNe hfM 0 1))).and
             (Delta0Pred.ball hT 1
              (Delta0Pred.ball_const hT hb
                ((Delta0Pred.pair_mem_const hT hNe hfM 1 0).imp
                  (Delta0Pred.mem hNe 0 2)))))))).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hPowA hPowB)
  refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun s₁ hs₁ s₂ hs₂ t _ h1 h2 => ?_⟩
  · obtain ⟨hsM, hsSub⟩ := (TransitiveModel.mem_powersetIn ha).mp hs
    let t := ZFSet.sep (fun y => ∃ x ∈ s, ZFSet.pair x y ∈ f) b
    have htM : t ∈ M := by
      have hD : Definable1 M (fun y => ∃ x ∈ s, ZFSet.pair x y ∈ f) :=
        (Delta0Pred.bex_const hT hsM (Delta0Pred.pair_mem_const hT hNe hfM 0 1)).toDefinable
      exact TransitiveModel.sep_mem_of_definable hD hb
    have htIn : t ∈ TransitiveModel.powersetIn M b :=
      (TransitiveModel.mem_powersetIn hb).mpr ⟨htM, ZFSet.sep_subset⟩
    refine ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, htIn⟩,
      s, hs, t, htIn, rfl, fun y hy => (ZFSet.mem_sep.mp hy).2,
      fun x hx y hy hxy => ZFSet.mem_sep.mpr ⟨hy, x, hx, hxy⟩⟩, fun t' ht' => ?_⟩
    obtain ⟨_, _, _, _, ht'In, hp', h1', h2'⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have ht'Sub := ((TransitiveModel.mem_powersetIn hb).mp ht'In).2
    ext y; constructor
    · intro hy; exact ZFSet.mem_sep.mpr ⟨ht'Sub hy, h1' y hy⟩
    · intro hy
      obtain ⟨hyb, x, hxs, hxy⟩ := ZFSet.mem_sep.mp hy
      exact h2' x hxs y hyb hxy
  · obtain ⟨_, _, _, _, _, hp1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, _, _, hp2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hs₁Sub := ((TransitiveModel.mem_powersetIn ha).mp hs₁).2
    have hs₂Sub := ((TransitiveModel.mem_powersetIn ha).mp hs₂).2
    ext x; constructor
    · intro hx
      obtain ⟨y, hxy, _⟩ := hfInj.1.2 x (hs₁Sub hx)
      have hyb : y ∈ b := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxy)).2
      obtain ⟨x', hx', hx'y⟩ := h2a y (h1b x hx y hyb hxy)
      exact (hfInj.2 x (hs₁Sub hx) x' (hs₂Sub hx') y hyb hxy hx'y) ▸ hx'
    · intro hx
      obtain ⟨y, hxy, _⟩ := hfInj.1.2 x (hs₂Sub hx)
      have hyb : y ∈ b := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxy)).2
      obtain ⟨x', hx', hx'y⟩ := h1a y (h2b x hx y hyb hxy)
      exact (hfInj.2 x (hs₂Sub hx) x' (hs₁Sub hx') y hyb hxy hx'y) ▸ hx'

/-- Binary union of two sets of size `≤ κ` has size `≤ κ` (for an infinite cardinal `κ ∈ M`). -/
lemma hasInjectionIn_union_of_card {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ a b : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (ha : a ∈ M) (hb : b ∈ M)
    (haκ : HasInjectionIn M a κ) (hbκ : HasInjectionIn M b κ) :
    HasInjectionIn M (a ∪ b) κ := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨fa, hfaM, hfaInj⟩ := haκ
  obtain ⟨fb, hfbM, hfbInj⟩ := hbκ
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
  have h1κ : ({∅} : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 1)
  have hU : a ∪ b ∈ M := TransitiveModel.union_mem ha hb
  have hKK : ZFSet.prod κ κ ∈ M := TransitiveModel.prod_mem hκM hκM
  let g := ZFSet.sep (fun z =>
      ∃ x ∈ a ∪ b, ∃ pr ∈ ZFSet.prod κ κ, z = ZFSet.pair x pr ∧
        ((x ∈ a ∧ ∃ ξ ∈ κ, pr = ZFSet.pair ∅ ξ ∧ ZFSet.pair x ξ ∈ fa) ∨
         (x ∉ a ∧ ∃ ξ ∈ κ, pr = ZFSet.pair {∅} ξ ∧ ZFSet.pair x ξ ∈ fb)))
    (ZFSet.prod (a ∪ b) (ZFSet.prod κ κ))
  have hgM : g ∈ M := by
    have hD : Definable1 M (fun z =>
        ∃ x ∈ a ∪ b, ∃ pr ∈ ZFSet.prod κ κ, z = ZFSet.pair x pr ∧
          ((x ∈ a ∧ ∃ ξ ∈ κ, pr = ZFSet.pair ∅ ξ ∧ ZFSet.pair x ξ ∈ fa) ∨
           (x ∉ a ∧ ∃ ξ ∈ κ, pr = ZFSet.pair {∅} ξ ∧ ZFSet.pair x ξ ∈ fb))) :=
      (Delta0Pred.bex_const hT hU
        (Delta0Pred.bex_const hT hKK
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (((Delta0Pred.mem_const ha 1).and
              (Delta0Pred.bex_const hT hκM
                ((((Delta0Pred.isPair hT hNe 0 1 2).spec h0M).reindex
                  (fun | 0 => 0 | 1 => 1 | n => n)).and
                  (Delta0Pred.pair_mem_const hT hNe hfaM 2 0)))).or
             ((Delta0Pred.mem_const ha 1).not.and
              (Delta0Pred.bex_const hT hκM
                ((((Delta0Pred.isPair hT hNe 0 1 2).spec h1M).reindex
                  (fun | 0 => 0 | 1 => 1 | n => n)).and
                  (Delta0Pred.pair_mem_const hT hNe hfbM 2 0)))))))).toDefinable.of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hU hKK)
  have hgInj : IsInjection (a ∪ b) (ZFSet.prod κ κ) g := by
    refine ⟨⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ pr _ h1 h2 => ?_⟩
    · by_cases hxa : x ∈ a
      · obtain ⟨ξ, hxξ, _⟩ := hfaInj.1.2 x hxa
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (hfaInj.1.1 hxξ)).2
        refine ⟨ZFSet.pair ∅ ξ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξκ⟩⟩,
           x, hx, ZFSet.pair ∅ ξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξκ⟩, rfl,
           Or.inl ⟨hxa, ξ, hξκ, rfl, hxξ⟩⟩, fun pr' hpr' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', hcase⟩ := ZFSet.mem_sep.mp hpr'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hcase with ⟨_, ξ', _, rfl, hxξ'⟩ | ⟨hna, _⟩
        · rw [(isFunction_of_isFunc hfaInj.1).2 x ξ' ξ hxξ' hxξ]
        · exact (hna hxa).elim
      · have hxb : x ∈ b := (ZFSet.mem_union.mp hx).resolve_left hxa
        obtain ⟨ξ, hxξ, _⟩ := hfbInj.1.2 x hxb
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (hfbInj.1.1 hxξ)).2
        refine ⟨ZFSet.pair {∅} ξ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.pair_mem_prod.mpr ⟨h1κ, hξκ⟩⟩,
           x, hx, ZFSet.pair {∅} ξ, ZFSet.pair_mem_prod.mpr ⟨h1κ, hξκ⟩, rfl,
           Or.inr ⟨hxa, ξ, hξκ, rfl, hxξ⟩⟩, fun pr' hpr' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', hcase⟩ := ZFSet.mem_sep.mp hpr'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hcase with ⟨ha', _⟩ | ⟨_, ξ', _, rfl, hxξ'⟩
        · exact (hxa ha').elim
        · rw [(isFunction_of_isFunc hfbInj.1).2 x ξ' ξ hxξ' hxξ]
    · obtain ⟨_, _, _, _, _, hp1, hc1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, hc2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rcases hc1 with ⟨ha1, ξ1, hξ1, rfl, hf1⟩ | ⟨hna1, ξ1, hξ1, rfl, hf1⟩
      · rcases hc2 with ⟨ha2, ξ2, _, hpeq, hf2⟩ | ⟨_, ξ2, _, hpeq, _⟩
        · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hpeq
          exact hfaInj.2 x₁ ha1 x₂ ha2 ξ1 hξ1 hf1 hf2
        · have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
          rw [← (ZFSet.pair_inj.mp hpeq).1] at h0
          exact (ZFSet.notMem_empty ∅ h0).elim
      · rcases hc2 with ⟨_, _, _, hpeq, _⟩ | ⟨hna2, ξ2, _, hpeq, hf2⟩
        · have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
          rw [(ZFSet.pair_inj.mp hpeq).1] at h0
          exact (ZFSet.notMem_empty ∅ h0).elim
        · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hpeq
          exact hfbInj.2 x₁ ((ZFSet.mem_union.mp hx₁).resolve_left hna1)
            x₂ ((ZFSet.mem_union.mp hx₂).resolve_left hna2) ξ1 hξ1 hf1 hf2
  exact hasInjectionIn_trans hU hKK hκM ⟨g, hgM, hgInj⟩
    (hasInjectionIn_card_prod_self hκM hκCard hWκ)

/-- The set of all binary sequences `u : β → 2` with `β ∈ κp` inside `M`. -/
def binSeqsLtIn (M : Set ZFSet.{u}) [TransitiveModel M] (κp : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u => ∃ β ∈ κp, ZFSet.IsFunc β (zfNat.{u} 2) u)
    (TransitiveModel.powersetIn M (ZFSet.prod κp (zfNat.{u} 2)))

lemma delta0Pred_isFunc_const {M : Set ZFSet.{u}} [TransitiveModel M]
    {c : ZFSet.{u}} (hcM : c ∈ M) :
    Delta0Pred M (fun ρ => ZFSet.IsFunc (ρ 0) c (ρ 1)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hMain : Delta0Pred M (fun ρ =>
      (∀ z ∈ ρ 1, ∃ x ∈ ρ 0, ∃ y ∈ c, z = ZFSet.pair x y) ∧
      (∀ x ∈ ρ 0, ∃ y ∈ c, ZFSet.pair x y ∈ ρ 1 ∧
        ∀ y' ∈ c, ZFSet.pair x y' ∈ ρ 1 → y' = y)) :=
    (Delta0Pred.ball hT 1 (Delta0Pred.bex hT 1 (Delta0Pred.bex_const hT hcM
      (Delta0Pred.isPair hT hNe 1 0 2)))).and
    (Delta0Pred.ball hT 0 (Delta0Pred.bex_const hT hcM
      ((Delta0Pred.pair_mem hT hNe 1 0 3).and
        (Delta0Pred.ball_const hT hcM
          ((Delta0Pred.pair_mem hT hNe 2 0 4).imp (Delta0Pred.eq hNe 0 1))))))
  refine hMain.of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hsub, htot⟩
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := hsub z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨y, _, hxy, huniq⟩ := htot x hx
      refine ⟨y, hxy, fun y' hxy' => ?_⟩
      obtain ⟨x', _, y'', hy'', hp⟩ := hsub _ hxy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact huniq y' hy'' hxy'
  · rintro ⟨hsub, htot⟩
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      exact ⟨x, hx, y, hy, rfl⟩
    · obtain ⟨y, hxy, huniq⟩ := htot x hx
      exact ⟨y, (ZFSet.pair_mem_prod.mp (hsub hxy)).2, hxy, fun y' _ hxy' => huniq y' hxy'⟩

lemma delta0Pred_isFunc_var {M : Set ZFSet.{u}} [TransitiveModel M] :
    Delta0Pred M (fun ρ => ZFSet.IsFunc (ρ 0) (ρ 1) (ρ 2)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hMain : Delta0Pred M (fun ρ =>
      (∀ z ∈ ρ 2, ∃ x ∈ ρ 0, ∃ y ∈ ρ 1, z = ZFSet.pair x y) ∧
      (∀ x ∈ ρ 0, ∃ y ∈ ρ 1, ZFSet.pair x y ∈ ρ 2 ∧
        ∀ y' ∈ ρ 1, ZFSet.pair x y' ∈ ρ 2 → y' = y)) :=
    (Delta0Pred.ball hT 2 (Delta0Pred.bex hT 1 (Delta0Pred.bex hT 3
      (Delta0Pred.isPair hT hNe 1 0 2)))).and
    (Delta0Pred.ball hT 0 (Delta0Pred.bex hT 2
      ((Delta0Pred.pair_mem hT hNe 1 0 4).and
        (Delta0Pred.ball hT 3
          ((Delta0Pred.pair_mem hT hNe 2 0 5).imp (Delta0Pred.eq hNe 0 1))))))
  refine hMain.of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hsub, htot⟩
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := hsub z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨y, _, hxy, huniq⟩ := htot x hx
      refine ⟨y, hxy, fun y' hxy' => ?_⟩
      obtain ⟨x', _, y'', hy'', hp⟩ := hsub _ hxy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact huniq y' hy'' hxy'
  · rintro ⟨hsub, htot⟩
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      exact ⟨x, hx, y, hy, rfl⟩
    · obtain ⟨y, hxy, huniq⟩ := htot x hx
      exact ⟨y, (ZFSet.pair_mem_prod.mp (hsub hxy)).2, hxy, fun y' _ hxy' => huniq y' hxy'⟩

lemma binSeqsLtIn_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κp : ZFSet.{u}} (hκpM : κp ∈ M) : binSeqsLtIn M κp ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : zfNat.{u} 2 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hP : Definable1 M (fun u => ∃ β ∈ κp, ZFSet.IsFunc β (zfNat.{u} 2) u) :=
    (Delta0Pred.bex_const hT hκpM (delta0Pred_isFunc_const h2M)).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκpM h2M))

lemma mem_binSeqsLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {κp u : ZFSet.{u}} (hκpM : κp ∈ M) (hκpOrd : ZFSet.IsOrdinal κp) :
    u ∈ binSeqsLtIn M κp ↔ u ∈ M ∧ ∃ β ∈ κp, ZFSet.IsFunc β (zfNat.{u} 2) u := by
  have h2M : zfNat.{u} 2 ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  unfold binSeqsLtIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκpM h2M)]
  constructor
  · rintro ⟨⟨huM, _⟩, hex⟩; exact ⟨huM, hex⟩
  · rintro ⟨huM, β, hβ, hFunc⟩
    refine ⟨⟨huM, fun z hz => ?_⟩, β, hβ, hFunc⟩
    obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hFunc.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hκpOrd.isTransitive _ hβ hx, hb⟩

/-- Under `GCHIn M`, for any infinite cardinal `κ ∈ M`, `|binSeqsLtIn M κ⁺| ≤ κ⁺`. -/
lemma hasInjectionIn_binSeqsLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    HasInjectionIn M (binSeqsLtIn M (cardSuccIn M κ)) (cardSuccIn M κ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hWκp : ZFSet.omega.{u} ⊆ κp := fun z hz =>
    hκpCard.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) (hWκ hz)
  have h2M : zfNat.{u} 2 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have hPow2M : TransitiveModel.powersetIn M (binSeqsLtIn M κp) ∈ M :=
    TransitiveModel.powersetIn_mem (binSeqsLtIn_mem hκpM)
  let F := ZFSet.sep (fun z =>
      ∃ β ∈ κp, ∃ B ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
        z = ZFSet.pair β B ∧ ∀ u ∈ binSeqsLtIn M κp, (u ∈ B ↔ ZFSet.IsFunc β (zfNat.{u} 2) u))
    (ZFSet.prod κp (TransitiveModel.powersetIn M (binSeqsLtIn M κp)))
  have hFM : F ∈ M := by
    have hD1 : Definable1 M (fun z =>
        ∃ β ∈ κp, ∃ B ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
          z = ZFSet.pair β B ∧ ∀ u ∈ binSeqsLtIn M κp,
            (u ∈ B ↔ ZFSet.IsFunc β (zfNat.{u} 2) u)) :=
      (Delta0Pred.bex_const hT hκpM
        (Delta0Pred.bex_const hT hPow2M
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (Delta0Pred.ball_const hT (binSeqsLtIn_mem hκpM)
              ((Delta0Pred.mem hNe 0 1).iff
                ((delta0Pred_isFunc_const h2M).reindex (fun | 0 => 2 | 1 => 0 | n => n))))))).of_iff
        (fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) |>.toDefinable
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hκpM hPow2M)
  have hFFunc : ZFSet.IsFunc κp (TransitiveModel.powersetIn M (binSeqsLtIn M κp)) F := by
    refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
    have hβM : β ∈ M := hT hκpM hβ
    have hFunsSub : TransitiveModel.funsIn M β (zfNat.{u} 2) ⊆ binSeqsLtIn M κp := fun u hu => by
      obtain ⟨huM, huF⟩ := (TransitiveModel.mem_funsIn hβM h2M).mp hu
      exact (mem_binSeqsLtIn hκpM hκpCard.1).mpr ⟨huM, β, hβ, huF⟩
    have hBIn : TransitiveModel.funsIn M β (zfNat.{u} 2) ∈
        TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr
        ⟨TransitiveModel.funsIn_mem hβM h2M, hFunsSub⟩
    refine ⟨TransitiveModel.funsIn M β (zfNat.{u} 2),
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hBIn⟩, β, hβ, _, hBIn, rfl, fun u hu => ?_⟩,
      fun B' hB' => ?_⟩
    · rw [TransitiveModel.mem_funsIn hβM h2M]
      exact ⟨fun h => h.2, fun h => ⟨hT (binSeqsLtIn_mem hκpM) hu, h⟩⟩
    · obtain ⟨_, _, _, _, hB'In, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hB'Sub := ((TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mp hB'In).2
      ext u; constructor
      · intro hu
        rw [TransitiveModel.mem_funsIn hβM h2M]
        exact ⟨hT (binSeqsLtIn_mem hκpM) (hB'Sub hu), (hiff u (hB'Sub hu)).mp hu⟩
      · intro hu
        exact (hiff u (hFunsSub hu)).mpr ((TransitiveModel.mem_funsIn hβM h2M).mp hu).2
  have hSubU : binSeqsLtIn M κp ⊆ ZFSet.sUnion (ran F) := fun u hu => by
    obtain ⟨huM, β, hβ, hFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp hu
    obtain ⟨B, hβB, _⟩ := hFFunc.2 β hβ
    obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hβB
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ZFSet.mem_sUnion.mpr ⟨B, mem_ran.mpr ⟨β, hβB⟩, (hiff u hu).mpr hFunc⟩
  have hEach : ∀ β ∈ κp, HasInjectionIn M (apply F β) κp := by
    intro β hβ
    have hβM : β ∈ M := hT hκpM hβ
    have hβB : ZFSet.pair β (apply F β) ∈ F :=
      pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hβ)
    obtain ⟨_, _, _, _, hBIn, hp, hiff⟩ := ZFSet.mem_sep.mp hβB
    obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hp
    have hApplyEq : apply F β = TransitiveModel.funsIn M β (zfNat.{u} 2) := by
      have hBSub := ((TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mp
        (hBEq ▸ hBIn)).2
      ext u
      rw [TransitiveModel.mem_funsIn hβM h2M]
      constructor
      · intro hu
        exact ⟨hT (binSeqsLtIn_mem hκpM) (hBSub hu), (hiff u (hBSub hu)).mp (hBEq ▸ hu)⟩
      · rintro ⟨huM, huF⟩
        have huBin := (mem_binSeqsLtIn hκpM hκpCard.1).mpr ⟨huM, β, hβ, huF⟩
        exact hBEq.symm ▸ (hiff u huBin).mpr huF
    rw [hApplyEq]
    have hβκ : HasInjectionIn M β κ := hasInjectionIn_of_mem_cardSuccIn hκM hβ
    have h2κ : HasInjectionIn M (zfNat.{u} 2) κ :=
      hasInjectionIn_of_subset h2M fun z hz => hWκ (isOrdinal_omega.isTransitive _
        (zfNat_mem_omega 2) hz)
    have hβ2κ : HasInjectionIn M (ZFSet.prod β (zfNat.{u} 2)) κ :=
      hasInjectionIn_trans (TransitiveModel.prod_mem hβM h2M) (TransitiveModel.prod_mem hκM hκM) hκM
        (hasInjectionIn_prod_map hβM h2M hκM hκM hβκ h2κ)
        (hasInjectionIn_card_prod_self hκM hκCard hWκ)
    have hSubPow : TransitiveModel.funsIn M β (zfNat.{u} 2) ⊆
        TransitiveModel.powersetIn M (ZFSet.prod β (zfNat.{u} 2)) := fun u hu => by
      obtain ⟨huM, huF⟩ := (TransitiveModel.mem_funsIn hβM h2M).mp hu
      exact (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hβM h2M)).mpr ⟨huM, huF.1⟩
    exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hβM h2M)
      (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hβM h2M)) hκpM
      (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hβM h2M) hSubPow)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hβM h2M))
        (TransitiveModel.powersetIn_mem hκM) hκpM
        (hasInjectionIn_powersetIn (TransitiveModel.prod_mem hβM h2M) hκM hβ2κ)
        (hGCH κ hκM hκCard hWκ))
  exact hasInjectionIn_trans (binSeqsLtIn_mem hκpM)
    (TransitiveModel.sUnion_mem (ran_mem hFM)) hκpM
    (hasInjectionIn_of_subset (binSeqsLtIn_mem hκpM) hSubU)
    (hasInjectionIn_sUnion_of_indexed_card hκpM hκpCard hWκp hκpM (hasInjectionIn_refl hκpM)
      hFM (isFunction_of_isFunc hFFunc) (dom_eq_of_isFunc hFFunc) hEach)

/-- One-step binary extension of a sequence `u : β → 2` by `b ∈ 2`: adds `(dom u, b)` to `u`. -/
def extBin (u b : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (dom u) b) u

lemma extBin_mem {M : Set ZFSet.{u}} [TransitiveModel M] {u b : ZFSet.{u}}
    (hu : u ∈ M) (hb : b ∈ M) : extBin u b ∈ M :=
  TransitiveModel.insert_mem (TransitiveModel.pair_mem (dom_mem hu) hb) hu

lemma subset_extBin (u b : ZFSet.{u}) : u ⊆ extBin u b :=
  fun _ hz => ZFSet.mem_insert_iff.mpr (Or.inr hz)

lemma isFunc_extBin {β u b : ZFSet.{u}}
    (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) (hb : b ∈ zfNat.{u} 2) :
    ZFSet.IsFunc (zfSucc β) (zfNat.{u} 2) (extBin u b) := by
  have hdom : dom u = β := dom_eq_of_isFunc hu
  refine ⟨fun z hz => ?_, fun x hx => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
    · rw [hdom]
      exact ZFSet.pair_mem_prod.mpr ⟨mem_zfSucc_self β, hb⟩
    · obtain ⟨x, hx, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hzu)
      exact ZFSet.pair_mem_prod.mpr ⟨mem_zfSucc.mpr (Or.inr hx), hc⟩
  · rcases mem_zfSucc.mp hx with rfl | hxβ
    · refine ⟨b, ZFSet.mem_insert_iff.mpr (Or.inl (by rw [hdom])), fun y hy => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy with heq | hyu
      · exact (ZFSet.pair_inj.mp heq).2
      · exact (ZFSet.mem_irrefl x (ZFSet.pair_mem_prod.mp (hu.1 hyu)).1).elim
    · obtain ⟨y, hxy, huniq⟩ := hu.2 x hxβ
      refine ⟨y, ZFSet.mem_insert_iff.mpr (Or.inr hxy), fun y' hy' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy' with heq | hy'u
      · rw [hdom] at heq
        exact (ZFSet.mem_irrefl β ((ZFSet.pair_inj.mp heq).1 ▸ hxβ)).elim
      · exact huniq y' hy'u

lemma dom_extBin {β u b : ZFSet.{u}}
    (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) (hb : b ∈ zfNat.{u} 2) :
    dom (extBin u b) = zfSucc β :=
  dom_eq_of_isFunc (isFunc_extBin hu hb)

lemma extBin_ne {β u : ZFSet.{u}} (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) :
    extBin u (∅ : ZFSet.{u}) ≠ extBin u ({∅} : ZFSet.{u}) := by
  intro heq
  have hmem : ZFSet.pair (dom u) ∅ ∈ extBin u {∅} := by
    rw [← heq]; exact ZFSet.mem_insert_iff.mpr (Or.inl rfl)
  rcases ZFSet.mem_insert_iff.mp hmem with hpair | hinu
  · have h01 : (∅ : ZFSet.{u}) = {∅} := (ZFSet.pair_inj.mp hpair).2
    have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    rw [← h01] at h0
    exact ZFSet.notMem_empty ∅ h0
  · have hdom := dom_eq_of_isFunc hu
    rw [hdom] at hinu
    exact ZFSet.mem_irrefl β (ZFSet.pair_mem_prod.mp (hu.1 hinu)).1

lemma restrict_extBin_self {β u b : ZFSet.{u}}
    (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) :
    restrict (extBin u b) β = u := by
  have hdom : dom u = β := dom_eq_of_isFunc hu
  ext z
  rw [mem_restrict]
  constructor
  · rintro ⟨hz, x, hxβ, y, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hz with heq | hzu
    · rw [hdom] at heq
      exact (ZFSet.mem_irrefl β ((ZFSet.pair_inj.mp heq).1 ▸ hxβ)).elim
    · exact hzu
  · intro hzu
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hzu)
    exact ⟨ZFSet.mem_insert_iff.mpr (Or.inr hzu), x, hx, y, rfl⟩

lemma restrict_extBin_of_mem {β γ u b : ZFSet.{u}} (hβOrd : ZFSet.IsOrdinal β)
    (hu : ZFSet.IsFunc β (zfNat.{u} 2) u) (hγβ : γ ∈ β) :
    restrict (extBin u b) γ = restrict u γ := by
  have hdom : dom u = β := dom_eq_of_isFunc hu
  ext z
  rw [mem_restrict, mem_restrict]
  constructor
  · rintro ⟨hz, x, hxγ, y, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hz with heq | hzu
    · rw [hdom] at heq
      exact (ZFSet.mem_irrefl β (hβOrd.isTransitive _ hγβ ((ZFSet.pair_inj.mp heq).1 ▸ hxγ))).elim
    · exact ⟨hzu, x, hxγ, y, rfl⟩
  · rintro ⟨hzu, x, hxγ, y, rfl⟩
    exact ⟨ZFSet.mem_insert_iff.mpr (Or.inr hzu), x, hxγ, y, rfl⟩

lemma isFunc_restrict_bin {α β u : ZFSet.{u}}
    (hu : ZFSet.IsFunc α (zfNat.{u} 2) u) (hβα : β ⊆ α) :
    ZFSet.IsFunc β (zfNat.{u} 2) (restrict u β) := by
  refine ⟨fun z hz => ?_, fun x hx => ?_⟩
  · obtain ⟨hzu, x, hxβ, y, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hxβ, (ZFSet.pair_mem_prod.mp (hu.1 hzu)).2⟩
  · obtain ⟨y, hxy, huniq⟩ := hu.2 x (hβα hx)
    exact ⟨y, pair_mem_restrict.mpr ⟨hxy, hx⟩, fun y' hy' =>
      huniq y' (pair_mem_restrict.mp hy').1⟩

lemma restrict_subset_self {f a : ZFSet.{u}} : restrict f a ⊆ f :=
  fun _ hz => (mem_restrict.mp hz).1

lemma restrict_eq_self_of_isFunc {α c u : ZFSet.{u}} (hu : ZFSet.IsFunc α c u) :
    restrict u α = u := by
  ext z; rw [mem_restrict]
  exact ⟨fun h => h.1, fun hz => by
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hz)
    exact ⟨hz, x, hx, y, rfl⟩⟩

lemma restrict_eq_of_subset_isFunc {α β c u v : ZFSet.{u}}
    (hu : ZFSet.IsFunc α c u) (hv : ZFSet.IsFunc β c v) (huv : u ⊆ v) :
    restrict v α = u := by
  ext z; rw [mem_restrict]
  constructor
  · rintro ⟨hzv, x, hxα, y, rfl⟩
    obtain ⟨y', hxy', _⟩ := hu.2 x hxα
    have hyEq : y = y' := (isFunction_of_isFunc hv).2 x y y' hzv (huv hxy')
    exact hyEq ▸ hxy'
  · intro hzu
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hzu)
    exact ⟨huv hzu, x, hx, y, rfl⟩

/-- `γ` is a nonzero limit ordinal. -/
def IsLimitOrd (γ : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal γ ∧ γ ≠ ∅ ∧ ∀ β ∈ γ, zfSucc β ∈ γ

/-- `γ` has cofinality `< κ` inside `M`: some `θ ∈ κ` maps cofinally into `γ`. -/
def HasSmallCofinalityIn (M : Set ZFSet.{u}) [TransitiveModel M] (κ γ : ZFSet.{u}) : Prop :=
  ∃ θ ∈ κ, ∃ f ∈ TransitiveModel.funsIn M θ γ, ∀ β ∈ γ, ∃ ξ ∈ θ, β ∈ apply f ξ

/-- Predicate defining a condition `(α, t)` of `higherSouslinPoset M κ`:
a normal binary tree of height `α + 1 < κ⁺`, size `≤ κ`, closed under cofinal branches of
cofinality `< κ` at every limit level `γ ≤ α`. -/
def IsHigherSouslinCond (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ α t : ZFSet.{u}) : Prop :=
  α ∈ cardSuccIn M κ ∧
  t ∈ M ∧
  t ⊆ binSeqsLtIn M (cardSuccIn M κ) ∧
  (∀ u ∈ t, dom u ⊆ α) ∧
  HasInjectionIn M t κ ∧
  ∅ ∈ t ∧
  (∀ u ∈ t, ∀ β ∈ dom u, restrict u β ∈ t) ∧
  (∀ u ∈ t, dom u ∈ α → extBin u ∅ ∈ t ∧ extBin u {∅} ∈ t) ∧
  (∀ u ∈ t, ∃ v ∈ t, dom v = α ∧ u ⊆ v) ∧
  (∀ γ ∈ cardSuccIn M κ, γ ⊆ α → IsLimitOrd γ → HasSmallCofinalityIn M κ γ →
    ∀ b ∈ binSeqsLtIn M (cardSuccIn M κ), dom b = γ → (∀ β ∈ γ, restrict b β ∈ t) → b ∈ t)

/-- `ρ g = extBin (ρ u) c` is `Δ₀` for a constant `c ∈ M`. -/
lemma delta0Pred_isExtBin_const {M : Set ZFSet.{u}} [TransitiveModel M]
    {c : ZFSet.{u}} (hcM : c ∈ M) (u g : ℕ) :
    Delta0Pred M (fun ρ => ρ g = extBin (ρ u) c) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hSub : Delta0Pred M (fun ρ => ∀ z ∈ ρ u, z ∈ ρ g) :=
    Delta0Pred.ball hT u (Delta0Pred.mem hNe 0 (g + 1))
  have hHasPair : Delta0Pred M (fun ρ =>
      ∃ p ∈ ρ g, ∃ s ∈ p, ∃ d ∈ s, p = ZFSet.pair d c ∧ d = dom (ρ u)) :=
    Delta0Pred.bex hT g (Delta0Pred.bex hT 0 (Delta0Pred.bex hT 0
      ((((Delta0Pred.isPair hT hNe 1 0 3).spec hcM).reindex
        (fun | 0 => 0 | 1 => 2 | n => n)).and
        (Delta0Pred.isDom hT hNe (u + 3) 0))))
  have hEvery : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ g, p ∈ ρ u ∨ ∃ s ∈ p, ∃ d ∈ s, p = ZFSet.pair d c ∧ d = dom (ρ u)) :=
    Delta0Pred.ball hT g ((Delta0Pred.mem hNe 0 (u + 1)).or
      (Delta0Pred.bex hT 0 (Delta0Pred.bex hT 0
        ((((Delta0Pred.isPair hT hNe 1 0 3).spec hcM).reindex
          (fun | 0 => 0 | 1 => 2 | n => n)).and
          (Delta0Pred.isDom hT hNe (u + 3) 0)))))
  refine (hSub.and (hHasPair.and hEvery)).of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hsu, ⟨p, hpg, _, _, d, _, rfl, rfl⟩, hev⟩
    ext z
    rw [extBin, ZFSet.mem_insert_iff]
    constructor
    · intro hzg
      rcases hev z hzg with hzu | ⟨_, _, d', _, rfl, hd'⟩
      · exact Or.inr hzu
      · exact Or.inl (by rw [hd'])
    · rintro (rfl | hzu)
      · exact hpg
      · exact hsu z hzu
  · intro heq
    rw [heq]
    refine ⟨fun z hz => ZFSet.mem_insert_iff.mpr (Or.inr hz), ?_, fun p hp => ?_⟩
    · exact ⟨ZFSet.pair (dom (ρ u)) c, ZFSet.mem_insert_iff.mpr (Or.inl rfl),
        {dom (ρ u)}, ZFSet.mem_pair.mpr (Or.inl rfl),
        dom (ρ u), ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | hpu
      · exact Or.inr ⟨{dom (ρ u)}, ZFSet.mem_pair.mpr (Or.inl rfl),
          dom (ρ u), ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩
      · exact Or.inl hpu

/-- `extBin (ρ u) c ∈ ρ t` is `Δ₀` for a constant `c ∈ M`. -/
lemma delta0Pred_extBin_mem_const {M : Set ZFSet.{u}} [TransitiveModel M]
    {c : ZFSet.{u}} (hcM : c ∈ M) (u t : ℕ) :
    Delta0Pred M (fun ρ => extBin (ρ u) c ∈ ρ t) :=
  (Delta0Pred.bex (TransitiveModel.trans (M := M)) t
    (delta0Pred_isExtBin_const hcM (u + 1) 0)).of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨g, hgt, hg⟩ => hg ▸ hgt, fun h => ⟨_, h, rfl⟩⟩

/-- `IsLimitOrd (ρ 0)` is `Δ₀`. -/
lemma delta0Pred_isLimitOrd {M : Set ZFSet.{u}} [TransitiveModel M] :
    Delta0Pred M (fun ρ => IsLimitOrd (ρ 0)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hOrd : Delta0Pred M (fun ρ => ZFSet.IsOrdinal (ρ 0)) := Delta0Pred.isOrdinal hT hNe 0
  have hNe0 : Delta0Pred M (fun ρ => ∃ x ∈ ρ 0, x = x) :=
    Delta0Pred.bex hT 0 (Delta0Pred.eq hNe 0 0)
  have hSuccExact : Delta0Pred M (fun ρ =>
      ∀ β ∈ ρ 0, ∃ s ∈ ρ 0, β ∈ s ∧ (∀ z ∈ β, z ∈ s) ∧ (∀ z ∈ s, z ∈ β ∨ z = β)) :=
    Delta0Pred.ball hT 0 (Delta0Pred.bex hT 1
      ((Delta0Pred.mem hNe 1 0).and
        ((Delta0Pred.ball hT 1 (Delta0Pred.mem hNe 0 1)).and
          (Delta0Pred.ball hT 0 ((Delta0Pred.mem hNe 0 2).or (Delta0Pred.eq hNe 0 2))))))
  refine (hOrd.and (hNe0.and hSuccExact)).of_iff fun ρ _ => ?_
  simp only [IsLimitOrd]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · constructor
    · rintro ⟨x, hx, _⟩ heq; exact ZFSet.notMem_empty x (heq ▸ hx)
    · intro hne
      by_contra h
      exact hne (ZFSet.ext fun x => ⟨fun hx => (h ⟨x, hx, trivial⟩).elim,
        fun hx => (ZFSet.notMem_empty x hx).elim⟩)
  · refine forall_congr' fun β => imp_congr_right fun _ => ?_
    constructor
    · rintro ⟨s, hs, hβs, hsub, hsup⟩
      have hsEq : s = zfSucc β := by
        ext z; rw [mem_zfSucc]
        exact ⟨fun hz => (hsup z hz).elim Or.inr Or.inl,
          fun h => h.elim (fun h => h ▸ hβs) (fun h => hsub z h)⟩
      exact hsEq ▸ hs
    · intro hs
      exact ⟨zfSucc β, hs, mem_zfSucc_self β,
        fun z hz => mem_zfSucc.mpr (Or.inr hz),
        fun z hz => (mem_zfSucc.mp hz).elim Or.inr Or.inl⟩

/-- `IsHigherSouslinCond M κ` is `Definable2 M`. -/
lemma definable2_isHigherSouslinCond {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) :
    Definable2 M (IsHigherSouslinCond M κ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpOrd : ZFSet.IsOrdinal κp := (isCardinalIn_cardSuccIn hκM).1
  have hBinM : binSeqsLtIn M κp ∈ M := binSeqsLtIn_mem hκpM
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have hPowInjM : TransitiveModel.powersetIn M (ZFSet.prod (binSeqsLtIn M κp) κ) ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hBinM hκM)
  have hPowCofM : TransitiveModel.powersetIn M (ZFSet.prod κ κp) ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκpM)
  have hC1 : Delta0Pred M (fun ρ => ρ 0 ∈ κp) := Delta0Pred.mem_const hκpM 0
  have hC3 : Delta0Pred M (fun ρ => ρ 1 ⊆ binSeqsLtIn M κp) :=
    Delta0Pred.ball hT 1 (Delta0Pred.mem_const hBinM 0)
  have hC4 : Delta0Pred M (fun ρ => ∀ u ∈ ρ 1, dom u ⊆ ρ 0) :=
    (Delta0Pred.ball hT 1 (Delta0Pred.ball hT 0 (Delta0Pred.ball hT 0 (Delta0Pred.ball hT 0
      (Delta0Pred.ball hT 2 (Delta0Pred.ball hT 0
        ((Delta0Pred.isPair hT hNe 2 0 4).imp (Delta0Pred.mem hNe 2 6)))))))).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun u => imp_congr_right fun _ => ?_
      constructor
      · intro h a ha
        obtain ⟨b, hab⟩ := mem_dom.mp ha
        exact h (ZFSet.pair a b) hab {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
      · intro h p hp _ _ a _ _ _ b _ hpeq
        exact h (mem_dom.mpr ⟨b, hpeq ▸ hp⟩)
  have hC5 : Delta0Pred M (fun ρ =>
      ∃ f ∈ TransitiveModel.powersetIn M (ZFSet.prod (binSeqsLtIn M κp) κ),
        IsInjection (ρ 1) κ f) :=
    (Delta0Pred.bex_const hT hPowInjM
      (((delta0Pred_isFunc_const hκM).reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (Delta0Pred.ball hT 2 (Delta0Pred.ball hT 3 (Delta0Pred.ball_const hT hκM
          ((Delta0Pred.pair_mem hT hNe 2 0 3).imp
            ((Delta0Pred.pair_mem hT hNe 1 0 3).imp (Delta0Pred.eq hNe 2 1)))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, IsInjection]
  have hC6 : Delta0Pred M (fun ρ => (∅ : ZFSet.{u}) ∈ ρ 1) :=
    (Delta0Pred.mem hNe 0 2).spec h0M
  have hC7 : Delta0Pred M (fun ρ => ∀ u ∈ ρ 1, ∀ β ∈ dom u, restrict u β ∈ ρ 1) :=
    (Delta0Pred.ball hT 1 (Delta0Pred.ball hT 0 (Delta0Pred.ball hT 0 (Delta0Pred.ball hT 0
      ((Delta0Pred.mem_dom hT hNe 0 3).imp
        (Delta0Pred.bex hT 5 (Delta0Pred.isRestrict hT hNe 4 1 0))))))).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun u => imp_congr_right fun _ => ?_
      constructor
      · intro h β hβ
        obtain ⟨b, hβb⟩ := mem_dom.mp hβ
        obtain ⟨g, hgt, hg⟩ := h (ZFSet.pair β b) hβb {β} (ZFSet.mem_pair.mpr (Or.inl rfl)) β
          (ZFSet.mem_singleton.mpr rfl) hβ
        exact hg ▸ hgt
      · intro h _ _ _ _ β _ hβ
        exact ⟨restrict u β, h β hβ, rfl⟩
  have hC8 : Delta0Pred M (fun ρ =>
      ∀ u ∈ ρ 1, dom u ∈ ρ 0 → extBin u ∅ ∈ ρ 1 ∧ extBin u {∅} ∈ ρ 1) :=
    (Delta0Pred.ball hT 1
      ((Delta0Pred.bex hT 1 (Delta0Pred.isDom hT hNe 1 0)).imp
        ((delta0Pred_extBin_mem_const h0M 0 2).and
          (delta0Pred_extBin_mem_const h1M 0 2)))).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun u => imp_congr_right fun _ => imp_congr_left ?_
      exact ⟨fun ⟨d, hd, hdeq⟩ => hdeq ▸ hd, fun h => ⟨dom u, h, rfl⟩⟩
  have hC9 : Delta0Pred M (fun ρ => ∀ u ∈ ρ 1, ∃ v ∈ ρ 1, dom v = ρ 0 ∧ u ⊆ v) :=
    (Delta0Pred.ball hT 1 (Delta0Pred.bex hT 2
      ((Delta0Pred.isDom hT hNe 0 2).and
        (Delta0Pred.ball hT 1 (Delta0Pred.mem hNe 0 1))))).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun u => imp_congr_right fun _ =>
        exists_congr fun v => and_congr_right fun _ =>
          and_congr (by rw [eq_comm]) Iff.rfl
  have hSmallCof : Delta0Pred M (fun ρ =>
      ∃ θ ∈ κ, ∃ f ∈ TransitiveModel.powersetIn M (ZFSet.prod κ κp),
        ZFSet.IsFunc θ (ρ 0) f ∧
        ∀ β ∈ ρ 0, ∃ ξ ∈ θ, ∃ δ ∈ ρ 0, ZFSet.pair ξ δ ∈ f ∧ β ∈ δ) :=
    (Delta0Pred.bex_const hT hκM
      (Delta0Pred.bex_const hT hPowCofM
        (((delta0Pred_isFunc_var).reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
          (Delta0Pred.ball hT 2
            (Delta0Pred.bex hT 2
              (Delta0Pred.bex hT 4
                ((Delta0Pred.pair_mem hT hNe 1 0 3).and
                  (Delta0Pred.mem hNe 2 0)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hC10 : Delta0Pred M (fun ρ =>
      ∀ γ ∈ κp, γ ⊆ ρ 0 → IsLimitOrd γ →
        (∃ θ ∈ κ, ∃ f ∈ TransitiveModel.powersetIn M (ZFSet.prod κ κp),
          ZFSet.IsFunc θ γ f ∧
          ∀ β ∈ γ, ∃ ξ ∈ θ, ∃ δ ∈ γ, ZFSet.pair ξ δ ∈ f ∧ β ∈ δ) →
        ∀ b ∈ binSeqsLtIn M κp, dom b = γ → (∀ β ∈ γ, restrict b β ∈ ρ 1) → b ∈ ρ 1) :=
    (Delta0Pred.ball_const hT hκpM
      ((Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 2)).imp
        (delta0Pred_isLimitOrd.imp
          (hSmallCof.imp
            (Delta0Pred.ball_const hT hBinM
              ((Delta0Pred.isDom hT hNe 0 1).imp
                ((Delta0Pred.ball hT 1
                  (Delta0Pred.bex hT 4 (Delta0Pred.isRestrict hT hNe 2 1 0))).imp
                  (Delta0Pred.mem hNe 0 3)))))))).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun γ => imp_congr_right fun _ =>
        imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          forall_congr' fun b => imp_congr_right fun _ =>
            imp_congr (by rw [eq_comm]) (imp_congr_left ?_)
      refine forall_congr' fun β => imp_congr_right fun _ => ?_
      exact ⟨fun ⟨g, hgt, hg⟩ => hg ▸ hgt, fun h => ⟨_, h, rfl⟩⟩
  have hCofIff : ∀ γ ∈ κp,
      (∃ θ ∈ κ, ∃ f ∈ TransitiveModel.powersetIn M (ZFSet.prod κ κp),
        ZFSet.IsFunc θ γ f ∧
        ∀ β ∈ γ, ∃ ξ ∈ θ, ∃ δ ∈ γ, ZFSet.pair ξ δ ∈ f ∧ β ∈ δ) ↔
      HasSmallCofinalityIn M κ γ := by
    intro γ hγ
    have hγM : γ ∈ M := hT hκpM hγ
    constructor
    · rintro ⟨θ, hθ, f, hfIn, hfFunc, hcof⟩
      have hθM : θ ∈ M := hT hκM hθ
      have hfM : f ∈ M :=
        ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hκpM)).mp hfIn).1
      refine ⟨θ, hθ, f, (TransitiveModel.mem_funsIn hθM hγM).mpr ⟨hfM, hfFunc⟩, fun β hβ => ?_⟩
      obtain ⟨ξ, hξ, δ, _, hξδ, hβδ⟩ := hcof β hβ
      exact ⟨ξ, hξ, by rwa [apply_eq_of_mem (isFunction_of_isFunc hfFunc) hξδ]⟩
    · rintro ⟨θ, hθ, f, hfIn, hcof⟩
      have hθM : θ ∈ M := hT hκM hθ
      obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hθM hγM).mp hfIn
      have hfSub : f ⊆ ZFSet.prod κ κp := fun z hz => by
        obtain ⟨ξ, hξ, δ, hδ, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr
          ⟨hκOrd.isTransitive _ hθ hξ, hκpOrd.isTransitive _ hγ hδ⟩
      refine ⟨θ, hθ, f,
        (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hκpM)).mpr ⟨hfM, hfSub⟩,
        hfFunc, fun β hβ => ?_⟩
      obtain ⟨ξ, hξ, hβap⟩ := hcof β hβ
      have hξap : ZFSet.pair ξ (apply f ξ) ∈ f :=
        pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hξ)
      exact ⟨ξ, hξ, apply f ξ, (ZFSet.pair_mem_prod.mp (hfFunc.1 hξap)).2, hξap, hβap⟩
  refine ((hC1.and (hC3.and (hC4.and (hC5.and (hC6.and (hC7.and
    (hC8.and (hC9.and hC10))))))))).toDefinable.of_iff fun ρ hρ => ?_
  have htM : ρ 1 ∈ M := hρ 1
  simp only [IsHigherSouslinCond, κp]
  refine and_congr_right fun _ => ⟨fun ⟨h3, h4, h5, h6, h7, h8, h9, h10⟩ => ?_,
    fun ⟨_, h3, h4, h5, h6, h7, h8, h9, h10⟩ => ?_⟩
  · refine ⟨htM, h3, h4, ?_, h6, h7, h8, h9, fun γ hγ hγα hlim hcof =>
      h10 γ hγ hγα hlim ((hCofIff γ hγ).mpr hcof)⟩
    obtain ⟨f, hfIn, hfInj⟩ := h5
    exact ⟨f, ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hBinM hκM)).mp hfIn).1,
      hfInj⟩
  · refine ⟨h3, h4, ?_, h6, h7, h8, h9, fun γ hγ hγα hlim hcof =>
      h10 γ hγ hγα hlim ((hCofIff γ hγ).mp hcof)⟩
    obtain ⟨f, hfM, hfInj⟩ := h5
    have hfSub : f ⊆ ZFSet.prod (binSeqsLtIn M κp) κ := fun z hz => by
      obtain ⟨u, hu, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨h3 hu, hξ⟩
    exact ⟨f, (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hBinM hκM)).mpr
      ⟨hfM, hfSub⟩, hfInj⟩

/-- The trivial root condition `(∅, {∅})` satisfies `IsHigherSouslinCond M κ`. -/
private lemma isHigherSouslinCond_one {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    IsHigherSouslinCond M κ ∅ {∅} := by
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpOrd : ZFSet.IsOrdinal κp := (isCardinalIn_cardSuccIn hκM).1
  have h0κp : (∅ : ZFSet.{u}) ∈ κp :=
    hκpOrd.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) (hWκ (zfNat_mem_omega 0))
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hSingM : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have h0Bin : (∅ : ZFSet.{u}) ∈ binSeqsLtIn M κp :=
    (mem_binSeqsLtIn hκpM hκpOrd).mpr
      ⟨h0M, ∅, h0κp, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  have hDom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext x; simp [mem_dom]
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
  have hInj : HasInjectionIn M ({∅} : ZFSet.{u}) κ := by
    refine ⟨{ZFSet.pair ∅ ∅}, TransitiveModel.singleton_mem (TransitiveModel.pair_mem h0M h0M),
      ⟨fun z hz => (ZFSet.mem_singleton.mp hz) ▸
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, h0κ⟩,
       fun x hx => ⟨∅, ZFSet.mem_singleton.mpr (by rw [ZFSet.mem_singleton.mp hx]),
        fun y hy => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
      fun x₁ hx₁ x₂ hx₂ _ _ _ _ => (ZFSet.mem_singleton.mp hx₁).trans
        (ZFSet.mem_singleton.mp hx₂).symm⟩
  refine ⟨h0κp, hSingM, fun u hu => (ZFSet.mem_singleton.mp hu) ▸ h0Bin,
    fun u hu => by rw [ZFSet.mem_singleton.mp hu, hDom0], hInj,
    ZFSet.mem_singleton.mpr rfl,
    fun u hu β hβ => by
      rw [ZFSet.mem_singleton.mp hu, hDom0] at hβ; exact (ZFSet.notMem_empty _ hβ).elim,
    fun u hu hdom => by
      rw [ZFSet.mem_singleton.mp hu, hDom0] at hdom; exact (ZFSet.notMem_empty _ hdom).elim,
    fun u hu => ⟨∅, ZFSet.mem_singleton.mpr rfl, hDom0, by rw [ZFSet.mem_singleton.mp hu]⟩,
    fun γ _ hγ0 hlim => (hlim.2.1 (ZFSet.ext fun z =>
      ⟨fun hz => (ZFSet.notMem_empty z (hγ0 hz)).elim,
       fun hz => (ZFSet.notMem_empty z hz).elim⟩)).elim⟩

/-- The forcing poset `higherSouslinPoset M κ` for adding a normal binary `κ⁺`-Souslin tree
over a model `M` of `GCH` (for a regular uncountable cardinal `κ ∈ M`). -/
def higherSouslinPoset (M : Set ZFSet.{u}) [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) : ForcingPoset M where
  P := ZFSet.sep (fun p => ∃ α ∈ cardSuccIn M κ,
      ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
        p = ZFSet.pair α t ∧ IsHigherSouslinCond M κ α t)
    (ZFSet.prod (cardSuccIn M κ) (TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ))))
  le := ZFSet.sep (fun pr =>
      ∃ αq ∈ cardSuccIn M κ, ∃ tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
      ∃ αp ∈ cardSuccIn M κ, ∃ tp ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
        pr = ZFSet.pair (ZFSet.pair αq tq) (ZFSet.pair αp tp) ∧
        IsHigherSouslinCond M κ αq tq ∧ IsHigherSouslinCond M κ αp tp ∧
        αp ⊆ αq ∧ tp ⊆ tq ∧ ∀ u ∈ tq, (u ∈ tp ↔ dom u ⊆ αp))
    (ZFSet.prod
      (ZFSet.prod (cardSuccIn M κ)
        (TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ))))
      (ZFSet.prod (cardSuccIn M κ)
        (TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)))))
  one := ZFSet.pair ∅ {∅}
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
  le_subset := fun pr hpr => by
    obtain ⟨_, αq, hαq, tq, htq, αp, hαp, tp, htp, rfl, hCq, hCp, _, _, _⟩ :=
      ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαq, htq⟩, αq, hαq, tq, htq, rfl, hCq⟩,
       ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαp, htp⟩, αp, hαp, tp, htp, rfl, hCp⟩⟩
  P_mem := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    let κp := cardSuccIn M κ
    have hκpM : κp ∈ M := cardSuccIn_mem hκM
    have hPowBinM : TransitiveModel.powersetIn M (binSeqsLtIn M κp) ∈ M :=
      TransitiveModel.powersetIn_mem (binSeqsLtIn_mem hκpM)
    have hCond := definable2_isHigherSouslinCond hκM hκCard.1
    have hD : Definable1 M (fun p => ∃ α ∈ κp,
        ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
          p = ZFSet.pair α t ∧ IsHigherSouslinCond M κ α t) :=
      (DefinablePred.bex_const hT hκpM
        (DefinablePred.bex_const hT hPowBinM
          ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
            (hCond.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hκpM hPowBinM)
  le_mem := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    let κp := cardSuccIn M κ
    have hκpM : κp ∈ M := cardSuccIn_mem hκM
    have hPowBinM : TransitiveModel.powersetIn M (binSeqsLtIn M κp) ∈ M :=
      TransitiveModel.powersetIn_mem (binSeqsLtIn_mem hκpM)
    have hAmbM : ZFSet.prod κp (TransitiveModel.powersetIn M (binSeqsLtIn M κp)) ∈ M :=
      TransitiveModel.prod_mem hκpM hPowBinM
    have hCond := definable2_isHigherSouslinCond hκM hκCard.1
    -- `dom u ⊆ αp` is `Δ₀` on variables `(u, αp)` = `(0, 2)`:
    have hDomSub : Delta0Pred M (fun ρ => dom (ρ 0) ⊆ ρ 2) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.ball hT 0 (Delta0Pred.ball hT 0
        (Delta0Pred.ball hT 2 (Delta0Pred.ball hT 0
          ((Delta0Pred.isPair hT hNe 2 0 4).imp (Delta0Pred.mem hNe 2 7))))))).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · intro h a ha
          obtain ⟨b, hab⟩ := mem_dom.mp ha
          exact h (ZFSet.pair a b) hab {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
            (ZFSet.mem_singleton.mpr rfl) {a, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
            (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
        · intro h p hp _ _ a _ _ _ b _ hpeq
          exact h (mem_dom.mpr ⟨b, hpeq ▸ hp⟩)
    -- Quantify `q, p ∈ Amb`, `αq, αp ∈ κp`, `tq, tp ∈ PowBin`!
    -- Variables inside all 6 `bex`:
    -- 0 = tp, 1 = αp, 2 = tq, 3 = αq, 4 = p, 5 = q, 6 = pr
    have hInner : DefinablePred M (fun ρ =>
        ρ 6 = ZFSet.pair (ρ 5) (ρ 4) ∧
        ρ 5 = ZFSet.pair (ρ 3) (ρ 2) ∧
        ρ 4 = ZFSet.pair (ρ 1) (ρ 0) ∧
        IsHigherSouslinCond M κ (ρ 3) (ρ 2) ∧
        IsHigherSouslinCond M κ (ρ 1) (ρ 0) ∧
        ρ 1 ⊆ ρ 3 ∧ ρ 0 ⊆ ρ 2 ∧
        ∀ u ∈ ρ 2, (u ∈ ρ 0 ↔ dom u ⊆ ρ 1)) :=
      ((Delta0Pred.isPair hT hNe 5 4 6).toDefinable.and
        ((Delta0Pred.isPair hT hNe 3 2 5).toDefinable.and
          ((Delta0Pred.isPair hT hNe 1 0 4).toDefinable.and
            ((hCond.reindex (fun | 0 => 3 | 1 => 2 | n => n)).and
              ((hCond.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                ((Delta0Pred.ball hT 1 (Delta0Pred.mem hNe 0 4)).toDefinable.and
                  ((Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 3)).toDefinable.and
                    (Delta0Pred.ball hT 2
                      ((Delta0Pred.mem hNe 0 1).iff hDomSub)).toDefinable))))))).of_iff
        fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ZFSet.subset_def]
    have hD : Definable1 M (fun pr =>
        ∃ q ∈ ZFSet.prod κp (TransitiveModel.powersetIn M (binSeqsLtIn M κp)),
        ∃ p ∈ ZFSet.prod κp (TransitiveModel.powersetIn M (binSeqsLtIn M κp)),
        ∃ αq ∈ κp, ∃ tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
        ∃ αp ∈ κp, ∃ tp ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
          pr = ZFSet.pair q p ∧ q = ZFSet.pair αq tq ∧ p = ZFSet.pair αp tp ∧
          IsHigherSouslinCond M κ αq tq ∧ IsHigherSouslinCond M κ αp tp ∧
          αp ⊆ αq ∧ tp ⊆ tq ∧ ∀ u ∈ tq, (u ∈ tp ↔ dom u ⊆ αp)) :=
      (DefinablePred.bex_const hT hAmbM (DefinablePred.bex_const hT hAmbM
        (DefinablePred.bex_const hT hκpM (DefinablePred.bex_const hT hPowBinM
          (DefinablePred.bex_const hT hκpM (DefinablePred.bex_const hT hPowBinM hInner)))))).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun pr _ => ?_)
      (TransitiveModel.prod_mem hAmbM hAmbM)
    constructor
    · rintro ⟨_, _, _, _, αq, hαq, tq, htq, αp, hαp, tp, htp, hpr, hq, hp', h⟩
      rw [hq, hp'] at hpr
      exact ⟨αq, hαq, tq, htq, αp, hαp, tp, htp, hpr, h⟩
    · rintro ⟨αq, hαq, tq, htq, αp, hαp, tp, htp, hpr, h⟩
      exact ⟨ZFSet.pair αq tq, ZFSet.pair_mem_prod.mpr ⟨hαq, htq⟩,
        ZFSet.pair αp tp, ZFSet.pair_mem_prod.mpr ⟨hαp, htp⟩,
        αq, hαq, tq, htq, αp, hαp, tp, htp, hpr, rfl, rfl, h⟩
  one_mem_P := by
    let κp := cardSuccIn M κ
    have hCond0 := isHigherSouslinCond_one hκM hκCard hWκ
    have hSingIn : ({∅} : ZFSet.{u}) ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem (cardSuccIn_mem hκM))).mpr
        ⟨hCond0.2.1, hCond0.2.2.1⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hCond0.1, hSingIn⟩,
      ∅, hCond0.1, {∅}, hSingIn, rfl, hCond0⟩
  le_refl := by
    intro p hp
    obtain ⟨hpair, α, hα, t, ht, rfl, hCond⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpair, hpair⟩,
      α, hα, t, ht, α, hα, t, ht, rfl, hCond, hCond, fun _ h => h, fun _ h => h,
      fun u hu => ⟨fun _ => hCond.2.2.2.1 u hu, fun _ => hu⟩⟩
  le_trans := by
    intro r q p hrq hqp
    obtain ⟨hpr1, αr, hαr, tr, htr, αq, hαq, tq, htq, hp1, hCr, hCq, hαqr, htqr, hRes1⟩ :=
      ZFSet.mem_sep.mp hrq
    obtain ⟨hpr2, αq', _, tq', _, αp, hαp, tp, htp, hp2, _, hCp, hαpq, htpq, hRes2⟩ :=
      ZFSet.mem_sep.mp hqp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨hqq', rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqq'
    refine ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp hpr1).1, (ZFSet.pair_mem_prod.mp hpr2).2⟩,
        αr, hαr, tr, htr, αp, hαp, tp, htp, rfl, hCr, hCp,
        fun z hz => hαqr (hαpq hz), fun u hu => htqr (htpq hu), fun u hu => ?_⟩
    constructor
    · intro hup
      exact hCp.2.2.2.1 u hup
    · intro hdom
      have huq : u ∈ tq := (hRes1 u hu).mpr (fun z hz => hαpq (hdom hz))
      exact (hRes2 u huq).mpr hdom
  le_one := by
    intro p hp
    let κp := cardSuccIn M κ
    have hκpM : κp ∈ M := cardSuccIn_mem hκM
    have hκpOrd : ZFSet.IsOrdinal κp := (isCardinalIn_cardSuccIn hκM).1
    have hCond0 := isHigherSouslinCond_one hκM hκCard hWκ
    have hSingIn : ({∅} : ZFSet.{u}) ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr ⟨hCond0.2.1, hCond0.2.2.1⟩
    have hDom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext x; simp [mem_dom]
    obtain ⟨hpair, α, hα, t, ht, rfl, hCond⟩ := ZFSet.mem_sep.mp hp
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hpair, ZFSet.pair_mem_prod.mpr ⟨hCond0.1, hSingIn⟩⟩,
      α, hα, t, ht, ∅, hCond0.1, {∅}, hSingIn, rfl, hCond, hCond0,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun u hu => (ZFSet.mem_singleton.mp hu) ▸ hCond.2.2.2.2.2.1, fun u hu => ?_⟩
    constructor
    · intro hu0; rw [ZFSet.mem_singleton.mp hu0, hDom0]
    · intro hdom
      obtain ⟨_, β, _, huFunc⟩ := (mem_binSeqsLtIn hκpM hκpOrd).mp (hCond.2.2.1 hu)
      have hβ0 : β = ∅ := by
        ext x; exact ⟨fun hx => hdom (dom_eq_of_isFunc huFunc ▸ hx),
          fun hx => (ZFSet.notMem_empty x hx).elim⟩
      rw [ZFSet.mem_singleton]
      ext z
      exact ⟨fun hz => by
        obtain ⟨x, hx, _, _, rfl⟩ := ZFSet.mem_prod.mp (huFunc.1 hz)
        exact (ZFSet.notMem_empty x (hβ0 ▸ hx)).elim,
        fun hz => (ZFSet.notMem_empty _ hz).elim⟩

lemma mem_higherSouslinPoset_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) {p : ZFSet.{u}} :
    p ∈ (higherSouslinPoset M hκM hκCard hWκ).P ↔
      ∃ α t, p = ZFSet.pair α t ∧ IsHigherSouslinCond M κ α t := by
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  dsimp only [higherSouslinPoset]
  constructor
  · intro hp
    obtain ⟨_, α, _, t, _, rfl, hCond⟩ := ZFSet.mem_sep.mp hp
    exact ⟨α, t, rfl, hCond⟩
  · rintro ⟨α, t, rfl, hCond⟩
    have htIn : t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr ⟨hCond.2.1, hCond.2.2.1⟩
    exact ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hCond.1, htIn⟩, α, hCond.1, t, htIn, rfl, hCond⟩

lemma le_higherSouslinPoset_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) {αq tq αp tp : ZFSet.{u}} :
    (higherSouslinPoset M hκM hκCard hWκ).Le (ZFSet.pair αq tq) (ZFSet.pair αp tp) ↔
      IsHigherSouslinCond M κ αq tq ∧ IsHigherSouslinCond M κ αp tp ∧
      αp ⊆ αq ∧ tp ⊆ tq ∧ ∀ u ∈ tq, (u ∈ tp ↔ dom u ⊆ αp) := by
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  dsimp only [higherSouslinPoset, ForcingPoset.Le]
  constructor
  · intro hle
    obtain ⟨_, αq', _, tq', _, αp', _, tp', _, hp, hCq, hCp, hsub, htSub, hres⟩ :=
      ZFSet.mem_sep.mp hle
    obtain ⟨hq, hp'⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact ⟨hCq, hCp, hsub, htSub, hres⟩
  · rintro ⟨hCq, hCp, hsub, htSub, hres⟩
    have htqIn : tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr ⟨hCq.2.1, hCq.2.2.1⟩
    have htpIn : tp ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr ⟨hCp.2.1, hCp.2.2.1⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hCq.1, htqIn⟩, ZFSet.pair_mem_prod.mpr ⟨hCp.1, htpIn⟩⟩,
      αq, hCq.1, tq, htqIn, αp, hCp.1, tp, htpIn, rfl, hCq, hCp, hsub, htSub, hres⟩

/-- Under `GCHIn M`, `|funsIn M κ κ⁺| ≤ κ⁺` for every infinite cardinal `κ ∈ M`. -/
lemma hasInjectionIn_funsIn_cardSucc {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    HasInjectionIn M (TransitiveModel.funsIn M κ (cardSuccIn M κ)) (cardSuccIn M κ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hκpReg : IsRegularCardinalIn M κp := (isRegularCardinalIn_cardSuccIn hκM hκCard hWκ).1
  have hWκp : ZFSet.omega.{u} ⊆ κp := fun z hz =>
    hκpCard.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) (hWκ hz)
  have hFunsM : TransitiveModel.funsIn M κ κp ∈ M := TransitiveModel.funsIn_mem hκM hκpM
  have hPowFunsM : TransitiveModel.powersetIn M (TransitiveModel.funsIn M κ κp) ∈ M :=
    TransitiveModel.powersetIn_mem hFunsM
  -- Every `f : κ → κp` has bounded range in `κp` (by regularity of `κp`), so `f ∈ funsIn M κ γ`
  -- for some `γ ∈ κp`.
  let F := ZFSet.sep (fun z =>
      ∃ γ ∈ κp, ∃ B ∈ TransitiveModel.powersetIn M (TransitiveModel.funsIn M κ κp),
        z = ZFSet.pair γ B ∧ ∀ f ∈ TransitiveModel.funsIn M κ κp, (f ∈ B ↔ ZFSet.IsFunc κ γ f))
    (ZFSet.prod κp (TransitiveModel.powersetIn M (TransitiveModel.funsIn M κ κp)))
  have hFM : F ∈ M := by
    have hD1 : Definable1 M (fun z =>
        ∃ γ ∈ κp, ∃ B ∈ TransitiveModel.powersetIn M (TransitiveModel.funsIn M κ κp),
          z = ZFSet.pair γ B ∧ ∀ f ∈ TransitiveModel.funsIn M κ κp,
            (f ∈ B ↔ ZFSet.IsFunc κ γ f)) :=
      (Delta0Pred.bex_const hT hκpM
        (Delta0Pred.bex_const hT hPowFunsM
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (Delta0Pred.ball_const hT hFunsM
              ((Delta0Pred.mem hNe 0 1).iff
                (((delta0Pred_isFunc_var).spec hκM).reindex
                  (fun | 0 => 2 | 1 => 0 | n => n))))))).of_iff
        (fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) |>.toDefinable
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hκpM hPowFunsM)
  have hFFunc : ZFSet.IsFunc κp
      (TransitiveModel.powersetIn M (TransitiveModel.funsIn M κ κp)) F := by
    refine ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩
    have hγM : γ ∈ M := hT hκpM hγ
    have hSubF : TransitiveModel.funsIn M κ γ ⊆ TransitiveModel.funsIn M κ κp := fun f hf => by
      obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hκM hγM).mp hf
      refine (TransitiveModel.mem_funsIn hκM hκpM).mpr ⟨hfM, fun z hz => ?_, hfFunc.2⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hκpCard.1.isTransitive _ hγ hy⟩
    have hBIn : TransitiveModel.funsIn M κ γ ∈
        TransitiveModel.powersetIn M (TransitiveModel.funsIn M κ κp) :=
      (TransitiveModel.mem_powersetIn hFunsM).mpr ⟨TransitiveModel.funsIn_mem hκM hγM, hSubF⟩
    refine ⟨TransitiveModel.funsIn M κ γ,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hBIn⟩, γ, hγ, _, hBIn, rfl, fun f hf => ?_⟩,
      fun B' hB' => ?_⟩
    · rw [TransitiveModel.mem_funsIn hκM hγM]
      exact ⟨fun h => h.2, fun h => ⟨hT hFunsM hf, h⟩⟩
    · obtain ⟨_, _, _, _, hB'In, hp, hiff⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hB'Sub := ((TransitiveModel.mem_powersetIn hFunsM).mp hB'In).2
      ext f; constructor
      · intro hf
        rw [TransitiveModel.mem_funsIn hκM hγM]
        exact ⟨hT hFunsM (hB'Sub hf), (hiff f (hB'Sub hf)).mp hf⟩
      · intro hf
        exact (hiff f (hSubF hf)).mpr ((TransitiveModel.mem_funsIn hκM hγM).mp hf).2
  have hSubU : TransitiveModel.funsIn M κ κp ⊆ ZFSet.sUnion (ran F) := fun f hf => by
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hκM hκpM).mp hf
    obtain ⟨γ₀, hγ₀κp, hBdd⟩ := hκpReg.2.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) f hfM hfFunc
    let γ := zfSucc γ₀
    have hγκp : γ ∈ κp := zfSucc_mem_of_isCard hκpM hκpCard hWκp hγ₀κp
    have hfγ : ZFSet.IsFunc κ γ f := by
      refine ⟨fun z hz => ?_, hfFunc.2⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      have hyEq : y = apply f x := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hz).symm
      rw [hyEq]
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_zfSucc.mpr (Or.inr (hBdd x hx))⟩
    obtain ⟨B, hγB, _⟩ := hFFunc.2 γ hγκp
    obtain ⟨_, _, _, _, _, hp, hiff⟩ := ZFSet.mem_sep.mp hγB
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ZFSet.mem_sUnion.mpr ⟨B, mem_ran.mpr ⟨γ, hγB⟩, (hiff f hf).mpr hfγ⟩
  have hEach : ∀ γ ∈ κp, HasInjectionIn M (apply F γ) κp := by
    intro γ hγ
    have hγM : γ ∈ M := hT hκpM hγ
    have hγB : ZFSet.pair γ (apply F γ) ∈ F :=
      pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hγ)
    obtain ⟨_, _, _, _, hBIn, hp, hiff⟩ := ZFSet.mem_sep.mp hγB
    obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hp
    have hApplyEq : apply F γ = TransitiveModel.funsIn M κ γ := by
      have hBSub := ((TransitiveModel.mem_powersetIn hFunsM).mp (hBEq ▸ hBIn)).2
      ext f
      rw [TransitiveModel.mem_funsIn hκM hγM]
      constructor
      · intro hf
        exact ⟨hT hFunsM (hBSub hf), (hiff f (hBSub hf)).mp (hBEq ▸ hf)⟩
      · rintro ⟨hfM, hfFunc⟩
        have hfIn : f ∈ TransitiveModel.funsIn M κ κp :=
          (TransitiveModel.mem_funsIn hκM hκpM).mpr ⟨hfM, fun z hz => by
            obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hx, hκpCard.1.isTransitive _ hγ hy⟩, hfFunc.2⟩
        exact hBEq.symm ▸ (hiff f hfIn).mpr hfFunc
    rw [hApplyEq]
    have hγκ : HasInjectionIn M γ κ := hasInjectionIn_of_mem_cardSuccIn hκM hγ
    have hFunsSub : TransitiveModel.funsIn M κ κ ⊆
        TransitiveModel.powersetIn M (ZFSet.prod κ κ) := fun f hf => by
      obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hκM hκM).mp hf
      exact (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hκM)).mpr ⟨hfM, hfFunc.1⟩
    exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hκM hγM)
      (TransitiveModel.funsIn_mem hκM hκM) hκpM
      (hasInjectionIn_funsIn_right hκM hγM hκM hγκ)
      (hasInjectionIn_trans (TransitiveModel.funsIn_mem hκM hκM)
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκM)) hκpM
        (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hκM hκM) hFunsSub)
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκM))
          (TransitiveModel.powersetIn_mem hκM) hκpM
          (hasInjectionIn_powersetIn (TransitiveModel.prod_mem hκM hκM) hκM
            (hasInjectionIn_card_prod_self hκM hκCard hWκ))
          (hGCH κ hκM hκCard hWκ)))
  exact hasInjectionIn_trans hFunsM (TransitiveModel.sUnion_mem (ran_mem hFM)) hκpM
    (hasInjectionIn_of_subset hFunsM hSubU)
    (hasInjectionIn_sUnion_of_indexed_card hκpM hκpCard hWκp hκpM (hasInjectionIn_refl hκpM)
      hFM (isFunction_of_isFunc hFFunc) (dom_eq_of_isFunc hFFunc) hEach)

/-- Under `GCHIn M`, `|(higherSouslinPoset M κ).P| ≤ κ⁺`. -/
lemma hasInjectionIn_higherSouslinPoset {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    HasInjectionIn M (higherSouslinPoset M hκM hκCard hWκ).P (cardSuccIn M κ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let poset := higherSouslinPoset M hκM hκCard hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hWκp : ZFSet.omega.{u} ⊆ κp := fun z hz =>
    hκpCard.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) (hWκ hz)
  let Bin := binSeqsLtIn M κp
  have hBinM : Bin ∈ M := binSeqsLtIn_mem hκpM
  let FκB := TransitiveModel.funsIn M κ Bin
  have hFκBM : FκB ∈ M := TransitiveModel.funsIn_mem hκM hBinM
  -- Map `(α, f) ∈ κp × FκB` to `(α, ran f)` — surjects onto `poset.P`!
  -- So `poset.P` injects into `κp × FκB` by choosing the `W`-least `(α, f)` with `ran f = t`.
  let Dom := ZFSet.prod κp FκB
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hκpM hFκBM
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hDomM
  -- First show every `p = (α, t) ∈ poset.P` has `f ∈ FκB` with `ran f = t`.
  have hHasSurj : ∀ p ∈ poset.P, ∃ d ∈ Dom, ∃ α ∈ κp, ∃ f ∈ FκB,
      d = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f) := by
    intro p hp
    obtain ⟨α, t, rfl, hCond⟩ := (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp hp
    obtain ⟨e, heM, heInj⟩ := hCond.2.2.2.2.1
    -- Define `f : κ → Bin` sending `ξ ↦ u` if `(u, ξ) ∈ e`, else `∅` (`∅ ∈ t`!).
    let f := ZFSet.sep (fun z =>
        ∃ ξ ∈ κ, ∃ u ∈ t, z = ZFSet.pair ξ u ∧
          (ZFSet.pair u ξ ∈ e ∨ (u = ∅ ∧ ∀ u' ∈ t, ZFSet.pair u' ξ ∉ e)))
      (ZFSet.prod κ t)
    have htM : t ∈ M := hCond.2.1
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have hfM : f ∈ M := by
      have hD : Definable1 M (fun z =>
          ∃ ξ ∈ κ, ∃ u ∈ t, z = ZFSet.pair ξ u ∧
            (ZFSet.pair u ξ ∈ e ∨ (u = ∅ ∧ ∀ u' ∈ t, ZFSet.pair u' ξ ∉ e))) :=
        (Delta0Pred.bex_const hT hκM
          (Delta0Pred.bex_const hT htM
            ((Delta0Pred.isPair hT hNe 1 0 2).and
              ((Delta0Pred.pair_mem_const hT hNe heM 0 1).or
                (((Delta0Pred.eq hNe 1 0).spec h0M).and
                  (Delta0Pred.ball_const hT htM
                    (Delta0Pred.pair_mem_const hT hNe heM 0 2).not)))))).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hκM htM)
    have hfFunc : ZFSet.IsFunc κ Bin f := by
      refine ⟨fun z hz => ?_, fun ξ hξ => ?_⟩
      · obtain ⟨ξ, hξ, u, hu, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, hCond.2.2.1 hu⟩
      · by_cases hex : ∃ u ∈ t, ZFSet.pair u ξ ∈ e
        · obtain ⟨u, hut, hue⟩ := hex
          refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hut⟩,
            ξ, hξ, u, hut, rfl, Or.inl hue⟩, fun u' hu' => ?_⟩
          obtain ⟨_, _, _, _, hu't, hp', hcase⟩ := ZFSet.mem_sep.mp hu'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rcases hcase with hu'e | ⟨_, hno⟩
          · exact heInj.2 u' hu't u hut ξ hξ hu'e hue
          · exact (hno u hut hue).elim
        · push Not at hex
          refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hCond.2.2.2.2.2.1⟩,
            ξ, hξ, ∅, hCond.2.2.2.2.2.1, rfl, Or.inr ⟨rfl, hex⟩⟩, fun u' hu' => ?_⟩
          obtain ⟨_, _, _, _, hu't, hp', hcase⟩ := ZFSet.mem_sep.mp hu'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rcases hcase with hu'e | ⟨h0, _⟩
          · exact (hex u' hu't hu'e).elim
          · exact h0
    have hRanEq : ran f = t := by
      ext u; rw [mem_ran]
      constructor
      · rintro ⟨ξ, hξu⟩
        exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hξu)).2
      · intro hut
        obtain ⟨ξ, huξ, _⟩ := heInj.1.2 u hut
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 huξ)).2
        exact ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hut⟩,
          ξ, hξκ, u, hut, rfl, Or.inl huξ⟩⟩
    have hfIn : f ∈ FκB := (TransitiveModel.mem_funsIn hκM hBinM).mpr ⟨hfM, hfFunc⟩
    exact ⟨ZFSet.pair α f, ZFSet.pair_mem_prod.mpr ⟨hCond.1, hfIn⟩, α, hCond.1, f, hfIn, rfl,
      by rw [hRanEq]⟩
  have hMatchDef : Definable2 M (fun p d =>
      ∃ α ∈ κp, ∃ f ∈ FκB, d = ZFSet.pair α f ∧
        ∃ t ∈ TransitiveModel.powersetIn M Bin,
          p = ZFSet.pair α t ∧ (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
          (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t)) :=
    (Delta0Pred.bex_const hT hκpM
      (Delta0Pred.bex_const hT hFκBM
        ((Delta0Pred.isPair hT hNe 1 0 3).and
          (Delta0Pred.bex_const hT (TransitiveModel.powersetIn_mem hBinM)
            ((Delta0Pred.isPair hT hNe 2 0 3).and
              ((Delta0Pred.ball hT 0
                (Delta0Pred.bex_const hT hκM (Delta0Pred.pair_mem hT hNe 0 1 3))).and
               (Delta0Pred.ball_const hT hκM
                (Delta0Pred.ball_const hT hBinM
                  ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
                    (Delta0Pred.mem hNe 0 2)))))))))).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hMatchIff : ∀ p ∈ poset.P, ∀ d ∈ Dom,
      (∃ α ∈ κp, ∃ f ∈ FκB, d = ZFSet.pair α f ∧
        ∃ t ∈ TransitiveModel.powersetIn M Bin,
          p = ZFSet.pair α t ∧ (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
          (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t)) ↔
      (∃ α ∈ κp, ∃ f ∈ FκB, d = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f)) := by
    intro p hp d hd
    constructor
    · rintro ⟨α, hα, f, hfIn, rfl, t, htIn, rfl, h1, h2⟩
      refine ⟨α, hα, f, hfIn, rfl, ?_⟩
      congr 1
      obtain ⟨_, hfFunc⟩ := (TransitiveModel.mem_funsIn hκM hBinM).mp hfIn
      ext u; rw [mem_ran]
      constructor
      · intro hu; obtain ⟨ξ, _, hξu⟩ := h1 u hu; exact ⟨ξ, hξu⟩
      · rintro ⟨ξ, hξu⟩
        obtain ⟨hξ, huB⟩ := ZFSet.pair_mem_prod.mp (hfFunc.1 hξu)
        exact h2 ξ hξ u huB hξu
    · rintro ⟨α, hα, f, hfIn, rfl, rfl⟩
      obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hκM hBinM).mp hfIn
      have hRanIn : ran f ∈ TransitiveModel.powersetIn M Bin :=
        (TransitiveModel.mem_powersetIn hBinM).mpr ⟨ran_mem hfM, fun u hu => by
          obtain ⟨ξ, hξu⟩ := mem_ran.mp hu
          exact (ZFSet.pair_mem_prod.mp (hfFunc.1 hξu)).2⟩
      refine ⟨α, hα, f, hfIn, rfl, ran f, hRanIn, rfl, fun u hu => ?_,
        fun ξ _ u _ hξu => mem_ran.mpr ⟨ξ, hξu⟩⟩
      obtain ⟨ξ, hξu⟩ := mem_ran.mp hu
      exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hfFunc.1 hξu)).1, hξu⟩
  let g := ZFSet.sep (fun z =>
      ∃ p ∈ poset.P, ∃ d ∈ Dom, z = ZFSet.pair p d ∧
        ∃ ι ∈ θ, ZFSet.pair ι d ∈ W ∧
          (∃ α ∈ κp, ∃ f ∈ FκB, d = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f)) ∧
          ∀ ι' ∈ ι, ∀ d' ∈ Dom, ZFSet.pair ι' d' ∈ W →
            ¬ (∃ α ∈ κp, ∃ f ∈ FκB, d' = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f)))
    (ZFSet.prod poset.P Dom)
  have hgM : g ∈ M := by
    have hD1 : Definable1 M (fun z =>
        ∃ p ∈ poset.P, ∃ d ∈ Dom, z = ZFSet.pair p d ∧
          ∃ ι ∈ θ, ZFSet.pair ι d ∈ W ∧
            (∃ α ∈ κp, ∃ f ∈ FκB, d = ZFSet.pair α f ∧
              ∃ t ∈ TransitiveModel.powersetIn M Bin, p = ZFSet.pair α t ∧
                (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
                (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t)) ∧
            ∀ ι' ∈ ι, ∀ d' ∈ Dom, ZFSet.pair ι' d' ∈ W →
              ¬ (∃ α ∈ κp, ∃ f ∈ FκB, d' = ZFSet.pair α f ∧
                ∃ t ∈ TransitiveModel.powersetIn M Bin, p = ZFSet.pair α t ∧
                  (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
                  (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t))) :=
      (DefinablePred.bex_const hT poset.P_mem (DefinablePred.bex_const hT hDomM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hT hθM
            ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).toDefinable.and
              ((hMatchDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
                (DefinablePred.ball hT 0 (DefinablePred.ball_const hT hDomM
                  ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.imp
                    (hMatchDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun z _ => ?_)
      (TransitiveModel.prod_mem poset.P_mem hDomM)
    refine exists_congr fun p => and_congr_right fun hp =>
      exists_congr fun d => and_congr_right fun hd => and_congr_right fun _ =>
        exists_congr fun ι => and_congr_right fun _ => and_congr_right fun _ =>
          and_congr (hMatchIff p hp d hd) ?_
    exact forall_congr' fun ι' => imp_congr_right fun _ =>
      forall_congr' fun d' => imp_congr_right fun hd' => imp_congr_right fun _ =>
        not_congr (hMatchIff p hp d' hd')
  have hgInj : IsInjection poset.P Dom g := by
    refine ⟨⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ _ p₂ _ d _ h1 h2 => ?_⟩
    · obtain ⟨d₀, hd₀Dom, hM₀⟩ := hHasSurj p hp
      obtain ⟨ι₀, hι₀θ, hι₀d₀⟩ := hWSurj d₀ hd₀Dom
      let S : Set ZFSet.{u} := {ι | ι ∈ θ ∧ ∃ d ∈ Dom, ZFSet.pair ι d ∈ W ∧
        ∃ α ∈ κp, ∃ f ∈ FκB, d = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f)}
      have hSne : S.Nonempty := ⟨ι₀, hι₀θ, d₀, hd₀Dom, hι₀d₀, hM₀⟩
      let ι := ZFSet.mem_wf.min S hSne
      obtain ⟨hιθ, d, hdDom, hιd, hMd⟩ := ZFSet.mem_wf.min_mem S hSne
      have hMin : ∀ ι' ∈ ι, ∀ d' ∈ Dom, ZFSet.pair ι' d' ∈ W →
          ¬ (∃ α ∈ κp, ∃ f ∈ FκB, d' = ZFSet.pair α f ∧ p = ZFSet.pair α (ran f)) :=
        fun ι' hι' d' hd' hW' hM' =>
          ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hιθ hι', d', hd', hW', hM'⟩ hι'
      refine ⟨d, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hdDom⟩,
        p, hp, d, hdDom, rfl, ι, hιθ, hιd, hMd, hMin⟩, fun d' hd' => ?_⟩
      obtain ⟨_, _, _, _, _, hp', ι', hι'θ, hι'd', hMd', hMin'⟩ := ZFSet.mem_sep.mp hd'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      have hιEq : ι' = ι := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι'θ) (hθOrd.mem hιθ) with
          hlt | heq | hgt
        · exact (hMin ι' hlt d'
            (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hd')).2 hι'd' hMd').elim
        · exact heq
        · exact (hMin' ι hgt d hdDom hιd hMd).elim
      exact (isFunction_of_isFunc hWFunc).2 ι d' d (hιEq ▸ hι'd') hιd
    · obtain ⟨_, _, _, _, _, hp1, _, _, _, ⟨α₁, _, f₁, _, rfl, hp1Eq⟩, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, _, _, _, ⟨α₂, _, f₂, _, heq, hp2Eq⟩, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact hp1Eq.trans hp2Eq.symm
  have hDomκp : HasInjectionIn M Dom κp :=
    hasInjectionIn_trans hDomM (TransitiveModel.prod_mem hκpM hκpM) hκpM
      (hasInjectionIn_prod_map hκpM hFκBM hκpM hκpM (hasInjectionIn_refl hκpM)
        (hasInjectionIn_trans hFκBM (TransitiveModel.funsIn_mem hκM hκpM) hκpM
          (hasInjectionIn_funsIn_right hκM hBinM hκpM
            (hasInjectionIn_binSeqsLtIn hGCH hκM hκCard hWκ))
          (hasInjectionIn_funsIn_cardSucc hGCH hκM hκCard hWκ)))
      (hasInjectionIn_card_prod_self hκpM hκpCard hWκp)
  exact hasInjectionIn_trans poset.P_mem hDomM hκpM ⟨g, hgM, hgInj⟩ hDomκp

/-- One-step binary splitting extension of a condition `(α, t)` to height `zfSucc α`. -/
lemma exists_step_ext {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ α t : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hCond : IsHigherSouslinCond M κ α t) :
    ∃ t' ∈ M, IsHigherSouslinCond M κ (zfSucc α) t' ∧
      (higherSouslinPoset M hκM hκCard hWκ).Le (ZFSet.pair (zfSucc α) t') (ZFSet.pair α t) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hWκp : ZFSet.omega.{u} ⊆ κp := fun z hz =>
    hκpCard.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) (hWκ hz)
  have hαM : α ∈ M := hT hκpM hCond.1
  have hαOrd : ZFSet.IsOrdinal α := hκpCard.1.mem hCond.1
  have hSuccα : zfSucc α ∈ κp := zfSucc_mem_of_isCard hκpM hκpCard hWκp hCond.1
  have h2M : zfNat.{u} 2 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    rw [zfNat, zfNat]; exact mem_zfSucc.mpr (Or.inr (mem_zfSucc_self ∅))
  have h12 : ({∅} : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    change zfSucc ∅ ∈ zfSucc (zfSucc ∅)
    exact mem_zfSucc_self _
  have htM : t ∈ M := hCond.2.1
  have hBinM : binSeqsLtIn M κp ∈ M := binSeqsLtIn_mem hκpM
  let Top0 := ZFSet.sep (fun v => ∃ u ∈ t, dom u = α ∧ v = extBin u ∅) (binSeqsLtIn M κp)
  let Top1 := ZFSet.sep (fun v => ∃ u ∈ t, dom u = α ∧ v = extBin u {∅}) (binSeqsLtIn M κp)
  have hTop0M : Top0 ∈ M := by
    have hD : Definable1 M (fun v => ∃ u ∈ t, dom u = α ∧ v = extBin u ∅) :=
      (Delta0Pred.bex_const hT htM ((((Delta0Pred.isDom hT hNe 1 0).spec hαM).reindex
          (fun | 0 => 0 | n => n)).and (delta0Pred_isExtBin_const h0M 0 1))).toDefinable.of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, eq_comm]
    exact TransitiveModel.sep_mem_of_definable hD hBinM
  have hTop1M : Top1 ∈ M := by
    have hD : Definable1 M (fun v => ∃ u ∈ t, dom u = α ∧ v = extBin u {∅}) :=
      (Delta0Pred.bex_const hT htM ((((Delta0Pred.isDom hT hNe 1 0).spec hαM).reindex
          (fun | 0 => 0 | n => n)).and (delta0Pred_isExtBin_const h1M 0 1))).toDefinable.of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, eq_comm]
    exact TransitiveModel.sep_mem_of_definable hD hBinM
  let t' := t ∪ (Top0 ∪ Top1)
  have ht'M : t' ∈ M := TransitiveModel.union_mem htM (TransitiveModel.union_mem hTop0M hTop1M)
  have hExtBinMem : ∀ u ∈ t, dom u = α → ∀ b ∈ zfNat.{u} 2,
      extBin u b ∈ binSeqsLtIn M κp ∧ ZFSet.IsFunc (zfSucc α) (zfNat.{u} 2) (extBin u b) := by
    intro u hut hdom b hb
    obtain ⟨huM, β, _, huFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCond.2.2.1 hut)
    have hβα : β = α := (dom_eq_of_isFunc huFunc).symm.trans hdom
    rw [hβα] at huFunc
    have hExtF := isFunc_extBin huFunc hb
    exact ⟨(mem_binSeqsLtIn hκpM hκpCard.1).mpr
      ⟨extBin_mem huM (hT h2M hb), zfSucc α, hSuccα, hExtF⟩, hExtF⟩
  have hTopInj : ∀ {Top b : ZFSet.{u}}, Top ∈ M → b ∈ zfNat.{u} 2 →
      (∀ v, v ∈ Top ↔ v ∈ binSeqsLtIn M κp ∧ ∃ u ∈ t, dom u = α ∧ v = extBin u b) →
      HasInjectionIn M Top κ := by
    intro Top b hTopM _ hTopSpec
    let g := ZFSet.sep (fun z => ∃ v ∈ Top, ∃ u ∈ t, z = ZFSet.pair v u ∧ u = restrict v α)
      (ZFSet.prod Top t)
    have hgM : g ∈ M := by
      have hD : Definable1 M (fun z =>
          ∃ v ∈ Top, ∃ u ∈ t, z = ZFSet.pair v u ∧ u = restrict v α) :=
        (Delta0Pred.bex_const hT hTopM
          (Delta0Pred.bex_const hT htM
            ((Delta0Pred.isPair hT hNe 1 0 2).and
              (((Delta0Pred.isRestrict hT hNe 2 0 1).spec hαM).reindex
                (fun | 0 => 0 | 1 => 1 | n => n))))).toDefinable.of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hTopM htM)
    have hgInj : IsInjection Top t g := by
      refine ⟨⟨ZFSet.sep_subset, fun v hv => ?_⟩, fun v₁ hv₁ v₂ hv₂ u _ h1 h2 => ?_⟩
      · obtain ⟨_, u, hut, hdom, rfl⟩ := (hTopSpec v).mp hv
        obtain ⟨_, β, _, huFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCond.2.2.1 hut)
        rw [(dom_eq_of_isFunc huFunc).symm.trans hdom] at huFunc
        have hres : restrict (extBin u b) α = u := restrict_extBin_self huFunc
        refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, hut⟩,
          extBin u b, hv, u, hut, rfl, hres.symm⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', hr'⟩ := ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        exact hr'.trans hres
      · obtain ⟨_, _, _, _, _, hp1, hr1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, _, _, _, hp2, hr2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        obtain ⟨_, u₁, hu₁t, hd₁, rfl⟩ := (hTopSpec v₁).mp hv₁
        obtain ⟨_, u₂, hu₂t, hd₂, rfl⟩ := (hTopSpec v₂).mp hv₂
        obtain ⟨_, β₁, _, hf₁⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCond.2.2.1 hu₁t)
        obtain ⟨_, β₂, _, hf₂⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCond.2.2.1 hu₂t)
        rw [(dom_eq_of_isFunc hf₁).symm.trans hd₁] at hf₁
        rw [(dom_eq_of_isFunc hf₂).symm.trans hd₂] at hf₂
        rw [← restrict_extBin_self hf₁, ← hr1, hr2, restrict_extBin_self hf₂]
    exact hasInjectionIn_trans hTopM htM hκM ⟨g, hgM, hgInj⟩ hCond.2.2.2.2.1
  have ht'Inj : HasInjectionIn M t' κ :=
    hasInjectionIn_union_of_card hκM hκCard hWκ htM (TransitiveModel.union_mem hTop0M hTop1M)
      hCond.2.2.2.2.1
      (hasInjectionIn_union_of_card hκM hκCard hWκ hTop0M hTop1M
        (hTopInj hTop0M h02 fun _ => ZFSet.mem_sep)
        (hTopInj hTop1M h12 fun _ => ZFSet.mem_sep))
  have hCond' : IsHigherSouslinCond M κ (zfSucc α) t' := by
    refine ⟨hSuccα, ht'M, fun v hv => ?_, fun v hv => ?_, ht'Inj,
      ZFSet.mem_union.mpr (Or.inl hCond.2.2.2.2.2.1), fun v hv β hβ => ?_,
      fun v hv hdom => ?_, fun v hv => ?_, fun γ hγ hγSub hlim hcof b hb hdom hres => ?_⟩
    · rcases ZFSet.mem_union.mp hv with hvt | htop
      · exact hCond.2.2.1 hvt
      · rcases ZFSet.mem_union.mp htop with h0 | h1
        · exact ZFSet.sep_subset h0
        · exact ZFSet.sep_subset h1
    · rcases ZFSet.mem_union.mp hv with hvt | htop
      · exact fun z hz => mem_zfSucc.mpr (Or.inr (hCond.2.2.2.1 v hvt hz))
      · rcases ZFSet.mem_union.mp htop with h0 | h1
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h0
          rw [dom_eq_of_isFunc (hExtBinMem u hut hdu ∅ h02).2]
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h1
          rw [dom_eq_of_isFunc (hExtBinMem u hut hdu {∅} h12).2]
    · rcases ZFSet.mem_union.mp hv with hvt | htop
      · exact ZFSet.mem_union.mpr (Or.inl (hCond.2.2.2.2.2.2.1 v hvt β hβ))
      · have hCase : ∀ {b : ZFSet.{u}}, b ∈ zfNat.{u} 2 → ∀ u ∈ t, dom u = α → v = extBin u b →
            restrict v β ∈ t' := by
          intro b hb u hut hdu hveq
          subst hveq
          obtain ⟨_, βu, _, huFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCond.2.2.1 hut)
          rw [(dom_eq_of_isFunc huFunc).symm.trans hdu] at huFunc
          rw [dom_extBin huFunc hb] at hβ
          rcases mem_zfSucc.mp hβ with rfl | hβα
          · rw [restrict_extBin_self huFunc]; exact ZFSet.mem_union.mpr (Or.inl hut)
          · rw [restrict_extBin_of_mem hαOrd huFunc hβα]
            exact ZFSet.mem_union.mpr (Or.inl
              (hCond.2.2.2.2.2.2.1 u hut β (dom_eq_of_isFunc huFunc ▸ hβα)))
        rcases ZFSet.mem_union.mp htop with h0 | h1
        · obtain ⟨_, u, hut, hdu, hveq⟩ := ZFSet.mem_sep.mp h0
          exact hCase h02 u hut hdu hveq
        · obtain ⟨_, u, hut, hdu, hveq⟩ := ZFSet.mem_sep.mp h1
          exact hCase h12 u hut hdu hveq
    · rcases ZFSet.mem_union.mp hv with hvt | htop
      · rcases mem_zfSucc.mp hdom with hdomEq | hdomLt
        · exact ⟨ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl
              (ZFSet.mem_sep.mpr ⟨(hExtBinMem v hvt hdomEq ∅ h02).1, v, hvt, hdomEq, rfl⟩)))),
            ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inr
              (ZFSet.mem_sep.mpr ⟨(hExtBinMem v hvt hdomEq {∅} h12).1, v, hvt, hdomEq, rfl⟩))))⟩
        · obtain ⟨h0, h1⟩ := hCond.2.2.2.2.2.2.2.1 v hvt hdomLt
          exact ⟨ZFSet.mem_union.mpr (Or.inl h0), ZFSet.mem_union.mpr (Or.inl h1)⟩
      · rcases ZFSet.mem_union.mp htop with h0 | h1
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h0
          rw [dom_eq_of_isFunc (hExtBinMem u hut hdu ∅ h02).2] at hdom
          exact (ZFSet.mem_irrefl _ hdom).elim
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h1
          rw [dom_eq_of_isFunc (hExtBinMem u hut hdu {∅} h12).2] at hdom
          exact (ZFSet.mem_irrefl _ hdom).elim
    · rcases ZFSet.mem_union.mp hv with hvt | htop
      · obtain ⟨w, hwt, hdw, hvw⟩ := hCond.2.2.2.2.2.2.2.2.1 v hvt
        refine ⟨extBin w ∅, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl
          (ZFSet.mem_sep.mpr ⟨(hExtBinMem w hwt hdw ∅ h02).1, w, hwt, hdw, rfl⟩)))),
          dom_eq_of_isFunc (hExtBinMem w hwt hdw ∅ h02).2,
          fun z hz => subset_extBin w ∅ (hvw hz)⟩
      · rcases ZFSet.mem_union.mp htop with h0 | h1
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h0
          exact ⟨extBin u ∅, hv, dom_eq_of_isFunc (hExtBinMem u hut hdu ∅ h02).2, fun _ h => h⟩
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h1
          exact ⟨extBin u {∅}, hv, dom_eq_of_isFunc (hExtBinMem u hut hdu {∅} h12).2, fun _ h => h⟩
    · have hγα : γ ⊆ α := by
        intro β hβγ
        have hβSucc : β ∈ zfSucc α := hγSub hβγ
        rcases mem_zfSucc.mp hβSucc with rfl | hβα
        · have hSuccIn : zfSucc β ∈ γ := hlim.2.2 β hβγ
          exact (ZFSet.mem_irrefl _ (hγSub hSuccIn)).elim
        · exact hβα
      have hResInT : ∀ β ∈ γ, restrict b β ∈ t := by
        intro β hβγ
        rcases ZFSet.mem_union.mp (hres β hβγ) with ht | htop
        · exact ht
        · have hDomRes : dom (restrict b β) = β := by
            obtain ⟨_, γ', _, hbFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp hb
            have hγ'Eq : γ' = γ := (dom_eq_of_isFunc hbFunc).symm.trans hdom
            rw [hγ'Eq] at hbFunc
            exact dom_eq_of_isFunc (isFunc_restrict_bin hbFunc (hlim.1.isTransitive _ hβγ))
          have hDomEqSucc : dom (restrict b β) = zfSucc α := by
            rcases ZFSet.mem_union.mp htop with h0 | h1
            · obtain ⟨_, u, hut, hdu, heq⟩ := ZFSet.mem_sep.mp h0
              rw [heq]; exact dom_eq_of_isFunc (hExtBinMem u hut hdu ∅ h02).2
            · obtain ⟨_, u, hut, hdu, heq⟩ := ZFSet.mem_sep.mp h1
              rw [heq]; exact dom_eq_of_isFunc (hExtBinMem u hut hdu {∅} h12).2
          have hβEq : β = zfSucc α := hDomRes.symm.trans hDomEqSucc
          exact (ZFSet.mem_asymm (hγα hβγ) (hβEq ▸ mem_zfSucc_self α)).elim
      exact ZFSet.mem_union.mpr
        (Or.inl (hCond.2.2.2.2.2.2.2.2.2 γ hγ hγα hlim hcof b hb hdom hResInT))
  refine ⟨t', ht'M, hCond', (le_higherSouslinPoset_iff hκM hκCard hWκ).mpr
    ⟨hCond', hCond, fun z hz => mem_zfSucc.mpr (Or.inr hz),
      fun u hu => ZFSet.mem_union.mpr (Or.inl hu), fun v hv => ?_⟩⟩
  constructor
  · intro hvt; exact hCond.2.2.2.1 v hvt
  · intro hdom
    rcases ZFSet.mem_union.mp hv with hvt | htop
    · exact hvt
    · have hDomEq : dom v = zfSucc α := by
        rcases ZFSet.mem_union.mp htop with h0 | h1
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h0
          exact dom_eq_of_isFunc (hExtBinMem u hut hdu ∅ h02).2
        · obtain ⟨_, u, hut, hdu, rfl⟩ := ZFSet.mem_sep.mp h1
          exact dom_eq_of_isFunc (hExtBinMem u hut hdu {∅} h12).2
      exact (ZFSet.mem_irrefl α (hdom (hDomEq ▸ mem_zfSucc_self α))).elim

/-! ### Chain Limits, Branch Extension, `< κ`-Closure, and `κ`-Chain Lower Bounds -/

/-- The union of heights of a chain `c` of conditions in `higherSouslinPoset M κ`. -/
def chainHeight (M : Set ZFSet.{u}) [TransitiveModel M] (κ c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun α => ∃ p ∈ ran c,
      ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
        p = ZFSet.pair α t) (cardSuccIn M κ))

/-- The union of trees of a chain `c` of conditions in `higherSouslinPoset M κ`. -/
def chainTree (M : Set ZFSet.{u}) [TransitiveModel M] (κ c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u => ∃ p ∈ ran c, ∃ α ∈ cardSuccIn M κ,
      ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
        p = ZFSet.pair α t ∧ u ∈ t) (binSeqsLtIn M (cardSuccIn M κ))

/-- The set of all cofinal binary branches of height `α` through `T`. -/
def cofinalBranchesIn (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ α T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun b => dom b = α ∧ ∀ β ∈ α, restrict b β ∈ T) (binSeqsLtIn M (cardSuccIn M κ))

lemma chainHeight_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ c : ZFSet.{u}} (hκM : κ ∈ M) (hcM : c ∈ M) : chainHeight M κ c ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hPowBinM := TransitiveModel.powersetIn_mem (binSeqsLtIn_mem hκpM)
  have hD : Definable1 M (fun α => ∃ p ∈ ran c,
      ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp), p = ZFSet.pair α t) :=
    (Delta0Pred.bex_const hT (ran_mem hcM)
      (Delta0Pred.bex_const hT hPowBinM (Delta0Pred.isPair hT hNe 2 0 1))).toDefinable
  exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable hD hκpM)

lemma chainTree_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ c : ZFSet.{u}} (hκM : κ ∈ M) (hcM : c ∈ M) : chainTree M κ c ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  have hD : Definable1 M (fun u => ∃ p ∈ ran c, ∃ α ∈ κp,
      ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp), p = ZFSet.pair α t ∧ u ∈ t) :=
    (Delta0Pred.bex_const hT (ran_mem hcM)
      (Delta0Pred.bex_const hT hκpM
        (Delta0Pred.bex_const hT hPowBinM
          ((Delta0Pred.isPair hT hNe 1 0 2).and (Delta0Pred.mem hNe 3 0))))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hD hBinM

lemma cofinalBranchesIn_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ α T : ZFSet.{u}} (hκM : κ ∈ M) (hαM : α ∈ M) (hTM : T ∈ M) :
    cofinalBranchesIn M κ α T ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hD : Definable1 M (fun b => dom b = α ∧ ∀ β ∈ α, restrict b β ∈ T) :=
    ((((Delta0Pred.isDom hT hNe 1 0).spec hαM).reindex (fun | 0 => 0 | n => n)).and
      (Delta0Pred.ball_const hT hαM
        (Delta0Pred.bex_const hT hTM (Delta0Pred.isRestrict hT hNe 2 1 0)))).toDefinable.of_iff
      fun ρ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, eq_comm]
        refine and_congr_right fun _ => forall_congr' fun β => imp_congr_right fun _ => ?_
        exact ⟨fun ⟨g, hgT, hge⟩ => hge ▸ hgT, fun h => ⟨_, h, rfl⟩⟩
  exact TransitiveModel.sep_mem_of_definable hD hBinM

/-- A decreasing chain of conditions of length `δ` in `higherSouslinPoset M κ`. -/
def IsDecreasingChain {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (δ c : ZFSet.{u}) : Prop :=
  c ∈ M ∧ ZFSet.IsFunc δ (higherSouslinPoset M hκM hκCard hWκ).P c ∧
  ∀ ξ₁ ∈ δ, ∀ ξ₂ ∈ δ, ξ₁ ∈ ξ₂ →
    (higherSouslinPoset M hκM hκCard hWκ).Le (apply c ξ₂) (apply c ξ₁)

/-- Basic structural properties of `chainHeight` and `chainTree` for a decreasing chain `c : δ → P`
of ordinal length `δ ⊆ κ`. -/
lemma chain_basic_props {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ δ c : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (hδM : δ ∈ M) (hδOrd : ZFSet.IsOrdinal δ) (hδSub : δ ⊆ κ)
    (hc : IsDecreasingChain hκM hκCard hWκ δ c) :
    let α := chainHeight M κ c
    let T := chainTree M κ c
    α ∈ cardSuccIn M κ ∧
    HasInjectionIn M T κ ∧
    (∀ ξ ∈ δ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ →
      αξ ⊆ α ∧ tξ ⊆ T ∧ ∀ u ∈ T, (u ∈ tξ ↔ dom u ⊆ αξ)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let poset := higherSouslinPoset M hκM hκCard hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hκpReg : IsRegularCardinalIn M κp := (isRegularCardinalIn_cardSuccIn hκM hκCard hWκ).1
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  obtain ⟨hcM, hcFunc, hcDec⟩ := hc
  have hAppCond : ∀ ξ ∈ δ, ∃ αξ tξ, apply c ξ = ZFSet.pair αξ tξ ∧
      IsHigherSouslinCond M κ αξ tξ := fun ξ hξ =>
    (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp (apply_mem_codomain hcFunc hξ)
  -- Build the height function `ξ ↦ α_ξ : δ → κp` in `M`.
  let hFun := ZFSet.sep (fun z =>
      ∃ ξ ∈ δ, ∃ αξ ∈ κp, z = ZFSet.pair ξ αξ ∧
        ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧
          ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp), p = ZFSet.pair αξ t)
    (ZFSet.prod δ κp)
  have hhFunM : hFun ∈ M := by
    have hD : Definable1 M (fun z =>
        ∃ ξ ∈ δ, ∃ αξ ∈ κp, z = ZFSet.pair ξ αξ ∧
          ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧
            ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp), p = ZFSet.pair αξ t) :=
      (Delta0Pred.bex_const hT hδM
        (Delta0Pred.bex_const hT hκpM
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (Delta0Pred.bex_const hT (ran_mem hcM)
              ((Delta0Pred.pair_mem_const hT hNe hcM 2 0).and
                (Delta0Pred.bex_const hT hPowBinM
                  (Delta0Pred.isPair hT hNe 2 0 1))))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hδM hκpM)
  have hhFunFunc : ZFSet.IsFunc δ κp hFun := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    obtain ⟨αξ, tξ, hEq, hCξ⟩ := hAppCond ξ hξ
    have hpMem : ZFSet.pair ξ (apply c ξ) ∈ c :=
      pair_apply_mem (isFunction_of_isFunc hcFunc) ((dom_eq_of_isFunc hcFunc).symm ▸ hξ)
    have htIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
    refine ⟨αξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hCξ.1⟩,
      ξ, hξ, αξ, hCξ.1, rfl, apply c ξ, mem_ran.mpr ⟨ξ, hpMem⟩, hpMem, tξ, htIn, hEq⟩,
      fun α' hα' => ?_⟩
    obtain ⟨_, _, _, _, _, hp', p', _, hξp', t', _, hp'Eq⟩ := ZFSet.mem_sep.mp hα'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hpEq : p' = ZFSet.pair αξ tξ :=
      ((isFunction_of_isFunc hcFunc).2 ξ p' (apply c ξ) hξp' hpMem).trans hEq
    exact (ZFSet.pair_inj.mp (hp'Eq.symm.trans hpEq)).1
  -- Show `chainHeight M κ c ∈ κp` using regularity of `κp`.
  have hδlt : δ ∈ κp := by
    have hκlt : κ ∈ κp := mem_cardSuccIn_of_isOrdinal hκM hκCard.1
    rcases ZFSet.IsOrdinal.mem_trichotomous hδOrd hκCard.1 with hlt | rfl | hgt
    · exact hκpCard.1.isTransitive _ hκlt hlt
    · exact hκlt
    · exact (ZFSet.mem_irrefl κ (hδSub hgt)).elim
  have hHeightMem : chainHeight M κ c ∈ κp := by
    obtain ⟨β, hβκp, hBdd⟩ := hκpReg.2.2 δ hδlt hFun hhFunM hhFunFunc
    have hOrdH : ZFSet.IsOrdinal (chainHeight M κ c) :=
      isOrdinal_sUnion (fun x hx => hκpCard.1.mem (ZFSet.sep_subset hx))
    have hSubβ : chainHeight M κ c ⊆ β := by
      intro γ hγ
      obtain ⟨α', hα'S, hγα'⟩ := ZFSet.mem_sUnion.mp hγ
      obtain ⟨hα'κp, p, hpRan, t, htIn, rfl⟩ := ZFSet.mem_sep.mp hα'S
      obtain ⟨ξ, hξp⟩ := mem_ran.mp hpRan
      have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hcFunc.1 hξp)).1
      have hξα' : ZFSet.pair ξ α' ∈ hFun :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξδ, hα'κp⟩,
          ξ, hξδ, α', hα'κp, rfl, ZFSet.pair α' t, hpRan, hξp, t, htIn, rfl⟩
      have hα'Eq : apply hFun ξ = α' := apply_eq_of_mem (isFunction_of_isFunc hhFunFunc) hξα'
      exact (hκpCard.1.mem hβκp).isTransitive _ (hα'Eq ▸ hBdd ξ hξδ) hγα'
    rcases ZFSet.IsOrdinal.mem_trichotomous hOrdH (hκpCard.1.mem hβκp) with hlt | rfl | hgt
    · exact hκpCard.1.isTransitive _ hβκp hlt
    · exact hβκp
    · exact (ZFSet.mem_irrefl β (hSubβ hgt)).elim
  -- Build the tree family `ξ ↦ t_ξ : δ → PowBin` to bound `|chainTree M κ c| ≤ κ`.
  let tFun := ZFSet.sep (fun z =>
      ∃ ξ ∈ δ, ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp), z = ZFSet.pair ξ tξ ∧
        ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ α ∈ κp, p = ZFSet.pair α tξ)
    (ZFSet.prod δ (TransitiveModel.powersetIn M (binSeqsLtIn M κp)))
  have htFunM : tFun ∈ M := by
    have hD : Definable1 M (fun z =>
        ∃ ξ ∈ δ, ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp), z = ZFSet.pair ξ tξ ∧
          ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ α ∈ κp, p = ZFSet.pair α tξ) :=
      (Delta0Pred.bex_const hT hδM
        (Delta0Pred.bex_const hT hPowBinM
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (Delta0Pred.bex_const hT (ran_mem hcM)
              ((Delta0Pred.pair_mem_const hT hNe hcM 2 0).and
                (Delta0Pred.bex_const hT hκpM
                  (Delta0Pred.isPair hT hNe 0 2 1))))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hδM hPowBinM)
  have htFunFunc : ZFSet.IsFunc δ (TransitiveModel.powersetIn M (binSeqsLtIn M κp)) tFun := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    obtain ⟨αξ, tξ, hEq, hCξ⟩ := hAppCond ξ hξ
    have hpMem : ZFSet.pair ξ (apply c ξ) ∈ c :=
      pair_apply_mem (isFunction_of_isFunc hcFunc) ((dom_eq_of_isFunc hcFunc).symm ▸ hξ)
    have htIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
    refine ⟨tξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, htIn⟩,
      ξ, hξ, tξ, htIn, rfl, apply c ξ, mem_ran.mpr ⟨ξ, hpMem⟩, hpMem, αξ, hCξ.1, hEq⟩,
      fun t' ht' => ?_⟩
    obtain ⟨_, _, _, _, _, hp', p', _, hξp', α', _, hp'Eq⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hpEq : p' = ZFSet.pair αξ tξ :=
      ((isFunction_of_isFunc hcFunc).2 ξ p' (apply c ξ) hξp' hpMem).trans hEq
    exact (ZFSet.pair_inj.mp (hp'Eq.symm.trans hpEq)).2
  have hTreeSub : chainTree M κ c ⊆ ZFSet.sUnion (ran tFun) := by
    intro u hu
    obtain ⟨_, p, hpRan, α, hα, t, htIn, rfl, hut⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨ξ, hξp⟩ := mem_ran.mp hpRan
    have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hcFunc.1 hξp)).1
    have hξt : ZFSet.pair ξ t ∈ tFun :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξδ, htIn⟩,
        ξ, hξδ, t, htIn, rfl, ZFSet.pair α t, hpRan, hξp, α, hα, rfl⟩
    exact ZFSet.mem_sUnion.mpr ⟨t, mem_ran.mpr ⟨ξ, hξt⟩, hut⟩
  have hTreeInj : HasInjectionIn M (chainTree M κ c) κ := by
    refine hasInjectionIn_trans (chainTree_mem hκM hcM)
      (TransitiveModel.sUnion_mem (ran_mem htFunM)) hκM
      (hasInjectionIn_of_subset (chainTree_mem hκM hcM) hTreeSub)
      (hasInjectionIn_sUnion_of_indexed_card hκM hκCard hWκ hδM
        (hasInjectionIn_of_subset hδM hδSub) htFunM (isFunction_of_isFunc htFunFunc)
        (dom_eq_of_isFunc htFunFunc) fun ξ hξ => ?_)
    obtain ⟨αξ, tξ, hEq, hCξ⟩ := hAppCond ξ hξ
    have hpMem : ZFSet.pair ξ (apply c ξ) ∈ c :=
      pair_apply_mem (isFunction_of_isFunc hcFunc) ((dom_eq_of_isFunc hcFunc).symm ▸ hξ)
    have htIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
    have hξt : ZFSet.pair ξ tξ ∈ tFun :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, htIn⟩,
        ξ, hξ, tξ, htIn, rfl, apply c ξ, mem_ran.mpr ⟨ξ, hpMem⟩, hpMem, αξ, hCξ.1, hEq⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc htFunFunc) hξt]
    exact hCξ.2.2.2.2.1
  refine ⟨hHeightMem, hTreeInj, fun ξ hξ αξ tξ hEq => ?_⟩
  obtain ⟨αξ', tξ', hEq', hCξ⟩ := hAppCond ξ hξ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hEq')
  have hpMem : ZFSet.pair ξ (ZFSet.pair αξ tξ) ∈ c :=
    hEq ▸ pair_apply_mem (isFunction_of_isFunc hcFunc) ((dom_eq_of_isFunc hcFunc).symm ▸ hξ)
  have htIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
    (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
  refine ⟨fun β hβ => ZFSet.mem_sUnion.mpr ⟨αξ, ZFSet.mem_sep.mpr
      ⟨hCξ.1, ZFSet.pair αξ tξ, mem_ran.mpr ⟨ξ, hpMem⟩, tξ, htIn, rfl⟩, hβ⟩,
    fun u hu => ZFSet.mem_sep.mpr
      ⟨hCξ.2.2.1 hu, ZFSet.pair αξ tξ, mem_ran.mpr ⟨ξ, hpMem⟩, αξ, hCξ.1, tξ, htIn, rfl, hu⟩,
    fun u hu => ⟨fun hut => hCξ.2.2.2.1 u hut, fun hdom => ?_⟩⟩
  obtain ⟨_, p', hp'Ran, α', _, t', _, rfl, hut'⟩ := ZFSet.mem_sep.mp hu
  obtain ⟨η, hηp'⟩ := mem_ran.mp hp'Ran
  have hηδ : η ∈ δ := (ZFSet.pair_mem_prod.mp (hcFunc.1 hηp')).1
  have hAppη : apply c η = ZFSet.pair α' t' := apply_eq_of_mem (isFunction_of_isFunc hcFunc) hηp'
  rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hξ) (hδOrd.mem hηδ) with hlt | rfl | hgt
  · have hLe := hcDec ξ hξ η hηδ hlt
    rw [hEq, hAppη, le_higherSouslinPoset_iff] at hLe
    exact (hLe.2.2.2.2 u hut').mpr hdom
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hAppη)
    exact hut'
  · have hLe := hcDec η hηδ ξ hξ hgt
    rw [hEq, hAppη, le_higherSouslinPoset_iff] at hLe
    exact hLe.2.2.2.1 hut'

/-- Union of a pairwise-compatible family of binary sequences in `M` with domains `⊆ α` is a
binary sequence on the union of their domains. -/
private lemma isFunc_sUnion_bin_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    {κp γ r : ZFSet.{u}} (hκpM : κp ∈ M) (hκpOrd : ZFSet.IsOrdinal κp)
    (hγOrd : ZFSet.IsOrdinal γ)
    (hrFunc : IsFunction r) (hdomr : dom r = γ)
    (hBin : ∀ η ∈ γ, apply r η ∈ binSeqsLtIn M κp)
    (hMono : ∀ η₁ ∈ γ, ∀ η₂ ∈ γ, η₁ ∈ η₂ → apply r η₁ ⊆ apply r η₂) :
    let w := ZFSet.sUnion (ran r)
    let β := ZFSet.sUnion (ZFSet.sep (fun d => ∃ η ∈ γ, d = dom (apply r η)) κp)
    ZFSet.IsFunc β (zfNat.{u} 2) w ∧
    (∀ η ∈ γ, apply r η ⊆ w) ∧
    (∀ ζ ∈ β, ∃ η ∈ γ, ζ ∈ dom (apply r η) ∧ restrict w ζ = restrict (apply r η) ζ) := by
  let w := ZFSet.sUnion (ran r)
  let β := ZFSet.sUnion (ZFSet.sep (fun d => ∃ η ∈ γ, d = dom (apply r η)) κp)
  have hSub : ∀ η ∈ γ, apply r η ⊆ w := fun η hη z hz =>
    ZFSet.mem_sUnion.mpr ⟨apply r η, mem_ran.mpr ⟨η, pair_apply_mem hrFunc (hdomr ▸ hη)⟩, hz⟩
  have hDomMem : ∀ η ∈ γ, dom (apply r η) ∈ κp ∧
      ZFSet.IsFunc (dom (apply r η)) (zfNat.{u} 2) (apply r η) := by
    intro η hη
    obtain ⟨_, d, hdκp, hF⟩ := (mem_binSeqsLtIn hκpM hκpOrd).mp (hBin η hη)
    rw [dom_eq_of_isFunc hF]; exact ⟨hdκp, hF⟩
  have hwFunc : ZFSet.IsFunc β (zfNat.{u} 2) w := by
    refine ⟨fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨u, huRan, hzu⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨η, hηu⟩ := mem_ran.mp huRan
      have hηγ : η ∈ γ := hdomr ▸ mem_dom.mpr ⟨u, hηu⟩
      have huEq : u = apply r η := (apply_eq_of_mem hrFunc hηu).symm
      rw [huEq] at hzu
      obtain ⟨hdk, hF⟩ := hDomMem η hηγ
      obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hzu)
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_sUnion.mpr ⟨dom (apply r η), ZFSet.mem_sep.mpr ⟨hdk, η, hηγ, rfl⟩, hx⟩, hb⟩
    · obtain ⟨d, hdS, hxd⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨_, η, hηγ, rfl⟩ := ZFSet.mem_sep.mp hdS
      obtain ⟨_, hF⟩ := hDomMem η hηγ
      obtain ⟨b, hxb, huniq⟩ := hF.2 x hxd
      refine ⟨b, hSub η hηγ hxb, fun b' hxb' => ?_⟩
      obtain ⟨u, huRan, hxu⟩ := ZFSet.mem_sUnion.mp hxb'
      obtain ⟨η', hη'u⟩ := mem_ran.mp huRan
      have hη'γ : η' ∈ γ := hdomr ▸ mem_dom.mpr ⟨u, hη'u⟩
      rw [(apply_eq_of_mem hrFunc hη'u).symm] at hxu
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hη'γ) (hγOrd.mem hηγ) with hlt | rfl | hgt
      · exact huniq b' (hMono η' hη'γ η hηγ hlt hxu)
      · exact huniq b' hxu
      · exact (isFunction_of_isFunc (hDomMem η' hη'γ).2).2 x b' b hxu
          (hMono η hηγ η' hη'γ hgt hxb)
  refine ⟨hwFunc, hSub, fun ζ hζ => ?_⟩
  obtain ⟨d, hdS, hζd⟩ := ZFSet.mem_sUnion.mp hζ
  obtain ⟨_, η, hηγ, rfl⟩ := ZFSet.mem_sep.mp hdS
  refine ⟨η, hηγ, hζd, ?_⟩
  have hζSub : ζ ⊆ dom (apply r η) :=
    (hκpOrd.mem (hDomMem η hηγ).1).isTransitive _ hζd
  have hRes1 := isFunc_restrict_bin (hDomMem η hηγ).2 hζSub
  have hResSub : restrict (apply r η) ζ ⊆ w := fun z hz => hSub η hηγ (restrict_subset_self hz)
  exact restrict_eq_of_subset_isFunc hRes1 hwFunc hResSub

/-- Limit-stage helper for `exists_cofinal_branch_extending`: the union `ZFSet.sUnion (ran r)` of
a compatible chain `r : ξ → T` (`ξ ∈ δ ⊆ κ` limit ordinal) belongs to `tξ`. -/
private lemma sUnion_branch_mem_tree_at_limit {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ δ c ξ r αξ tξ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hδM : δ ∈ M) (hδLim : IsLimitOrd δ) (hδSub : δ ⊆ κ)
    (hc : IsDecreasingChain hκM hκCard hWκ δ c) (hξ : ξ ∈ δ) (hξ0 : ξ ≠ ∅)
    (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc ξ (chainTree M κ c) r)
    (hEqξ : apply c ξ = ZFSet.pair αξ tξ) (hCξ : IsHigherSouslinCond M κ αξ tξ)
    (hPrevMono : ∀ η₁ ∈ ξ, ∀ η₂ ∈ ξ, η₁ ∈ η₂ → apply r η₁ ⊆ apply r η₂)
    (hPrevIn : ∀ η ∈ ξ, ∃ αη tη, apply c η = ZFSet.pair αη tη ∧
      apply r η ∈ tη ∧ dom (apply r η) = αη) :
    ZFSet.sUnion (ran r) ∈ tξ := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  let T := chainTree M κ c
  have hTM : T ∈ M := chainTree_mem hκM hc.1
  have hξOrd : ZFSet.IsOrdinal ξ := hδLim.1.mem hξ
  have hαξOrd : ZFSet.IsOrdinal αξ := hκpCard.1.mem hCξ.1
  let w := ZFSet.sUnion (ran r)
  let γ := ZFSet.sUnion (ZFSet.sep (fun d => ∃ η ∈ ξ, d = dom (apply r η)) κp)
  have hUnion := isFunc_sUnion_bin_chain hκpM hκpCard.1 hξOrd
    (isFunction_of_isFunc hrFunc) (dom_eq_of_isFunc hrFunc)
    (fun η hη => ZFSet.sep_subset (apply_mem_codomain hrFunc hη)) hPrevMono
  have hwM : w ∈ M := TransitiveModel.sUnion_mem (ran_mem hrM)
  have hγSub : γ ⊆ αξ := by
    intro ζ hζ
    obtain ⟨d, hdS, hζd⟩ := ZFSet.mem_sUnion.mp hζ
    obtain ⟨_, η, hηξ, rfl⟩ := ZFSet.mem_sep.mp hdS
    obtain ⟨αη, tη, hEqη, _, hdw⟩ := hPrevIn η hηξ
    have hLe := hc.2.2 η (hδLim.1.isTransitive _ hξ hηξ) ξ hξ hηξ
    rw [hEqξ, hEqη, le_higherSouslinPoset_iff] at hLe
    exact hLe.2.2.1 (hdw ▸ hζd)
  have hγOrd : ZFSet.IsOrdinal γ :=
    isOrdinal_sUnion (fun x hx => hκpCard.1.mem (ZFSet.sep_subset hx))
  have hγκp : γ ∈ κp := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hγOrd hαξOrd with hlt | rfl | hgt'
    · exact hκpCard.1.isTransitive _ hCξ.1 hlt
    · exact hCξ.1
    · exact (ZFSet.mem_irrefl αξ (hγSub hgt')).elim
  by_cases hMax : ∃ η ∈ ξ, γ = dom (apply r η)
  · obtain ⟨η, hηξ, hγEq⟩ := hMax
    obtain ⟨αη, tη, hEqη, hrtη, _⟩ := hPrevIn η hηξ
    have hLe := hc.2.2 η (hδLim.1.isTransitive _ hξ hηξ) ξ hξ hηξ
    rw [hEqξ, hEqη, le_higherSouslinPoset_iff] at hLe
    obtain ⟨_, dη, _, hηF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp
      (ZFSet.sep_subset (apply_mem_codomain hrFunc hηξ))
    rw [dom_eq_of_isFunc hηF] at hγEq
    have hwEq : w = apply r η := by
      dsimp only [w]
      rw [← restrict_eq_self_of_isFunc hUnion.1]
      change restrict (ZFSet.sUnion (ran r)) γ = apply r η
      rw [hγEq, restrict_eq_of_subset_isFunc hηF hUnion.1 (hUnion.2.1 η hηξ)]
    change w ∈ tξ; rw [hwEq]; exact hLe.2.2.2.1 hrtη
  · have hStrict : ∀ η ∈ ξ, dom (apply r η) ∈ γ := by
      intro η hηξ
      obtain ⟨_, dη, hdκp, hηF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp
        (ZFSet.sep_subset (apply_mem_codomain hrFunc hηξ))
      have hSubγ : dom (apply r η) ⊆ γ := fun z hz =>
        ZFSet.mem_sUnion.mpr ⟨dom (apply r η), ZFSet.mem_sep.mpr
          ⟨dom_eq_of_isFunc hηF ▸ hdκp, η, hηξ, rfl⟩, hz⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous
          (hκpCard.1.mem (dom_eq_of_isFunc hηF ▸ hdκp)) hγOrd with hlt | heq' | hgt'
      · exact hlt
      · exact (hMax ⟨η, hηξ, heq'.symm⟩).elim
      · exact (ZFSet.mem_irrefl _ (hSubγ hgt')).elim
    have hγLim : IsLimitOrd γ := by
      refine ⟨hγOrd, fun h0 => ?_, fun ζ hζ => ?_⟩
      · have hneξ : ∃ η, η ∈ ξ := by
          by_contra h
          exact hξ0 (ZFSet.ext fun x => ⟨fun hx => (h ⟨x, hx⟩).elim,
            fun hx => (ZFSet.notMem_empty x hx).elim⟩)
        obtain ⟨η, hη⟩ := hneξ
        exact ZFSet.notMem_empty _ (h0 ▸ hStrict η hη)
      · obtain ⟨d, hdS, hζd⟩ := ZFSet.mem_sUnion.mp hζ
        obtain ⟨_, η, hηξ, rfl⟩ := ZFSet.mem_sep.mp hdS
        have hSuccSub : zfSucc ζ ⊆ dom (apply r η) := fun z hz => by
          rcases mem_zfSucc.mp hz with rfl | hzζ
          · exact hζd
          · obtain ⟨_, dη, hdκp, hηF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp
              (ZFSet.sep_subset (apply_mem_codomain hrFunc hηξ))
            exact (hκpCard.1.mem (dom_eq_of_isFunc hηF ▸ hdκp)).isTransitive _ hζd hzζ
        rcases ZFSet.IsOrdinal.mem_trichotomous
            (isOrdinal_zfSucc (hγOrd.mem hζ)) hγOrd with hlt | heq' | hgt'
        · exact hlt
        · have hIn : dom (apply r η) ∈ zfSucc ζ := heq'.symm ▸ hStrict η hηξ
          exact (ZFSet.mem_irrefl _ (hSuccSub hIn)).elim
        · exact (ZFSet.mem_irrefl _ (hγOrd.isTransitive _ (hStrict η hηξ) (hSuccSub hgt'))).elim
    let fCof := ZFSet.sep (fun z =>
        ∃ η ∈ ξ, ∃ d ∈ γ, z = ZFSet.pair η d ∧
          ∃ u ∈ T, ZFSet.pair η u ∈ r ∧ d = dom u) (ZFSet.prod ξ γ)
    have hξM : ξ ∈ M := hT hδM hξ
    have hγM : γ ∈ M := hT hκpM hγκp
    have hfCofM : fCof ∈ M := by
      have hD : Definable1 M (fun z =>
          ∃ η ∈ ξ, ∃ d ∈ γ, z = ZFSet.pair η d ∧
            ∃ u ∈ T, ZFSet.pair η u ∈ r ∧ d = dom u) :=
        (Delta0Pred.bex_const hT hξM (Delta0Pred.bex_const hT hγM
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (Delta0Pred.bex_const hT hTM
              ((Delta0Pred.pair_mem_const hT hNe hrM 2 0).and
                (Delta0Pred.isDom hT hNe 0 1)))))).toDefinable
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hξM hγM)
    have hfCofFunc : ZFSet.IsFunc ξ γ fCof := by
      refine ⟨ZFSet.sep_subset, fun η hη => ?_⟩
      have hdγ : dom (apply r η) ∈ γ := hStrict η hη
      have hηu : ZFSet.pair η (apply r η) ∈ r :=
        pair_apply_mem (isFunction_of_isFunc hrFunc) ((dom_eq_of_isFunc hrFunc).symm ▸ hη)
      refine ⟨dom (apply r η), ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hdγ⟩, η, hη, dom (apply r η), hdγ, rfl,
          apply r η, apply_mem_codomain hrFunc hη, hηu, rfl⟩, fun d' hd' => ?_⟩
      obtain ⟨_, _, _, _, _, hp', u', _, hηu', hd'Eq⟩ := ZFSet.mem_sep.mp hd'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rw [hd'Eq, (isFunction_of_isFunc hrFunc).2 η u' (apply r η) hηu' hηu]
    have hCofγ : HasSmallCofinalityIn M κ γ := by
      refine ⟨ξ, hδSub hξ, fCof,
        (TransitiveModel.mem_funsIn hξM hγM).mpr ⟨hfCofM, hfCofFunc⟩, fun ζ hζ => ?_⟩
      obtain ⟨η, hηξ, hζd, _⟩ := hUnion.2.2 ζ hζ
      have hηu : ZFSet.pair η (apply r η) ∈ r :=
        pair_apply_mem (isFunction_of_isFunc hrFunc) ((dom_eq_of_isFunc hrFunc).symm ▸ hηξ)
      have hηd : ZFSet.pair η (dom (apply r η)) ∈ fCof :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hηξ, hStrict η hηξ⟩,
          η, hηξ, dom (apply r η), hStrict η hηξ, rfl,
          apply r η, apply_mem_codomain hrFunc hηξ, hηu, rfl⟩
      exact ⟨η, hηξ, by rwa [apply_eq_of_mem (isFunction_of_isFunc hfCofFunc) hηd]⟩
    have hwBin : w ∈ binSeqsLtIn M κp :=
      (mem_binSeqsLtIn hκpM hκpCard.1).mpr ⟨hwM, γ, hγκp, hUnion.1⟩
    refine hCξ.2.2.2.2.2.2.2.2.2 γ hγκp hγSub hγLim hCofγ w hwBin
      (dom_eq_of_isFunc hUnion.1) fun ζ hζ => ?_
    obtain ⟨η, hηξ, hζd, hResEq⟩ := hUnion.2.2 ζ hζ
    obtain ⟨αη, tη, hEqη, hrtη, _⟩ := hPrevIn η hηξ
    have hLe := hc.2.2 η (hδLim.1.isTransitive _ hξ hηξ) ξ hξ hηξ
    rw [hEqξ, hEqη, le_higherSouslinPoset_iff] at hLe
    rw [hResEq]
    exact hLe.2.2.2.1 (hLe.2.1.2.2.2.2.2.2.1 (apply r η) hrtη ζ hζd)

/-- Auxiliary recursion-step existence lemma for `exists_cofinal_branch_extending`. -/
private lemma cofinal_branch_step_exists {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ δ c u₀ ξ r : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hδM : δ ∈ M) (hδLim : IsLimitOrd δ) (hδSub : δ ⊆ κ)
    (hc : IsDecreasingChain hκM hκCard hWκ δ c) (hu₀ : u₀ ∈ chainTree M κ c)
    (hξ : ξ ∈ δ) (hrM : r ∈ M) (hrFunc : ZFSet.IsFunc ξ (chainTree M κ c) r)
    (hrPrev : ∀ η ∈ ξ,
      (∃ p ∈ ran c, ZFSet.pair η p ∈ c ∧ ∃ αη ∈ cardSuccIn M κ,
        ∃ tη ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
          p = ZFSet.pair αη tη ∧ apply r η ∈ tη ∧ dom (apply r η) = αη) ∧
      (u₀ ⊆ apply r η ∨ apply r η ⊆ u₀) ∧
      ∀ ζ ∈ η, ∀ w ∈ chainTree M κ c, ZFSet.pair ζ w ∈ restrict r η → w ⊆ apply r η) :
    ∃ v ∈ chainTree M κ c,
      (∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ cardSuccIn M κ,
        ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
          p = ZFSet.pair αξ tξ ∧ v ∈ tξ ∧ dom v = αξ) ∧
      (u₀ ⊆ v ∨ v ⊆ u₀) ∧
      ∀ η ∈ ξ, ∀ w ∈ chainTree M κ c, ZFSet.pair η w ∈ r → w ⊆ v := by
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hBinM := binSeqsLtIn_mem hκpM
  let T := chainTree M κ c
  have ⟨_, _, hBasic⟩ := chain_basic_props hκM hκCard hWκ hδM hδLim.1 hδSub hc
  have hAppCond : ∀ ζ ∈ δ, ∃ αζ tζ, apply c ζ = ZFSet.pair αζ tζ ∧
      IsHigherSouslinCond M κ αζ tζ := fun ζ hζ =>
    (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp (apply_mem_codomain hc.2.1 hζ)
  obtain ⟨αξ, tξ, hEqξ, hCξ⟩ := hAppCond ξ hξ
  have hpξMem : ZFSet.pair ξ (apply c ξ) ∈ c :=
    pair_apply_mem (isFunction_of_isFunc hc.2.1) ((dom_eq_of_isFunc hc.2.1).symm ▸ hξ)
  have htξIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
    (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
  have hP1Of : ∀ v ∈ tξ, dom v = αξ →
      ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ α' ∈ κp,
        ∃ t' ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
          p = ZFSet.pair α' t' ∧ v ∈ t' ∧ dom v = α' := fun v hv hdv =>
    ⟨apply c ξ, mem_ran.mpr ⟨ξ, hpξMem⟩, hpξMem, αξ, hCξ.1, tξ, htξIn, hEqξ, hv, hdv⟩
  obtain ⟨_, β₀, hβ₀κp, hu₀Func⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (ZFSet.sep_subset hu₀)
  have hdu₀ : dom u₀ = β₀ := dom_eq_of_isFunc hu₀Func
  have hαξOrd : ZFSet.IsOrdinal αξ := hκpCard.1.mem hCξ.1
  have hβ₀Ord : ZFSet.IsOrdinal β₀ := hκpCard.1.mem hβ₀κp
  have hPrevMono : ∀ η₁ ∈ ξ, ∀ η₂ ∈ ξ, η₁ ∈ η₂ → apply r η₁ ⊆ apply r η₂ := by
    intro η₁ hη₁ η₂ hη₂ hlt
    have hSt := (hrPrev η₂ hη₂).2.2 η₁ hlt (apply r η₁) (apply_mem_codomain hrFunc hη₁)
    have hPair : ZFSet.pair η₁ (apply r η₁) ∈ restrict r η₂ :=
      pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hrFunc)
        ((dom_eq_of_isFunc hrFunc).symm ▸ hη₁), hlt⟩
    exact hSt hPair
  have hPrevIn : ∀ η ∈ ξ, ∃ αη tη, apply c η = ZFSet.pair αη tη ∧
      apply r η ∈ tη ∧ dom (apply r η) = αη := by
    intro η hη
    obtain ⟨p', _, hηp', α', _, t', _, hp'Eq, hv', hdv'⟩ := (hrPrev η hη).1
    have hp'App : apply c η = p' := apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hηp'
    exact ⟨α', t', hp'App.trans hp'Eq, hv', hdv'⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous hαξOrd hβ₀Ord with hlt | heq | hgt
  · let v := restrict u₀ αξ
    have hvFunc : ZFSet.IsFunc αξ (zfNat.{u} 2) v :=
      isFunc_restrict_bin hu₀Func (hβ₀Ord.isTransitive _ hlt)
    have hdv : dom v = αξ := dom_eq_of_isFunc hvFunc
    have hvT : v ∈ T := by
      obtain ⟨_, p0, hp0Ran, α0, _, t0, _, hp0Eq, hu0t0⟩ := ZFSet.mem_sep.mp hu₀
      obtain ⟨η0, hη0p0⟩ := mem_ran.mp hp0Ran
      have hη0δ : η0 ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hη0p0)).1
      obtain ⟨α0', t0', hEq0, hC0⟩ := hAppCond η0 hη0δ
      have hp0App : apply c η0 = ZFSet.pair α0 t0 :=
        (apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hη0p0).trans hp0Eq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hp0App.symm.trans hEq0)
      exact (hBasic η0 hη0δ α0 t0 hp0App).2.1
        (hC0.2.2.2.2.2.2.1 u₀ hu0t0 αξ (hdu₀.symm ▸ hlt))
    have hvtξ : v ∈ tξ := ((hBasic ξ hξ αξ tξ hEqξ).2.2 v hvT).mpr (by rw [hdv])
    refine ⟨v, hvT, hP1Of v hvtξ hdv, Or.inr restrict_subset_self, fun η hη w _ hηw => ?_⟩
    have hwEq : w = apply r η := (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hηw).symm
    rw [hwEq]
    obtain ⟨αη, tη, hEqη, _, hdw⟩ := hPrevIn η hη
    have hLe := hc.2.2 η (hδLim.1.isTransitive _ hξ hη) ξ hξ hη
    rw [hEqξ, hEqη, le_higherSouslinPoset_iff] at hLe
    obtain ⟨_, dη, _, hwFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp
      (ZFSet.sep_subset (apply_mem_codomain hrFunc hη))
    rw [(dom_eq_of_isFunc hwFunc).symm.trans hdw] at hwFunc
    rcases (hrPrev η hη).2.1 with huw | hwu
    · have hβSub : β₀ ⊆ αη := fun z hz => by
        have hzdom : z ∈ dom u₀ := hdu₀ ▸ hz
        obtain ⟨b, hzb⟩ := mem_dom.mp hzdom
        exact hdw ▸ mem_dom.mpr ⟨b, huw hzb⟩
      exact (ZFSet.mem_irrefl αξ (hLe.2.2.1 (hβSub hlt))).elim
    · intro z hz
      obtain ⟨x, hx, b, _, rfl⟩ := ZFSet.mem_prod.mp (hwFunc.1 hz)
      exact pair_mem_restrict.mpr ⟨hwu hz, hLe.2.2.1 hx⟩
  · have hu₀tξ : u₀ ∈ tξ := ((hBasic ξ hξ αξ tξ hEqξ).2.2 u₀ hu₀).mpr (by rw [hdu₀, heq])
    refine ⟨u₀, hu₀, hP1Of u₀ hu₀tξ (hdu₀.trans heq.symm), Or.inl fun _ h => h,
      fun η hη w _ hηw => ?_⟩
    have hwEq : w = apply r η := (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hηw).symm
    rw [hwEq]
    obtain ⟨αη, tη, hEqη, _, hdw⟩ := hPrevIn η hη
    have hLe := hc.2.2 η (hδLim.1.isTransitive _ hξ hη) ξ hξ hη
    rw [hEqξ, hEqη, le_higherSouslinPoset_iff] at hLe
    rcases (hrPrev η hη).2.1 with huw | hwu
    · obtain ⟨_, dη, _, hwFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp
        (ZFSet.sep_subset (apply_mem_codomain hrFunc hη))
      rw [(dom_eq_of_isFunc hwFunc).symm.trans hdw] at hwFunc
      have hEqSub : αη = β₀ := by
        ext z; constructor
        · intro hz; exact heq ▸ hLe.2.2.1 hz
        · intro hz
          obtain ⟨b, hzb⟩ := mem_dom.mp (hdu₀.symm ▸ hz)
          exact hdw ▸ mem_dom.mpr ⟨b, huw hzb⟩
      have hwEqU : apply r η = u₀ := by
        rw [← restrict_eq_of_subset_isFunc hu₀Func (hEqSub ▸ hwFunc) huw,
          restrict_eq_self_of_isFunc (hEqSub ▸ hwFunc)]
      rw [hwEqU]
    · exact hwu
  · have hu₀tξ : u₀ ∈ tξ :=
      ((hBasic ξ hξ αξ tξ hEqξ).2.2 u₀ hu₀).mpr (by rw [hdu₀]; exact hαξOrd.isTransitive _ hgt)
    by_cases hξ0 : ξ = ∅
    · obtain ⟨v, hvtξ, hdv, huv⟩ := hCξ.2.2.2.2.2.2.2.2.1 u₀ hu₀tξ
      exact ⟨v, (hBasic ξ hξ αξ tξ hEqξ).2.1 hvtξ, hP1Of v hvtξ hdv, Or.inl huv,
        fun η hη => (ZFSet.notMem_empty η (hξ0 ▸ hη)).elim⟩
    · by_cases hSucc : ∃ η₀ ∈ ξ, ξ = zfSucc η₀
      · obtain ⟨η₀, hη₀ξ, hξEq⟩ := hSucc
        obtain ⟨αη₀, tη₀, hEqη₀, hw₀t, _⟩ := hPrevIn η₀ hη₀ξ
        have hLe0 := hc.2.2 η₀ (hδLim.1.isTransitive _ hξ hη₀ξ) ξ hξ hη₀ξ
        rw [hEqξ, hEqη₀, le_higherSouslinPoset_iff] at hLe0
        have hw₀tξ : apply r η₀ ∈ tξ := hLe0.2.2.2.1 hw₀t
        have hBase : ∃ u1 ∈ tξ, u₀ ⊆ u1 ∧ apply r η₀ ⊆ u1 := by
          rcases (hrPrev η₀ hη₀ξ).2.1 with h1 | h2
          · exact ⟨apply r η₀, hw₀tξ, h1, fun _ h => h⟩
          · exact ⟨u₀, hu₀tξ, fun _ h => h, h2⟩
        obtain ⟨u1, hu1tξ, hu₀u1, hw₀u1⟩ := hBase
        obtain ⟨v, hvtξ, hdv, hu1v⟩ := hCξ.2.2.2.2.2.2.2.2.1 u1 hu1tξ
        refine ⟨v, (hBasic ξ hξ αξ tξ hEqξ).2.1 hvtξ, hP1Of v hvtξ hdv,
          Or.inl (fun z hz => hu1v (hu₀u1 hz)), fun η hη w _ hηw => ?_⟩
        have hwEq : w = apply r η := (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hηw).symm
        rw [hwEq]
        rw [hξEq] at hη
        rcases mem_zfSucc.mp hη with rfl | hlt
        · exact fun z hz => hu1v (hw₀u1 hz)
        · exact fun z hz => hu1v (hw₀u1 (hPrevMono η (hξEq ▸ mem_zfSucc.mpr (Or.inr hlt))
            η₀ hη₀ξ hlt hz))
      · let w := ZFSet.sUnion (ran r)
        have hUnion := isFunc_sUnion_bin_chain hκpM hκpCard.1 (hδLim.1.mem hξ)
          (isFunction_of_isFunc hrFunc) (dom_eq_of_isFunc hrFunc)
          (fun η hη => ZFSet.sep_subset (apply_mem_codomain hrFunc hη)) hPrevMono
        have hwtξ : w ∈ tξ :=
          sUnion_branch_mem_tree_at_limit hκM hκCard hWκ hδM hδLim hδSub hc hξ hξ0 hrM hrFunc
            hEqξ hCξ hPrevMono hPrevIn
        have hBase : ∃ u1 ∈ tξ, u₀ ⊆ u1 ∧ w ⊆ u1 := by
          by_cases hex : ∃ η ∈ ξ, u₀ ⊆ apply r η
          · obtain ⟨η, hη, hsub⟩ := hex
            exact ⟨w, hwtξ, fun z hz => hUnion.2.1 η hη (hsub hz), fun _ h => h⟩
          · refine ⟨u₀, hu₀tξ, fun _ h => h, fun z hz => ?_⟩
            obtain ⟨u, huRan, hzu⟩ := ZFSet.mem_sUnion.mp hz
            obtain ⟨η, hηu⟩ := mem_ran.mp huRan
            have hηξ : η ∈ ξ := (dom_eq_of_isFunc hrFunc) ▸ mem_dom.mpr ⟨u, hηu⟩
            rw [(apply_eq_of_mem (isFunction_of_isFunc hrFunc) hηu).symm] at hzu
            rcases (hrPrev η hηξ).2.1 with h1 | h2
            · exact (hex ⟨η, hηξ, h1⟩).elim
            · exact h2 hzu
        obtain ⟨u1, hu1tξ, hu₀u1, hwu1⟩ := hBase
        obtain ⟨v, hvtξ, hdv, hu1v⟩ := hCξ.2.2.2.2.2.2.2.2.1 u1 hu1tξ
        refine ⟨v, (hBasic ξ hξ αξ tξ hEqξ).2.1 hvtξ, hP1Of v hvtξ hdv,
          Or.inl (fun z hz => hu1v (hu₀u1 hz)), fun η hη w' _ hηw' => ?_⟩
        have hw'Eq : w' = apply r η := (apply_eq_of_mem (isFunction_of_isFunc hrFunc) hηw').symm
        exact hw'Eq ▸ fun z hz => hu1v (hwu1 (hUnion.2.1 η hη hz))

/-- **Branch Extension Lemma:** For any decreasing chain `c : δ → P` of limit length `δ ⊆ κ` with
cofinal heights (`∀ ξ ∈ δ, α_ξ ∈ chainHeight M κ c`), every node `u₀ ∈ chainTree M κ c` extends
to a cofinal binary branch `b ∈ cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c)`. -/
lemma exists_cofinal_branch_extending {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ δ c u₀ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (hδM : δ ∈ M) (hδLim : IsLimitOrd δ) (hδSub : δ ⊆ κ)
    (hc : IsDecreasingChain hκM hκCard hWκ δ c)
    (hCof : ∀ ξ ∈ δ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ → αξ ∈ chainHeight M κ c)
    (hu₀ : u₀ ∈ chainTree M κ c) :
    ∃ b ∈ cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c), u₀ ⊆ b := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  let α := chainHeight M κ c
  let T := chainTree M κ c
  have hTM : T ∈ M := chainTree_mem hκM hc.1
  have ⟨hακp, _, hBasic⟩ := chain_basic_props hκM hκCard hWκ hδM hδLim.1 hδSub hc
  have hu₀M : u₀ ∈ M := hT hTM hu₀
  have hAppCond : ∀ ξ ∈ δ, ∃ αξ tξ, apply c ξ = ZFSet.pair αξ tξ ∧
      IsHigherSouslinCond M κ αξ tξ := fun ξ hξ =>
    (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp (apply_mem_codomain hc.2.1 hξ)
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ r v =>
    (∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ κp,
      ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
        p = ZFSet.pair αξ tξ ∧ v ∈ tξ ∧ dom v = αξ) ∧
    (u₀ ⊆ v ∨ v ⊆ u₀) ∧
    ∀ η ∈ ξ, ∀ w ∈ T, ZFSet.pair η w ∈ r → w ⊆ v
  have hStepDef : Definable3 M Step := by
    have hP1 : Delta0Pred M (fun ρ =>
        ∃ p ∈ ran c, ZFSet.pair (ρ 0) p ∈ c ∧ ∃ αξ ∈ κp,
          ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
            p = ZFSet.pair αξ tξ ∧ ρ 2 ∈ tξ ∧ dom (ρ 2) = αξ) :=
      (Delta0Pred.bex_const hT (ran_mem hc.1)
        ((Delta0Pred.pair_mem_const hT hNe hc.1 1 0).and
          (Delta0Pred.bex_const hT hκpM
            (Delta0Pred.bex_const hT hPowBinM
              ((Delta0Pred.isPair hT hNe 1 0 2).and
                ((Delta0Pred.mem hNe 5 0).and
                  (Delta0Pred.isDom hT hNe 5 1))))))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, eq_comm]
    have hP2 : Delta0Pred M (fun ρ => u₀ ⊆ ρ 2 ∨ ρ 2 ⊆ u₀) :=
      ((Delta0Pred.ball_const hT hu₀M (Delta0Pred.mem hNe 0 3)).or
        (Delta0Pred.ball hT 2 (Delta0Pred.mem_const hu₀M 0))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
    have hP3 : Delta0Pred M (fun ρ => ∀ η ∈ ρ 0, ∀ w ∈ T, ZFSet.pair η w ∈ ρ 1 → w ⊆ ρ 2) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.ball_const hT hTM
        ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
          (Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 5))))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
    exact (hP1.and (hP2.and hP3)).toDefinable
  have hStepEx : ∀ ξ ∈ δ, ∀ r ∈ M, ZFSet.IsFunc ξ T r →
      (∀ η ∈ ξ, Step η (restrict r η) (apply r η)) → ∃ v ∈ T, Step ξ r v :=
    fun _ hξ _ hrM hrFunc hrPrev =>
      cofinal_branch_step_exists hκM hκCard hWκ hδM hδLim hδSub hc hu₀ hξ hrM hrFunc hrPrev
  -- Run `exists_ord_seq_of_step` along `δ`!
  obtain ⟨f, hfIn, hfStep⟩ := exists_ord_seq_of_step hδM hδLim.1 hTM hu₀ hStepDef hStepEx
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hδM hTM).mp hfIn
  have hfMono : ∀ η₁ ∈ δ, ∀ η₂ ∈ δ, η₁ ∈ η₂ → apply f η₁ ⊆ apply f η₂ := by
    intro η₁ hη₁ η₂ hη₂ hlt
    have hSt := (hfStep η₂ hη₂).2.2 η₁ hlt (apply f η₁) (apply_mem_codomain hfFunc hη₁)
    exact hSt (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hfFunc)
      ((dom_eq_of_isFunc hfFunc).symm ▸ hη₁), hlt⟩)
  let b := ZFSet.sUnion (ran f)
  have hUnion := isFunc_sUnion_bin_chain hκpM hκpCard.1 hδLim.1
    (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc)
    (fun η hη => ZFSet.sep_subset (apply_mem_codomain hfFunc hη)) hfMono
  have hDomEqα : ZFSet.sUnion (ZFSet.sep (fun d => ∃ η ∈ δ, d = dom (apply f η)) κp) = α := by
    ext ζ; constructor
    · intro hζ
      obtain ⟨d, hdS, hζd⟩ := ZFSet.mem_sUnion.mp hζ
      obtain ⟨_, η, hηδ, rfl⟩ := ZFSet.mem_sep.mp hdS
      obtain ⟨p', _, hηp', α', _, t', _, hp'Eq, _, hdv'⟩ := (hfStep η hηδ).1
      have hAppEq : apply c η = ZFSet.pair α' t' :=
        (apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hηp').trans hp'Eq
      exact (hBasic η hηδ α' t' hAppEq).1 (hdv' ▸ hζd)
    · intro hζ
      obtain ⟨α', hα'S, hζα'⟩ := ZFSet.mem_sUnion.mp hζ
      obtain ⟨hα'κp, p', hp'Ran, t', _, rfl⟩ := ZFSet.mem_sep.mp hα'S
      obtain ⟨η, hηp'⟩ := mem_ran.mp hp'Ran
      have hηδ : η ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hηp')).1
      obtain ⟨p'', _, hηp'', α'', _, t'', _, hp''Eq, _, hdv''⟩ := (hfStep η hηδ).1
      have hEq : ZFSet.pair α' t' = ZFSet.pair α'' t'' :=
        ((isFunction_of_isFunc hc.2.1).2 η (ZFSet.pair α' t') p'' hηp' hηp'').trans hp''Eq
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
      exact ZFSet.mem_sUnion.mpr ⟨dom (apply f η),
        ZFSet.mem_sep.mpr ⟨hdv''.symm ▸ hα'κp, η, hηδ, rfl⟩, hdv''.symm ▸ hζα'⟩
  have hbFunc : ZFSet.IsFunc α (zfNat.{u} 2) b := hDomEqα ▸ hUnion.1
  have hbBin : b ∈ binSeqsLtIn M κp :=
    (mem_binSeqsLtIn hκpM hκpCard.1).mpr ⟨TransitiveModel.sUnion_mem (ran_mem hfM), α, hακp, hbFunc⟩
  have hbRes : ∀ ζ ∈ α, restrict b ζ ∈ T := by
    intro ζ hζ
    obtain ⟨η, hηδ, hζd, hResEq⟩ := hUnion.2.2 ζ (hDomEqα.symm ▸ hζ)
    obtain ⟨p', _, hηp', α', _, t', _, hp'Eq, hvt', _⟩ := (hfStep η hηδ).1
    have hAppEq : apply c η = ZFSet.pair α' t' :=
      (apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hηp').trans hp'Eq
    obtain ⟨α'', t'', hAppEq2, hCη⟩ := hAppCond η hηδ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hAppEq.symm.trans hAppEq2)
    rw [hResEq]
    exact (hBasic η hηδ α' t' hAppEq).2.1 (hCη.2.2.2.2.2.2.1 (apply f η) hvt' ζ hζd)
  have hu₀b : u₀ ⊆ b := by
    -- Pick `η ∈ δ` with `dom u₀ ∈ α_η` (possible since `dom u₀ ⊆ α_ξ₀ ∈ α = ⋃ α_η`!).
    obtain ⟨_, p0, hp0Ran, α0, _, t0, _, hp0Eq, hu0t0⟩ := ZFSet.mem_sep.mp hu₀
    obtain ⟨ξ0, hξ0p0⟩ := mem_ran.mp hp0Ran
    have hξ0δ : ξ0 ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hξ0p0)).1
    have hApp0 : apply c ξ0 = ZFSet.pair α0 t0 :=
      (apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hξ0p0).trans hp0Eq
    have hα0Inα : α0 ∈ α := hCof ξ0 hξ0δ α0 t0 hApp0
    obtain ⟨α1, hα1S, hα0α1⟩ := ZFSet.mem_sUnion.mp hα0Inα
    obtain ⟨_, p1, hp1Ran, t1, _, rfl⟩ := ZFSet.mem_sep.mp hα1S
    obtain ⟨η, hηp1⟩ := mem_ran.mp hp1Ran
    have hηδ : η ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hηp1)).1
    obtain ⟨p'', _, hηp'', α'', _, t'', _, hp''Eq, _, hdv''⟩ := (hfStep η hηδ).1
    have hEq1 : ZFSet.pair α1 t1 = ZFSet.pair α'' t'' :=
      ((isFunction_of_isFunc hc.2.1).2 η (ZFSet.pair α1 t1) p'' hηp1 hηp'').trans hp''Eq
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq1
    rcases (hfStep η hηδ).2.1 with h1 | h2
    · exact fun z hz => hUnion.2.1 η hηδ (h1 hz)
    · exfalso
      obtain ⟨_, _, hApp0', hC0⟩ := hAppCond ξ0 hξ0δ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hApp0.symm.trans hApp0')
      have hdu₀Sub : dom u₀ ⊆ α0 := hC0.2.2.2.1 u₀ hu0t0
      have hα1Sub : α1 ⊆ dom u₀ := fun z hz => by
        obtain ⟨c0, hzc⟩ := mem_dom.mp (hdv''.symm ▸ hz)
        exact mem_dom.mpr ⟨c0, h2 hzc⟩
      exact ZFSet.mem_irrefl α0 (hdu₀Sub (hα1Sub hα0α1))
  exact ⟨b, ZFSet.mem_sep.mpr ⟨hbBin, dom_eq_of_isFunc hbFunc, hbRes⟩, hu₀b⟩

/-- Unified condition-construction lemma for a cofinal decreasing chain `c : δ → P` (`δ ⊆ κ`
limit ordinal) topped by a branch family `B` in `cofinalBranchesIn`. -/
lemma isHigherSouslinCond_of_chain_top {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ δ c B : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (hδM : δ ∈ M) (hδLim : IsLimitOrd δ) (hδSub : δ ⊆ κ)
    (hc : IsDecreasingChain hκM hκCard hWκ δ c)
    (hCof : ∀ ξ ∈ δ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ → αξ ∈ chainHeight M κ c)
    (hBM : B ∈ M) (hBSub : B ⊆ cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c))
    (hBInj : HasInjectionIn M B κ)
    (hBNorm : ∀ u ∈ chainTree M κ c, ∃ b ∈ B, u ⊆ b)
    (hTopClosed : HasSmallCofinalityIn M κ (chainHeight M κ c) →
      B = cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c)) :
    let α := chainHeight M κ c
    let T := chainTree M κ c
    IsHigherSouslinCond M κ α (T ∪ B) ∧
    ∀ ξ ∈ δ, (higherSouslinPoset M hκM hκCard hWκ).Le (ZFSet.pair α (T ∪ B)) (apply c ξ) := by
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  let α := chainHeight M κ c
  let T := chainTree M κ c
  have hTM : T ∈ M := chainTree_mem hκM hc.1
  have ⟨hακp, hTInj, hBasic⟩ := chain_basic_props hκM hκCard hWκ hδM hδLim.1 hδSub hc
  have hαOrd : ZFSet.IsOrdinal α := hκpCard.1.mem hακp
  have hAppCond : ∀ ξ ∈ δ, ∃ αξ tξ, apply c ξ = ZFSet.pair αξ tξ ∧
      IsHigherSouslinCond M κ αξ tξ := fun ξ hξ =>
    (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp (apply_mem_codomain hc.2.1 hξ)
  have h0δ : (∅ : ZFSet.{u}) ∈ δ := by
    by_contra h0
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hδLim.1 with hlt | heq | hgt
    · exact h0 hlt
    · exact hδLim.2.1 heq.symm
    · exact ZFSet.notMem_empty _ hgt
  have hDomOfMemB : ∀ b ∈ B, dom b = α ∧ ∀ β ∈ α, restrict b β ∈ T := fun b hb =>
    (ZFSet.mem_sep.mp (hBSub hb)).2
  have hFindAbove : ∀ β ∈ α, ∃ ξ ∈ δ, ∃ αξ tξ, apply c ξ = ZFSet.pair αξ tξ ∧
      IsHigherSouslinCond M κ αξ tξ ∧ β ∈ αξ := by
    intro β hβ
    obtain ⟨α', hα'S, hβα'⟩ := ZFSet.mem_sUnion.mp hβ
    obtain ⟨_, p', hp'Ran, t', _, rfl⟩ := ZFSet.mem_sep.mp hα'S
    obtain ⟨ξ, hξp'⟩ := mem_ran.mp hp'Ran
    have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hξp')).1
    have hApp : apply c ξ = ZFSet.pair α' t' := apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hξp'
    obtain ⟨α'', t'', hApp2, hCξ⟩ := hAppCond ξ hξδ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hApp.symm.trans hApp2)
    exact ⟨ξ, hξδ, α', t', hApp, hCξ, hβα'⟩
  have hCond : IsHigherSouslinCond M κ α (T ∪ B) := by
    refine ⟨hακp, TransitiveModel.union_mem hTM hBM,
      fun u hu => (ZFSet.mem_union.mp hu).elim (fun h => ZFSet.sep_subset h)
        (fun h => ZFSet.sep_subset (hBSub h)),
      fun u hu => ?_,
      hasInjectionIn_union_of_card hκM hκCard hWκ hTM hBM hTInj hBInj, ?_,
      fun u hu β hβ => ?_, fun u hu hdom => ?_, fun u hu => ?_,
      fun γ hγ hγα hlim hcof b hb hdom hres => ?_⟩
    · rcases ZFSet.mem_union.mp hu with huT | huB
      · obtain ⟨_, p', hp'Ran, α', _, t', _, rfl, hut'⟩ := ZFSet.mem_sep.mp huT
        obtain ⟨ξ, hξp'⟩ := mem_ran.mp hp'Ran
        have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hξp')).1
        have hApp : apply c ξ = ZFSet.pair α' t' :=
          apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hξp'
        obtain ⟨α'', t'', hApp2, hCξ⟩ := hAppCond ξ hξδ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hApp.symm.trans hApp2)
        exact fun z hz => (hBasic ξ hξδ α' t' hApp).1 (hCξ.2.2.2.1 u hut' hz)
      · rw [(hDomOfMemB u huB).1]
    · obtain ⟨α0, t0, hEq0, hC0⟩ := hAppCond ∅ h0δ
      exact ZFSet.mem_union.mpr (Or.inl ((hBasic ∅ h0δ α0 t0 hEq0).2.1 hC0.2.2.2.2.2.1))
    · rcases ZFSet.mem_union.mp hu with huT | huB
      · obtain ⟨_, p', hp'Ran, α', _, t', _, rfl, hut'⟩ := ZFSet.mem_sep.mp huT
        obtain ⟨ξ, hξp'⟩ := mem_ran.mp hp'Ran
        have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hξp')).1
        have hApp : apply c ξ = ZFSet.pair α' t' :=
          apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hξp'
        obtain ⟨α'', t'', hApp2, hCξ⟩ := hAppCond ξ hξδ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hApp.symm.trans hApp2)
        exact ZFSet.mem_union.mpr (Or.inl ((hBasic ξ hξδ α' t' hApp).2.1
          (hCξ.2.2.2.2.2.2.1 u hut' β hβ)))
      · rw [(hDomOfMemB u huB).1] at hβ
        exact ZFSet.mem_union.mpr (Or.inl ((hDomOfMemB u huB).2 β hβ))
    · rcases ZFSet.mem_union.mp hu with huT | huB
      · obtain ⟨ξ, hξδ, αξ, tξ, hEqξ, hCξ, hdu⟩ := hFindAbove (dom u) hdom
        have hutξ : u ∈ tξ :=
          ((hBasic ξ hξδ αξ tξ hEqξ).2.2 u huT).mpr ((hκpCard.1.mem hCξ.1).isTransitive _ hdu)
        obtain ⟨h0, h1⟩ := hCξ.2.2.2.2.2.2.2.1 u hutξ hdu
        exact ⟨ZFSet.mem_union.mpr (Or.inl ((hBasic ξ hξδ αξ tξ hEqξ).2.1 h0)),
          ZFSet.mem_union.mpr (Or.inl ((hBasic ξ hξδ αξ tξ hEqξ).2.1 h1))⟩
      · exact (ZFSet.mem_irrefl α ((hDomOfMemB u huB).1 ▸ hdom)).elim
    · rcases ZFSet.mem_union.mp hu with huT | huB
      · obtain ⟨b, hbB, hub⟩ := hBNorm u huT
        exact ⟨b, ZFSet.mem_union.mpr (Or.inr hbB), (hDomOfMemB b hbB).1, hub⟩
      · exact ⟨u, hu, (hDomOfMemB u huB).1, fun _ h => h⟩
    · have hResT : ∀ β ∈ γ, restrict b β ∈ T := by
        intro β hβγ
        rcases ZFSet.mem_union.mp (hres β hβγ) with hInT | hInB
        · exact hInT
        · obtain ⟨_, γ', _, hbFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp hb
          rw [(dom_eq_of_isFunc hbFunc).symm.trans hdom] at hbFunc
          have hDomRes : dom (restrict b β) = β :=
            dom_eq_of_isFunc (isFunc_restrict_bin hbFunc (hlim.1.isTransitive _ hβγ))
          have hEq : β = α := hDomRes.symm.trans (hDomOfMemB _ hInB).1
          exact (ZFSet.mem_irrefl α (hEq ▸ hγα hβγ)).elim
      rcases ZFSet.IsOrdinal.mem_trichotomous hlim.1 hαOrd with hlt | rfl | hgt
      · obtain ⟨ξ, hξδ, αξ, tξ, hEqξ, hCξ, hγαξ⟩ := hFindAbove γ hlt
        have hγSubξ : γ ⊆ αξ := (hκpCard.1.mem hCξ.1).isTransitive _ hγαξ
        have hResξ : ∀ β ∈ γ, restrict b β ∈ tξ := by
          intro β hβγ
          obtain ⟨_, γ', _, hbFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp hb
          rw [(dom_eq_of_isFunc hbFunc).symm.trans hdom] at hbFunc
          have hDomRes : dom (restrict b β) = β :=
            dom_eq_of_isFunc (isFunc_restrict_bin hbFunc (hlim.1.isTransitive _ hβγ))
          exact ((hBasic ξ hξδ αξ tξ hEqξ).2.2 _ (hResT β hβγ)).mpr
            (by rw [hDomRes]; exact (hκpCard.1.mem hCξ.1).isTransitive _ (hγSubξ hβγ))
        exact ZFSet.mem_union.mpr (Or.inl ((hBasic ξ hξδ αξ tξ hEqξ).2.1
          (hCξ.2.2.2.2.2.2.2.2.2 γ hγ hγSubξ hlim hcof b hb hdom hResξ)))
      · have hbCof : b ∈ cofinalBranchesIn M κ α T := ZFSet.mem_sep.mpr ⟨hb, hdom, hResT⟩
        exact ZFSet.mem_union.mpr (Or.inr (hTopClosed hcof ▸ hbCof))
      · exact (ZFSet.mem_irrefl α (hγα hgt)).elim
  refine ⟨hCond, fun ξ hξ => ?_⟩
  obtain ⟨αξ, tξ, hEqξ, hCξ⟩ := hAppCond ξ hξ
  rw [hEqξ, le_higherSouslinPoset_iff]
  refine ⟨hCond, hCξ, (hBasic ξ hξ αξ tξ hEqξ).1,
    fun u hu => ZFSet.mem_union.mpr (Or.inl ((hBasic ξ hξ αξ tξ hEqξ).2.1 hu)), fun u hu => ?_⟩
  constructor
  · intro hutξ; exact hCξ.2.2.2.1 u hutξ
  · intro hdom
    rcases ZFSet.mem_union.mp hu with huT | huB
    · exact ((hBasic ξ hξ αξ tξ hEqξ).2.2 u huT).mpr hdom
    · exact (ZFSet.mem_irrefl αξ (hdom ((hDomOfMemB u huB).1.symm ▸ hCof ξ hξ αξ tξ hEqξ))).elim

/-- Under `GCHIn M`, for a regular uncountable `κ` and a cofinal decreasing chain `c : δ → P` of
length `δ ∈ κ`, `cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c)` injects into `κ`. -/
private lemma hasInjectionIn_cofinalBranchesIn_lt {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ δ c : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ) (hδ : δ ∈ κ)
    (hc : IsDecreasingChain hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) δ c)
    (hCof : ∀ ξ ∈ δ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ → αξ ∈ chainHeight M κ c) :
    HasInjectionIn M (cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c)) κ := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hδM : δ ∈ M := hT hκM hδ
  have hδOrd : ZFSet.IsOrdinal δ := hκReg.1.1.mem hδ
  let α := chainHeight M κ c
  let T := chainTree M κ c
  have ⟨hακp, hTInj, _⟩ :=
    chain_basic_props hκM hκReg.1 hWκ hδM hδOrd (hκReg.1.1.isTransitive _ hδ) hc
  have hαM : α ∈ M := hT hκpM hακp
  have hTM : T ∈ M := chainTree_mem hκM hc.1
  let B := cofinalBranchesIn M κ α T
  have hBM : B ∈ M := cofinalBranchesIn_mem hκM hαM hTM
  let FδT := TransitiveModel.funsIn M δ T
  have hFδTM : FδT ∈ M := TransitiveModel.funsIn_mem hδM hTM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  let g := ZFSet.sep (fun z =>
      ∃ b ∈ B, ∃ f ∈ FδT, z = ZFSet.pair b f ∧
        ∀ ξ ∈ δ, ∀ p ∈ ran c, ZFSet.pair ξ p ∈ c →
          ∀ αξ ∈ κp, ∀ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
            p = ZFSet.pair αξ tξ → ZFSet.pair ξ (restrict b αξ) ∈ f)
    (ZFSet.prod B FδT)
  have hgM : g ∈ M := by
    have hD : Definable1 M (fun z =>
        ∃ b ∈ B, ∃ f ∈ FδT, z = ZFSet.pair b f ∧
          ∀ ξ ∈ δ, ∀ p ∈ ran c, ZFSet.pair ξ p ∈ c →
            ∀ αξ ∈ κp, ∀ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
              p = ZFSet.pair αξ tξ → ∃ u ∈ T, u = restrict b αξ ∧ ZFSet.pair ξ u ∈ f) :=
      (Delta0Pred.bex_const hT hBM (Delta0Pred.bex_const hT hFδTM
        ((Delta0Pred.isPair hT hNe 1 0 2).and
          (Delta0Pred.ball_const hT hδM (Delta0Pred.ball_const hT (ran_mem hc.1)
            ((Delta0Pred.pair_mem_const hT hNe hc.1 1 0).imp
              (Delta0Pred.ball_const hT hκpM (Delta0Pred.ball_const hT hPowBinM
                ((Delta0Pred.isPair hT hNe 1 0 2).imp
                  (Delta0Pred.bex_const hT hTM
                    ((Delta0Pred.isRestrict hT hNe 6 2 0).and
                      (Delta0Pred.pair_mem hT hNe 4 0 5)))))))))))).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun z _ => ?_)
      (TransitiveModel.prod_mem hBM hFδTM)
    refine exists_congr fun b => and_congr_right fun _ =>
      exists_congr fun f => and_congr_right fun hf => and_congr_right fun _ =>
        forall_congr' fun ξ => imp_congr_right fun _ =>
          forall_congr' fun p => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun αξ => imp_congr_right fun _ =>
              forall_congr' fun tξ => imp_congr_right fun _ => imp_congr_right fun _ => ?_
    obtain ⟨_, hfFunc⟩ := (TransitiveModel.mem_funsIn hδM hTM).mp hf
    exact ⟨fun ⟨u, _, hu, hξu⟩ => hu ▸ hξu,
      fun h => ⟨restrict b αξ, (ZFSet.pair_mem_prod.mp (hfFunc.1 h)).2, rfl, h⟩⟩
  have hgInj : IsInjection B FδT g := by
    refine ⟨⟨ZFSet.sep_subset, fun b hb => ?_⟩, fun b₁ hb₁ b₂ hb₂ f hf h1 h2 => ?_⟩
    · obtain ⟨_, _, hbRes⟩ := ZFSet.mem_sep.mp hb
      have hbM : b ∈ M := hT hBM hb
      let fb := ZFSet.sep (fun z =>
          ∃ ξ ∈ δ, ∃ u ∈ T, z = ZFSet.pair ξ u ∧
            ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ κp,
              ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
                p = ZFSet.pair αξ tξ ∧ u = restrict b αξ) (ZFSet.prod δ T)
      have hfbM : fb ∈ M := by
        have hD : Definable1 M (fun z =>
            ∃ ξ ∈ δ, ∃ u ∈ T, z = ZFSet.pair ξ u ∧
              ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ κp,
                ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
                  p = ZFSet.pair αξ tξ ∧ u = restrict b αξ) :=
          (Delta0Pred.bex_const hT hδM (Delta0Pred.bex_const hT hTM
            ((Delta0Pred.isPair hT hNe 1 0 2).and
              (Delta0Pred.bex_const hT (ran_mem hc.1)
                ((Delta0Pred.pair_mem_const hT hNe hc.1 2 0).and
                  (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hPowBinM
                    ((Delta0Pred.isPair hT hNe 1 0 2).and
                      (((Delta0Pred.isRestrict hT hNe 0 2 1).spec hbM).reindex
                        (fun | 0 => 3 | 1 => 1 | n => n)))))))))).toDefinable.of_iff
            fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hδM hTM)
      have hfbFunc : ZFSet.IsFunc δ T fb := by
        refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
        obtain ⟨αξ, tξ, hEq, hCξ⟩ :=
          (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (apply_mem_codomain hc.2.1 hξ)
        have hpMem : ZFSet.pair ξ (apply c ξ) ∈ c :=
          pair_apply_mem (isFunction_of_isFunc hc.2.1) ((dom_eq_of_isFunc hc.2.1).symm ▸ hξ)
        have htIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
          (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
        have hResT : restrict b αξ ∈ T := hbRes αξ (hCof ξ hξ αξ tξ hEq)
        refine ⟨restrict b αξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hResT⟩,
          ξ, hξ, restrict b αξ, hResT, rfl, apply c ξ, mem_ran.mpr ⟨ξ, hpMem⟩, hpMem,
          αξ, hCξ.1, tξ, htIn, hEq, rfl⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', p', _, hξp', α', _, t', _, hp'Eq, hu'Eq⟩ :=
          ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        have hpEq : ZFSet.pair α' t' = ZFSet.pair αξ tξ :=
          hp'Eq.symm.trans
            (((isFunction_of_isFunc hc.2.1).2 ξ p' (apply c ξ) hξp' hpMem).trans hEq)
        rw [hu'Eq, (ZFSet.pair_inj.mp hpEq).1]
      have hfbIn : fb ∈ FδT := (TransitiveModel.mem_funsIn hδM hTM).mpr ⟨hfbM, hfbFunc⟩
      refine ⟨fb, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hfbIn⟩,
        b, hb, fb, hfbIn, rfl, fun ξ hξ p hpRan hξp αξ hαξ tξ htξ hpEq => by
          have hEq : apply c ξ = ZFSet.pair αξ tξ :=
            (apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hξp).trans hpEq
          have hResT : restrict b αξ ∈ T := hbRes αξ (hCof ξ hξ αξ tξ hEq)
          exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hResT⟩,
            ξ, hξ, restrict b αξ, hResT, rfl, p, hpRan, hξp, αξ, hαξ, tξ, htξ, hpEq, rfl⟩⟩,
        fun f' hf' => ?_⟩
      obtain ⟨_, _, _, _, hf'In, hp', hSpec'⟩ := ZFSet.mem_sep.mp hf'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨_, hf'Func⟩ := (TransitiveModel.mem_funsIn hδM hTM).mp hf'In
      ext z; constructor
      · intro hz
        obtain ⟨ξ, hξ, u, _, rfl⟩ := ZFSet.mem_prod.mp (hf'Func.1 hz)
        obtain ⟨αξ, tξ, hEq, hCξ⟩ :=
          (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (apply_mem_codomain hc.2.1 hξ)
        have hpMem : ZFSet.pair ξ (apply c ξ) ∈ c :=
          pair_apply_mem (isFunction_of_isFunc hc.2.1) ((dom_eq_of_isFunc hc.2.1).symm ▸ hξ)
        have htIn : tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
          (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCξ.2.1, hCξ.2.2.1⟩
        have hInF' := hSpec' ξ hξ (apply c ξ) (mem_ran.mpr ⟨ξ, hpMem⟩) hpMem αξ hCξ.1 tξ htIn hEq
        have huEq : u = restrict b αξ := (isFunction_of_isFunc hf'Func).2 ξ u _ hz hInF'
        rw [huEq]
        have hResT : restrict b αξ ∈ T := hbRes αξ (hCof ξ hξ αξ tξ hEq)
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hResT⟩,
          ξ, hξ, restrict b αξ, hResT, rfl, apply c ξ, mem_ran.mpr ⟨ξ, hpMem⟩, hpMem,
          αξ, hCξ.1, tξ, htIn, hEq, rfl⟩
      · intro hz
        obtain ⟨_, ξ, hξ, u, _, rfl, p, hpRan, hξp, αξ, hαξ, tξ, htξ, hpEq, rfl⟩ :=
          ZFSet.mem_sep.mp hz
        exact hSpec' ξ hξ p hpRan hξp αξ hαξ tξ htξ hpEq
    · obtain ⟨_, _, _, _, _, hp1, hS1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, hS2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨_, hfFunc⟩ := (TransitiveModel.mem_funsIn hδM hTM).mp hf
      obtain ⟨hb1Bin, hdb1, _⟩ := ZFSet.mem_sep.mp hb₁
      obtain ⟨hb2Bin, hdb2, _⟩ := ZFSet.mem_sep.mp hb₂
      obtain ⟨_, α1, _, hf1⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp hb1Bin
      obtain ⟨_, α2, _, hf2⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp hb2Bin
      rw [(dom_eq_of_isFunc hf1).symm.trans hdb1] at hf1
      rw [(dom_eq_of_isFunc hf2).symm.trans hdb2] at hf2
      ext z
      have hStepEq : ∀ x ∈ α, ∀ c0, (ZFSet.pair x c0 ∈ b₁ ↔ ZFSet.pair x c0 ∈ b₂) := by
        intro x hx c0
        obtain ⟨α', hα'S, hxα'⟩ := ZFSet.mem_sUnion.mp hx
        obtain ⟨hα'κp, p', hp'Ran, t', ht'In, rfl⟩ := ZFSet.mem_sep.mp hα'S
        obtain ⟨ξ, hξp'⟩ := mem_ran.mp hp'Ran
        have hξδ : ξ ∈ δ := (ZFSet.pair_mem_prod.mp (hc.2.1.1 hξp')).1
        have hResEq : restrict b₁ α' = restrict b₂ α' := (isFunction_of_isFunc hfFunc).2 ξ _ _
          (hS1 ξ hξδ _ hp'Ran hξp' α' hα'κp t' ht'In rfl)
          (hS2 ξ hξδ _ hp'Ran hξp' α' hα'κp t' ht'In rfl)
        exact ⟨fun h => (pair_mem_restrict.mp (hResEq ▸ pair_mem_restrict.mpr ⟨h, hxα'⟩)).1,
          fun h => (pair_mem_restrict.mp (hResEq.symm ▸ pair_mem_restrict.mpr ⟨h, hxα'⟩)).1⟩
      exact ⟨fun hz => let ⟨x, hx, c0, _, hp⟩ := ZFSet.mem_prod.mp (hf1.1 hz)
          hp ▸ (hStepEq x hx c0).mp (hp ▸ hz),
        fun hz => let ⟨x, hx, c0, _, hp⟩ := ZFSet.mem_prod.mp (hf2.1 hz)
          hp ▸ (hStepEq x hx c0).mpr (hp ▸ hz)⟩
  exact hasInjectionIn_trans hBM hFδTM hκM ⟨g, hgM, hgInj⟩
    (hasInjectionIn_funsIn_of_gch_regular hGCH hκM hκReg hWκLt hδ hTM hTInj)

/-- **Case A (`< κ`-Closure):** Every decreasing chain `c : δ → P` of length `δ ∈ κ` in
`higherSouslinPoset M κ` (under `GCHIn M` and regular uncountable `κ`) has a lower bound in `P`. -/
lemma exists_lt_kappa_lower_bound {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ δ c : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ) (hδ : δ ∈ κ)
    (hc : IsDecreasingChain hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) δ c) :
    ∃ q ∈ (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).P,
      ∀ ξ ∈ δ,
        (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).Le q (apply c ξ) := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  have hT := TransitiveModel.trans (M := M)
  let poset := higherSouslinPoset M hκM hκReg.1 hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hδM : δ ∈ M := hT hκM hδ
  have hδOrd : ZFSet.IsOrdinal δ := hκReg.1.1.mem hδ
  have hδSub : δ ⊆ κ := hκReg.1.1.isTransitive _ hδ
  by_cases hδ0 : δ = ∅
  · exact ⟨poset.one, poset.one_mem_P, fun ξ hξ => (ZFSet.notMem_empty ξ (hδ0 ▸ hξ)).elim⟩
  by_cases hSucc : ∃ η ∈ δ, δ = zfSucc η
  · obtain ⟨η, hηδ, hδEq⟩ := hSucc
    refine ⟨apply c η, apply_mem_codomain hc.2.1 hηδ, fun ξ hξ => ?_⟩
    rw [hδEq] at hξ
    rcases mem_zfSucc.mp hξ with rfl | hlt
    · exact poset.le_refl _ (apply_mem_codomain hc.2.1 hηδ)
    · exact hc.2.2 ξ (hδEq ▸ mem_zfSucc.mpr (Or.inr hlt)) η hηδ hlt
  have hδLim : IsLimitOrd δ := by
    refine ⟨hδOrd, hδ0, fun η hη => ?_⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_zfSucc (hδOrd.mem hη)) hδOrd with
      hlt | heq | hgt
    · exact hlt
    · exact (hSucc ⟨η, hη, heq.symm⟩).elim
    · exact (ZFSet.mem_irrefl δ (by
        rcases mem_zfSucc.mp hgt with rfl | hIn
        · exact hη
        · exact hδOrd.isTransitive _ hη hIn)).elim
  let α := chainHeight M κ c
  let T := chainTree M κ c
  have ⟨hακp, _, hBasic⟩ := chain_basic_props hκM hκReg.1 hWκ hδM hδOrd hδSub hc
  have hαM : α ∈ M := hT hκpM hακp
  have hTM : T ∈ M := chainTree_mem hκM hc.1
  by_cases hCof : ∀ ξ ∈ δ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ → αξ ∈ α
  · let B := cofinalBranchesIn M κ α T
    have hBM : B ∈ M := cofinalBranchesIn_mem hκM hαM hTM
    have hBInj : HasInjectionIn M B κ :=
      hasInjectionIn_cofinalBranchesIn_lt hGCH hκM hκReg hWκLt hδ hc hCof
    have hRes := isHigherSouslinCond_of_chain_top hκM hκReg.1 hWκ hδM hδLim hδSub hc hCof
      hBM (fun _ h => h) hBInj
      (fun u hu => exists_cofinal_branch_extending hκM hκReg.1 hWκ hδM hδLim hδSub hc hCof hu)
      (fun _ => rfl)
    exact ⟨ZFSet.pair α (T ∪ B),
      (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨α, T ∪ B, rfl, hRes.1⟩, hRes.2⟩
  · push Not at hCof
    obtain ⟨ξ₀, hξ₀δ, αξ₀, tξ₀, hEq₀, hNotIn⟩ := hCof
    have hC₀ : IsHigherSouslinCond M κ αξ₀ tξ₀ := by
      obtain ⟨α', t', hEq', hC'⟩ :=
        (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (apply_mem_codomain hc.2.1 hξ₀δ)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq₀.symm.trans hEq')
      exact hC'
    have hαEq : αξ₀ = α := by
      have hSub := (hBasic ξ₀ hξ₀δ αξ₀ tξ₀ hEq₀).1
      rcases ZFSet.IsOrdinal.mem_trichotomous (hκpCard.1.mem hC₀.1) (hκpCard.1.mem hακp) with
        hlt | heq | hgt
      · exact (hNotIn hlt).elim
      · exact heq
      · exact (ZFSet.mem_irrefl α (hSub hgt)).elim
    refine ⟨apply c ξ₀, apply_mem_codomain hc.2.1 hξ₀δ, fun ξ hξ => ?_⟩
    rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hξ) (hδOrd.mem hξ₀δ) with hlt | rfl | hgt
    · exact hc.2.2 ξ hξ ξ₀ hξ₀δ hlt
    · exact poset.le_refl _ (apply_mem_codomain hc.2.1 hξ₀δ)
    · -- Since `ξ₀ < ξ` and `α_{ξ₀} = α ≥ α_ξ ≥ α_{ξ₀}`, `apply c ξ = apply c ξ₀`!
      have hLe := hc.2.2 ξ₀ hξ₀δ ξ hξ hgt
      obtain ⟨αξ, tξ, hEqξ, hCξ⟩ :=
        (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (apply_mem_codomain hc.2.1 hξ)
      rw [hEqξ, hEq₀, le_higherSouslinPoset_iff] at hLe
      have hαEq' : αξ = αξ₀ := by
        have hSub1 : αξ ⊆ αξ₀ := hαEq ▸ (hBasic ξ hξ αξ tξ hEqξ).1
        ext z; exact ⟨fun hz => hSub1 hz, fun hz => hLe.2.2.1 hz⟩
      have htEq' : tξ = tξ₀ := by
        ext u; constructor
        · intro hu; exact (hLe.2.2.2.2 u hu).mpr (hαEq' ▸ hCξ.2.2.2.1 u hu)
        · intro hu; exact hLe.2.2.2.1 hu
      rw [hEq₀, hEqξ, hαEq', htEq']
      exact poset.le_refl _ (hEq₀ ▸ apply_mem_codomain hc.2.1 hξ₀δ)

/-- A strictly increasing `κ`-chain of heights in `higherSouslinPoset M κ` (for regular `κ`) has
limit height `α` of cofinality `κ` (so `¬ HasSmallCofinalityIn M κ α`). -/
lemma not_hasSmallCofinalityIn_of_strict_kappa_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ c : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (hc : IsDecreasingChain hκM hκReg.1 hWκ κ c)
    (hStrict : ∀ ξ ∈ κ, ∀ αξ tξ αs ts, apply c ξ = ZFSet.pair αξ tξ →
      apply c (zfSucc ξ) = ZFSet.pair αs ts → αξ ∈ αs) :
    (∀ ξ ∈ κ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ → αξ ∈ chainHeight M κ c) ∧
    ¬ HasSmallCofinalityIn M κ (chainHeight M κ c) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  let α := chainHeight M κ c
  have ⟨hακp, _, hBasic⟩ := chain_basic_props hκM hκReg.1 hWκ hκM hκReg.1.1 (fun _ h => h) hc
  have hAppCond : ∀ ξ ∈ κ, ∃ αξ tξ, apply c ξ = ZFSet.pair αξ tξ ∧
      IsHigherSouslinCond M κ αξ tξ := fun ξ hξ =>
    (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (apply_mem_codomain hc.2.1 hξ)
  have hCof : ∀ ξ ∈ κ, ∀ αξ tξ, apply c ξ = ZFSet.pair αξ tξ → αξ ∈ α := by
    intro ξ hξ αξ tξ hEq
    have hsξ : zfSucc ξ ∈ κ := zfSucc_mem_of_isCard hκM hκReg.1 hWκ hξ
    obtain ⟨αs, ts, hEqs, _⟩ := hAppCond (zfSucc ξ) hsξ
    exact (hBasic (zfSucc ξ) hsξ αs ts hEqs).1 (hStrict ξ hξ αξ tξ αs ts hEq hEqs)
  refine ⟨hCof, ?_⟩
  rintro ⟨θ, hθκ, f, hfIn, hfCof⟩
  have hθM : θ ∈ M := hT hκM hθκ
  have hαM : α ∈ M := hT hκpM hακp
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hθM hαM).mp hfIn
  -- Define `g : θ → κ` sending `ι` to the least `ξ ∈ κ` with `apply f ι ∈ α_ξ`.
  let g := ZFSet.sep (fun z =>
      ∃ ι ∈ θ, ∃ ξ ∈ κ, z = ZFSet.pair ι ξ ∧
        (∃ δ ∈ α, ZFSet.pair ι δ ∈ f ∧
          (∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ κp,
            ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
              p = ZFSet.pair αξ tξ ∧ δ ∈ αξ) ∧
          ∀ ξ' ∈ ξ, ¬ ∃ p ∈ ran c, ZFSet.pair ξ' p ∈ c ∧ ∃ α' ∈ κp,
            ∃ t' ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
              p = ZFSet.pair α' t' ∧ δ ∈ α'))
    (ZFSet.prod θ κ)
  have hgM : g ∈ M := by
    have hP : Delta0Pred M (fun ρ =>
        ∃ p ∈ ran c, ZFSet.pair (ρ 0) p ∈ c ∧ ∃ αξ ∈ κp,
          ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
            p = ZFSet.pair αξ tξ ∧ ρ 1 ∈ αξ) :=
      Delta0Pred.bex_const hT (ran_mem hc.1)
        ((Delta0Pred.pair_mem_const hT hNe hc.1 1 0).and
          (Delta0Pred.bex_const hT hκpM
            (Delta0Pred.bex_const hT hPowBinM
              ((Delta0Pred.isPair hT hNe 1 0 2).and (Delta0Pred.mem hNe 4 1)))))
    have hD : Definable1 M (fun z =>
        ∃ ι ∈ θ, ∃ ξ ∈ κ, z = ZFSet.pair ι ξ ∧
          ∃ δ ∈ α, ZFSet.pair ι δ ∈ f ∧
            (∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ κp,
              ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
                p = ZFSet.pair αξ tξ ∧ δ ∈ αξ) ∧
            ∀ ξ' ∈ ξ, ¬ ∃ p ∈ ran c, ZFSet.pair ξ' p ∈ c ∧ ∃ α' ∈ κp,
              ∃ t' ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
                p = ZFSet.pair α' t' ∧ δ ∈ α') :=
      (Delta0Pred.bex_const hT hθM (Delta0Pred.bex_const hT hκM
        ((Delta0Pred.isPair hT hNe 1 0 2).and
          (Delta0Pred.bex_const hT hαM
            ((Delta0Pred.pair_mem_const hT hNe hfM 2 0).and
              ((hP.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (Delta0Pred.ball hT 1
                  (hP.reindex (fun | 0 => 0 | 1 => 1 | n => n)).not))))))).toDefinable.of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hθM hκM)
  have hgFunc : ZFSet.IsFunc θ κ g := by
    refine ⟨ZFSet.sep_subset, fun ι hι => ?_⟩
    have hδIn : apply f ι ∈ α := apply_mem_codomain hfFunc hι
    have hιδ : ZFSet.pair ι (apply f ι) ∈ f :=
      pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hι)
    let S : Set ZFSet.{u} := {ξ | ξ ∈ κ ∧ ∃ p ∈ ran c, ZFSet.pair ξ p ∈ c ∧ ∃ αξ ∈ κp,
      ∃ tξ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
        p = ZFSet.pair αξ tξ ∧ apply f ι ∈ αξ}
    have hSne : S.Nonempty := by
      obtain ⟨α', hα'S, hδα'⟩ := ZFSet.mem_sUnion.mp hδIn
      obtain ⟨hα'κp, p', hp'Ran, t', ht'In, rfl⟩ := ZFSet.mem_sep.mp hα'S
      obtain ⟨ξ, hξp'⟩ := mem_ran.mp hp'Ran
      exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hc.2.1.1 hξp')).1, _, hp'Ran, hξp',
        α', hα'κp, t', ht'In, rfl, hδα'⟩
    let ξ := ZFSet.mem_wf.min S hSne
    obtain ⟨hξκ, hPξ⟩ := ZFSet.mem_wf.min_mem S hSne
    have hMin : ∀ ξ' ∈ ξ, ¬ ∃ p ∈ ran c, ZFSet.pair ξ' p ∈ c ∧ ∃ α' ∈ κp,
        ∃ t' ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
          p = ZFSet.pair α' t' ∧ apply f ι ∈ α' := fun ξ' hξ' hP' =>
      ZFSet.mem_wf.not_lt_min S ⟨hκReg.1.1.isTransitive _ hξκ hξ', hP'⟩ hξ'
    refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hι, hξκ⟩,
      ι, hι, ξ, hξκ, rfl, apply f ι, hδIn, hιδ, hPξ, hMin⟩, fun ξ' hξ' => ?_⟩
    obtain ⟨_, _, _, _, hξ'κ, hp', δ', _, hιδ', hP', hMin'⟩ := ZFSet.mem_sep.mp hξ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hδ'Eq : δ' = apply f ι := (isFunction_of_isFunc hfFunc).2 ι δ' _ hιδ' hιδ
    rw [hδ'Eq] at hP' hMin'
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκReg.1.1.mem hξ'κ) (hκReg.1.1.mem hξκ) with
      hlt | heq | hgt
    · exact (hMin ξ' hlt hP').elim
    · exact heq
    · exact (hMin' ξ hgt hPξ).elim
  obtain ⟨β, hβκ, hBdd⟩ := hκReg.2.2 θ hθκ g hgM hgFunc
  obtain ⟨αβ, tβ, hEqβ, hCβ⟩ := hAppCond β hβκ
  obtain ⟨ι, hιθ, hαβf⟩ := hfCof αβ (hCof β hβκ αβ tβ hEqβ)
  have hιg : ZFSet.pair ι (apply g ι) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hιθ)
  obtain ⟨_, _, _, _, hgκ, hp', δ', _, hιδ', ⟨p', _, hgp', α', _, t', _, hp'Eq, hδ'α'⟩, _⟩ :=
    ZFSet.mem_sep.mp hιg
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
  have hδ'Eq : δ' = apply f ι :=
    (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hιδ').symm
  have hAppG : apply c (apply g ι) = ZFSet.pair α' t' :=
    (apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hgp').trans hp'Eq
  have hLe := hc.2.2 (apply g ι) hgκ β hβκ (hBdd ι hιθ)
  rw [hEqβ, hAppG, le_higherSouslinPoset_iff] at hLe
  have hαβIn : αβ ∈ α' :=
    (hκpCard.1.mem hLe.2.1.1).isTransitive _ (hδ'Eq ▸ hδ'α') hαβf
  exact ZFSet.mem_irrefl αβ (hLe.2.2.1 hαβIn)

/-- **Case B (`κ`-Chain Lower Bound with Chosen Branches):** Given a decreasing chain `c : κ → P`
with strictly increasing heights and any branch family `B ⊆ cofinalBranchesIn M κ α T` of size `≤ κ`
covering `T`, `(α, T ∪ B)` is a valid lower bound of `c` in `P`. -/
lemma isHigherSouslinCond_of_kappa_branches {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ c B : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hc : IsDecreasingChain hκM hκReg.1 hWκ κ c)
    (hStrict : ∀ ξ ∈ κ, ∀ αξ tξ αs ts, apply c ξ = ZFSet.pair αξ tξ →
      apply c (zfSucc ξ) = ZFSet.pair αs ts → αξ ∈ αs)
    (hBM : B ∈ M) (hBSub : B ⊆ cofinalBranchesIn M κ (chainHeight M κ c) (chainTree M κ c))
    (hBInj : HasInjectionIn M B κ)
    (hBNorm : ∀ u ∈ chainTree M κ c, ∃ b ∈ B, u ⊆ b) :
    let α := chainHeight M κ c
    let T := chainTree M κ c
    IsHigherSouslinCond M κ α (T ∪ B) ∧
    ∀ ξ ∈ κ, (higherSouslinPoset M hκM hκReg.1 hWκ).Le (ZFSet.pair α (T ∪ B)) (apply c ξ) := by
  have hκLim : IsLimitOrd κ :=
    ⟨hκReg.1.1, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hWκ (zfNat_mem_omega 0)),
      fun ξ hξ => zfSucc_mem_of_isCard hκM hκReg.1 hWκ hξ⟩
  obtain ⟨hCof, hNotSmall⟩ :=
    not_hasSmallCofinalityIn_of_strict_kappa_chain hκM hκReg hWκ hc hStrict
  exact isHigherSouslinCond_of_chain_top hκM hκReg.1 hWκ hκM hκLim (fun _ h => h) hc hCof
    hBM hBSub hBInj hBNorm (fun hcof => (hNotSmall hcof).elim)

/-- Every strictly-increasing-height decreasing `κ`-chain in `higherSouslinPoset M κ` admits a
lower bound in `P` (choosing one cofinal branch per `u ∈ chainTree M κ c`). -/
lemma exists_kappa_lower_bound {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ c : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hc : IsDecreasingChain hκM hκReg.1 hWκ κ c)
    (hStrict : ∀ ξ ∈ κ, ∀ αξ tξ αs ts, apply c ξ = ZFSet.pair αξ tξ →
      apply c (zfSucc ξ) = ZFSet.pair αs ts → αξ ∈ αs) :
    ∃ q ∈ (higherSouslinPoset M hκM hκReg.1 hWκ).P,
      ∀ ξ ∈ κ, (higherSouslinPoset M hκM hκReg.1 hWκ).Le q (apply c ξ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  let α := chainHeight M κ c
  let T := chainTree M κ c
  have hTM : T ∈ M := chainTree_mem hκM hc.1
  have ⟨hακp, hTInj, _⟩ := chain_basic_props hκM hκReg.1 hWκ hκM hκReg.1.1 (fun _ h => h) hc
  have hαM : α ∈ M := hT hκpM hακp
  have hκLim : IsLimitOrd κ :=
    ⟨hκReg.1.1, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hWκ (zfNat_mem_omega 0)),
      fun ξ hξ => zfSucc_mem_of_isCard hκM hκReg.1 hWκ hξ⟩
  obtain ⟨hCof, _⟩ := not_hasSmallCofinalityIn_of_strict_kappa_chain hκM hκReg hWκ hc hStrict
  let Ball := cofinalBranchesIn M κ α T
  have hBallM : Ball ∈ M := cofinalBranchesIn_mem hκM hαM hTM
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hBallM
  -- Choose the `W`-least cofinal branch `b_u ∈ Ball` extending each `u ∈ T`.
  let ch := ZFSet.sep (fun z =>
      ∃ u ∈ T, ∃ b ∈ Ball, z = ZFSet.pair u b ∧
        ∃ ι ∈ θ, ZFSet.pair ι b ∈ W ∧ u ⊆ b ∧
          ∀ ι' ∈ ι, ∀ b' ∈ Ball, ZFSet.pair ι' b' ∈ W → ¬ u ⊆ b') (ZFSet.prod T Ball)
  have hchM : ch ∈ M := by
    have hD : Definable1 M (fun z =>
        ∃ u ∈ T, ∃ b ∈ Ball, z = ZFSet.pair u b ∧
          ∃ ι ∈ θ, ZFSet.pair ι b ∈ W ∧ u ⊆ b ∧
            ∀ ι' ∈ ι, ∀ b' ∈ Ball, ZFSet.pair ι' b' ∈ W → ¬ u ⊆ b') :=
      (Delta0Pred.bex_const hT hTM (Delta0Pred.bex_const hT hBallM
        ((Delta0Pred.isPair hT hNe 1 0 2).and
          (Delta0Pred.bex_const hT hθM
            ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).and
              ((Delta0Pred.ball hT 2 (Delta0Pred.mem hNe 0 2)).and
                (Delta0Pred.ball hT 0 (Delta0Pred.ball_const hT hBallM
                  ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).imp
                    (Delta0Pred.ball hT 4 (Delta0Pred.mem hNe 0 1)).not))))))))).toDefinable.of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hTM hBallM)
  have hchFunc : ZFSet.IsFunc T Ball ch := by
    refine ⟨ZFSet.sep_subset, fun u hu => ?_⟩
    obtain ⟨b₀, hb₀Ball, hub₀⟩ :=
      exists_cofinal_branch_extending hκM hκReg.1 hWκ hκM hκLim (fun _ h => h) hc hCof hu
    obtain ⟨ι₀, hι₀θ, hι₀b₀⟩ := hWSurj b₀ hb₀Ball
    let S : Set ZFSet.{u} := {ι | ι ∈ θ ∧ ∃ b ∈ Ball, ZFSet.pair ι b ∈ W ∧ u ⊆ b}
    have hSne : S.Nonempty := ⟨ι₀, hι₀θ, b₀, hb₀Ball, hι₀b₀, hub₀⟩
    let ι := ZFSet.mem_wf.min S hSne
    obtain ⟨hιθ, b, hbBall, hιb, hub⟩ := ZFSet.mem_wf.min_mem S hSne
    have hMin : ∀ ι' ∈ ι, ∀ b' ∈ Ball, ZFSet.pair ι' b' ∈ W → ¬ u ⊆ b' :=
      fun ι' hι' b' hb' hW' hub' =>
        ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hιθ hι', b', hb', hW', hub'⟩ hι'
    refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hbBall⟩,
      u, hu, b, hbBall, rfl, ι, hιθ, hιb, hub, hMin⟩, fun b' hb' => ?_⟩
    obtain ⟨_, _, _, _, hb'Ball, hp', ι', hι'θ, hι'b', hub', hMin'⟩ := ZFSet.mem_sep.mp hb'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hιEq : ι' = ι := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι'θ) (hθOrd.mem hιθ) with
        hlt | heq | hgt
      · exact (hMin ι' hlt b' hb'Ball hι'b' hub').elim
      · exact heq
      · exact (hMin' ι hgt b hbBall hιb hub).elim
    exact (isFunction_of_isFunc hWFunc).2 ι b' b (hιEq ▸ hι'b') hιb
  let B := ran ch
  have hBM : B ∈ M := ran_mem hchM
  have hBSub : B ⊆ Ball := fun b hb => by
    obtain ⟨u, hub⟩ := mem_ran.mp hb
    exact (ZFSet.pair_mem_prod.mp (hchFunc.1 hub)).2
  have hBInj : HasInjectionIn M B κ := by
    have hSurj : HasSurjectionIn M T B :=
      ⟨ch, hchM, ⟨fun z hz => by
        obtain ⟨u, hu, b, _, rfl⟩ := ZFSet.mem_prod.mp (hchFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hu, mem_ran.mpr ⟨u, hz⟩⟩, hchFunc.2⟩,
       fun b hb => by
        obtain ⟨u, hub⟩ := mem_ran.mp hb
        exact ⟨u, (ZFSet.pair_mem_prod.mp (hchFunc.1 hub)).1, hub⟩⟩
    exact hasInjectionIn_trans hBM hTM hκM
      (hasInjectionIn_of_hasSurjectionIn hBM hTM hSurj) hTInj
  have hBNorm : ∀ u ∈ T, ∃ b ∈ B, u ⊆ b := fun u hu => by
    obtain ⟨b, hub, _⟩ := hchFunc.2 u hu
    obtain ⟨_, _, _, _, _, hp', _, _, _, hsub, _⟩ := ZFSet.mem_sep.mp hub
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact ⟨b, mem_ran.mpr ⟨u, hub⟩, hsub⟩
  have hRes := isHigherSouslinCond_of_kappa_branches hκM hκReg hWκ hc hStrict hBM hBSub hBInj hBNorm
  exact ⟨ZFSet.pair α (T ∪ B),
    (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨α, T ∪ B, rfl, hRes.1⟩, hRes.2⟩

/-! ### `(κ, ∞)`-Distributivity, Cardinal Preservation, `GCH` Preservation, and Height Density -/

/-- General builder for a strictly-increasing-height decreasing `κ`-chain in `higherSouslinPoset`
below `r ∈ P` satisfying a definable step property `Good ξ c q` at every `ξ ∈ κ`. -/
lemma exists_strict_kappa_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ r : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ)
    (hr : r ∈ (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).P)
    {Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hGoodDef : Definable3 M Good)
    (hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M,
      IsDecreasingChain hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) ξ c →
      (∀ η ∈ ξ, (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).Le
        (apply c η) r) →
      ∀ p ∈ (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).P,
        (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).Le p r →
        (∀ η ∈ ξ, (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).Le
          p (apply c η)) →
        ∃ q ∈ (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).P,
          (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).Le q p ∧
          Good ξ c q) :
    let poset := higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
    ∃ c : ZFSet.{u}, IsDecreasingChain hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) κ c ∧
      (∀ ξ ∈ κ, poset.Le (apply c ξ) r) ∧
      (∀ ξ ∈ κ, ∀ αξ tξ αs ts, apply c ξ = ZFSet.pair αξ tξ →
        apply c (zfSucc ξ) = ZFSet.pair αs ts → αξ ∈ αs) ∧
      (∀ ξ ∈ κ, Good ξ (restrict c ξ) (apply c ξ)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M hκM hκReg.1 hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  have hrM : r ∈ M := hT poset.P_mem hr
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ c q =>
    poset.Le q r ∧
    (∀ η ∈ ξ, ∀ p ∈ poset.P, ZFSet.pair η p ∈ c → poset.Le q p) ∧
    (∀ η ∈ ξ, (∀ z ∈ ξ, z = η ∨ z ∈ η) → ∀ p ∈ poset.P, ZFSet.pair η p ∈ c →
      ∃ αp ∈ κp, ∃ tp ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
      ∃ αq ∈ κp, ∃ tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
        p = ZFSet.pair αp tp ∧ q = ZFSet.pair αq tq ∧ αp ∈ αq) ∧
    Good ξ c q
  have hStepDef : Definable3 M Step := by
    have hP1 : DefinablePred M (fun ρ => poset.Le (ρ 2) r) :=
      (((Delta0Pred.pair_mem_const hT hNe poset.le_mem 1 0).spec hrM).reindex
        (fun | 0 => 2 | n => n)).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hP2 : DefinablePred M (fun ρ =>
        ∀ η ∈ ρ 0, ∀ p ∈ poset.P, ZFSet.pair η p ∈ ρ 1 → poset.Le (ρ 2) p) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.ball_const hT poset.P_mem
        ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
          (Delta0Pred.pair_mem_const hT hNe poset.le_mem 4 0)))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ForcingPoset.Le]
    have hP3 : DefinablePred M (fun ρ =>
        ∀ η ∈ ρ 0, (∀ z ∈ ρ 0, z = η ∨ z ∈ η) → ∀ p ∈ poset.P, ZFSet.pair η p ∈ ρ 1 →
          ∃ αp ∈ κp, ∃ tp ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
          ∃ αq ∈ κp, ∃ tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
            p = ZFSet.pair αp tp ∧ ρ 2 = ZFSet.pair αq tq ∧ αp ∈ αq) :=
      (Delta0Pred.ball hT 0
        ((Delta0Pred.ball hT 1 ((Delta0Pred.eq hNe 0 1).or (Delta0Pred.mem hNe 0 1))).imp
          (Delta0Pred.ball_const hT poset.P_mem
            ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
              (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hPowBinM
                (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hPowBinM
                  ((Delta0Pred.isPair hT hNe 3 2 4).and
                    ((Delta0Pred.isPair hT hNe 1 0 8).and
                      (Delta0Pred.mem hNe 3 1))))))))))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact (hP1.and (hP2.and (hP3.and hGoodDef))).of_iff fun _ _ => Iff.rfl
  have hStepEx : ∀ ξ ∈ κ, ∀ c ∈ M, ZFSet.IsFunc ξ poset.P c →
      (∀ η ∈ ξ, Step η (restrict c η) (apply c η)) → ∃ q ∈ poset.P, Step ξ c q := by
    intro ξ hξ c hcM hcFunc hcPrev
    have hξOrd : ZFSet.IsOrdinal ξ := hκReg.1.1.mem hξ
    have hcDec : IsDecreasingChain hκM hκReg.1 hWκ ξ c := by
      refine ⟨hcM, hcFunc, fun η₁ hη₁ η₂ hη₂ hlt => ?_⟩
      exact (hcPrev η₂ hη₂).2.1 η₁ hlt (apply c η₁) (apply_mem_codomain hcFunc hη₁)
        (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ hη₁), hlt⟩)
    have hcLeR : ∀ η ∈ ξ, poset.Le (apply c η) r := fun η hη => (hcPrev η hη).1
    -- Find a base condition `p₀ ≤ r` below all `apply c η`, strictly taller if `ξ = zfSucc η₀`!
    by_cases hξ0 : ξ = ∅
    · obtain ⟨q, hqP, hqr, hGood⟩ := hGoodEx ξ hξ c hcM hcDec hcLeR r hr (poset.le_refl r hr)
        (fun η hη => (ZFSet.notMem_empty η (hξ0 ▸ hη)).elim)
      exact ⟨q, hqP, hqr, fun η hη => (ZFSet.notMem_empty η (hξ0 ▸ hη)).elim,
        fun η hη => (ZFSet.notMem_empty η (hξ0 ▸ hη)).elim, hGood⟩
    · by_cases hSucc : ∃ η₀ ∈ ξ, ξ = zfSucc η₀
      · obtain ⟨η₀, hη₀ξ, hξEq⟩ := hSucc
        have hp₀P : apply c η₀ ∈ poset.P := apply_mem_codomain hcFunc hη₀ξ
        obtain ⟨α₀, t₀, hEq₀, hC₀⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hp₀P
        obtain ⟨t₁, _, hC₁, hLe10⟩ := exists_step_ext hκM hκReg.1 hWκ hC₀
        let p₁ := ZFSet.pair (zfSucc α₀) t₁
        have hp₁P : p₁ ∈ poset.P :=
          (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨zfSucc α₀, t₁, rfl, hC₁⟩
        have hLe1c : poset.Le p₁ (apply c η₀) := hEq₀.symm ▸ hLe10
        have hLe1r : poset.Le p₁ r := poset.le_trans hLe1c (hcLeR η₀ hη₀ξ)
        have hLe1All : ∀ η ∈ ξ, poset.Le p₁ (apply c η) := by
          intro η hη
          rw [hξEq] at hη
          rcases mem_zfSucc.mp hη with rfl | hlt
          · exact hLe1c
          · exact poset.le_trans hLe1c
              (hcDec.2.2 η (hξEq ▸ mem_zfSucc.mpr (Or.inr hlt)) η₀ hη₀ξ hlt)
        obtain ⟨q, hqP, hqp₁, hGood⟩ := hGoodEx ξ hξ c hcM hcDec hcLeR p₁ hp₁P hLe1r hLe1All
        refine ⟨q, hqP, poset.le_trans hqp₁ hLe1r, fun η hη p _ hηp => ?_,
          fun η hη hMax p _ hηp => ?_, hGood⟩
        · have hpEq : p = apply c η := (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hηp).symm
          exact hpEq ▸ poset.le_trans hqp₁ (hLe1All η hη)
        · have hηEq : η = η₀ := by
            rcases hMax η₀ hη₀ξ with h1 | h2
            · exact h1.symm
            · exfalso
              have hηIn : η ∈ zfSucc η₀ := hξEq ▸ hη
              rcases mem_zfSucc.mp hηIn with rfl | hlt
              · exact ZFSet.mem_irrefl _ h2
              · exact ZFSet.mem_asymm h2 hlt
          subst hηEq
          have hpEq : p = ZFSet.pair α₀ t₀ :=
            (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hηp).symm.trans hEq₀
          obtain ⟨αq, tq, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hqP
          have hqLe1 := hqp₁
          rw [le_higherSouslinPoset_iff] at hqLe1
          have ht0In : t₀ ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
            (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hC₀.2.1, hC₀.2.2.1⟩
          have htqIn : tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
            (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCq.2.1, hCq.2.2.1⟩
          exact ⟨α₀, hC₀.1, t₀, ht0In, αq, hCq.1, tq, htqIn, hpEq, rfl,
            hqLe1.2.2.1 (mem_zfSucc_self α₀)⟩
      · -- Limit `ξ ∈ κ`: apply `< κ`-closure (`exists_lt_kappa_lower_bound`)!
        obtain ⟨p₁, hp₁P, hp₁Le⟩ := exists_lt_kappa_lower_bound hGCH hκM hκReg hWκLt hξ hcDec
        have h0ξ : (∅ : ZFSet.{u}) ∈ ξ := by
          by_contra h0
          rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hξOrd with hlt | heq | hgt
          · exact h0 hlt
          · exact hξ0 heq.symm
          · exact ZFSet.notMem_empty _ hgt
        have hp₁r : poset.Le p₁ r := poset.le_trans (hp₁Le ∅ h0ξ) (hcLeR ∅ h0ξ)
        obtain ⟨q, hqP, hqp₁, hGood⟩ := hGoodEx ξ hξ c hcM hcDec hcLeR p₁ hp₁P hp₁r hp₁Le
        refine ⟨q, hqP, poset.le_trans hqp₁ hp₁r, fun η hη p _ hηp => ?_,
          fun η hη hMax => ?_, hGood⟩
        · have hpEq : p = apply c η := (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hηp).symm
          exact hpEq ▸ poset.le_trans hqp₁ (hp₁Le η hη)
        · exfalso
          exact hSucc ⟨η, hη, ZFSet.ext fun z => by
            rw [mem_zfSucc]
            exact ⟨fun hz => hMax z hz, fun h => h.elim (fun h => h ▸ hη)
              (fun h => hξOrd.isTransitive _ hη h)⟩⟩
  obtain ⟨c, hcIn, hcStep⟩ := exists_ord_seq_of_step hκM hκReg.1.1 poset.P_mem hr hStepDef hStepEx
  obtain ⟨hcM, hcFunc⟩ := (TransitiveModel.mem_funsIn hκM poset.P_mem).mp hcIn
  refine ⟨c, ⟨hcM, hcFunc, fun ξ₁ hξ₁ ξ₂ hξ₂ hlt =>
      (hcStep ξ₂ hξ₂).2.1 ξ₁ hlt (apply c ξ₁) (apply_mem_codomain hcFunc hξ₁)
        (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ hξ₁), hlt⟩)⟩,
    fun ξ hξ => (hcStep ξ hξ).1, fun ξ hξ αξ tξ αs ts hEqξ hEqs => ?_,
    fun ξ hξ => (hcStep ξ hξ).2.2.2⟩
  have hsξ : zfSucc ξ ∈ κ := zfSucc_mem_of_isCard hκM hκReg.1 hWκ hξ
  have hPair : ZFSet.pair ξ (apply c ξ) ∈ restrict c (zfSucc ξ) :=
    pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
      ((dom_eq_of_isFunc hcFunc).symm ▸ hξ), mem_zfSucc_self ξ⟩
  obtain ⟨αp, _, tp, _, αq, _, tq, _, hpEq, hqEq, hlt⟩ :=
    (hcStep (zfSucc ξ) hsξ).2.2.1 ξ (mem_zfSucc_self ξ)
      (fun z hz => mem_zfSucc.mp hz) (apply c ξ) (apply_mem_codomain hcFunc hξ) hPair
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEqξ.symm.trans hpEq)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEqs.symm.trans hqEq)
  exact hlt

/-- **`(κ, ∞)`-Distributivity:** `higherSouslinPoset M κ` adds no new functions `κ → A` for any
ground-model set `A ∈ M`. -/
theorem higherSouslinPoset_no_new_funs_kappa (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
    {A f : ZFSet.{u}} (hAM : A ∈ M.carrier)
    (hfMG : f ∈ (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier)
    (hfFunc : ZFSet.IsFunc κ A f) :
    f ∈ M.carrier := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hfMG' : f ∈ MG := hfMG
  obtain ⟨τ, hτM, hτName, hvalτ⟩ := hfMG
  -- Find `p₀ ∈ G` forcing `IsFunc κ A τ`.
  have hP0 : ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      ZFSet.IsFunc κ A (val G' τ) := by
    let φ : ZFFormula := isFunc 0 1 2
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => check poset.one κ
      | 1 => check poset.one A
      | 2 => τ
      | _ => ∅
    have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact check_mem poset.one_mem hκM | exact check_mem poset.one_mem hAM
              | exact hτM | exact TransitiveModel.empty_mem M.carrier
    have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact isName_check poset.one_mem_P _ | exact hτName | exact isName_empty poset.P
    have hEval : Realize MG φ (val G ∘ σ) := by
      have h0 : (val G ∘ σ) 0 = κ := by
        simp only [Function.comp_apply, σ]; exact val_check hG.one_mem κ
      have h1 : (val G ∘ σ) 1 = A := by
        simp only [Function.comp_apply, σ]; exact val_check hG.one_mem A
      have h2 : (val G ∘ σ) 2 = f := by simp only [Function.comp_apply, σ, hvalτ]
      rw [realize_isFunc (TransitiveModel.trans (M := MG))
        (h0 ▸ hSub hκM) (h1 ▸ hSub hAM) (h2 ▸ hfMG'), h0, h1, h2]
      exact hfFunc
    obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
    refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
    have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
      (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
    have : TransitiveModel (M.extend poset hG').carrier := (M.extend poset hG').model
    have hSub' : M.carrier ⊆ (M.extend poset hG').carrier :=
      subset_genericExtension poset hG'.one_mem
    have hτG' : val G' τ ∈ (M.extend poset hG').carrier := ⟨τ, hτM, hτName, rfl⟩
    have h0' : (val G' ∘ σ) 0 = κ := by
      simp only [Function.comp_apply, σ]; exact val_check hG'.one_mem κ
    have h1' : (val G' ∘ σ) 1 = A := by
      simp only [Function.comp_apply, σ]; exact val_check hG'.one_mem A
    have h2' : (val G' ∘ σ) 2 = val G' τ := rfl
    rw [realize_isFunc (TransitiveModel.trans (M := (M.extend poset hG').carrier))
      (h0' ▸ hSub' hκM) (h1' ▸ hSub' hAM) (h2' ▸ hτG'), h0', h1', h2'] at hEval'
    exact hEval'
  obtain ⟨p₀, hp₀G, hp₀Func⟩ := hP0
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hT poset.P_mem hp₀P
  have hFPM := definable3_forcesCheckPairMem poset hτM
  -- Conditions `q` either incompatible with `p₀` or deciding all values of `τ`.
  let D := ZFSet.sep (fun q =>
      (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
      (poset.Le q p₀ ∧ ∀ ξ ∈ κ, ∃ y ∈ A, ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ))
    poset.P
  have hDM : D ∈ M.carrier := by
    have hLeP0 : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) p₀) :=
      (((Delta0Pred.pair_mem_const hT hNe poset.le_mem 1 0).spec hp₀M).reindex
        (fun | 0 => 0 | n => n)).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hD1 : Definable1 M.carrier (fun q =>
        (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
        (poset.Le q p₀ ∧ ∀ ξ ∈ κ, ∃ y ∈ A,
          ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ)) :=
      ((DefinablePred.ball_const hT poset.P_mem
        ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable.imp
          (hLeP0.reindex (fun | 0 => 0 | n => n)).not)).or
        (hLeP0.and
          (DefinablePred.ball_const hT hκM
            (DefinablePred.bex_const hT hAM
              (hFPM.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    exact TransitiveModel.sep_mem_of_definable hD1 poset.P_mem
  have hDDense : poset.IsDense D := by
    intro s hsP
    by_cases hCompat : ∃ r ∈ poset.P, poset.Le r s ∧ poset.Le r p₀
    · obtain ⟨r, hrP, hrs, hrp₀⟩ := hCompat
      let Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ _ q =>
        ∃ y ∈ A, ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ
      have hGoodDef : Definable3 M.carrier Good :=
        (DefinablePred.bex_const hT hAM
          (hFPM.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ, Good]
      have hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M.carrier, IsDecreasingChain hκM hκReg.1 hWκ ξ c →
          (∀ η ∈ ξ, poset.Le (apply c η) r) → ∀ p ∈ poset.P, poset.Le p r →
          (∀ η ∈ ξ, poset.Le p (apply c η)) → ∃ q ∈ poset.P, poset.Le q p ∧ Good ξ c q := by
        intro ξ hξ _ _ _ _ p hpP hpr _
        obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hpP
        have hp₀G' : p₀ ∈ G' := hG'.upward hpG' hp₀P (poset.le_trans hpr hrp₀)
        obtain ⟨y, hξy, _⟩ := (hp₀Func hG' hp₀G').2 ξ hξ
        have hyA : y ∈ A := (ZFSet.pair_mem_prod.mp ((hp₀Func hG' hp₀G').1 hξy)).2
        have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hyA)
        have hValMem : val G' (check poset.one (ZFSet.pair ξ y)) ∈ val G' τ := by
          rw [val_check hG'.one_mem]; exact hξy
        obtain ⟨q₁, hq₁G', hq₁F⟩ := (truth_mem hG' (check_mem poset.one_mem hprM) hτM
          (isName_check poset.one_mem_P _) hτName).mp hValMem
        obtain ⟨q, hqP, hqq₁, hqp⟩ := hG'.compat hq₁G' hpG'
        exact ⟨q, hqP, hqp, y, hyA, hq₁F.mono hqq₁⟩
      obtain ⟨c, hcDec, hcLeR, hcStrict, hcGood⟩ :=
        exists_strict_kappa_chain hGCH hκM hκReg hWκLt hrP hGoodDef hGoodEx
      obtain ⟨q, hqP, hqLe⟩ := exists_kappa_lower_bound hκM hκReg hWκ hcDec hcStrict
      have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
      have hqr : poset.Le q r := poset.le_trans (hqLe ∅ h0κ) (hcLeR ∅ h0κ)
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr ⟨poset.le_trans hqr hrp₀, fun ξ hξ => ?_⟩⟩,
        poset.le_trans hqr hrs⟩
      obtain ⟨y, hyA, hF⟩ := hcGood ξ hξ
      exact ⟨y, hyA, hF.mono (hqLe ξ hξ)⟩
    · push Not at hCompat
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inl hCompat⟩, poset.le_refl s hsP⟩
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨hqP, hqCase⟩ := ZFSet.mem_sep.mp hqD
  have hqDec : ∀ ξ ∈ κ, ∃ y ∈ A, ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ := by
    rcases hqCase with hIncomp | ⟨_, hDec⟩
    · obtain ⟨r, hrP, hrq, hrp₀⟩ := hG.compat hqG hp₀G
      exact (hIncomp r hrP hrq hrp₀).elim
    · exact hDec
  have hqM : q ∈ M.carrier := hT poset.P_mem hqP
  let g := ZFSet.sep (fun z =>
      ∃ ξ ∈ κ, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
        ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ) (ZFSet.prod κ A)
  have hgM : g ∈ M.carrier := by
    have hD1 : Definable1 M.carrier (fun z =>
        ∃ ξ ∈ κ, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
          ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ) :=
      (DefinablePred.bex_const hT hκM (DefinablePred.bex_const hT hAM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          ((hFPM.spec hqM).reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hκM hAM)
  have hfg : f = g := by
    ext z; constructor
    · intro hz
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      obtain ⟨y', hy'A, hFy'⟩ := hqDec ξ hξ
      have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hy'A)
      have hInF : ZFSet.pair ξ y' ∈ f := by
        rw [← hvalτ, ← val_check hG.one_mem (x := ZFSet.pair ξ y')]
        exact (truth_mem hG (check_mem poset.one_mem hprM) hτM
          (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFy'⟩
      have hyEq : y = y' := (isFunction_of_isFunc hfFunc).2 ξ y y' hz hInF
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩, ξ, hξ, y, hy, rfl, hyEq ▸ hFy'⟩
    · intro hz
      obtain ⟨_, ξ, hξ, y, hy, rfl, hFy⟩ := ZFSet.mem_sep.mp hz
      have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hy)
      rw [← hvalτ, ← val_check hG.one_mem (x := ZFSet.pair ξ y)]
      exact (truth_mem hG (check_mem poset.one_mem hprM) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFy⟩
  exact hfg ▸ hgM

/-- `higherSouslinPoset M κ` adds no new subsets of any `μ ∈ M` with `μ ⊆ κ`. -/
lemma higherSouslinPoset_powersetIn_eq_of_subset (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
    {μ : ZFSet.{u}} (hμM : μ ∈ M.carrier) (hμSub : μ ⊆ κ) :
    TransitiveModel.powersetIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier μ =
    TransitiveModel.powersetIn M.carrier μ := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hTMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have h2M : zfNat.{u} 2 ∈ M.carrier := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h1M : ({∅} : ZFSet.{u}) ∈ M.carrier := TransitiveModel.singleton_mem h0M
  have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    rw [zfNat, zfNat]; exact mem_zfSucc.mpr (Or.inr (mem_zfSucc_self ∅))
  have h12 : ({∅} : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    change zfSucc ∅ ∈ zfSucc (zfSucc ∅); exact mem_zfSucc_self _
  ext X
  rw [TransitiveModel.mem_powersetIn (hSub hμM), TransitiveModel.mem_powersetIn hμM]
  refine ⟨fun ⟨hXMG, hXSub⟩ => ⟨?_, hXSub⟩, fun ⟨hXM, hXSub⟩ => ⟨hSub hXM, hXSub⟩⟩
  -- Build indicator function `χ : κ → 2` of `X` in `MG`.
  let χ := ZFSet.sep (fun z =>
      ∃ ξ ∈ κ, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair ξ b ∧
        ((ξ ∈ X ∧ b = {∅}) ∨ (ξ ∉ X ∧ b = ∅))) (ZFSet.prod κ (zfNat.{u} 2))
  have hχMG : χ ∈ MG := by
    have hD : Definable1 MG (fun z =>
        ∃ ξ ∈ κ, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair ξ b ∧
          ((ξ ∈ X ∧ b = {∅}) ∨ (ξ ∉ X ∧ b = ∅))) :=
      (Delta0Pred.bex_const hTMG (hSub hκM) (Delta0Pred.bex_const hTMG (hSub h2M)
        ((Delta0Pred.isPair hTMG hNeMG 1 0 2).and
          (((Delta0Pred.mem_const hXMG 1).and ((Delta0Pred.eq hNeMG 1 0).spec (hSub h1M))).or
           (((Delta0Pred.mem_const hXMG 1).not).and
             ((Delta0Pred.eq hNeMG 1 0).spec (hSub h0M))))))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD
      (TransitiveModel.prod_mem (hSub hκM) (hSub h2M))
  have hχFunc : ZFSet.IsFunc κ (zfNat.{u} 2) χ := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hξX : ξ ∈ X
    · refine ⟨{∅}, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h12⟩,
        ξ, hξ, {∅}, h12, rfl, Or.inl ⟨hξX, rfl⟩⟩, fun b hb => ?_⟩
      obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hb
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rcases hc with ⟨_, rfl⟩ | ⟨hn, _⟩
      · rfl
      · exact (hn hξX).elim
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h02⟩,
        ξ, hξ, ∅, h02, rfl, Or.inr ⟨hξX, rfl⟩⟩, fun b hb => ?_⟩
      obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hb
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rcases hc with ⟨h1, _⟩ | ⟨_, rfl⟩
      · exact (hξX h1).elim
      · rfl
  have hχM : χ ∈ M.carrier :=
    higherSouslinPoset_no_new_funs_kappa M hGCH hκM hκReg hWκLt hG h2M hχMG hχFunc
  have hXEq : X = ZFSet.sep (fun ξ => ZFSet.pair ξ {∅} ∈ χ) μ := by
    ext ξ; rw [ZFSet.mem_sep]
    constructor
    · intro hξX
      exact ⟨hXSub hξX, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hμSub (hXSub hξX), h12⟩,
        ξ, hμSub (hXSub hξX), {∅}, h12, rfl, Or.inl ⟨hξX, rfl⟩⟩⟩
    · rintro ⟨_, hmem⟩
      obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rcases hc with ⟨hξX, _⟩ | ⟨_, h01⟩
      · exact hξX
      · have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        rw [h01] at h0; exact (ZFSet.notMem_empty ∅ h0).elim
  rw [hXEq]
  have hD : Definable1 M.carrier (fun ξ => ZFSet.pair ξ {∅} ∈ χ) :=
    ((Delta0Pred.pair_mem_const hT (TransitiveModel.nonempty (M := M.carrier)) hχM 1 0).spec
      h1M).toDefinable.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hD hμM

/-- `higherSouslinPoset M κ` preserves every cardinal of `M` (hence preserves `cardSuccIn`). -/
theorem higherSouslinPoset_preserves_cardinals (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
    {lam : ZFSet.{u}} (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) :
    IsCardinalIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier lam := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hTMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M.carrier κp := isCardinalIn_cardSuccIn hκM
  have hWκp : ZFSet.omega.{u} ⊆ κp := fun z hz =>
    hκpCard.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκReg.1.1) (hWκ hz)
  rcases ZFSet.IsOrdinal.mem_trichotomous hκpCard.1 hlamCard.1 with hlt | heq | hgt
  · exact small_poset_preserves_cardinals_gt M poset hκpM hκpCard hWκp
      (hasInjectionIn_higherSouslinPoset hGCH hκM hκReg.1 hWκ) hG hlamM hlamCard hlt
  · -- `lam ≤ κp`: any `α ∈ lam` has `α ∈ κp`, so `α ↪ κ` in `M`, and a surjection `κ ↠ lam` in `MG`
    -- is in `M` by `(κ, ∞)`-distributivity!
    refine ⟨hlamCard.1, fun α hαlam ⟨f, hfMG, hfInj⟩ => ?_⟩
    have hακp : α ∈ κp := heq ▸ hαlam
    have hαM : α ∈ M.carrier := hT hlamM hαlam
    obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_mem_cardSuccIn hκM hακp
    have h0lam : (∅ : ZFSet.{u}) ∈ lam := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hlamCard.1 with hlt | h0 | hgt'
      · exact hlt
      · exact (ZFSet.notMem_empty α (h0.symm ▸ hαlam)).elim
      · exact (ZFSet.notMem_empty _ hgt').elim
    have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
    -- Build `g : κ → lam` in `MG` sending `ξ ↦ x` if `∃ y ∈ α, (y, ξ) ∈ e ∧ (x, y) ∈ f`, else `∅`.
    let g := ZFSet.sep (fun z =>
        ∃ ξ ∈ κ, ∃ x ∈ lam, z = ZFSet.pair ξ x ∧
          ((∃ y ∈ α, ZFSet.pair y ξ ∈ e ∧ ZFSet.pair x y ∈ f) ∨
           (x = ∅ ∧ ∀ y ∈ α, ∀ x' ∈ lam, ¬ (ZFSet.pair y ξ ∈ e ∧ ZFSet.pair x' y ∈ f))))
      (ZFSet.prod κ lam)
    have hgMG : g ∈ MG := by
      have hD : Definable1 MG (fun z =>
          ∃ ξ ∈ κ, ∃ x ∈ lam, z = ZFSet.pair ξ x ∧
            ((∃ y ∈ α, ZFSet.pair y ξ ∈ e ∧ ZFSet.pair x y ∈ f) ∨
             (x = ∅ ∧ ∀ y ∈ α, ∀ x' ∈ lam, ¬ (ZFSet.pair y ξ ∈ e ∧ ZFSet.pair x' y ∈ f)))) :=
        (Delta0Pred.bex_const hTMG (hSub hκM) (Delta0Pred.bex_const hTMG (hSub hlamM)
          ((Delta0Pred.isPair hTMG hNeMG 1 0 2).and
            ((Delta0Pred.bex_const hTMG (hSub hαM)
              ((Delta0Pred.pair_mem_const hTMG hNeMG (hSub heM) 0 2).and
                (Delta0Pred.pair_mem_const hTMG hNeMG hfMG 1 0))).or
             (((Delta0Pred.eq hNeMG 1 0).spec (hSub h0M)).and
               (Delta0Pred.ball_const hTMG (hSub hαM) (Delta0Pred.ball_const hTMG (hSub hlamM)
                 ((Delta0Pred.pair_mem_const hTMG hNeMG (hSub heM) 1 3).and
                   (Delta0Pred.pair_mem_const hTMG hNeMG hfMG 0 1)).not))))))).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD
        (TransitiveModel.prod_mem (hSub hκM) (hSub hlamM))
    have hgFunc : ZFSet.IsFunc κ lam g := by
      refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
      by_cases hex : ∃ y ∈ α, ∃ x ∈ lam, ZFSet.pair y ξ ∈ e ∧ ZFSet.pair x y ∈ f
      · obtain ⟨y, hyα, x, hxlam, hye, hxf⟩ := hex
        refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hxlam⟩,
          ξ, hξ, x, hxlam, rfl, Or.inl ⟨y, hyα, hye, hxf⟩⟩, fun x' hx' => ?_⟩
        obtain ⟨_, _, _, _, hx'lam, hp', hc⟩ := ZFSet.mem_sep.mp hx'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with ⟨y', hy'α, hy'e, hx'f⟩ | ⟨_, hno⟩
        · have hyEq : y' = y := heInj.2 y' hy'α y hyα ξ hξ hy'e hye
          exact hfInj.2 x' hx'lam x hxlam y hyα (hyEq ▸ hx'f) hxf
        · exact (hno y hyα x hxlam ⟨hye, hxf⟩).elim
      · push Not at hex
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0lam⟩,
          ξ, hξ, ∅, h0lam, rfl, Or.inr ⟨rfl, fun y hy x' hx' h => hex y hy x' hx' h.1 h.2⟩⟩,
          fun x' hx' => ?_⟩
        obtain ⟨_, _, _, _, hx'lam, hp', hc⟩ := ZFSet.mem_sep.mp hx'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with ⟨y', hy'α, hy'e, hx'f⟩ | ⟨rfl, _⟩
        · exact (hex y' hy'α x' hx'lam hy'e hx'f).elim
        · rfl
    have hgM : g ∈ M.carrier :=
      higherSouslinPoset_no_new_funs_kappa M hGCH hκM hκReg hWκLt hG hlamM hgMG hgFunc
    have hgSurj : HasSurjectionIn M.carrier κ lam := by
      refine ⟨g, hgM, hgFunc, fun x hx => ?_⟩
      obtain ⟨y, hxy, _⟩ := hfInj.1.2 x hx
      have hyα : y ∈ α := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxy)).2
      obtain ⟨ξ, hyξ, _⟩ := heInj.1.2 y hyα
      have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyξ)).2
      exact ⟨ξ, hξκ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hx⟩,
        ξ, hξκ, x, hx, rfl, Or.inl ⟨y, hyα, hyξ, hxy⟩⟩⟩
    have hlamκ : HasInjectionIn M.carrier lam κ :=
      hasInjectionIn_of_hasSurjectionIn hlamM hκM hgSurj
    exact not_hasInjectionIn_cardSuccIn hκM
      (show HasInjectionIn M.carrier κp κ from heq.symm ▸ hlamκ)
  · -- `lam ∈ κp`: same proof (`α ∈ lam → α ∈ κp`)! Wait: `lam ⊆ κ` so even simpler: `f : lam → α`
    -- extends to `κ → α` which is in `M`!
    refine ⟨hlamCard.1, fun α hαlam ⟨f, hfMG, hfInj⟩ => ?_⟩
    have hαM : α ∈ M.carrier := hT hlamM hαlam
    have hlamSub : lam ⊆ κ := by
      -- Since `lam ∈ κp = cardSuccIn M κ` is a cardinal, `lam ≤ κ`, i.e., `lam ⊆ κ`!
      rcases ZFSet.IsOrdinal.mem_trichotomous hlamCard.1 hκReg.1.1 with hlt | rfl | hgt'
      · exact hκReg.1.1.isTransitive _ hlt
      · exact fun _ h => h
      · exact (hlamCard.2 κ hgt' (hasInjectionIn_of_mem_cardSuccIn hκM hgt)).elim
    have h0α : (∅ : ZFSet.{u}) ∈ α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty (hlamCard.1.mem hαlam) with
        hlt | h0 | hgt'
      · exact hlt
      · exfalso
        have h0lam : (∅ : ZFSet.{u}) ∈ lam := by
          rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hlamCard.1 with h1 | h2 | h3
          · exact h1
          · exact (ZFSet.notMem_empty α (h2.symm ▸ hαlam)).elim
          · exact (ZFSet.notMem_empty _ h3).elim
        obtain ⟨y, hy, _⟩ := hfInj.1.2 ∅ h0lam
        exact ZFSet.notMem_empty y (h0 ▸ (ZFSet.pair_mem_prod.mp (hfInj.1.1 hy)).2)
      · exact (ZFSet.notMem_empty _ hgt').elim
    have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
    let g := ZFSet.sep (fun z =>
        ∃ ξ ∈ κ, ∃ y ∈ α, z = ZFSet.pair ξ y ∧
          ((ξ ∈ lam ∧ ZFSet.pair ξ y ∈ f) ∨ (ξ ∉ lam ∧ y = ∅))) (ZFSet.prod κ α)
    have hgMG : g ∈ MG := by
      have hD : Definable1 MG (fun z =>
          ∃ ξ ∈ κ, ∃ y ∈ α, z = ZFSet.pair ξ y ∧
            ((ξ ∈ lam ∧ ZFSet.pair ξ y ∈ f) ∨ (ξ ∉ lam ∧ y = ∅))) :=
        (Delta0Pred.bex_const hTMG (hSub hκM) (Delta0Pred.bex_const hTMG (hSub hαM)
          ((Delta0Pred.isPair hTMG hNeMG 1 0 2).and
            (((Delta0Pred.mem_const (hSub hlamM) 1).and
              (Delta0Pred.pair_mem_const hTMG hNeMG hfMG 1 0)).or
             (((Delta0Pred.mem_const (hSub hlamM) 1).not).and
               ((Delta0Pred.eq hNeMG 1 0).spec (hSub h0M))))))).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem (hSub hκM) (hSub hαM))
    have hgFunc : ZFSet.IsFunc κ α g := by
      refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
      by_cases hξl : ξ ∈ lam
      · obtain ⟨y, hξy, huniq⟩ := hfInj.1.2 ξ hξl
        have hyα : y ∈ α := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hξy)).2
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hyα⟩,
          ξ, hξ, y, hyα, rfl, Or.inl ⟨hξl, hξy⟩⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with ⟨_, hξy'⟩ | ⟨hn, _⟩
        · exact huniq y' hξy'
        · exact (hn hξl).elim
      · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0α⟩,
          ξ, hξ, ∅, h0α, rfl, Or.inr ⟨hξl, rfl⟩⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with ⟨hl, _⟩ | ⟨_, rfl⟩
        · exact (hξl hl).elim
        · rfl
    have hgM : g ∈ M.carrier :=
      higherSouslinPoset_no_new_funs_kappa M hGCH hκM hκReg hWκLt hG hαM hgMG hgFunc
    have hfEq : f = restrict g lam := by
      ext z; rw [mem_restrict]
      constructor
      · intro hz
        obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hz)
        exact ⟨ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hlamSub hξ, hy⟩,
          ξ, hlamSub hξ, y, hy, rfl, Or.inl ⟨hξ, hz⟩⟩, ξ, hξ, y, rfl⟩
      · rintro ⟨hzg, ξ, hξ, y, rfl⟩
        obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hzg
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with ⟨_, hzf⟩ | ⟨hn, _⟩
        · exact hzf
        · exact (hn hξ).elim
    exact hlamCard.2 α hαlam ⟨f, hfEq ▸ restrict_mem hgM hlamM, hfInj⟩

/-- `higherSouslinPoset M κ` preserves `cardSuccIn` for every ordinal `α ∈ M`. -/
lemma higherSouslinPoset_preserves_cardSuccIn (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) (hαOrd : ZFSet.IsOrdinal α) :
    cardSuccIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier α =
    cardSuccIn M.carrier α := by
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hSuccCard : IsCardinalIn MG (cardSuccIn M.carrier α) :=
    higherSouslinPoset_preserves_cardinals M hGCH hκM hκReg hWκLt hG
      (cardSuccIn_mem hαM) (isCardinalIn_cardSuccIn hαM)
  rcases ZFSet.IsOrdinal.mem_trichotomous
      (isOrdinal_cardSuccIn (M := MG) (hSub hαM))
      (isOrdinal_cardSuccIn (M := M.carrier) hαM) with hlt | heq | hgt
  · obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_of_mem_cardSuccIn hαM hlt
    exact (not_hasInjectionIn_cardSuccIn (M := MG) (hSub hαM) ⟨f, hSub hfM, hfInj⟩).elim
  · exact heq
  · exact (hSuccCard.2 α (mem_cardSuccIn_of_isOrdinal hαM hαOrd)
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) (hSub hαM) hgt)).elim

/-- `higherSouslinPoset M κ` preserves `alephNatIn` for every `n : ℕ`. -/
lemma higherSouslinPoset_preserves_alephNatIn (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
    (n : ℕ) :
    alephNatIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier n =
    alephNatIn M.carrier n := by
  have : TransitiveModel M.carrier := M.model
  induction n with
  | zero => rfl
  | succ k ih =>
    change cardSuccIn _ (alephNatIn _ k) = cardSuccIn M.carrier (alephNatIn M.carrier k)
    rw [ih]
    exact higherSouslinPoset_preserves_cardSuccIn M hGCH hκM hκReg hWκLt hG
      (alephNatIn_mem k) (isOrdinal_alephNatIn k)

/-- `higherSouslinPoset M κ` preserves `GCHIn`. -/
theorem higherSouslinPoset_preserves_gchIn (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G) :
    GCHIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  intro lam hlamMG hlamCardMG hWlam
  have hlamM : lam ∈ M.carrier := (isOrdinal_mem_genericExtension_iff hG hlamCardMG.1).mp hlamMG
  have hlamCardM : IsCardinalIn M.carrier lam :=
    ⟨hlamCardMG.1, fun α hα ⟨f, hfM, hfInj⟩ => hlamCardMG.2 α hα ⟨f, hSub hfM, hfInj⟩⟩
  have hSuccEq : cardSuccIn MG lam = cardSuccIn M.carrier lam :=
    higherSouslinPoset_preserves_cardSuccIn M hGCH hκM hκReg hWκLt hG hlamM hlamCardM.1
  rw [hSuccEq]
  rcases ZFSet.IsOrdinal.mem_trichotomous hlamCardM.1 hκReg.1.1 with hlt | hEq | hgt
  · rw [higherSouslinPoset_powersetIn_eq_of_subset M hGCH hκM hκReg hWκLt hG hlamM
      (hκReg.1.1.isTransitive _ hlt)]
    obtain ⟨f, hfM, hfInj⟩ := hGCH lam hlamM hlamCardM hWlam
    exact ⟨f, hSub hfM, hfInj⟩
  · subst hEq
    rw [higherSouslinPoset_powersetIn_eq_of_subset M hGCH hκM hκReg hWκLt hG hlamM (fun _ h => h)]
    obtain ⟨f, hfM, hfInj⟩ := hGCH lam hlamM hlamCardM hWlam
    exact ⟨f, hSub hfM, hfInj⟩
  · -- `κ ∈ lam` ⇒ `cardSuccIn M κ ⊆ lam` ⇒ `|P × lam| ≤ lam` in `M`!
    let κp := cardSuccIn M.carrier κ
    have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
    have hκpCard : IsCardinalIn M.carrier κp := isCardinalIn_cardSuccIn hκM
    have hκpSub : κp ⊆ lam := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hκpCard.1 hlamCardM.1 with h1 | rfl | h2
      · exact hlamCardM.1.isTransitive _ h1
      · exact fun _ h => h
      · exact (hlamCardM.2 κ hgt (hasInjectionIn_of_mem_cardSuccIn hκM h2)).elim
    have hPlam : HasInjectionIn M.carrier poset.P lam :=
      hasInjectionIn_trans poset.P_mem hκpM hlamM
        (hasInjectionIn_higherSouslinPoset hGCH hκM hκReg.1 hWκ)
        (hasInjectionIn_of_subset hκpM hκpSub)
    have hPProdLam : HasInjectionIn M.carrier (ZFSet.prod poset.P lam) lam :=
      hasInjectionIn_trans (TransitiveModel.prod_mem poset.P_mem hlamM)
        (TransitiveModel.prod_mem hlamM hlamM) hlamM
        (hasInjectionIn_prod_map poset.P_mem hlamM hlamM hlamM hPlam (hasInjectionIn_refl hlamM))
        (hasInjectionIn_card_prod_self hlamM hlamCardM hWlam)
    obtain ⟨e1, he1M, he1Inj⟩ := hasInjectionIn_powersetIn
      (TransitiveModel.prod_mem poset.P_mem hlamM) hlamM hPProdLam
    obtain ⟨e2, he2M, he2Inj⟩ := hGCH lam hlamM hlamCardM hWlam
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub hlamM))
      (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hlamM)))
      (hSub (cardSuccIn_mem hlamM))
      (forcing_powersetIn_bound M poset hG hlamM)
      (hasInjectionIn_trans
        (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hlamM)))
        (hSub (TransitiveModel.powersetIn_mem hlamM))
        (hSub (cardSuccIn_mem hlamM))
        ⟨e1, hSub he1M, he1Inj⟩ ⟨e2, hSub he2M, he2Inj⟩)

/-- For every `β ∈ κ⁺` and every condition `r ∈ P`, there is an extension `q = (α, t) ≤ r`
with `β ⊆ α`. -/
lemma higherSouslinPoset_height_dense {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ) :
    let poset := higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
    ∀ β ∈ cardSuccIn M κ, ∀ r ∈ poset.P,
      ∃ α t, ZFSet.pair α t ∈ poset.P ∧ poset.Le (ZFSet.pair α t) r ∧ β ⊆ α := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M hκM hκReg.1 hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  dsimp only
  intro β
  induction hr : β.rank using WellFoundedLT.induction generalizing β with
  | ind rk ih =>
    intro hβκp r hrP
    have hβOrd : ZFSet.IsOrdinal β := hκpCard.1.mem hβκp
    by_cases hβ0 : β = ∅
    · obtain ⟨α, t, rfl, _⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hrP
      exact ⟨α, t, hrP, poset.le_refl _ hrP, fun z hz => (ZFSet.notMem_empty z (hβ0 ▸ hz)).elim⟩
    by_cases hSucc : ∃ γ ∈ β, β = zfSucc γ
    · obtain ⟨γ, hγβ, hβEq⟩ := hSucc
      have hγRank : γ.rank < rk := hr ▸ ZFSet.rank_lt_of_mem hγβ
      obtain ⟨α₁, t₁, hp₁P, hp₁r, hγα₁⟩ := ih γ.rank hγRank γ rfl
        (hκpCard.1.isTransitive _ hβκp hγβ) r hrP
      obtain ⟨_, _, hpEq, hC₁⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hp₁P
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      obtain ⟨t₂, _, hC₂, hLe21⟩ := exists_step_ext hκM hκReg.1 hWκ hC₁
      refine ⟨zfSucc α₁, t₂,
        (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨zfSucc α₁, t₂, rfl, hC₂⟩,
        poset.le_trans hLe21 hp₁r, fun z hz => ?_⟩
      rw [hβEq] at hz
      rcases mem_zfSucc.mp hz with rfl | hzγ
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hβOrd.mem hγβ) (hκpCard.1.mem hC₁.1) with
          hlt | rfl | hgt
        · exact mem_zfSucc.mpr (Or.inr hlt)
        · exact mem_zfSucc_self z
        · exact (ZFSet.mem_irrefl α₁ (hγα₁ hgt)).elim
      · exact mem_zfSucc.mpr (Or.inr (hγα₁ hzγ))
    · -- Limit ordinal `β ∈ κp`: since `β ↪ κ` and `β ≠ ∅`, pick a surjection `g : κ ↠ β` in `M`!
      have hβM : β ∈ M := hT hκpM hβκp
      have h0β : (∅ : ZFSet.{u}) ∈ β := by
        by_contra h0
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hβOrd with hlt | heq | hgt
        · exact h0 hlt
        · exact hβ0 heq.symm
        · exact ZFSet.notMem_empty _ hgt
      obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_mem_cardSuccIn hκM hβκp
      have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
      let g := ZFSet.sep (fun z =>
          ∃ ξ ∈ κ, ∃ γ ∈ β, z = ZFSet.pair ξ γ ∧
            (ZFSet.pair γ ξ ∈ e ∨ (γ = ∅ ∧ ∀ γ' ∈ β, ZFSet.pair γ' ξ ∉ e))) (ZFSet.prod κ β)
      have hgM : g ∈ M := by
        have hD : Definable1 M (fun z =>
            ∃ ξ ∈ κ, ∃ γ ∈ β, z = ZFSet.pair ξ γ ∧
              (ZFSet.pair γ ξ ∈ e ∨ (γ = ∅ ∧ ∀ γ' ∈ β, ZFSet.pair γ' ξ ∉ e))) :=
          (Delta0Pred.bex_const hT hκM (Delta0Pred.bex_const hT hβM
            ((Delta0Pred.isPair hT hNe 1 0 2).and
              ((Delta0Pred.pair_mem_const hT hNe heM 0 1).or
               (((Delta0Pred.eq hNe 1 0).spec h0M).and
                 (Delta0Pred.ball_const hT hβM
                   (Delta0Pred.pair_mem_const hT hNe heM 0 2).not)))))).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hκM hβM)
      have hgFunc : ZFSet.IsFunc κ β g := by
        refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
        by_cases hex : ∃ γ ∈ β, ZFSet.pair γ ξ ∈ e
        · obtain ⟨γ, hγβ, hγe⟩ := hex
          refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hγβ⟩,
            ξ, hξ, γ, hγβ, rfl, Or.inl hγe⟩, fun γ' hγ' => ?_⟩
          obtain ⟨_, _, _, _, hγ'β, hp', hc⟩ := ZFSet.mem_sep.mp hγ'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rcases hc with hγ'e | ⟨_, hno⟩
          · exact heInj.2 γ' hγ'β γ hγβ ξ hξ hγ'e hγe
          · exact (hno γ hγβ hγe).elim
        · push Not at hex
          refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0β⟩,
            ξ, hξ, ∅, h0β, rfl, Or.inr ⟨rfl, hex⟩⟩, fun γ' hγ' => ?_⟩
          obtain ⟨_, _, _, _, hγ'β, hp', hc⟩ := ZFSet.mem_sep.mp hγ'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rcases hc with hγ'e | ⟨rfl, _⟩
          · exact (hex γ' hγ'β hγ'e).elim
          · rfl
      have hgSurj : ∀ γ ∈ β, ∃ ξ ∈ κ, apply g ξ = γ := by
        intro γ hγβ
        obtain ⟨ξ, hγξ, _⟩ := heInj.1.2 γ hγβ
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hγξ)).2
        refine ⟨ξ, hξκ, apply_eq_of_mem (isFunction_of_isFunc hgFunc) (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hγβ⟩, ξ, hξκ, γ, hγβ, rfl, Or.inl hγξ⟩)⟩
      -- Run `exists_strict_kappa_chain` requiring `apply g ξ ⊆ height(q)` at every `ξ ∈ κ`!
      let Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ _ q =>
        ∃ γ ∈ β, ZFSet.pair ξ γ ∈ g ∧ ∃ αq ∈ κp,
          ∃ tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
            q = ZFSet.pair αq tq ∧ γ ⊆ αq
      have hGoodDef : Definable3 M Good :=
        (Delta0Pred.bex_const hT hβM
          ((Delta0Pred.pair_mem_const hT hNe hgM 1 0).and
            (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hPowBinM
              ((Delta0Pred.isPair hT hNe 1 0 5).and
                (Delta0Pred.ball hT 2 (Delta0Pred.mem hNe 0 2))))))).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ, ZFSet.subset_def, Good]
      have hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M, IsDecreasingChain hκM hκReg.1 hWκ ξ c →
          (∀ η ∈ ξ, poset.Le (apply c η) r) → ∀ p ∈ poset.P, poset.Le p r →
          (∀ η ∈ ξ, poset.Le p (apply c η)) → ∃ q ∈ poset.P, poset.Le q p ∧ Good ξ c q := by
        intro ξ hξ _ _ _ _ p hpP _ _
        have hγβ : apply g ξ ∈ β := apply_mem_codomain hgFunc hξ
        have hγRank : (apply g ξ).rank < rk := hr ▸ ZFSet.rank_lt_of_mem hγβ
        obtain ⟨αq, tq, hqP, hqp, hγSub⟩ := ih (apply g ξ).rank hγRank (apply g ξ) rfl
          (hκpCard.1.isTransitive _ hβκp hγβ) p hpP
        obtain ⟨_, _, hpEq, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hqP
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
        have htqIn : tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
          (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCq.2.1, hCq.2.2.1⟩
        exact ⟨ZFSet.pair αq tq, hqP, hqp, apply g ξ, hγβ,
          pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ),
          αq, hCq.1, tq, htqIn, rfl, hγSub⟩
      obtain ⟨c, hcDec, hcLeR, hcStrict, hcGood⟩ :=
        exists_strict_kappa_chain hGCH hκM hκReg hWκLt hrP hGoodDef hGoodEx
      obtain ⟨q, hqP, hqLe⟩ := exists_kappa_lower_bound hκM hκReg hWκ hcDec hcStrict
      obtain ⟨α, t, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hqP
      have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
      refine ⟨α, t, hqP, poset.le_trans (hqLe ∅ h0κ) (hcLeR ∅ h0κ), fun ζ hζβ => ?_⟩
      -- Since `β` is a limit ordinal, `zfSucc ζ ∈ β`!
      have hSuccζ : zfSucc ζ ∈ β := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_zfSucc (hβOrd.mem hζβ)) hβOrd with
          hlt | heq | hgt
        · exact hlt
        · exact (hSucc ⟨ζ, hζβ, heq.symm⟩).elim
        · exact (ZFSet.mem_irrefl β (by
            rcases mem_zfSucc.mp hgt with rfl | hIn
            · exact hζβ
            · exact hβOrd.isTransitive _ hζβ hIn)).elim
      obtain ⟨ξ, hξκ, hgξ⟩ := hgSurj (zfSucc ζ) hSuccζ
      obtain ⟨γ, _, hξγ, αq, _, tq, _, hEqc, hγSub⟩ := hcGood ξ hξκ
      have hγEq : γ = zfSucc ζ :=
        (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξγ).symm.trans hgξ
      have hLeq := hqLe ξ hξκ
      rw [hEqc, le_higherSouslinPoset_iff] at hLeq
      exact hLeq.2.2.1 (hγSub (hγEq ▸ mem_zfSucc_self ζ))

/-! ### Generic Union Tree `T = ⋃_{(α, t) ∈ G} t` and Maximal-Antichain Sealing -/

/-- The generic tree `T = ⋃_{(α, t) ∈ G} t` in `M[G]`. -/
def genericHigherTree {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u =>
      ∃ p ∈ genericSet (higherSouslinPoset M hκM hκCard hWκ) G,
      ∃ α ∈ cardSuccIn M κ,
      ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
        p = ZFSet.pair α t ∧ u ∈ t)
    (binSeqsLtIn M (cardSuccIn M κ))

lemma genericHigherTree_mem (M : CTM.{u})
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκCard hWκ) G) :
    genericHigherTree hκM hκCard hWκ G ∈
      (M.extend (higherSouslinPoset M.carrier hκM hκCard hWκ) hG).carrier := by
  let poset := higherSouslinPoset M.carrier hκM hκCard hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hTMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  have hGSetMG : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hD : Definable1 MG (fun u =>
      ∃ p ∈ genericSet poset G, ∃ α ∈ κp,
      ∃ t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
        p = ZFSet.pair α t ∧ u ∈ t) :=
    (Delta0Pred.bex_const hTMG hGSetMG (Delta0Pred.bex_const hTMG (hSub hκpM)
      (Delta0Pred.bex_const hTMG (hSub hPowBinM)
        ((Delta0Pred.isPair hTMG hNeMG 1 0 2).and (Delta0Pred.mem hNeMG 3 0))))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hD (hSub hBinM)

lemma mem_genericHigherTree_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsFilter (higherSouslinPoset M hκM hκCard hWκ) G) {u : ZFSet.{u}} :
    u ∈ genericHigherTree hκM hκCard hWκ G ↔
      ∃ α t, ZFSet.pair α t ∈ G ∧ u ∈ t := by
  let poset := higherSouslinPoset M hκM hκCard hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  unfold genericHigherTree
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, p, hpGSet, α, _, t, _, rfl, hut⟩
    exact ⟨α, t, (mem_genericSet hG.subset).mp hpGSet, hut⟩
  · rintro ⟨α, t, hpG, hut⟩
    obtain ⟨_, _, hpEq, hC⟩ := (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp (hG.subset hpG)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    have htIn : t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr ⟨hC.2.1, hC.2.2.1⟩
    exact ⟨hC.2.2.1 hut, ZFSet.pair α t, (mem_genericSet hG.subset).mpr hpG,
      α, hC.1, t, htIn, rfl, hut⟩

/-- Extend any antichain `A ⊆ T` inside a transitive model `N` to a maximal antichain `A' ⊆ T`. -/
private lemma exists_maximal_antichain_extending {N : Set ZFSet.{u}} [TransitiveModel N]
    {T A : ZFSet.{u}} (hTM : T ∈ N) (hAM : A ∈ N) (hASub : A ⊆ T)
    (hAAnti : ∀ s₁ ∈ A, ∀ s₂ ∈ A, s₁ ≠ s₂ → ¬ s₁ ⊆ s₂) :
    ∃ A' ∈ N, A ⊆ A' ∧ A' ⊆ T ∧
      (∀ s₁ ∈ A', ∀ s₂ ∈ A', s₁ ≠ s₂ → ¬ s₁ ⊆ s₂) ∧
      (∀ u ∈ T, ∃ a ∈ A', u ⊆ a ∨ a ⊆ u) := by
  have hT := TransitiveModel.trans (M := N)
  have hNe := TransitiveModel.nonempty (M := N)
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hTM
  have h2M : zfNat.{u} 2 ∈ N := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have h0M : (∅ : ZFSet.{u}) ∈ N := TransitiveModel.empty_mem N
  have h1M : ({∅} : ZFSet.{u}) ∈ N := TransitiveModel.singleton_mem h0M
  have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    rw [zfNat, zfNat]; exact mem_zfSucc.mpr (Or.inr (mem_zfSucc_self ∅))
  have h12 : ({∅} : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    change zfSucc ∅ ∈ zfSucc (zfSucc ∅); exact mem_zfSucc_self _
  -- `Step ι r b`: `b = 1` iff `W(ι)` is in `A` or incomparable with `A` and all previous `1`-nodes.
  let Good : ZFSet.{u} → ZFSet.{u} → Prop := fun ι r =>
    ∃ u ∈ T, ZFSet.pair ι u ∈ W ∧
      (u ∈ A ∨
        ((∀ a ∈ A, ¬ u ⊆ a ∧ ¬ a ⊆ u) ∧
         ∀ η ∈ ι, ZFSet.pair η {∅} ∈ r →
           ∀ v ∈ T, ZFSet.pair η v ∈ W → ¬ u ⊆ v ∧ ¬ v ⊆ u))
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ι r b =>
    (Good ι r ∧ b = {∅}) ∨ (¬ Good ι r ∧ b = ∅)
  have hGoodDef : Definable2 N Good := by
    have hSub : Delta0Pred N (fun ρ => ρ 0 ⊆ ρ 1) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 2)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
    have hD : Delta0Pred N (fun ρ =>
        ∃ u ∈ T, ZFSet.pair (ρ 0) u ∈ W ∧
          (u ∈ A ∨
            ((∀ a ∈ A, ¬ u ⊆ a ∧ ¬ a ⊆ u) ∧
             ∀ η ∈ ρ 0, ZFSet.pair η {∅} ∈ ρ 1 →
               ∀ v ∈ T, ZFSet.pair η v ∈ W → ¬ u ⊆ v ∧ ¬ v ⊆ u))) :=
      (Delta0Pred.bex_const hT hTM
        ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).and
          ((Delta0Pred.mem_const hAM 0).or
            ((Delta0Pred.ball_const hT hAM
              ((hSub.reindex (fun | 0 => 1 | 1 => 0 | n => n)).not.and
                (hSub.reindex (fun | 0 => 0 | 1 => 1 | n => n)).not)).and
             (Delta0Pred.ball hT 1
               ((((Delta0Pred.pair_mem hT hNe 1 0 2).spec h1M).reindex
                 (fun | 0 => 0 | 1 => 3 | n => n)).imp
                 (Delta0Pred.ball_const hT hTM
                   ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).imp
                     ((hSub.reindex (fun | 0 => 2 | 1 => 0 | n => n)).not.and
                       (hSub.reindex (fun | 0 => 0 | 1 => 2 | n => n)).not))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact hD.toDefinable
  have hStepDef : Definable3 N Step :=
    ((hGoodDef.and (((Delta0Pred.eq hNe 1 0).spec h1M).reindex
        (fun | 0 => 2 | n => n)).toDefinable).or
      (hGoodDef.not.and (((Delta0Pred.eq hNe 1 0).spec h0M).reindex
        (fun | 0 => 2 | n => n)).toDefinable)).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, Step]
  have hStepEx : ∀ ι ∈ θ, ∀ r ∈ N, ZFSet.IsFunc ι (zfNat.{u} 2) r →
      (∀ η ∈ ι, Step η (restrict r η) (apply r η)) → ∃ b ∈ zfNat.{u} 2, Step ι r b := by
    intro ι _ r _ _ _
    by_cases h : Good ι r
    · exact ⟨{∅}, h12, Or.inl ⟨h, rfl⟩⟩
    · exact ⟨∅, h02, Or.inr ⟨h, rfl⟩⟩
  obtain ⟨f, hfIn, hfStep⟩ := exists_ord_seq_of_step hθM hθOrd h2M h02 hStepDef hStepEx
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hθM h2M).mp hfIn
  let A' := ZFSet.sep (fun u => ∃ ι ∈ θ, ZFSet.pair ι u ∈ W ∧ ZFSet.pair ι {∅} ∈ f) T
  have hA'M : A' ∈ N := by
    have hD : Definable1 N (fun u => ∃ ι ∈ θ, ZFSet.pair ι u ∈ W ∧ ZFSet.pair ι {∅} ∈ f) :=
      (Delta0Pred.bex_const hT hθM
        ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).and
          (((Delta0Pred.pair_mem_const hT hNe hfM 1 0).spec h1M).reindex
            (fun | 0 => 0 | n => n)))).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD hTM
  have h1Ne0 : ({∅} : ZFSet.{u}) ≠ ∅ := fun h => by
    have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    rw [h] at h0; exact ZFSet.notMem_empty ∅ h0
  have hGoodOf1 : ∀ ι ∈ θ, ZFSet.pair ι {∅} ∈ f → Good ι (restrict f ι) := by
    intro ι hι h1
    have hApp : apply f ι = {∅} := apply_eq_of_mem (isFunction_of_isFunc hfFunc) h1
    rcases hfStep ι hι with ⟨hG, _⟩ | ⟨_, h0⟩
    · exact hG
    · exact (h1Ne0 (hApp.symm.trans h0)).elim
  refine ⟨A', hA'M, fun a ha => ?_, ZFSet.sep_subset, fun s₁ hs₁ s₂ hs₂ hne hsub => ?_,
    fun u hu => ?_⟩
  · obtain ⟨ι, hιθ, hιa⟩ := hWSurj a (hASub ha)
    have hG : Good ι (restrict f ι) := ⟨a, hASub ha, hιa, Or.inl ha⟩
    have hApp : apply f ι = {∅} := by
      rcases hfStep ι hιθ with ⟨_, h1⟩ | ⟨hnG, _⟩
      · exact h1
      · exact (hnG hG).elim
    exact ZFSet.mem_sep.mpr ⟨hASub ha, ι, hιθ, hιa,
      hApp ▸ pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hιθ)⟩
  · obtain ⟨hs₁T, ι₁, hι₁θ, hW1, hf1⟩ := ZFSet.mem_sep.mp hs₁
    obtain ⟨hs₂T, ι₂, hι₂θ, hW2, hf2⟩ := ZFSet.mem_sep.mp hs₂
    obtain ⟨u₁, _, hWu1, hC1⟩ := hGoodOf1 ι₁ hι₁θ hf1
    obtain ⟨u₂, _, hWu2, hC2⟩ := hGoodOf1 ι₂ hι₂θ hf2
    have he1 : u₁ = s₁ := (isFunction_of_isFunc hWFunc).2 ι₁ u₁ s₁ hWu1 hW1
    have he2 : u₂ = s₂ := (isFunction_of_isFunc hWFunc).2 ι₂ u₂ s₂ hWu2 hW2
    rw [he1] at hC1; rw [he2] at hC2
    rcases hC1 with hs1A | ⟨hNoA1, hPrev1⟩
    · rcases hC2 with hs2A | ⟨hNoA2, _⟩
      · exact hAAnti s₁ hs1A s₂ hs2A hne hsub
      · exact (hNoA2 s₁ hs1A).2 hsub
    · rcases hC2 with hs2A | ⟨_, hPrev2⟩
      · exact (hNoA1 s₂ hs2A).1 hsub
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι₁θ) (hθOrd.mem hι₂θ) with
          hlt | rfl | hgt
        · exact (hPrev2 ι₁ hlt (pair_mem_restrict.mpr ⟨hf1, hlt⟩) s₁ hs₁T hW1).2 hsub
        · exact hne ((isFunction_of_isFunc hWFunc).2 ι₁ s₁ s₂ hW1 hW2)
        · exact (hPrev1 ι₂ hgt (pair_mem_restrict.mpr ⟨hf2, hgt⟩) s₂ hs₂T hW2).1 hsub
  · obtain ⟨ι, hιθ, hιu⟩ := hWSurj u hu
    by_cases hG : Good ι (restrict f ι)
    · have hApp : apply f ι = {∅} := by
        rcases hfStep ι hιθ with ⟨_, h1⟩ | ⟨hnG, _⟩
        · exact h1
        · exact (hnG hG).elim
      exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, ι, hιθ, hιu, hApp ▸ pair_apply_mem
        (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hιθ)⟩, Or.inl fun _ h => h⟩
    · have hNot : ¬ (u ∈ A ∨ ((∀ a ∈ A, ¬ u ⊆ a ∧ ¬ a ⊆ u) ∧
          ∀ η ∈ ι, ZFSet.pair η {∅} ∈ restrict f ι →
            ∀ v ∈ T, ZFSet.pair η v ∈ W → ¬ u ⊆ v ∧ ¬ v ⊆ u)) :=
        fun h => hG ⟨u, hu, hιu, h⟩
      push Not at hNot
      rcases Classical.em (∃ a ∈ A, u ⊆ a ∨ a ⊆ u) with ⟨a, haA, hcomp⟩ | hNoA
      · obtain ⟨ιa, hιaθ, hιaa⟩ := hWSurj a (hASub haA)
        have hGa : Good ιa (restrict f ιa) := ⟨a, hASub haA, hιaa, Or.inl haA⟩
        have hAppa : apply f ιa = {∅} := by
          rcases hfStep ιa hιaθ with ⟨_, h1⟩ | ⟨hnG, _⟩
          · exact h1
          · exact (hnG hGa).elim
        exact ⟨a, ZFSet.mem_sep.mpr ⟨hASub haA, ιa, hιaθ, hιaa, hAppa ▸ pair_apply_mem
          (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hιaθ)⟩, hcomp⟩
      · push Not at hNoA
        have hEx := hNot.2 hNoA
        obtain ⟨η, hηι, hηf, v, hvT, hηv, hcomp⟩ := hEx
        have hηθ : η ∈ θ := hθOrd.isTransitive _ hιθ hηι
        refine ⟨v, ZFSet.mem_sep.mpr ⟨hvT, η, hηθ, hηv, (pair_mem_restrict.mp hηf).1⟩, ?_⟩
        by_contra hnc; push Not at hnc; exact hnc.2 (hcomp hnc.1)

/-- Bookkeeping function `π : κ → κ × κ` inside `M` hitting every `(η, ι) ∈ κ × κ` at some
`ξ ∈ κ` with `η ∈ ξ`. -/
private lemma exists_bookkeeping_kappa {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ) :
    ∃ π ∈ M, ZFSet.IsFunc κ (ZFSet.prod κ κ) π ∧
      ∀ η ∈ κ, ∀ ι ∈ κ, ∃ ξ ∈ κ, η ∈ ξ ∧ apply π ξ = ZFSet.pair η ι := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hKKM : ZFSet.prod κ κ ∈ M := TransitiveModel.prod_mem hκM hκM
  have hKKKM : ZFSet.prod (ZFSet.prod κ κ) κ ∈ M := TransitiveModel.prod_mem hKKM hκM
  have hInj3 : HasInjectionIn M (ZFSet.prod (ZFSet.prod κ κ) κ) κ :=
    hasInjectionIn_trans hKKKM hKKM hκM
      (hasInjectionIn_prod_map hKKM hκM hκM hκM
        (hasInjectionIn_card_prod_self hκM hκCard hWκ) (hasInjectionIn_refl hκM))
      (hasInjectionIn_card_prod_self hκM hκCard hWκ)
  obtain ⟨e, heM, heInj⟩ := hInj3
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
  have h00M : ZFSet.pair (∅ : ZFSet.{u}) ∅ ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  let π := ZFSet.sep (fun z =>
      ∃ ξ ∈ κ, ∃ pr ∈ ZFSet.prod κ κ, z = ZFSet.pair ξ pr ∧
        ((∃ γ ∈ κ, ZFSet.pair (ZFSet.pair pr γ) ξ ∈ e) ∨
         (pr = ZFSet.pair ∅ ∅ ∧ ∀ pr' ∈ ZFSet.prod κ κ, ∀ γ ∈ κ,
           ZFSet.pair (ZFSet.pair pr' γ) ξ ∉ e))) (ZFSet.prod κ (ZFSet.prod κ κ))
  have hπM : π ∈ M := by
    have hPairIn : Delta0Pred M (fun ρ => ZFSet.pair (ZFSet.pair (ρ 1) (ρ 0)) (ρ 2) ∈ e) :=
      (Delta0Pred.bex_const hT hKKKM
        ((Delta0Pred.isPair hT hNe 2 1 0).and
          (Delta0Pred.pair_mem_const hT hNe heM 0 3))).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨w, _, hw, hwe⟩ => hw ▸ hwe, fun h =>
          ⟨ZFSet.pair (ρ 1) (ρ 0), (ZFSet.pair_mem_prod.mp (heInj.1.1 h)).1, rfl, h⟩⟩
    have hD : Definable1 M (fun z =>
        ∃ ξ ∈ κ, ∃ pr ∈ ZFSet.prod κ κ, z = ZFSet.pair ξ pr ∧
          ((∃ γ ∈ κ, ZFSet.pair (ZFSet.pair pr γ) ξ ∈ e) ∨
           (pr = ZFSet.pair ∅ ∅ ∧ ∀ pr' ∈ ZFSet.prod κ κ, ∀ γ ∈ κ,
             ZFSet.pair (ZFSet.pair pr' γ) ξ ∉ e))) :=
      (Delta0Pred.bex_const hT hκM (Delta0Pred.bex_const hT hKKM
        ((Delta0Pred.isPair hT hNe 1 0 2).and
          ((Delta0Pred.bex_const hT hκM hPairIn).or
           ((((Delta0Pred.eq hNe 1 0).spec h00M).reindex (fun | 0 => 0 | n => n)).and
             (Delta0Pred.ball_const hT hKKM (Delta0Pred.ball_const hT hκM
               (hPairIn.reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | n => n)).not))))))
        ).toDefinable.of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hκM hKKM)
  have hπFunc : ZFSet.IsFunc κ (ZFSet.prod κ κ) π := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hex : ∃ pr ∈ ZFSet.prod κ κ, ∃ γ ∈ κ, ZFSet.pair (ZFSet.pair pr γ) ξ ∈ e
    · obtain ⟨pr, hpr, γ, hγ, hemem⟩ := hex
      refine ⟨pr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hpr⟩,
        ξ, hξ, pr, hpr, rfl, Or.inl ⟨γ, hγ, hemem⟩⟩, fun pr' hpr' => ?_⟩
      obtain ⟨_, _, _, _, hpr'K, hp', hc⟩ := ZFSet.mem_sep.mp hpr'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rcases hc with ⟨γ', hγ', hemem'⟩ | ⟨_, hno⟩
      · exact (ZFSet.pair_inj.mp (heInj.2 _ (ZFSet.pair_mem_prod.mpr ⟨hpr'K, hγ'⟩)
          _ (ZFSet.pair_mem_prod.mpr ⟨hpr, hγ⟩) ξ hξ hemem' hemem)).1
      · exact (hno pr hpr γ hγ hemem).elim
    · push Not at hex
      refine ⟨ZFSet.pair ∅ ∅, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, h0κ⟩⟩,
         ξ, hξ, ZFSet.pair ∅ ∅, ZFSet.pair_mem_prod.mpr ⟨h0κ, h0κ⟩, rfl, Or.inr ⟨rfl, hex⟩⟩,
        fun pr' hpr' => ?_⟩
      obtain ⟨_, _, _, _, hpr'K, hp', hc⟩ := ZFSet.mem_sep.mp hpr'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rcases hc with ⟨γ', hγ', hemem'⟩ | ⟨rfl, _⟩
      · exact (hex pr' hpr'K γ' hγ' hemem').elim
      · rfl
  refine ⟨π, hπM, hπFunc, fun η hη ι hι => ?_⟩
  by_contra hNone
  push Not at hNone
  -- Every `γ ∈ κ` then maps via `e(((η, ι), γ))` into `zfSucc η ∈ κ`, contradicting `IsCardinalIn`.
  have hsηκ : zfSucc η ∈ κ := zfSucc_mem_of_isCard hκM hκCard hWκ hη
  have hsηM : zfSucc η ∈ M := hT hκM hsηκ
  have hprM : ZFSet.pair η ι ∈ M := TransitiveModel.pair_mem (hT hκM hη) (hT hκM hι)
  let g := ZFSet.sep (fun z => ∃ γ ∈ κ, ∃ ξ ∈ zfSucc η, z = ZFSet.pair γ ξ ∧
      ZFSet.pair (ZFSet.pair (ZFSet.pair η ι) γ) ξ ∈ e) (ZFSet.prod κ (zfSucc η))
  have hgM : g ∈ M := by
    have hD : Definable1 M (fun z => ∃ γ ∈ κ, ∃ ξ ∈ zfSucc η, z = ZFSet.pair γ ξ ∧
        ∃ w ∈ ZFSet.prod (ZFSet.prod κ κ) κ, w = ZFSet.pair (ZFSet.pair η ι) γ ∧
          ZFSet.pair w ξ ∈ e) :=
      (Delta0Pred.bex_const hT hκM (Delta0Pred.bex_const hT hsηM
        ((Delta0Pred.isPair hT hNe 1 0 2).and
          (Delta0Pred.bex_const hT hKKKM
            ((((Delta0Pred.isPair hT hNe 0 2 1).spec hprM).reindex
              (fun | 0 => 0 | 1 => 2 | n => n)).and
              (Delta0Pred.pair_mem_const hT hNe heM 0 1)))))).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun z _ => ?_)
      (TransitiveModel.prod_mem hκM hsηM)
    refine exists_congr fun γ => and_congr_right fun hγ =>
      exists_congr fun ξ => and_congr_right fun _ => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, hw, hwe⟩ => hw ▸ hwe, fun h =>
      ⟨ZFSet.pair (ZFSet.pair η ι) γ,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hι⟩, hγ⟩, rfl, h⟩⟩
  have hgInj : IsInjection κ (zfSucc η) g := by
    refine ⟨⟨ZFSet.sep_subset, fun γ hγ => ?_⟩, fun γ₁ hγ₁ γ₂ hγ₂ ξ hξ h1 h2 => ?_⟩
    · obtain ⟨ξ, hemem, huniq⟩ := heInj.1.2 (ZFSet.pair (ZFSet.pair η ι) γ)
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hι⟩, hγ⟩)
      have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hemem)).2
      have hApp : apply π ξ = ZFSet.pair η ι :=
        apply_eq_of_mem (isFunction_of_isFunc hπFunc)
          (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, ZFSet.pair_mem_prod.mpr ⟨hη, hι⟩⟩,
            ξ, hξκ, ZFSet.pair η ι, ZFSet.pair_mem_prod.mpr ⟨hη, hι⟩, rfl,
            Or.inl ⟨γ, hγ, hemem⟩⟩)
      have hξIn : ξ ∈ zfSucc η := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hκCard.1.mem hη) (hκCard.1.mem hξκ) with
          hlt | rfl | hgt
        · exact (hNone ξ hξκ hlt hApp).elim
        · exact mem_zfSucc_self η
        · exact mem_zfSucc.mpr (Or.inr hgt)
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hξIn⟩,
        γ, hγ, ξ, hξIn, rfl, hemem⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, _, hp', hemem'⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact huniq ξ' hemem'
    · obtain ⟨_, _, _, _, _, hp1, h1'⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, h2'⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact (ZFSet.pair_inj.mp (heInj.2 _
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hι⟩, hγ₁⟩)
        _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hι⟩, hγ₂⟩)
        ξ (hκCard.1.isTransitive _ hsηκ hξ) h1' h2')).2
  exact hκCard.2 (zfSucc η) hsηκ ⟨g, hgM, hgInj⟩

/-- A uniform function `E ∈ M` assigning to every condition `p = (α, t) ∈ P` a surjection
`apply E p : κ ↠ t` (as a member of `funsIn M κ (binSeqsLtIn M κ⁺)`). -/
private lemma exists_cond_tree_enum {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ) :
    let poset := higherSouslinPoset M hκM hκCard hWκ
    let Bin := binSeqsLtIn M (cardSuccIn M κ)
    ∃ E ∈ M, ZFSet.IsFunc poset.P (TransitiveModel.funsIn M κ Bin) E ∧
      ∀ p ∈ poset.P, ∀ α t, p = ZFSet.pair α t → ran (apply E p) = t := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let poset := higherSouslinPoset M hκM hκCard hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  let Bin := binSeqsLtIn M κp
  have hBinM : Bin ∈ M := binSeqsLtIn_mem hκpM
  let FκB := TransitiveModel.funsIn M κ Bin
  have hFκBM : FκB ∈ M := TransitiveModel.funsIn_mem hκM hBinM
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hFκBM
  have hMatchDef : Definable2 M (fun p f =>
      ∃ α ∈ κp, ∃ t ∈ TransitiveModel.powersetIn M Bin, p = ZFSet.pair α t ∧
        (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
        (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t)) :=
    (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT (TransitiveModel.powersetIn_mem hBinM)
      ((Delta0Pred.isPair hT hNe 1 0 2).and
        ((Delta0Pred.ball hT 0
          (Delta0Pred.bex_const hT hκM (Delta0Pred.pair_mem hT hNe 0 1 5))).and
         (Delta0Pred.ball_const hT hκM (Delta0Pred.ball_const hT hBinM
           ((Delta0Pred.pair_mem hT hNe 1 0 5).imp
             (Delta0Pred.mem hNe 0 2)))))))).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hMatchIff : ∀ p ∈ poset.P, ∀ f ∈ FκB,
      (∃ α ∈ κp, ∃ t ∈ TransitiveModel.powersetIn M Bin, p = ZFSet.pair α t ∧
        (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
        (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t)) ↔
      (∃ α t, p = ZFSet.pair α t ∧ ran f = t) := by
    intro p hp f hf
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hκM hBinM).mp hf
    constructor
    · rintro ⟨α, _, t, _, rfl, h1, h2⟩
      refine ⟨α, t, rfl, ?_⟩
      ext u; rw [mem_ran]
      exact ⟨fun ⟨ξ, hξu⟩ => h2 ξ (ZFSet.pair_mem_prod.mp (hfFunc.1 hξu)).1 u
        (ZFSet.pair_mem_prod.mp (hfFunc.1 hξu)).2 hξu,
        fun hu => let ⟨ξ, _, hξu⟩ := h1 u hu; ⟨ξ, hξu⟩⟩
    · rintro ⟨α, t, rfl, hRan⟩
      obtain ⟨_, _, hpEq, hC⟩ := (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      have htIn : t ∈ TransitiveModel.powersetIn M Bin :=
        (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hC.2.1, hC.2.2.1⟩
      refine ⟨α, hC.1, t, htIn, rfl, fun u hu => ?_, fun ξ _ u _ hξu => hRan ▸ mem_ran.mpr ⟨ξ, hξu⟩⟩
      obtain ⟨ξ, hξu⟩ := mem_ran.mp (hRan.symm ▸ hu)
      exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hfFunc.1 hξu)).1, hξu⟩
  have hHasSurj : ∀ p ∈ poset.P, ∃ f ∈ FκB, ∃ α t, p = ZFSet.pair α t ∧ ran f = t := by
    intro p hp
    obtain ⟨α, t, rfl, hC⟩ := (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp hp
    obtain ⟨e, heM, heInj⟩ := hC.2.2.2.2.1
    have htM : t ∈ M := hC.2.1
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    let f := ZFSet.sep (fun z => ∃ ξ ∈ κ, ∃ u ∈ t, z = ZFSet.pair ξ u ∧
        (ZFSet.pair u ξ ∈ e ∨ (u = ∅ ∧ ∀ u' ∈ t, ZFSet.pair u' ξ ∉ e))) (ZFSet.prod κ t)
    have hfM : f ∈ M := by
      have hD : Definable1 M (fun z => ∃ ξ ∈ κ, ∃ u ∈ t, z = ZFSet.pair ξ u ∧
          (ZFSet.pair u ξ ∈ e ∨ (u = ∅ ∧ ∀ u' ∈ t, ZFSet.pair u' ξ ∉ e))) :=
        (Delta0Pred.bex_const hT hκM (Delta0Pred.bex_const hT htM
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            ((Delta0Pred.pair_mem_const hT hNe heM 0 1).or
             (((Delta0Pred.eq hNe 1 0).spec h0M).and
               (Delta0Pred.ball_const hT htM
                 (Delta0Pred.pair_mem_const hT hNe heM 0 2).not)))))).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hκM htM)
    have hfFunc : ZFSet.IsFunc κ Bin f := by
      refine ⟨fun z hz => by
        obtain ⟨ξ, hξ, u, hu, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, hC.2.2.1 hu⟩, fun ξ hξ => ?_⟩
      by_cases hex : ∃ u ∈ t, ZFSet.pair u ξ ∈ e
      · obtain ⟨u, hut, hue⟩ := hex
        refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hut⟩,
          ξ, hξ, u, hut, rfl, Or.inl hue⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, hu't, hp', hc⟩ := ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with hu'e | ⟨_, hno⟩
        · exact heInj.2 u' hu't u hut ξ hξ hu'e hue
        · exact (hno u hut hue).elim
      · push Not at hex
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hC.2.2.2.2.2.1⟩,
          ξ, hξ, ∅, hC.2.2.2.2.2.1, rfl, Or.inr ⟨rfl, hex⟩⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, hu't, hp', hc⟩ := ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with hu'e | ⟨rfl, _⟩
        · exact (hex u' hu't hu'e).elim
        · rfl
    refine ⟨f, (TransitiveModel.mem_funsIn hκM hBinM).mpr ⟨hfM, hfFunc⟩, α, t, rfl, ?_⟩
    ext u; rw [mem_ran]
    constructor
    · rintro ⟨ξ, hξu⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hξu)).2
    · intro hut
      obtain ⟨ξ, huξ, _⟩ := heInj.1.2 u hut
      have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 huξ)).2
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hut⟩,
        ξ, hξκ, u, hut, rfl, Or.inl huξ⟩⟩
  let E := ZFSet.sep (fun z => ∃ p ∈ poset.P, ∃ f ∈ FκB, z = ZFSet.pair p f ∧
      ∃ ι ∈ θ, ZFSet.pair ι f ∈ W ∧ (∃ α t, p = ZFSet.pair α t ∧ ran f = t) ∧
        ∀ ι' ∈ ι, ∀ f' ∈ FκB, ZFSet.pair ι' f' ∈ W →
          ¬ (∃ α t, p = ZFSet.pair α t ∧ ran f' = t)) (ZFSet.prod poset.P FκB)
  have hEM : E ∈ M := by
    have hD1 : Definable1 M (fun z => ∃ p ∈ poset.P, ∃ f ∈ FκB, z = ZFSet.pair p f ∧
        ∃ ι ∈ θ, ZFSet.pair ι f ∈ W ∧
          (∃ α ∈ κp, ∃ t ∈ TransitiveModel.powersetIn M Bin, p = ZFSet.pair α t ∧
            (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
            (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t)) ∧
          ∀ ι' ∈ ι, ∀ f' ∈ FκB, ZFSet.pair ι' f' ∈ W →
            ¬ (∃ α ∈ κp, ∃ t ∈ TransitiveModel.powersetIn M Bin, p = ZFSet.pair α t ∧
              (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f') ∧
              (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f' → u ∈ t))) :=
      (DefinablePred.bex_const hT poset.P_mem (DefinablePred.bex_const hT hFκBM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hT hθM
            ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).toDefinable.and
              ((hMatchDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
                (DefinablePred.ball hT 0 (DefinablePred.ball_const hT hFκBM
                  ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.imp
                    (hMatchDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun z _ => ?_)
      (TransitiveModel.prod_mem poset.P_mem hFκBM)
    refine exists_congr fun p => and_congr_right fun hp =>
      exists_congr fun f => and_congr_right fun hf => and_congr_right fun _ =>
        exists_congr fun ι => and_congr_right fun _ => and_congr_right fun _ =>
          and_congr (hMatchIff p hp f hf) ?_
    exact forall_congr' fun ι' => imp_congr_right fun _ =>
      forall_congr' fun f' => imp_congr_right fun hf' => imp_congr_right fun _ =>
        not_congr (hMatchIff p hp f' hf')
  have hEFunc : ZFSet.IsFunc poset.P FκB E := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    obtain ⟨f₀, hf₀, hM₀⟩ := hHasSurj p hp
    obtain ⟨ι₀, hι₀θ, hι₀f₀⟩ := hWSurj f₀ hf₀
    let S : Set ZFSet.{u} := {ι | ι ∈ θ ∧ ∃ f ∈ FκB, ZFSet.pair ι f ∈ W ∧
      ∃ α t, p = ZFSet.pair α t ∧ ran f = t}
    have hSne : S.Nonempty := ⟨ι₀, hι₀θ, f₀, hf₀, hι₀f₀, hM₀⟩
    let ι := ZFSet.mem_wf.min S hSne
    obtain ⟨hιθ, f, hfF, hιf, hMf⟩ := ZFSet.mem_wf.min_mem S hSne
    have hMin : ∀ ι' ∈ ι, ∀ f' ∈ FκB, ZFSet.pair ι' f' ∈ W →
        ¬ (∃ α t, p = ZFSet.pair α t ∧ ran f' = t) := fun ι' hι' f' hf' hW' hM' =>
      ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hιθ hι', f', hf', hW', hM'⟩ hι'
    refine ⟨f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hfF⟩,
      p, hp, f, hfF, rfl, ι, hιθ, hιf, hMf, hMin⟩, fun f' hf' => ?_⟩
    obtain ⟨_, _, _, _, hf'F, hp', ι', hι'θ, hι'f', hMf', hMin'⟩ := ZFSet.mem_sep.mp hf'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hιEq : ι' = ι := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι'θ) (hθOrd.mem hιθ) with hlt | heq | hgt
      · exact (hMin ι' hlt f' hf'F hι'f' hMf').elim
      · exact heq
      · exact (hMin' ι hgt f hfF hιf hMf).elim
    exact (isFunction_of_isFunc hWFunc).2 ι f' f (hιEq ▸ hι'f') hιf
  refine ⟨E, hEM, hEFunc, fun p hp α t hpEq => ?_⟩
  have hMem : ZFSet.pair p (apply E p) ∈ E :=
    pair_apply_mem (isFunction_of_isFunc hEFunc) ((dom_eq_of_isFunc hEFunc).symm ▸ hp)
  obtain ⟨_, _, _, _, _, hp', _, _, _, ⟨α', t', hpEq', hRan⟩, _⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hpEq')
  exact hRan

/-- Extract `p₀ ∈ G` forcing that `val G' τ` is a maximal antichain in `genericHigherTree`. -/
private lemma exists_p0_forces_max_antichain (M : CTM.{u})
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκCard hWκ) G)
    {τ : ZFSet.{u}} (hτM : τ ∈ M.carrier)
    (hτName : IsName (higherSouslinPoset M.carrier hκM hκCard hWκ).P τ)
    (hMax : val G τ ⊆ genericHigherTree hκM hκCard hWκ G ∧
      (∀ u ∈ genericHigherTree hκM hκCard hWκ G, ∃ a ∈ val G τ, u ⊆ a ∨ a ⊆ u)) :
    let poset := higherSouslinPoset M.carrier hκM hκCard hWκ
    ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      val G' τ ⊆ genericHigherTree hκM hκCard hWκ G' ∧
      (∀ u ∈ genericHigherTree hκM hκCard hWκ G', ∃ a ∈ val G' τ, u ⊆ a ∨ a ⊆ u) := by
  let poset := higherSouslinPoset M.carrier hκM hκCard hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  let Bin := binSeqsLtIn M.carrier κp
  have hBinM : Bin ∈ M.carrier := binSeqsLtIn_mem hκpM
  let PowBin := TransitiveModel.powersetIn M.carrier Bin
  have hPowBinM : PowBin ∈ M.carrier := TransitiveModel.powersetIn_mem hBinM
  -- Free variables: 0 = κp, 1 = PowBin, 2 = Bin, 3 = GSet, 4 = τ.
  -- `inTreeF u` (when `u` is bound at index 0, shifting 0..4 to 1..5):
  let inTreeF : ZFFormula :=
    ZFFormula.and (.mem 0 3)
      (bex 4 (bex 2 (bex 4 (ZFFormula.and (isPair 1 0 2) (.mem 3 0)))))
  let φ : ZFFormula :=
    ZFFormula.and
      (ball 4 inTreeF)
      (ball 2 (inTreeF.imp (bex 5 (ZFFormula.or (subset 1 0) (subset 0 1)))))
  have hReal : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric poset G'),
      let N := (M.extend poset hG').carrier
      have : TransitiveModel N := (M.extend poset hG').model
      let ρ : ℕ → ZFSet.{u} := fun
        | 0 => κp | 1 => PowBin | 2 => Bin | 3 => genericSet poset G' | 4 => val G' τ | _ => ∅
      Realize N φ ρ ↔
        val G' τ ⊆ genericHigherTree hκM hκCard hWκ G' ∧
        ∀ u ∈ genericHigherTree hκM hκCard hWκ G', ∃ a ∈ val G' τ, u ⊆ a ∨ a ⊆ u := by
    intro G' hG'
    let N := (M.extend poset hG').carrier
    have : TransitiveModel N := (M.extend poset hG').model
    have hTN := TransitiveModel.trans (M := N)
    have hSub' : M.carrier ⊆ N := subset_genericExtension poset hG'.one_mem
    have hGSetN : genericSet poset G' ∈ N := genericSet_mem_genericExtension poset hG'.toIsFilter
    have hτN : val G' τ ∈ N := ⟨τ, hτM, hτName, rfl⟩
    let ρ : ℕ → ZFSet.{u} := fun
      | 0 => κp | 1 => PowBin | 2 => Bin | 3 => genericSet poset G' | 4 => val G' τ | _ => ∅
    have hInTree : ∀ u ∈ N, Realize N inTreeF (envCons u ρ) ↔
        u ∈ genericHigherTree hκM hκCard hWκ G' := by
      intro u huN
      dsimp only [inTreeF]
      rw [realize_and, realize_mem, realize_bex_of_transitive hTN (by simpa [ρ] using hGSetN)]
      simp only [envCons_zero, envCons_succ, ρ, genericHigherTree, ZFSet.mem_sep]
      refine and_congr_right fun _ => exists_congr fun p => and_congr_right fun hp => ?_
      rw [realize_bex_of_transitive hTN (by simpa [ρ] using hSub' hκpM)]
      refine exists_congr fun α => and_congr_right fun hα => ?_
      rw [realize_bex_of_transitive hTN (by simpa [ρ] using hSub' hPowBinM)]
      refine exists_congr fun t => and_congr_right fun ht => ?_
      rw [realize_and, realize_isPair hTN (by simpa [ρ] using hTN hGSetN hp), realize_mem]
      simp only [envCons_zero, envCons_succ]
    dsimp only [φ]
    rw [realize_and, realize_ball_of_transitive hTN (by simpa [ρ] using hτN),
      realize_ball_of_transitive hTN (by simpa [ρ] using hSub' hBinM)]
    refine and_congr ?_ ?_
    · refine forall_congr' fun a => imp_congr_right fun ha =>
        hInTree a (hTN hτN ha)
    · constructor
      · intro h u hu
        have huBin : u ∈ Bin := ZFSet.sep_subset hu
        have huN : u ∈ N := hTN (hSub' hBinM) huBin
        have hImp := h u huBin
        rw [realize_imp, hInTree u huN,
          realize_bex_of_transitive hTN (by simpa [ρ] using hτN)] at hImp
        obtain ⟨a, ha, hOr⟩ := hImp hu
        rw [realize_or, realize_subset hTN (by simpa using huN),
          realize_subset hTN (by simpa using hTN hτN ha)] at hOr
        exact ⟨a, ha, by simpa using hOr⟩
      · intro h u huBin
        have huN : u ∈ N := hTN (hSub' hBinM) huBin
        rw [realize_imp, hInTree u huN,
          realize_bex_of_transitive hTN (by simpa [ρ] using hτN)]
        intro hu
        obtain ⟨a, ha, hOr⟩ := h u hu
        refine ⟨a, ha, ?_⟩
        rw [realize_or, realize_subset hTN (by simpa using huN),
          realize_subset hTN (by simpa using hTN hτN ha)]
        simpa using hOr
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => check poset.one κp | 1 => check poset.one PowBin | 2 => check poset.one Bin
    | 3 => gDot poset.P poset.one | 4 => τ | _ => ∅
  have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _ | _ | _ | _ <;>
      first | exact check_mem poset.one_mem hκpM | exact check_mem poset.one_mem hPowBinM
            | exact check_mem poset.one_mem hBinM | exact gDot_mem poset
            | exact hτM | exact TransitiveModel.empty_mem M.carrier
  have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
    rcases i with _ | _ | _ | _ | _ | _ <;>
      first | exact isName_check poset.one_mem_P _ | exact isName_gDot poset.one_mem_P
            | exact hτName | exact isName_empty poset.P
  have hValEq : ∀ {G' : Set ZFSet.{u}} (hG' : IsGeneric poset G'),
      val G' ∘ σ = (fun
        | 0 => κp | 1 => PowBin | 2 => Bin
        | 3 => genericSet poset G' | 4 => val G' τ | _ => ∅) := by
    intro G' hG'; funext i
    rcases i with _ | _ | _ | _ | _ | _ <;>
      simp [σ, val_check hG'.one_mem, val_gDot hG'.toIsFilter, val_empty]
  have hEval : Realize MG φ (val G ∘ σ) := by
    rw [hValEq hG]; exact (hReal hG).mpr hMax
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
  refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
  have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
    (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
  rw [hValEq hG'] at hEval'
  exact (hReal hG').mp hEval'

/-- Auxiliary helper for `higherSouslinPoset_dseal_dense`: given `r ≤ p₀` where `p₀` forces `τ` to
be a maximal antichain in the generic tree, construct a strictly increasing `κ`-chain `c` below `r`
such that every node `u` in `chainTree M κ c` has a cofinal branch `b` sealed by some `c(ξ) ⊩ a ∈ τ`
with `a ⊆ b`. -/
private lemma higherSouslinPoset_seal_chain (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {τ p₀ r : ZFSet.{u}} (hτM : τ ∈ M.carrier)
    (hτName : IsName (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P τ)
    (hp₀P : p₀ ∈ (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P)
    (hp₀Spec : ∀ {G' : Set ZFSet.{u}},
      IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) G' → p₀ ∈ G' →
      val G' τ ⊆ genericHigherTree hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) G' ∧
      ∀ u ∈ genericHigherTree hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) G',
        ∃ a ∈ val G' τ, u ⊆ a ∨ a ⊆ u)
    (hrP : r ∈ (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P)
    (hrp₀ : (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).Le r p₀)
    (hFM : Definable2 M.carrier (fun q a =>
      ForcesMem (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) q
        (check (higherSouslinPoset M.carrier hκM hκReg.1
          (hκReg.1.1.isTransitive _ hWκLt)).one a) τ)) :
    let hWκ := hκReg.1.1.isTransitive _ hWκLt
    let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
    ∃ c, IsDecreasingChain hκM hκReg.1 hWκ κ c ∧
      (∀ ξ ∈ κ, poset.Le (apply c ξ) r) ∧
      (∀ ξ ∈ κ, ∀ α1 t1 α2 t2, apply c ξ = ZFSet.pair α1 t1 →
        apply c (zfSucc ξ) = ZFSet.pair α2 t2 → α1 ∈ α2) ∧
      ∀ u ∈ chainTree M.carrier κ c,
        ∃ b ∈ cofinalBranchesIn M.carrier κ (chainHeight M.carrier κ c)
            (chainTree M.carrier κ c),
          u ⊆ b ∧ ∃ ξ ∈ κ, ∃ a ∈ chainTree M.carrier κ c, a ⊆ b ∧
            ForcesMem poset (apply c ξ) (check poset.one a) τ := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  obtain ⟨π, hπM, hπFunc, hπHit⟩ := exists_bookkeeping_kappa hκM hκReg.1 hWκ
  obtain ⟨E, hEM, hEFunc, hESpec⟩ := exists_cond_tree_enum hκM hκReg.1 hWκ
  let Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ c q =>
    ∀ η ∈ ξ, ∀ ι ∈ κ, ZFSet.pair ξ (ZFSet.pair η ι) ∈ π →
      ∀ pη ∈ poset.P, ZFSet.pair η pη ∈ c →
      ∀ eη ∈ TransitiveModel.funsIn M.carrier κ (binSeqsLtIn M.carrier κp),
        ZFSet.pair pη eη ∈ E →
      ∀ u ∈ binSeqsLtIn M.carrier κp, ZFSet.pair ι u ∈ eη →
        ∃ αq ∈ κp, ∃ tq ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
          q = ZFSet.pair αq tq ∧ ∃ a ∈ tq, (u ⊆ a ∨ a ⊆ u) ∧
            ForcesMem poset q (check poset.one a) τ
  have hGoodDef : Definable3 M.carrier Good := by
    have hFκBM := TransitiveModel.funsIn_mem hκM hBinM
    have hSub : Delta0Pred M.carrier (fun ρ => ρ 0 ⊆ ρ 1) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 2)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
    have hPiPair : Delta0Pred M.carrier
        (fun ρ => ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)) ∈ π) :=
      (Delta0Pred.bex_const hT (TransitiveModel.prod_mem hκM hκM)
        ((Delta0Pred.isPair hT hNe 2 1 0).and
          (Delta0Pred.pair_mem_const hT hNe hπM 3 0))).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨pr, _, hpr, hm⟩ => hpr ▸ hm, fun h =>
          ⟨ZFSet.pair (ρ 1) (ρ 0), (ZFSet.pair_mem_prod.mp (hπFunc.1 h)).2, rfl, h⟩⟩
    exact (DefinablePred.ball hT 0 (DefinablePred.ball_const hT hκM
      (hPiPair.toDefinable.imp
        (DefinablePred.ball_const hT poset.P_mem
          ((Delta0Pred.pair_mem hT hNe 2 0 4).toDefinable.imp
            (DefinablePred.ball_const hT hFκBM
              ((Delta0Pred.pair_mem_const hT hNe hEM 1 0).toDefinable.imp
                (DefinablePred.ball_const hT hBinM
                  ((Delta0Pred.pair_mem hT hNe 3 0 1).toDefinable.imp
                    (DefinablePred.bex_const hT hκpM (DefinablePred.bex_const hT hPowBinM
                      ((Delta0Pred.isPair hT hNe 1 0 9).toDefinable.and
                        (DefinablePred.bex hT 0
                          (((hSub.reindex (fun | 0 => 3 | 1 => 0 | n => n)).or
                            (hSub.reindex
                              (fun | 0 => 0 | 1 => 3 | n => n))).toDefinable.and
                            (hFM.reindex
                              (fun | 0 => 10 | 1 => 0 | n => n)))))))))))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, Good, poset]
  have hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M.carrier, IsDecreasingChain hκM hκReg.1 hWκ ξ c →
      (∀ η ∈ ξ, poset.Le (apply c η) r) → ∀ p ∈ poset.P, poset.Le p r →
      (∀ η ∈ ξ, poset.Le p (apply c η)) → ∃ q ∈ poset.P, poset.Le q p ∧ Good ξ c q := by
    intro ξ hξ c _ hcDec _ p hpP hpr hpLe
    have hπVal : apply π ξ ∈ ZFSet.prod κ κ := apply_mem_codomain hπFunc hξ
    obtain ⟨η, hηκ, ι, hικ, hπEq⟩ := ZFSet.mem_prod.mp hπVal
    by_cases hηξ : η ∈ ξ
    · have hpηP : apply c η ∈ poset.P := apply_mem_codomain hcDec.2.1 hηξ
      obtain ⟨αη, tη, hEqη, _⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hpηP
      have hEηIn : apply E (apply c η) ∈
          TransitiveModel.funsIn M.carrier κ (binSeqsLtIn M.carrier κp) :=
        apply_mem_codomain hEFunc hpηP
      obtain ⟨_, hEηFunc⟩ := (TransitiveModel.mem_funsIn hκM hBinM).mp hEηIn
      let u := apply (apply E (apply c η)) ι
      have huRan : u ∈ ran (apply E (apply c η)) :=
        mem_ran.mpr ⟨ι, pair_apply_mem (isFunction_of_isFunc hEηFunc)
          ((dom_eq_of_isFunc hEηFunc).symm ▸ hικ)⟩
      have hutη : u ∈ tη := hESpec (apply c η) hpηP αη tη hEqη ▸ huRan
      obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hpP
      have hp₀G' : p₀ ∈ G' := hG'.upward hpG' hp₀P (poset.le_trans hpr hrp₀)
      have hpηG' : apply c η ∈ G' := hG'.upward hpG' hpηP (hpLe η hηξ)
      have huGen : u ∈ genericHigherTree hκM hκReg.1 hWκ G' :=
        (mem_genericHigherTree_iff hκM hκReg.1 hWκ hG'.toIsFilter).mpr
          ⟨αη, tη, hEqη ▸ hpηG', hutη⟩
      obtain ⟨a, haτ, hcomp⟩ := (hp₀Spec hG' hp₀G').2 u huGen
      have haGen : a ∈ genericHigherTree hκM hκReg.1 hWκ G' := (hp₀Spec hG' hp₀G').1 haτ
      obtain ⟨α1, t1, hp1G', hat1⟩ :=
        (mem_genericHigherTree_iff hκM hκReg.1 hWκ hG'.toIsFilter).mp haGen
      have haM : a ∈ M.carrier := hT hBinM (ZFSet.sep_subset haGen)
      have haVal : val G' (check poset.one a) ∈ val G' τ := by
        rw [val_check hG'.one_mem]; exact haτ
      obtain ⟨q₂, hq₂G', hq₂F⟩ := (truth_mem hG' (check_mem poset.one_mem haM) hτM
        (isName_check poset.one_mem_P _) hτName).mp haVal
      obtain ⟨q₁, hq₁G', hq₁p, hq₁p1⟩ := hG'.directed hpG' hp1G'
      obtain ⟨q, hqG', hqq₁, hqq₂⟩ := hG'.directed hq₁G' hq₂G'
      have hqP : q ∈ poset.P := hG'.subset hqG'
      obtain ⟨αq, tq, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hqP
      have hLe1 : poset.Le (ZFSet.pair αq tq) (ZFSet.pair α1 t1) :=
        poset.le_trans hqq₁ hq₁p1
      rw [le_higherSouslinPoset_iff] at hLe1
      have hatq : a ∈ tq := hLe1.2.2.2.1 hat1
      have htqIn : tq ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp) :=
        (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCq.2.1, hCq.2.2.1⟩
      refine ⟨ZFSet.pair αq tq, hqP, poset.le_trans hqq₁ hq₁p,
        fun η' hη' ι' hι' hπ' pη' _ hη'c eη' _ hpη'E u' _ hι'u' => ?_⟩
      have hπEq' : ZFSet.pair η' ι' = ZFSet.pair η ι :=
        ((apply_eq_of_mem (isFunction_of_isFunc hπFunc) hπ').symm).trans hπEq
      obtain ⟨hηEq, hιEq⟩ := ZFSet.pair_inj.mp hπEq'
      subst hηEq; subst hιEq
      have hpηEq : pη' = apply c η' :=
        (apply_eq_of_mem (isFunction_of_isFunc hcDec.2.1) hη'c).symm
      have heηEq : eη' = apply E (apply c η') :=
        (apply_eq_of_mem (isFunction_of_isFunc hEFunc) (hpηEq ▸ hpη'E)).symm
      have hu'Eq : u' = u :=
        (apply_eq_of_mem (isFunction_of_isFunc hEηFunc) (heηEq ▸ hι'u')).symm
      exact ⟨αq, hCq.1, tq, htqIn, rfl, a, hatq, hu'Eq.symm ▸ hcomp, hq₂F.mono hqq₂⟩
    · refine ⟨p, hpP, poset.le_refl p hpP, fun η' hη' ι' _ hπ' => ?_⟩
      have hπEq' : ZFSet.pair η' ι' = ZFSet.pair η ι :=
        ((apply_eq_of_mem (isFunction_of_isFunc hπFunc) hπ').symm).trans hπEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hπEq'
      exact (hηξ hη').elim
  obtain ⟨c, hcDec, hcLeR, hcStrict, hcGood⟩ :=
    exists_strict_kappa_chain hGCH hκM hκReg hWκLt hrP hGoodDef hGoodEx
  have ⟨_, _, hBasic⟩ :=
    chain_basic_props hκM hκReg.1 hWκ hκM hκReg.1.1 (fun _ h => h) hcDec
  have hκLim : IsLimitOrd κ :=
    ⟨hκReg.1.1, fun h0 => ZFSet.notMem_empty _ (h0 ▸ hWκ (zfNat_mem_omega 0)),
      fun ξ hξ => zfSucc_mem_of_isCard hκM hκReg.1 hWκ hξ⟩
  obtain ⟨hCof, _⟩ :=
    not_hasSmallCofinalityIn_of_strict_kappa_chain hκM hκReg hWκ hcDec hcStrict
  refine ⟨c, hcDec, hcLeR, hcStrict, fun u huT => ?_⟩
  obtain ⟨_, pη, hpηRan, αη, _, tη, _, rfl, hutη⟩ := ZFSet.mem_sep.mp huT
  obtain ⟨η, hηp⟩ := mem_ran.mp hpηRan
  have hηκ : η ∈ κ := (ZFSet.pair_mem_prod.mp (hcDec.2.1.1 hηp)).1
  have hEqη : apply c η = ZFSet.pair αη tη :=
    apply_eq_of_mem (isFunction_of_isFunc hcDec.2.1) hηp
  have hpηP : apply c η ∈ poset.P := apply_mem_codomain hcDec.2.1 hηκ
  have hEηIn := apply_mem_codomain hEFunc hpηP
  obtain ⟨_, hEηFunc⟩ := (TransitiveModel.mem_funsIn hκM hBinM).mp hEηIn
  have huRan : u ∈ ran (apply E (apply c η)) := hESpec _ hpηP αη tη hEqη ▸ hutη
  obtain ⟨ι, hιu⟩ := mem_ran.mp huRan
  have hικ : ι ∈ κ := (ZFSet.pair_mem_prod.mp (hEηFunc.1 hιu)).1
  obtain ⟨ξ, hξκ, hηξ, hπξ⟩ := hπHit η hηκ ι hικ
  have hπPair : ZFSet.pair ξ (ZFSet.pair η ι) ∈ π :=
    hπξ ▸ pair_apply_mem (isFunction_of_isFunc hπFunc)
      ((dom_eq_of_isFunc hπFunc).symm ▸ hξκ)
  have hηRes : ZFSet.pair η (apply c η) ∈ restrict c ξ :=
    pair_mem_restrict.mpr ⟨hEqη.symm ▸ hηp, hηξ⟩
  have hpηE : ZFSet.pair (apply c η) (apply E (apply c η)) ∈ E :=
    pair_apply_mem (isFunction_of_isFunc hEFunc) ((dom_eq_of_isFunc hEFunc).symm ▸ hpηP)
  obtain ⟨αξ, _, tξ, _, hEqξ, a, hatξ, hcomp, hForce⟩ :=
    hcGood ξ hξκ η hηξ ι hικ hπPair (apply c η) hpηP hηRes (apply E (apply c η)) hEηIn hpηE
      u (ZFSet.sep_subset huT) hιu
  have haT : a ∈ chainTree M.carrier κ c := (hBasic ξ hξκ αξ tξ hEqξ).2.1 hatξ
  have hBase : ∃ w ∈ chainTree M.carrier κ c, u ⊆ w ∧ a ⊆ w := by
    rcases hcomp with hua | hau
    · exact ⟨a, haT, hua, fun _ h => h⟩
    · exact ⟨u, huT, fun _ h => h, hau⟩
  obtain ⟨w, hwT, huw, haw⟩ := hBase
  obtain ⟨b, hbBall, hwb⟩ :=
    exists_cofinal_branch_extending hκM hκReg.1 hWκ hκM hκLim (fun _ h => h) hcDec hCof hwT
  exact ⟨b, hbBall, fun z hz => hwb (huw hz), ξ, hξκ, a, haT,
    fun z hz => hwb (haw hz), hForce⟩

/-- Auxiliary helper for `higherSouslinPoset_generic_isSouslin`: density of the sealing set for a
name `τ` forced by `p₀` to be a maximal antichain in the generic tree. -/
private lemma higherSouslinPoset_dseal_dense (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {τ p₀ : ZFSet.{u}} (hτM : τ ∈ M.carrier)
    (hτName : IsName (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P τ)
    (hp₀P : p₀ ∈ (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P)
    (hp₀Spec : ∀ {G' : Set ZFSet.{u}},
      IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) G' → p₀ ∈ G' →
      val G' τ ⊆ genericHigherTree hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) G' ∧
      ∀ u ∈ genericHigherTree hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) G',
        ∃ a ∈ val G' τ, u ⊆ a ∨ a ⊆ u)
    (hFM : Definable2 M.carrier (fun q a =>
      ForcesMem (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) q
        (check (higherSouslinPoset M.carrier hκM hκReg.1
          (hκReg.1.1.isTransitive _ hWκLt)).one a) τ)) :
    let hWκ := hκReg.1.1.isTransitive _ hWκLt
    let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
    let κp := cardSuccIn M.carrier κ
    poset.IsDense (ZFSet.sep (fun q =>
      (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
      (poset.Le q p₀ ∧ ∃ α ∈ κp,
        ∃ t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
          q = ZFSet.pair α t ∧
          ∀ b ∈ t, dom b = α → ∃ a ∈ t, a ⊆ b ∧ ForcesMem poset q (check poset.one a) τ))
      poset.P) := by
  dsimp only
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  intro s hsP
  by_cases hCompat : ∃ r ∈ poset.P, poset.Le r s ∧ poset.Le r p₀
  · obtain ⟨r, hrP, hrs, hrp₀⟩ := hCompat
    obtain ⟨c, hcDec, hcLeR, hcStrict, hHasSealedBranch⟩ :=
      higherSouslinPoset_seal_chain M hGCH hκM hκReg hWκLt hτM hτName hp₀P hp₀Spec hrP hrp₀ hFM
    let α := chainHeight M.carrier κ c
    let T := chainTree M.carrier κ c
    have hTM : T ∈ M.carrier := chainTree_mem hκM hcDec.1
    have ⟨hακp, hTInj, _⟩ :=
      chain_basic_props hκM hκReg.1 hWκ hκM hκReg.1.1 (fun _ h => h) hcDec
    have hαM : α ∈ M.carrier := hT hκpM hακp
    obtain ⟨hCof, _⟩ :=
      not_hasSmallCofinalityIn_of_strict_kappa_chain hκM hκReg hWκ hcDec hcStrict
    let Ball := cofinalBranchesIn M.carrier κ α T
    have hBallM : Ball ∈ M.carrier := cofinalBranchesIn_mem hκM hαM hTM
    obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hBallM
    let Sealed : ZFSet.{u} → ZFSet.{u} → Prop := fun u b =>
      u ⊆ b ∧ ∃ ξ ∈ κ, ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ c ∧
        ∃ a ∈ T, a ⊆ b ∧ ForcesMem poset p (check poset.one a) τ
    have hSealedDef : Definable2 M.carrier Sealed := by
      have hSub : Delta0Pred M.carrier (fun ρ => ρ 0 ⊆ ρ 1) :=
        (Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 2)).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
      exact (hSub.toDefinable.and
        (DefinablePred.bex_const hT hκM (DefinablePred.bex_const hT poset.P_mem
          ((Delta0Pred.pair_mem_const hT hNe hcDec.1 1 0).toDefinable.and
            (DefinablePred.bex_const hT hTM
              ((hSub.reindex (fun | 0 => 0 | 1 => 4 | n => n)).toDefinable.and
                (hFM.reindex (fun | 0 => 1 | 1 => 0 | n => n)))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, Sealed, poset]
    let ch := ZFSet.sep (fun z => ∃ u ∈ T, ∃ b ∈ Ball, z = ZFSet.pair u b ∧
        ∃ ι ∈ θ, ZFSet.pair ι b ∈ W ∧ Sealed u b ∧
          ∀ ι' ∈ ι, ∀ b' ∈ Ball, ZFSet.pair ι' b' ∈ W → ¬ Sealed u b') (ZFSet.prod T Ball)
    have hchM : ch ∈ M.carrier := by
      have hD1 : Definable1 M.carrier (fun z => ∃ u ∈ T, ∃ b ∈ Ball, z = ZFSet.pair u b ∧
          ∃ ι ∈ θ, ZFSet.pair ι b ∈ W ∧ Sealed u b ∧
            ∀ ι' ∈ ι, ∀ b' ∈ Ball, ZFSet.pair ι' b' ∈ W → ¬ Sealed u b') :=
        (DefinablePred.bex_const hT hTM (DefinablePred.bex_const hT hBallM
          ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hT hθM
              ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).toDefinable.and
                ((hSealedDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
                  (DefinablePred.ball hT 0 (DefinablePred.ball_const hT hBallM
                    ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.imp
                      (hSealedDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hTM hBallM)
    have hchFunc : ZFSet.IsFunc T Ball ch := by
      refine ⟨ZFSet.sep_subset, fun u hu => ?_⟩
      obtain ⟨b₀, hb₀Ball, hub₀, ξ₀, hξ₀κ, a₀, ha₀T, ha₀b₀, hF₀⟩ := hHasSealedBranch u hu
      have hS₀ : Sealed u b₀ := ⟨hub₀, ξ₀, hξ₀κ, apply c ξ₀, apply_mem_codomain hcDec.2.1 hξ₀κ,
        pair_apply_mem (isFunction_of_isFunc hcDec.2.1)
          ((dom_eq_of_isFunc hcDec.2.1).symm ▸ hξ₀κ), a₀, ha₀T, ha₀b₀, hF₀⟩
      obtain ⟨ι₀, hι₀θ, hι₀b₀⟩ := hWSurj b₀ hb₀Ball
      let S : Set ZFSet.{u} := {ι | ι ∈ θ ∧ ∃ b ∈ Ball, ZFSet.pair ι b ∈ W ∧ Sealed u b}
      have hSne : S.Nonempty := ⟨ι₀, hι₀θ, b₀, hb₀Ball, hι₀b₀, hS₀⟩
      let ι := ZFSet.mem_wf.min S hSne
      obtain ⟨hιθ, b, hbBall, hιb, hSb⟩ := ZFSet.mem_wf.min_mem S hSne
      have hMin : ∀ ι' ∈ ι, ∀ b' ∈ Ball, ZFSet.pair ι' b' ∈ W → ¬ Sealed u b' :=
        fun ι' hι' b' hb' hW' hSb' =>
          ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hιθ hι', b', hb', hW', hSb'⟩ hι'
      refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hbBall⟩,
        u, hu, b, hbBall, rfl, ι, hιθ, hιb, hSb, hMin⟩, fun b' hb' => ?_⟩
      obtain ⟨_, _, _, _, hb'Ball, hp', ι', hι'θ, hι'b', hSb', hMin'⟩ := ZFSet.mem_sep.mp hb'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      have hιEq : ι' = ι := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι'θ) (hθOrd.mem hιθ) with
          hlt | heq | hgt
        · exact (hMin ι' hlt b' hb'Ball hι'b' hSb').elim
        · exact heq
        · exact (hMin' ι hgt b hbBall hιb hSb).elim
      exact (isFunction_of_isFunc hWFunc).2 ι b' b (hιEq ▸ hι'b') hιb
    let B := ran ch
    have hBM : B ∈ M.carrier := ran_mem hchM
    have hBSub : B ⊆ Ball := fun b hb => by
      obtain ⟨u, hub⟩ := mem_ran.mp hb
      exact (ZFSet.pair_mem_prod.mp (hchFunc.1 hub)).2
    have hBInj : HasInjectionIn M.carrier B κ := by
      have hSurj : HasSurjectionIn M.carrier T B :=
        ⟨ch, hchM, ⟨fun z hz => by
          obtain ⟨u, hu, _, _, rfl⟩ := ZFSet.mem_prod.mp (hchFunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hu, mem_ran.mpr ⟨u, hz⟩⟩, hchFunc.2⟩,
         fun b hb => let ⟨u, hub⟩ := mem_ran.mp hb
           ⟨u, (ZFSet.pair_mem_prod.mp (hchFunc.1 hub)).1, hub⟩⟩
      exact hasInjectionIn_trans hBM hTM hκM
        (hasInjectionIn_of_hasSurjectionIn hBM hTM hSurj) hTInj
    have hBNorm : ∀ u ∈ T, ∃ b ∈ B, u ⊆ b := fun u hu => by
      obtain ⟨b, hub, _⟩ := hchFunc.2 u hu
      obtain ⟨_, _, _, _, _, hp', _, _, _, hSb, _⟩ := ZFSet.mem_sep.mp hub
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact ⟨b, mem_ran.mpr ⟨u, hub⟩, hSb.1⟩
    have hRes := isHigherSouslinCond_of_kappa_branches hκM hκReg hWκ hcDec hcStrict
      hBM hBSub hBInj hBNorm
    let q := ZFSet.pair α (T ∪ B)
    have hqP : q ∈ poset.P :=
      (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨α, T ∪ B, rfl, hRes.1⟩
    have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
    have hqr : poset.Le q r := poset.le_trans (hRes.2 ∅ h0κ) (hcLeR ∅ h0κ)
    have hTBIn : T ∪ B ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp) :=
      (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hRes.1.2.1, hRes.1.2.2.1⟩
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr ⟨poset.le_trans hqr hrp₀,
      α, hRes.1.1, T ∪ B, hTBIn, rfl, fun b hb hdb => ?_⟩⟩, poset.le_trans hqr hrs⟩
    have hbB : b ∈ B := by
      rcases ZFSet.mem_union.mp hb with hbT | hbB
      · exfalso
        obtain ⟨_, p', hp'Ran, α', _, t', _, rfl, hbt'⟩ := ZFSet.mem_sep.mp hbT
        obtain ⟨ξ, hξp'⟩ := mem_ran.mp hp'Ran
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (hcDec.2.1.1 hξp')).1
        have hApp := apply_eq_of_mem (isFunction_of_isFunc hcDec.2.1) hξp'
        obtain ⟨_, _, hpEq, hCξ⟩ :=
          (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (apply_mem_codomain hcDec.2.1 hξκ)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hApp.symm.trans hpEq)
        exact ZFSet.mem_irrefl α' (hCξ.2.2.2.1 b hbt' (hdb.symm ▸ hCof ξ hξκ α' t' hApp))
      · exact hbB
    obtain ⟨u, hub⟩ := mem_ran.mp hbB
    obtain ⟨_, _, _, _, _, hp', _, _, _, ⟨_, ξ, hξκ, p, _, hξp, a, haT, hab, hFp⟩, _⟩ :=
      ZFSet.mem_sep.mp hub
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hpEq : p = apply c ξ := (apply_eq_of_mem (isFunction_of_isFunc hcDec.2.1) hξp).symm
    exact ⟨a, ZFSet.mem_union.mpr (Or.inl haT), hab, hFp.mono (hpEq.symm ▸ hRes.2 ξ hξκ)⟩
  · push Not at hCompat
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inl hCompat⟩, poset.le_refl s hsP⟩

/-- Auxiliary helper for `higherSouslinPoset_generic_isSouslin`: a generic filter `G` contains
conditions of arbitrarily large height below `κ⁺`. -/
private lemma higherSouslinPoset_generic_reach (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
    {β : ZFSet.{u}} (hβ : β ∈ cardSuccIn M.carrier κ) :
    ∃ α t, ZFSet.pair α t ∈ G ∧ IsHigherSouslinCond M.carrier κ α t ∧ β ∈ α := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M.carrier κp := isCardinalIn_cardSuccIn hκM
  have hSuccβ : zfSucc β ∈ κp :=
    zfSucc_mem_of_isCard hκpM hκpCard
      (fun z hz => hκpCard.1.isTransitive _
        (mem_cardSuccIn_of_isOrdinal hκM hκReg.1.1) (hWκ hz)) hβ
  have hβM : β ∈ M.carrier := hT hκpM hβ
  let Dβ := ZFSet.sep (fun p => ∃ α ∈ κp,
      ∃ t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
        p = ZFSet.pair α t ∧ β ∈ α) poset.P
  have hDβM : Dβ ∈ M.carrier := by
    have hD : Definable1 M.carrier (fun p => ∃ α ∈ κp,
        ∃ t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
          p = ZFSet.pair α t ∧ β ∈ α) :=
      (Delta0Pred.bex_const hT hκpM
        (Delta0Pred.bex_const hT (TransitiveModel.powersetIn_mem (binSeqsLtIn_mem hκpM))
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (((Delta0Pred.mem hNe 0 2).spec hβM).reindex
              (fun | 0 => 1 | n => n))))).toDefinable.of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD poset.P_mem
  have hDβDense : poset.IsDense Dβ := by
    intro r hrP
    obtain ⟨α, t, hqP, hqr, hSubβ⟩ :=
      higherSouslinPoset_height_dense hGCH hκM hκReg hWκLt (zfSucc β) hSuccβ r hrP
    obtain ⟨_, _, hpEq, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hqP
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    have htIn : t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr ⟨hCq.2.1, hCq.2.2.1⟩
    exact ⟨ZFSet.pair α t, ZFSet.mem_sep.mpr ⟨hqP, α, hCq.1, t, htIn, rfl,
      hSubβ (mem_zfSucc_self β)⟩, hqr⟩
  obtain ⟨p, hpG, hpDβ⟩ := hG.meets_dense Dβ hDβM hDβDense
  obtain ⟨hpP, α, _, t, _, rfl, hβα⟩ := ZFSet.mem_sep.mp hpDβ
  obtain ⟨_, _, hpEq, hC⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hpP
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
  exact ⟨α, t, hpG, hC, hβα⟩

/-- **Main Bucket B Forcing Theorem (Single Step):** For any CTM `M` satisfying `GCHIn M`, any
regular uncountable cardinal `κ ∈ M`, and any generic `G` for `higherSouslinPoset M κ`, the
generic tree `genericHigherTree M κ G` is a normal binary `κ⁺`-Souslin tree in `M[G]`. -/
theorem higherSouslinPoset_generic_isSouslin (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G) :
    IsHigherBinarySouslinTreeIn
      (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier
      κ (genericHigherTree hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) G) := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M.carrier κp := isCardinalIn_cardSuccIn hκM
  have hSuccEq : cardSuccIn MG κ = κp :=
    higherSouslinPoset_preserves_cardSuccIn M hGCH hκM hκReg hWκLt hG hκM hκReg.1.1
  let Tgen := genericHigherTree hκM hκReg.1 hWκ G
  have hTgenMG : Tgen ∈ MG := genericHigherTree_mem M hκM hκReg.1 hWκ hG
  have hMemT := fun {u} => mem_genericHigherTree_iff hκM hκReg.1 hWκ hG.toIsFilter (u := u)
  have hReach : ∀ β ∈ κp, ∃ α t, ZFSet.pair α t ∈ G ∧ IsHigherSouslinCond M.carrier κ α t ∧
      β ∈ α := fun _ hβ => higherSouslinPoset_generic_reach M hGCH hκM hκReg hWκLt hG hβ
  -- Clauses 1–5 are immediate from `hReach` and `hG.compat`!
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro u hu
    rw [hSuccEq]
    obtain ⟨_, β, hβ, huF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (ZFSet.sep_subset hu)
    exact ⟨β, hβ, huF⟩
  · have h0In : (∅ : ZFSet.{u}) ∈ Tgen :=
      hMemT.mpr ⟨∅, {∅}, hG.one_mem, ZFSet.mem_singleton.mpr rfl⟩
    exact fun h0 => ZFSet.notMem_empty ∅ (h0 ▸ h0In)
  · intro s hs α hα
    obtain ⟨αp, tp, hpG, hst⟩ := hMemT.mp hs
    obtain ⟨_, _, hpEq, hCp⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (hG.subset hpG)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    obtain ⟨_, β, _, hsF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCp.2.2.1 hst)
    have hResEq : ZFSet.sep (fun p => ∃ x ∈ α, ∃ y ∈ zfNat.{u} 2, p = ZFSet.pair x y) s =
        restrict s α := by
      ext p; rw [ZFSet.mem_sep, mem_restrict]
      refine and_congr_right fun hps => exists_congr fun x => and_congr_right fun _ => ?_
      exact ⟨fun ⟨y, _, hy⟩ => ⟨y, hy⟩, fun ⟨y, hy⟩ =>
        ⟨y, (ZFSet.pair_mem_prod.mp (hsF.1 (hy ▸ hps))).2, hy⟩⟩
    rw [hResEq]
    exact hMemT.mpr ⟨αp, tp, hpG, hCp.2.2.2.2.2.2.1 s hst α hα⟩
  · intro s hs b hb
    obtain ⟨_, α, hακp, hsF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (ZFSet.sep_subset hs)
    obtain ⟨α1, t1, hp1G, hs1⟩ := hMemT.mp hs
    obtain ⟨α2, t2, hp2G, _, hαα2⟩ := hReach α hακp
    obtain ⟨q, hqG, hqp1, hqp2⟩ := hG.directed hp1G hp2G
    obtain ⟨αq, tq, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (hG.subset hqG)
    rw [le_higherSouslinPoset_iff] at hqp1 hqp2
    have hsq : s ∈ tq := hqp1.2.2.2.1 hs1
    have hαq : dom s ∈ αq := by rw [dom_eq_of_isFunc hsF]; exact hqp2.2.2.1 hαα2
    obtain ⟨h0, h1⟩ := hCq.2.2.2.2.2.2.2.1 s hsq hαq
    rcases mem_zfSucc.mp hb with rfl | hb1
    · exact hMemT.mpr ⟨αq, tq, hqG, h1⟩
    · rcases mem_zfSucc.mp hb1 with rfl | hb0
      · exact hMemT.mpr ⟨αq, tq, hqG, h0⟩
      · exact (ZFSet.notMem_empty b hb0).elim
  · intro s hs β hβκp hdomSub
    rw [hSuccEq] at hβκp
    obtain ⟨α1, t1, hp1G, hs1⟩ := hMemT.mp hs
    obtain ⟨α2, t2, hp2G, _, hβα2⟩ := hReach β hβκp
    obtain ⟨q, hqG, hqp1, hqp2⟩ := hG.directed hp1G hp2G
    obtain ⟨αq, tq, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (hG.subset hqG)
    rw [le_higherSouslinPoset_iff] at hqp1 hqp2
    have hsq : s ∈ tq := hqp1.2.2.2.1 hs1
    obtain ⟨v, hvtq, hdv, hsv⟩ := hCq.2.2.2.2.2.2.2.2.1 s hsq
    have hβαq : β ∈ αq := hqp2.2.2.1 hβα2
    have hResMem : restrict v β ∈ tq := hCq.2.2.2.2.2.2.1 v hvtq β (hdv.symm ▸ hβαq)
    obtain ⟨_, γ, _, hvF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCq.2.2.1 hvtq)
    rw [(dom_eq_of_isFunc hvF).symm.trans hdv] at hvF
    have hResF : ZFSet.IsFunc β (zfNat.{u} 2) (restrict v β) :=
      isFunc_restrict_bin hvF ((hκpCard.1.mem hCq.1).isTransitive _ hβαq)
    obtain ⟨_, δs, _, hsF⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (hCq.2.2.1 hsq)
    have hSubRes : s ⊆ restrict v β := fun z hz => by
      obtain ⟨x, hx, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      exact pair_mem_restrict.mpr ⟨hsv hz, hdomSub (dom_eq_of_isFunc hsF ▸ hx)⟩
    exact ⟨restrict v β, hMemT.mpr ⟨αq, tq, hqG, hResMem⟩, dom_eq_of_isFunc hResF, hSubRes⟩
  · intro A hAMG hASub hAAnti
    obtain ⟨A', hA'MG, hAA', hA'Sub, hA'Anti, hA'Max⟩ :=
      exists_maximal_antichain_extending hTgenMG hAMG hASub hAAnti
    obtain ⟨τ, hτM, hτName, hvalτ⟩ := hA'MG
    obtain ⟨p₀, hp₀G, hp₀Spec⟩ :=
      exists_p0_forces_max_antichain M hκM hκReg.1 hWκ hG hτM hτName (hvalτ ▸ ⟨hA'Sub, hA'Max⟩)
    have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
    have hp₀M : p₀ ∈ M.carrier := hT poset.P_mem hp₀P
    have hBinM := binSeqsLtIn_mem hκpM
    have hPowBinM := TransitiveModel.powersetIn_mem hBinM
    have hFM : Definable2 M.carrier (fun q a => ForcesMem poset q (check poset.one a) τ) := by
      have hC := definable2_check (M := M.carrier) poset.one_mem
      have hF := definable3_forcesMem poset
      have hFτ : Definable2 M.carrier (fun q c => ForcesMem poset q c τ) :=
        ((hF.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      have hEx : Definable2 M.carrier (fun q a =>
          ∃ c ∈ M.carrier, c = check poset.one a ∧ ForcesMem poset q c τ) :=
        (DefinablePred.ex ((hC.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
          (hFτ.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine hEx.of_iff fun ρ hρ =>
        ⟨fun ⟨_, _, h1, hF⟩ => by dsimp only at h1 hF ⊢; rw [← h1]; exact hF,
         fun hF => ⟨_, check_mem poset.one_mem (hρ 1), rfl, hF⟩⟩
    let Dseal := ZFSet.sep (fun q =>
        (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
        (poset.Le q p₀ ∧ ∃ α ∈ κp,
          ∃ t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
            q = ZFSet.pair α t ∧
            ∀ b ∈ t, dom b = α → ∃ a ∈ t, a ⊆ b ∧ ForcesMem poset q (check poset.one a) τ))
      poset.P
    have hDsealM : Dseal ∈ M.carrier := by
      have hLeP0 : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) p₀) :=
        (((Delta0Pred.pair_mem_const hT hNe poset.le_mem 1 0).spec hp₀M).reindex
          (fun | 0 => 0 | n => n)).toDefinable.of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
      have hD1 : Definable1 M.carrier (fun q =>
          (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
          (poset.Le q p₀ ∧ ∃ α ∈ κp,
            ∃ t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
              q = ZFSet.pair α t ∧
              ∀ b ∈ t, dom b = α → ∃ a ∈ t, a ⊆ b ∧ ForcesMem poset q (check poset.one a) τ)) :=
        ((DefinablePred.ball_const hT poset.P_mem
          ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable.imp
            (hLeP0.reindex (fun | 0 => 0 | n => n)).not)).or
          (hLeP0.and
            (DefinablePred.bex_const hT hκpM (DefinablePred.bex_const hT hPowBinM
              ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
                (DefinablePred.ball hT 0
                  ((Delta0Pred.isDom hT hNe 0 2).toDefinable.imp
                    (DefinablePred.bex hT 1
                      ((Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 2)).toDefinable.and
                        (hFM.reindex (fun | 0 => 4 | 1 => 0 | n => n))))))))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le,
            ZFSet.subset_def, eq_comm]
      exact TransitiveModel.sep_mem_of_definable hD1 poset.P_mem
    have hDsealDense : poset.IsDense Dseal :=
      higherSouslinPoset_dseal_dense M hGCH hκM hκReg hWκLt hτM hτName hp₀P hp₀Spec hFM
    obtain ⟨q, hqG, hqD⟩ := hG.meets_dense Dseal hDsealM hDsealDense
    obtain ⟨hqP, hqCase⟩ := ZFSet.mem_sep.mp hqD
    have hqSpec : ∃ α t, q = ZFSet.pair α t ∧ IsHigherSouslinCond M.carrier κ α t ∧
        ∀ b ∈ t, dom b = α → ∃ a ∈ t, a ⊆ b ∧ ForcesMem poset q (check poset.one a) τ := by
      rcases hqCase with hIncomp | ⟨_, α, _, t, _, hqEq, hSeal⟩
      · obtain ⟨r, hrP, hrq, hrp₀⟩ := hG.compat hqG hp₀G
        exact (hIncomp r hrP hrq hrp₀).elim
      · obtain ⟨_, _, hpEq, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (hqEq ▸ hqP)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
        exact ⟨α, t, hqEq, hCq, hSeal⟩
    obtain ⟨αq, tq, hqEq, hCq, hSeal⟩ := hqSpec
    -- Prove `A' ⊆ tq`!
    have hA'SubTq : A' ⊆ tq := by
      intro c hcA'
      have hcGen : c ∈ Tgen := hA'Sub hcA'
      obtain ⟨_, β, hβκp, hcFunc⟩ := (mem_binSeqsLtIn hκpM hκpCard.1).mp (ZFSet.sep_subset hcGen)
      have hdc : dom c = β := dom_eq_of_isFunc hcFunc
      obtain ⟨α1, t1, hp1G, hct1⟩ := hMemT.mp hcGen
      obtain ⟨r, hrG, hrq, hrp1⟩ := hG.directed hqG hp1G
      obtain ⟨αr, tr, rfl, hCr⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp (hG.subset hrG)
      rw [hqEq, le_higherSouslinPoset_iff] at hrq
      rw [le_higherSouslinPoset_iff] at hrp1
      have hcr : c ∈ tr := hrp1.2.2.2.1 hct1
      rcases ZFSet.IsOrdinal.mem_trichotomous (hκpCard.1.mem hβκp) (hκpCard.1.mem hCq.1) with
        hlt | rfl | hgt
      · exact (hrq.2.2.2.2 c hcr).mpr (by rw [hdc]; exact (hκpCard.1.mem hCq.1).isTransitive _ hlt)
      · exact (hrq.2.2.2.2 c hcr).mpr (by rw [hdc])
      · let b := restrict c αq
        have hbr : b ∈ tr := hCr.2.2.2.2.2.2.1 c hcr αq (hdc.symm ▸ hgt)
        have hbFunc : ZFSet.IsFunc αq (zfNat.{u} 2) b :=
          isFunc_restrict_bin hcFunc ((hκpCard.1.mem hβκp).isTransitive _ hgt)
        have hdb : dom b = αq := dom_eq_of_isFunc hbFunc
        have hbtq : b ∈ tq := (hrq.2.2.2.2 b hbr).mpr (by rw [hdb])
        obtain ⟨a, hatq, hab, hFa⟩ := hSeal b hbtq hdb
        have haM : a ∈ M.carrier := hT hCq.2.1 hatq
        have haA' : a ∈ A' := by
          rw [← hvalτ, ← val_check hG.one_mem (x := a)]
          exact (truth_mem hG (check_mem poset.one_mem haM) hτM
            (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFa⟩
        have hac : a ⊆ c := fun z hz => restrict_subset_self (hab hz)
        have hca : c = a := by
          by_contra hne; exact hA'Anti a haA' c hcA' (fun h => hne h.symm) hac
        exact hca ▸ hatq
    obtain ⟨f, hfM, hfInj⟩ := hCq.2.2.2.2.1
    exact hasInjectionIn_trans hAMG (hSub hCq.2.1) (hSub hκM)
      (hasInjectionIn_of_subset hAMG (fun x hx => hA'SubTq (hAA' hx))) ⟨f, hSub hfM, hfInj⟩

end HigherSouslinPoset

/-!
## Part 4: Three-Step Iteration over `L` for Simultaneous `ℵ₂`, `ℵ₃`, `ℵ₄`-Souslin Trees + `GCH`

Starting from a countable transitive model `M₀` of `V = L` (which satisfies `GCH`), we perform
three successive forcing extensions:

1. `M₁ = M₀[G₃]` with `higherSouslinPoset M₀ ℵ₃^{M₀}` (adds `T₃`, preserves cardinals and `GCH`),
2. `M₂ = M₁[G₂]` with `higherSouslinPoset M₁ ℵ₂^{M₁}` (adds `T₂`, preserves cardinals, `GCH`, and
   preserves `T₃` since `|ℙ_{ℵ₂}| ≤ ℵ₃`),
3. `M₃ = M₂[G₁]` with `higherSouslinPoset M₂ ℵ₁^{M₂}` (adds `T₁`, preserves cardinals, `GCH`, and
   preserves both `T₃` and `T₂` since `|ℙ_{ℵ₁}| ≤ ℵ₂ ≤ ℵ₃`).
-/

section ThreeStepIteration

/-- **Main Bucket B Consistency Theorem (CTM level):** There exists a countable transitive model
`M` of `ZFC + GCH` containing normal binary `ℵ₂`-, `ℵ₃`-, and `ℵ₄`-Souslin trees simultaneously. -/
theorem exists_ctm_gch_higherSouslinTrees123 :
    ∃ M : CTM.{u}, GCHIn M.carrier ∧ ExistsHigherSouslinTrees123In M.carrier := by
  obtain ⟨M₀, _, hGCH₀, _, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  -- Step 1: Force `T₃` over `M₀` at `κ₃ = ℵ₃^{M₀}`.
  let κ₃ := alephNatIn M₀.carrier 3
  have hκ₃M : κ₃ ∈ M₀.carrier := alephNatIn_mem 3
  have hκ₂M : alephNatIn M₀.carrier 2 ∈ M₀.carrier := alephNatIn_mem 2
  have hκ₂Card : IsCardinalIn M₀.carrier (alephNatIn M₀.carrier 2) := isCardinalIn_alephNatIn 2
  have hWκ₂ : ZFSet.omega.{u} ⊆ alephNatIn M₀.carrier 2 := by
    have h01 : ZFSet.omega.{u} ∈ alephNatIn M₀.carrier 1 :=
      mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega
    have h12 : alephNatIn M₀.carrier 1 ∈ alephNatIn M₀.carrier 2 :=
      mem_cardSuccIn_of_isOrdinal (alephNatIn_mem 1) (isOrdinal_alephNatIn 1)
    exact (isOrdinal_alephNatIn 2).isTransitive _ ((isOrdinal_alephNatIn 2).isTransitive _ h12 h01)
  have ⟨hκ₃Reg, hWκ₃Lt⟩ := isRegularCardinalIn_cardSuccIn hκ₂M hκ₂Card hWκ₂
  let P₃ := higherSouslinPoset M₀.carrier hκ₃M hκ₃Reg.1 (hκ₃Reg.1.1.isTransitive _ hWκ₃Lt)
  obtain ⟨G₃, hG₃, _⟩ := exists_generic M₀ P₃ P₃.one_mem_P
  let M₁ := M₀.extend P₃ hG₃
  have : TransitiveModel M₁.carrier := M₁.model
  have hGCH₁ : GCHIn M₁.carrier :=
    higherSouslinPoset_preserves_gchIn M₀ hGCH₀ hκ₃M hκ₃Reg hWκ₃Lt hG₃
  have hAleph₁ : ∀ n, alephNatIn M₁.carrier n = alephNatIn M₀.carrier n :=
    higherSouslinPoset_preserves_alephNatIn M₀ hGCH₀ hκ₃M hκ₃Reg hWκ₃Lt hG₃
  let T₃ := genericHigherTree hκ₃M hκ₃Reg.1 (hκ₃Reg.1.1.isTransitive _ hWκ₃Lt) G₃
  have hT₃M₁ : T₃ ∈ M₁.carrier :=
    genericHigherTree_mem M₀ hκ₃M hκ₃Reg.1 (hκ₃Reg.1.1.isTransitive _ hWκ₃Lt) hG₃
  have hT₃_1 : IsHigherBinarySouslinTreeIn M₁.carrier (alephNatIn M₁.carrier 3) T₃ := by
    rw [hAleph₁ 3]
    exact higherSouslinPoset_generic_isSouslin M₀ hGCH₀ hκ₃M hκ₃Reg hWκ₃Lt hG₃
  -- Step 2: Force `T₂` over `M₁` at `κ₂ = ℵ₂^{M₁}`.
  let κ₂ := alephNatIn M₁.carrier 2
  have hκ₂M₁ : κ₂ ∈ M₁.carrier := alephNatIn_mem 2
  have hκ₁M₁ : alephNatIn M₁.carrier 1 ∈ M₁.carrier := alephNatIn_mem 1
  have hκ₁Card₁ : IsCardinalIn M₁.carrier (alephNatIn M₁.carrier 1) := isCardinalIn_alephNatIn 1
  have hWκ₁ : ZFSet.omega.{u} ⊆ alephNatIn M₁.carrier 1 :=
    (isOrdinal_alephNatIn 1).isTransitive _
      (mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega)
  have ⟨hκ₂Reg, hWκ₂Lt⟩ := isRegularCardinalIn_cardSuccIn hκ₁M₁ hκ₁Card₁ hWκ₁
  let P₂ := higherSouslinPoset M₁.carrier hκ₂M₁ hκ₂Reg.1 (hκ₂Reg.1.1.isTransitive _ hWκ₂Lt)
  obtain ⟨G₂, hG₂, _⟩ := exists_generic M₁ P₂ P₂.one_mem_P
  let M₂ := M₁.extend P₂ hG₂
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub₁₂ : M₁.carrier ⊆ M₂.carrier := subset_genericExtension P₂ hG₂.one_mem
  have hGCH₂ : GCHIn M₂.carrier :=
    higherSouslinPoset_preserves_gchIn M₁ hGCH₁ hκ₂M₁ hκ₂Reg hWκ₂Lt hG₂
  have hAleph₂ : ∀ n, alephNatIn M₂.carrier n = alephNatIn M₁.carrier n :=
    higherSouslinPoset_preserves_alephNatIn M₁ hGCH₁ hκ₂M₁ hκ₂Reg hWκ₂Lt hG₂
  let T₂ := genericHigherTree hκ₂M₁ hκ₂Reg.1 (hκ₂Reg.1.1.isTransitive _ hWκ₂Lt) G₂
  have hT₂M₂ : T₂ ∈ M₂.carrier :=
    genericHigherTree_mem M₁ hκ₂M₁ hκ₂Reg.1 (hκ₂Reg.1.1.isTransitive _ hWκ₂Lt) hG₂
  have hT₂_2 : IsHigherBinarySouslinTreeIn M₂.carrier (alephNatIn M₂.carrier 2) T₂ := by
    rw [hAleph₂ 2]
    exact higherSouslinPoset_generic_isSouslin M₁ hGCH₁ hκ₂M₁ hκ₂Reg hWκ₂Lt hG₂
  have hT₃_2 : IsHigherBinarySouslinTreeIn M₂.carrier (alephNatIn M₂.carrier 3) T₃ := by
    rw [hAleph₂ 3]
    have hP₂Size : HasInjectionIn M₁.carrier P₂.P (alephNatIn M₁.carrier 3) :=
      hasInjectionIn_higherSouslinPoset hGCH₁ hκ₂M₁ hκ₂Reg.1 (hκ₂Reg.1.1.isTransitive _ hWκ₂Lt)
    have hW₃ : ZFSet.omega.{u} ⊆ alephNatIn M₁.carrier 3 := by
      rw [hAleph₁ 3]; exact hκ₃Reg.1.1.isTransitive _ hWκ₃Lt
    exact small_poset_preserves_higherSouslinTree M₁ P₂ (alephNatIn_mem 3)
      (isCardinalIn_alephNatIn 3) hW₃ hP₂Size hG₂
      (higherSouslinPoset_preserves_cardSuccIn M₁ hGCH₁ hκ₂M₁ hκ₂Reg hWκ₂Lt hG₂
        (alephNatIn_mem 3) (isOrdinal_alephNatIn 3))
      hT₃M₁ hT₃_1
  -- Step 3: Force `T₁` over `M₂` at `κ₁ = ℵ₁^{M₂}`.
  let κ₁ := alephNatIn M₂.carrier 1
  have hκ₁M₂ : κ₁ ∈ M₂.carrier := alephNatIn_mem 1
  have ⟨hκ₁Reg, hWκ₁Lt⟩ := isRegularCardinalIn_cardSuccIn (M := M₂.carrier)
    TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0) (fun _ h => h)
  let P₁ := higherSouslinPoset M₂.carrier hκ₁M₂ hκ₁Reg.1 (hκ₁Reg.1.1.isTransitive _ hWκ₁Lt)
  obtain ⟨G₁, hG₁, _⟩ := exists_generic M₂ P₁ P₁.one_mem_P
  let M₃ := M₂.extend P₁ hG₁
  have : TransitiveModel M₃.carrier := M₃.model
  have hSub₂₃ : M₂.carrier ⊆ M₃.carrier := subset_genericExtension P₁ hG₁.one_mem
  have hGCH₃ : GCHIn M₃.carrier :=
    higherSouslinPoset_preserves_gchIn M₂ hGCH₂ hκ₁M₂ hκ₁Reg hWκ₁Lt hG₁
  have hAleph₃ : ∀ n, alephNatIn M₃.carrier n = alephNatIn M₂.carrier n :=
    higherSouslinPoset_preserves_alephNatIn M₂ hGCH₂ hκ₁M₂ hκ₁Reg hWκ₁Lt hG₁
  let T₁ := genericHigherTree hκ₁M₂ hκ₁Reg.1 (hκ₁Reg.1.1.isTransitive _ hWκ₁Lt) G₁
  have hT₁M₃ : T₁ ∈ M₃.carrier :=
    genericHigherTree_mem M₂ hκ₁M₂ hκ₁Reg.1 (hκ₁Reg.1.1.isTransitive _ hWκ₁Lt) hG₁
  have hT₁_3 : IsHigherBinarySouslinTreeIn M₃.carrier (alephNatIn M₃.carrier 1) T₁ := by
    rw [hAleph₃ 1]
    exact higherSouslinPoset_generic_isSouslin M₂ hGCH₂ hκ₁M₂ hκ₁Reg hWκ₁Lt hG₁
  have hP₁Size2 : HasInjectionIn M₂.carrier P₁.P (alephNatIn M₂.carrier 2) :=
    hasInjectionIn_higherSouslinPoset hGCH₂ hκ₁M₂ hκ₁Reg.1 (hκ₁Reg.1.1.isTransitive _ hWκ₁Lt)
  have hP₁Size3 : HasInjectionIn M₂.carrier P₁.P (alephNatIn M₂.carrier 3) :=
    hasInjectionIn_trans P₁.P_mem (alephNatIn_mem 2) (alephNatIn_mem 3) hP₁Size2
      (hasInjectionIn_of_subset (alephNatIn_mem 2)
        ((isOrdinal_alephNatIn 3).isTransitive _
          (mem_cardSuccIn_of_isOrdinal (alephNatIn_mem 2) (isOrdinal_alephNatIn 2))))
  have hW₂_2 : ZFSet.omega.{u} ⊆ alephNatIn M₂.carrier 2 := by
    rw [hAleph₂ 2]; exact hκ₂Reg.1.1.isTransitive _ hWκ₂Lt
  have hW₃_2 : ZFSet.omega.{u} ⊆ alephNatIn M₂.carrier 3 := by
    rw [hAleph₂ 3, hAleph₁ 3]; exact hκ₃Reg.1.1.isTransitive _ hWκ₃Lt
  have hT₂_3 : IsHigherBinarySouslinTreeIn M₃.carrier (alephNatIn M₃.carrier 2) T₂ := by
    rw [hAleph₃ 2]
    exact small_poset_preserves_higherSouslinTree M₂ P₁ (alephNatIn_mem 2)
      (isCardinalIn_alephNatIn 2) hW₂_2 hP₁Size2 hG₁
      (higherSouslinPoset_preserves_cardSuccIn M₂ hGCH₂ hκ₁M₂ hκ₁Reg hWκ₁Lt hG₁
        (alephNatIn_mem 2) (isOrdinal_alephNatIn 2))
      hT₂M₂ hT₂_2
  have hT₃_3 : IsHigherBinarySouslinTreeIn M₃.carrier (alephNatIn M₃.carrier 3) T₃ := by
    rw [hAleph₃ 3]
    exact small_poset_preserves_higherSouslinTree M₂ P₁ (alephNatIn_mem 3)
      (isCardinalIn_alephNatIn 3) hW₃_2 hP₁Size3 hG₁
      (higherSouslinPoset_preserves_cardSuccIn M₂ hGCH₂ hκ₁M₂ hκ₁Reg hWκ₁Lt hG₁
        (alephNatIn_mem 3) (isOrdinal_alephNatIn 3))
      (hSub₁₂ hT₃M₁) hT₃_2
  exact ⟨M₃, hGCH₃, ⟨T₁, hT₁M₃, hT₁_3⟩, ⟨T₂, hSub₂₃ hT₂M₂, hT₂_3⟩,
    ⟨T₃, hSub₂₃ (hSub₁₂ hT₃M₁), hT₃_3⟩⟩

/-- **Main Bucket B Consistency Theorem (Closed Sentence Form):** There exists a CTM satisfying
both `gchSentence` and `existsHigherSouslinTrees123Sentence`. -/
theorem exists_ctm_satisfies_gch_and_higherSouslinTrees123 :
    ∃ M : CTM.{u}, Satisfies M.carrier gchSentence ∧
      Satisfies M.carrier existsHigherSouslinTrees123Sentence := by
  obtain ⟨M, hGCH, hTrees⟩ := exists_ctm_gch_higherSouslinTrees123.{u}
  have : TransitiveModel M.carrier := M.model
  exact ⟨M, (satisfies_gchSentence_iff (M := M.carrier)).mpr hGCH,
    (satisfies_existsHigherSouslinTrees123Sentence_iff (M := M.carrier)).mpr hTrees⟩

end ThreeStepIteration

end TopologyByExample.Forcing

