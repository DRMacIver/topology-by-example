/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals

/-!
# `TopologyByExample.Forcing.Layer021`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.LargeContinuumPower
section _Consolidated_001

/-!
# CH with a large power set of the continuum

The same countably closed forcing extension witnesses both CH and
the lower bound ℵ_ω ≤ 2^𝔠. We combine their faithful sentences using
this common model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

/-- A countable transitive model satisfies the joint sentence for CH
and a power set of the continuum of size at least ℵ_ω. -/
def chAndLargeContinuumPowerConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 1 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (𝔠 : Cardinal.{0})) :=
  chIndependentOfZFC.toConsistentWithZFC.and
    powerContinuumGeAlephOmegaIndependentOfZFC.toConsistentWithZFC (by
      obtain ⟨M, hCH, _, hPower, _⟩ := exists_ctm_model5a_ch_large_power.{0}
      exact ⟨M, (satisfies_chSentence_iff (M := M.carrier)).mpr hCH,
        (satisfies_powerContinuumGeAlephOmegaSentence_iff (M := M.carrier)).mpr hPower⟩)

assert_standard_axioms chAndLargeContinuumPowerConsistentWithZFC

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerSentence
section _Consolidated_002

/-!
# A first-order comparison of the continuum with a finite-index aleph

Iterate the formula for cardinal successor, starting at the least infinite
ordinal. Two injections compare the answer with the power set of ω.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal

namespace TopologyByExample.Forcing

open ZFFormula

/-- The variable with index i denotes the nth infinite cardinal. -/
def alephAtF : ℕ → ℕ → ZFFormula
  | 0, i => isOmega i
  | n + 1, i => .ex (.and (alephAtF n 0) (isCardSuccF 0 (i + 1)))

theorem realize_alephAtF {M : Set ZFSet.{u}} [TransitiveModel M]
    (n : ℕ) {i : ℕ} {ρ : ℕ → ZFSet.{u}} (hi : ρ i ∈ M) :
    Realize M (alephAtF n i) ρ ↔ ρ i = alephNatIn M n := by
  induction n generalizing i ρ with
  | zero => exact realize_isOmega_iff TransitiveModel.trans hi
  | succ n ih =>
    rw [alephAtF, realize_ex, alephNatIn]
    constructor
    · rintro ⟨a, ha, ha', hs⟩
      have h : a = alephNatIn M n :=
        (ih (i := 0) (ρ := envCons a ρ) ha).mp ha'
      rw [realize_isCardSuccF (by simpa using ha) (by simpa using hi)] at hs
      exact hs.trans (congrArg (cardSuccIn M) h)
    · intro he
      refine ⟨alephNatIn M n, alephNatIn_mem n, ?_, ?_⟩
      · exact (ih (i := 0) (ρ := envCons (alephNatIn M n) ρ) (alephNatIn_mem n)).mpr rfl
      · rw [realize_isCardSuccF (by simpa using alephNatIn_mem (M := M) n) (by simpa using hi)]
        exact he

/-- The continuum equals the nth infinite cardinal. -/
def continuumAtSentence (n : ℕ) : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (alephAtF n 0) (.and (hasInjectionF 0 1) (hasInjectionF 1 0)))))))

theorem satisfies_continuumAtSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] (n : ℕ) :
    Satisfies M (continuumAtSentence n) ↔
      HasInjectionIn M (alephNatIn M n) (TransitiveModel.powersetIn M ZFSet.omega) ∧
      HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (alephNatIn M n) := by
  have ht := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hp := TransitiveModel.powersetIn_mem hw
  unfold Satisfies continuumAtSentence
  constructor
  · rintro ⟨w, hwM, hω, P, hPM, hP, a, haM, ha, h₁, h₂⟩
    rw [realize_isOmega_iff ht hwM] at hω
    simp only [envCons_zero] at hω
    subst w
    rw [realize_isPowersetF (by simpa using hw) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP
    subst P
    rw [realize_alephAtF n haM] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_hasInjectionF ht (by simpa using haM) (by simpa using hp)] at h₁
    rw [realize_hasInjectionF ht (by simpa using hp) (by simpa using haM)] at h₂
    exact ⟨h₁, h₂⟩
  · rintro ⟨h₁, h₂⟩
    refine ⟨ZFSet.omega, hw, (realize_isOmega_iff ht hw).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hp,
      (realize_isPowersetF (by simpa using hw) hp).mpr rfl,
      alephNatIn M n, alephNatIn_mem n,
      ?_, ?_, ?_⟩
    · rw [realize_alephAtF n (by simpa using alephNatIn_mem (M := M) n)]
      rfl
    · rw [realize_hasInjectionF ht (by simpa using alephNatIn_mem (M := M) n)
        (by simpa using hp)]
      exact h₁
    · rw [realize_hasInjectionF ht (by simpa using hp)
        (by simpa using alephNatIn_mem (M := M) n)]
      exact h₂

