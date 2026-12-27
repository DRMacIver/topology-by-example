/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# Souslin trees of successor height

We define normal binary `κ⁺`-Souslin trees inside a model and write a closed sentence saying that
they exist for `κ = ℵ₁, ℵ₂, ℵ₃`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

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
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hw1M)]
    simp only [envCons_succ, hw1]
    refine exists_congr fun α => and_congr_right fun hα => ?_
    rw [realize_isFunc hT (hT hκpM hα) (by simpa using h2M) (by simpa using hT hTM ht)]
    simp only [envCons_zero, envCons_succ, htwo]
  rw [hC1]
  refine and_congr_right fun hNodes => and_congr_right fun _ =>
    and_congr ?_ (and_congr ?_ (and_congr ?_ ?_))
  · -- Clause 3: initial segments
    rw [realize_ball_of_transitive hT hTM]
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    obtain ⟨α, hαp, htF⟩ := hNodes t ht
    have hDomSub : dom t ⊆ cardSuccIn M κ := fun β hβ =>
      hκpOrd.isTransitive _ hαp ((dom_eq_of_isFunc htF) ▸ hβ)
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M)]
    simp only [envCons_succ, hw1]
    constructor
    · intro h β hβt
      have h1 := h β (hDomSub hβt)
      rw [realize_imp, realize_memDomF (by simpa only [envCons_succ, envCons_zero] using hT hTM ht),
        realize_bex_of_transitive hT (by simpa only [envCons_succ] using hTM)] at h1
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
          rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using h2M)] at hγ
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
      rw [realize_imp, realize_memDomF (by simpa only [envCons_succ, envCons_zero] using hT hTM ht),
        realize_bex_of_transitive hT (by simpa only [envCons_succ] using hTM)]
      intro hβt
      refine ⟨_, h β hβt, ?_⟩
      have hsM := hT hTM (h β hβt)
      rw [realize_and, realize_ball_of_transitive hT hsM,
        realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hTM ht)]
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
        rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using h2M)] at hγ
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
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using h2M)]
    simp only [envCons_succ, htwo]
    refine forall_congr' fun b => imp_congr_right fun hb => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hw1M)]
    simp only [envCons_succ, hw1]
    constructor
    · rintro ⟨d, hdp, hdom, hsEx⟩
      rw [realize_and, realize_ball_of_transitive hT (hT hκpM hdp),
        realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M)] at hdom
      simp only [envCons_succ, hw1] at hdom
      have hdEq : d = dom t := by
        ext x; constructor
        · intro hxd; exact (realize_memDomF (by simpa using hT hTM ht)).mp (hdom.1 x hxd)
        · intro hxt
          have hxp : x ∈ cardSuccIn M κ := hκpOrd.isTransitive _ hαp (hDomEq ▸ hxt)
          have h1 := hdom.2 x hxp
          rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem] at h1
          exact h1 hxt
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hTM)] at hsEx
      obtain ⟨s, hsT, hpair, hsub, hmem⟩ := hsEx
      rw [realize_pairMemF (hT hTM hsT)] at hpair
      rw [realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hT hTM ht)] at hsub
      rw [realize_ball_of_transitive hT (hT hTM hsT)] at hmem
      have hsEq : s = insert (ZFSet.pair (dom t) b) t := by
        ext p; rw [ZFSet.mem_insert_iff]; constructor
        · intro hps
          have h1 := hmem p hps
          rw [realize_or, realize_isPair hT (hT (hT hTM hsT) hps), realize_mem] at h1
          simpa only [hdEq, envCons_zero, envCons_succ] using h1
        · rintro (rfl | hpt)
          · exact (by simpa only [hdEq, envCons_zero, envCons_succ] using hpair)
          · exact hsub hpt
      exact hsEq ▸ hsT
    · intro hIns
      refine ⟨dom t, hDomEq ▸ hαp, ?_, ?_⟩
      · rw [realize_and, realize_ball_of_transitive hT (hT hκpM (hDomEq ▸ hαp)),
          realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M)]
        refine ⟨fun x hx => (realize_memDomF (by simpa using hT hTM ht)).mpr hx, fun x _ => ?_⟩
        rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem]; exact id
      · rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hTM)]
        refine ⟨insert (ZFSet.pair (dom t) b) t, hIns, ?_⟩
        rw [realize_and, realize_and, realize_pairMemF (hT hTM hIns),
          realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hT hTM ht),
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
    rw [realize_imp, realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M),
      realize_bex_of_transitive hT (by simpa only [envCons_succ] using hTM)]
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
      simpa only [envCons_succ, hw1, realize_imp, realize_mem, envCons_zero] using hPrem]
    refine imp_congr_right fun _ => exists_congr fun s => and_congr_right fun hsT => ?_
    obtain ⟨γ, hγp, hsF⟩ := hNodes s hsT
    have hSDomEq : dom s = γ := dom_eq_of_isFunc hsF
    rw [realize_and, realize_and,
      realize_ball_of_transitive hT (hT hκpM hβp),
      realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M),
      realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hT hTM ht)]
    rw [← and_assoc]
    refine and_congr ?_ Iff.rfl
    constructor
    · rintro ⟨h1, h2⟩
      ext x; constructor
      · intro hxs
        have hxp : x ∈ cardSuccIn M κ := hκpOrd.isTransitive _ hγp (hSDomEq ▸ hxs)
        have hx := h2 x (by simpa only [envCons_succ, hw1] using hxp)
        rw [realize_imp, realize_memDomF (by simpa using hT hTM hsT), realize_mem] at hx
        exact hx hxs
      · intro hxβ
        have hx := h1 x hxβ
        rw [realize_memDomF (by simpa only [envCons_succ, envCons_zero] using hT hTM hsT)] at hx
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
      realize_hasInjectionF hT hAM (by simpa only [envCons_succ] using hwM)]
    simp only [envCons_zero, envCons_succ, hw]
    refine imp_congr_left ?_
    refine forall_congr' fun s => imp_congr_right fun hsA => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hAM)]
    refine forall_congr' fun t => imp_congr_right fun htA => ?_
    rw [realize_imp, realize_not, realize_eq, realize_not,
      realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hT hAM hsA)]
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
    · exact (realize_isCardSuccF (by simpa only [envCons_succ, envCons_zero] using aleph1In_mem)
        (by simpa only [envCons_succ, envCons_zero] using aleph2In_mem)).mpr rfl
    · exact (realize_isCardSuccF (by simpa only [envCons_succ, envCons_zero] using aleph2In_mem)
        (by simpa only [envCons_succ, envCons_zero] using aleph3In_mem)).mpr rfl
    · exact (realize_isCardSuccF (by simpa only [envCons_succ, envCons_zero] using aleph3In_mem)
        (by simpa only [envCons_succ, envCons_zero] using cardSuccIn_mem aleph3In_mem)).mpr rfl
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

end

end TopologyByExample.Forcing