theorem satisfies_continuumAtSentence_univ_iff (n : ℕ) :
    Satisfies (Set.univ : Set ZFSet.{0}) (continuumAtSentence n) ↔
      Cardinal.continuum.{0} = Cardinal.aleph n := by
  rw [satisfies_continuumAtSentence_iff, hasInjectionIn_univ_iff, hasInjectionIn_univ_iff,
    powersetIn_univ, card_powerset_omega, card_alephNatIn_univ]
  exact ⟨fun h ↦ le_antisymm h.2 h.1, fun h ↦ ⟨h.ge, h.le⟩⟩

assert_standard_axioms satisfies_continuumAtSentence_univ_iff

end TopologyByExample.Forcing

end
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.SmallPrecaliber.Sentence
section _Consolidated_003

/-!
# The small precaliber principle as a first-order sentence

The *small precaliber principle* in a transitive model `M` (`SmallPrecaliberIn M`) says: for
every ccc forcing poset of `M` of size at most `ℵ₁` in which compatible conditions have a
weakest common extension, and every set `A ∈ M` of conditions such that every condition is
compatible with a member of `A` outside any prescribed subset of `A` countable in `M`, some
filter in `M` contains a subset of `A` that is uncountable in `M`.

It follows from Martin's axiom at `ℵ₁` and fails when there is a Souslin tree, and its failure
in the universe is equivalent to the existence of a non-metrizable Corson compact space with the
countable chain condition; these facts are proved in the files that build on this one. This
file defines the principle and the sentence `smallPrecaliberSentence` of the language of set
theory expressing it, and proves that a transitive model satisfies the sentence iff the
principle holds in it (`satisfies_smallPrecaliberSentence_iff`).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The small precaliber principle in `M`: in every ccc forcing poset of size at most `ℵ₁` with
weakest common extensions of compatible conditions, every set `A` of conditions that meets the
compatibility class of every condition outside every countable subset of `A` has an uncountable
subset contained in a filter. -/
def SmallPrecaliberIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), HasCCC M poset → HasInjectionIn M poset.P (aleph1In M) →
    (∀ p ∈ poset.P, ∀ q ∈ poset.P, poset.Compat p q →
      ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q ∧
        ∀ s ∈ poset.P, poset.Le s p → poset.Le s q → poset.Le s r) →
    ∀ A ∈ M, A ⊆ poset.P →
      (∀ p ∈ poset.P, ∀ Z ∈ M, Z ⊆ A → IsCountableIn M Z →
        ∃ a ∈ A, a ∉ Z ∧ poset.Compat a p) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        ∃ Z ∈ M, Z ⊆ A ∧ Z ⊆ H ∧ ¬ IsCountableIn M Z

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `v_p` and `v_q` are compatible in `(v_P, v_le)`. -/
def ZFFormula.posetCompatF (P le p q : ℕ) : ZFFormula :=
  bex P (.and (pairMemF 0 (p + 1) (le + 1)) (pairMemF 0 (q + 1) (le + 1)))

theorem realize_posetCompatF {P le p q : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (posetCompatF P le p q) ρ ↔
      ∃ r ∈ ρ P, ZFSet.pair r (ρ p) ∈ ρ le ∧ ZFSet.pair r (ρ q) ∈ ρ le := by
  have hT := TransitiveModel.trans (M := M)
  rw [posetCompatF, realize_bex_of_transitive hT hPM]
  refine exists_congr fun r => and_congr_right fun _ => ?_
  rw [realize_and, realize_pairMemF (by simpa using hleM),
    realize_pairMemF (by simpa using hleM)]; simp

/-- Compatible conditions of `(v_P, v_le)` have a weakest common extension. -/
def ZFFormula.hasWeakestExtensionsF (P le : ℕ) : ZFFormula :=
  ball P (ball (P + 1) ((posetCompatF (P + 2) (le + 2) 1 0).imp
    (bex (P + 2) (.and (pairMemF 0 2 (le + 3)) (.and (pairMemF 0 1 (le + 3))
      (ball (P + 3) ((ZFFormula.and (pairMemF 0 3 (le + 4)) (pairMemF 0 2 (le + 4))).imp
        (pairMemF 0 1 (le + 4)))))))))

theorem realize_hasWeakestExtensionsF {P le : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (hasWeakestExtensionsF P le) ρ ↔
      ∀ p ∈ ρ P, ∀ q ∈ ρ P, (∃ r ∈ ρ P, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le) →
        ∃ r ∈ ρ P, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le ∧
          ∀ s ∈ ρ P, ZFSet.pair s p ∈ ρ le → ZFSet.pair s q ∈ ρ le →
            ZFSet.pair s r ∈ ρ le := by
  have hT := TransitiveModel.trans (M := M)
  rw [hasWeakestExtensionsF, realize_ball_of_transitive hT hPM]
  refine forall_congr' fun p => imp_congr_right fun _ => ?_
  rw [realize_ball_of_transitive hT (by simpa using hPM)]
  refine forall_congr' fun q => imp_congr_right fun _ => ?_
  rw [realize_imp, realize_posetCompatF (by simpa using hPM) (by simpa using hleM),
    realize_bex_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ]
  refine imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ => ?_
  rw [realize_and, realize_and, realize_pairMemF (by simpa using hleM),
    realize_pairMemF (by simpa using hleM), realize_ball_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ]
  refine and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun s => imp_congr_right fun _ => ?_
  rw [realize_imp, realize_and, realize_pairMemF (by simpa using hleM),
    realize_pairMemF (by simpa using hleM), realize_pairMemF (by simpa using hleM)]
  simp only [envCons_zero, envCons_succ, and_imp]

/-- Every condition of `(v_P, v_le)` is compatible with a member of `v_A` outside any given
countable subset of `v_A` (assuming `ρ w = ω`). -/
def ZFFormula.meetsCocountablyF (w P le A : ℕ) : ZFFormula :=
  ball P (all ((ZFFormula.and (subset 0 (A + 2)) (hasInjectionF 0 (w + 2))).imp
    (bex (A + 2) (.and (.not (.mem 0 1)) (posetCompatF (P + 3) (le + 3) 0 2)))))

theorem realize_meetsCocountablyF {w P le A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hAM : ρ A ∈ M) :
    Realize M (meetsCocountablyF w P le A) ρ ↔
      ∀ p ∈ ρ P, ∀ Z ∈ M, Z ⊆ ρ A → IsCountableIn M Z →
        ∃ a ∈ ρ A, a ∉ Z ∧ ∃ r ∈ ρ P, ZFSet.pair r a ∈ ρ le ∧ ZFSet.pair r p ∈ ρ le := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [meetsCocountablyF, realize_ball_of_transitive hT hPM]
  refine forall_congr' fun p => imp_congr_right fun _ => ?_
  rw [realize_all]
  refine forall_congr' fun Z => imp_congr_right fun hZM => ?_
  rw [realize_imp, realize_and, realize_subset hT hZM,
    realize_hasInjectionF hT hZM (by simpa using hwM),
    realize_bex_of_transitive hT (by simpa using hAM)]
  simp only [envCons_zero, envCons_succ, hw, IsCountableIn, and_imp]
  refine imp_congr_right fun _ => imp_congr_right fun _ =>
    exists_congr fun a => and_congr_right fun _ => ?_
  rw [realize_and, realize_not, realize_mem,
    realize_posetCompatF (by simpa using hPM) (by simpa using hleM)]
  simp only [envCons_zero, envCons_succ]

/-- Closed first-order sentence for the small precaliber principle (`SmallPrecaliberIn`). -/
def smallPrecaliberSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (all (all (all
        ((ZFFormula.and (isForcingPosetF 2 1 0) (.and (isCCCF 4 2 1)
            (.and (hasInjectionF 2 3) (hasWeakestExtensionsF 2 1)))).imp
          (all ((ZFFormula.and (subset 0 3) (meetsCocountablyF 5 3 2 0)).imp
            (.ex (.and (isFilterF 4 3 2 0)
              (.ex (.and (subset 0 2) (.and (subset 0 1)
                (.not (hasInjectionF 0 7))))))))))))))))

theorem isSentence_smallPrecaliberSentence : smallPrecaliberSentence.IsSentence := rfl

theorem satisfies_smallPrecaliberSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M smallPrecaliberSentence ↔ SmallPrecaliberIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hW1 : aleph1In M ∈ M := aleph1In_mem
  unfold Satisfies smallPrecaliberSentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨w1, hw1M, hw1, h2⟩ := h1
    rw [realize_isCardSuccF_omega (by simp) hw1M] at hw1; subst hw1
    intro poset hCCC hPInj hMeet A hAM hAP hAbund
    rw [realize_all] at h2; have h3 := h2 poset.P poset.P_mem
    rw [realize_all] at h3; have h4 := h3 poset.le poset.le_mem
    rw [realize_all] at h4; have h5 := h4 poset.one poset.one_mem
    rw [realize_imp, realize_and, realize_and, realize_and,
      realize_isForcingPosetF (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_isCCCF (by simp) (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_hasInjectionF hT (by simpa using poset.P_mem) (by simpa using hW1),
      realize_hasWeakestExtensionsF (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_all] at h5
    have hPos : poset.one ∈ poset.P ∧ poset.le ⊆ ZFSet.prod poset.P poset.P ∧
        (∀ p ∈ poset.P, ZFSet.pair p p ∈ poset.le) ∧
        (∀ p q r, ZFSet.pair p q ∈ poset.le → ZFSet.pair q r ∈ poset.le →
          ZFSet.pair p r ∈ poset.le) ∧
        (∀ p ∈ poset.P, ZFSet.pair p poset.one ∈ poset.le) :=
      ⟨poset.one_mem_P, poset.le_subset, poset.le_refl,
        fun _ _ _ h1 h2 => poset.le_trans h1 h2, poset.le_one⟩
    have h6 := h5 ⟨hPos, hCCC, hPInj, hMeet⟩ A hAM
    rw [realize_imp, realize_and, realize_subset hT hAM,
      realize_meetsCocountablyF (by simp) (by simpa using poset.P_mem)
        (by simpa using poset.le_mem) hAM, realize_ex] at h6
    obtain ⟨H, hHM, hHBody⟩ := h6 ⟨hAP, hAbund⟩
    rw [realize_and, realize_isFilterF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
      hHM, realize_ex] at hHBody
    obtain ⟨hF, Z, hZM, hZ⟩ := hHBody
    rw [realize_and, realize_and, realize_subset hT hZM, realize_subset hT hZM, realize_not,
      realize_hasInjectionF hT hZM (by simpa using hW)] at hZ
    exact ⟨H, hHM, hF.1, hF.2.1, hF.2.2.1, hF.2.2.2, Z, hZM, hZ.1, hZ.2.1, hZ.2.2⟩
  · intro hSPC
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨aleph1In M, hW1, (realize_isCardSuccF_omega (by simp) hW1).mpr rfl, ?_⟩
    rw [realize_all]; intro P hPM
    rw [realize_all]; intro le hleM
    rw [realize_all]; intro one honeM
    rw [realize_imp, realize_and, realize_and, realize_and,
      realize_isForcingPosetF (by simpa using hPM) (by simpa using hleM),
      realize_isCCCF (by simp) (by simpa using hPM) (by simpa using hleM),
      realize_hasInjectionF hT (by simpa using hPM) (by simpa using hW1),
      realize_hasWeakestExtensionsF (by simpa using hPM) (by simpa using hleM), realize_all]
    rintro ⟨⟨hOneP, hLeSub, hRefl, hTr, hOne⟩, hCCC, hPInj, hMeet⟩ A hAM
    let poset : ForcingPoset M :=
      { P := P, le := le, one := one, P_mem := hPM, le_mem := hleM, one_mem := honeM,
        one_mem_P := hOneP, le_subset := hLeSub, le_refl := hRefl, le_trans := @hTr,
        le_one := hOne }
    rw [realize_imp, realize_and, realize_subset hT hAM,
      realize_meetsCocountablyF (by simp) (by simpa using hPM) (by simpa using hleM) hAM,
      realize_ex]
    rintro ⟨hAP, hAbund⟩
    obtain ⟨H, hHM, hHSub, hHOne, hHUp, hHDir, Z, hZM, hZA, hZH, hZc⟩ :=
      hSPC poset hCCC hPInj hMeet A hAM hAP hAbund
    refine ⟨H, hHM, ?_⟩
    rw [realize_and, realize_isFilterF (by simpa using hPM) (by simpa using hleM) hHM,
      realize_ex]
    refine ⟨⟨hHSub, hHOne, hHUp, hHDir⟩, Z, hZM, ?_⟩
    rw [realize_and, realize_and, realize_subset hT hZM, realize_subset hT hZM, realize_not,
      realize_hasInjectionF hT hZM (by simpa using hW)]
    exact ⟨hZA, hZH, hZc⟩

end TopologyByExample.Forcing

end
end _Consolidated_003
