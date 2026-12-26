/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.AxiomConsistency
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Layer011
import TopologyByExample.Forcing.Layer026
import Mathlib.Topology.Separation.Hausdorff

/-!
# A small dyadic compactum which is not separable (TBE-OP-10826, consistency)

Suppose that the continuum is `ℵ₁` and that `2 ^ ℵ₂ = 2 ^ ℵ₁`. Then the Cantor cube of weight `ℵ₂`
has `2 ^ 𝔠` points. It is dyadic, and it is not separable since its weight is larger than the
continuum. The hypothesis holds after adding more than `ℵ_ω` subsets of `ℵ₁` with countable
conditions to a constructible model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal TopologicalSpace

universe u

namespace TopologyByExample.OpenProblems.Resolved.DyadicPowers

open Forcing ZFFormula

/-- The internal statement `2 ^ ℵ₂ ≤ 2 ^ ℵ₁`. -/
@[expose] def PowerTwoLeIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (TransitiveModel.powersetIn M (aleph2In M))
    (TransitiveModel.powersetIn M (aleph1In M))

/-- A sentence for `2 ^ ℵ₂ ≤ 2 ^ ℵ₁`. -/
@[expose] def powerTwoLeSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isCardSuccF 1 0)
        (.ex (.and (isPowersetF 2 0)
          (.ex (.and (isPowersetF 2 0) (hasInjectionF 0 1))))))))))

theorem satisfies_powerTwoLeSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M powerTwoLeSentence ↔ PowerTwoLeIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hP := TransitiveModel.powersetIn_mem h1
  have hQ := TransitiveModel.powersetIn_mem h2
  unfold Satisfies powerTwoLeSentence PowerTwoLeIn
  constructor
  · rintro ⟨w, hwM, hw, a, haM, ha, b, hbM, hb, P, hPM, hp, Q, hQM, hq, h⟩
    rw [realize_isOmega_iff hT hwM] at hw
    simp only [envCons_zero] at hw
    subst w
    rw [realize_isCardSuccF_omega rfl haM] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_isCardSuccF_aleph1 rfl hbM] at hb
    simp only [envCons_zero] at hb
    subst b
    rw [realize_isPowersetF (by simpa using h1) hPM] at hp
    simp only [envCons_zero, envCons_succ] at hp
    subst P
    rw [realize_isPowersetF (by simpa using h2) hQM] at hq
    simp only [envCons_zero, envCons_succ] at hq
    subst Q
    rwa [realize_hasInjectionF hT hQM (by simpa using hP)] at h
  · intro h
    exact ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, h1, (realize_isCardSuccF_omega rfl h1).mpr rfl,
      aleph2In M, h2, (realize_isCardSuccF_aleph1 rfl h2).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP,
      (realize_isPowersetF (by simpa using h1) hP).mpr rfl,
      TransitiveModel.powersetIn M (aleph2In M), hQ,
      (realize_isPowersetF (by simpa using h2) hQ).mpr rfl,
      (realize_hasInjectionF hT hQ (by simpa using hP)).mpr h⟩

/-- It is consistent that the continuum is `ℵ₁` and `2 ^ ℵ₂ ≤ 2 ^ ℵ₁`. -/
@[expose] noncomputable def equalPowersConsistentWithZFC : ConsistentWithZFC
    ((𝔠 : Cardinal.{0}) = ℵ₁ ∧ (2 : Cardinal.{0}) ^ (ℵ_ 2) ≤ 2 ^ (ℵ₁ : Cardinal.{0})) where
  sentence := chSentence.and powerTwoLeSentence
  isSentence := rfl
  faithful := by
    refine and_congr satisfies_chSentence_univ_iff
      ((satisfies_powerTwoLeSentence_iff (M := Set.univ)).trans ?_)
    rw [PowerTwoLeIn, hasInjectionIn_univ_iff, powersetIn_univ,
      powersetIn_univ, ZFSet.card_powerset, ZFSet.card_powerset, card_aleph1In_univ,
      card_aleph2In_univ]
  model := by
    obtain ⟨N, hch, -, h⟩ := exists_ctm_ch_large_power_alephNat.{0} 2
    exact ⟨N, satisfies_chSentence_iff.mpr hch, satisfies_powerTwoLeSentence_iff.mpr h⟩

/-- A separable Cantor cube has at most continuum many factors. -/
theorem mk_le_continuum_of_separable {ι : Type} [SeparableSpace (ι → Bool)] : #ι ≤ 𝔠 := by
  classical
  let d := denseSeq (ι → Bool)
  have hinj : Function.Injective fun (i : ι) (n : ℕ) ↦ d n i := by
    intro i j h
    by_contra hij
    have hb (k : ι) (b : Bool) : IsOpen {x : ι → Bool | x k = b} :=
      (isOpen_discrete ({b} : Set Bool)).preimage
        (show Continuous fun x : ι → Bool ↦ x k from continuous_apply k)
    have hO : IsOpen {x : ι → Bool | x i = true ∧ x j = false} := (hb i true).inter (hb j false)
    obtain ⟨_, ⟨h1, h2⟩, n, rfl⟩ := (denseRange_denseSeq (ι → Bool)).inter_open_nonempty _ hO
      ⟨Function.update (fun _ ↦ false) i true, by simp, by simp [Ne.symm hij]⟩
    have h3 : denseSeq (ι → Bool) n i = denseSeq (ι → Bool) n j := congrFun h n
    rw [h1, h2] at h3
    exact Bool.noConfusion h3
  exact (mk_le_of_injective hinj).trans (by simp)

/-- TBE-OP-10826, positive side: if the continuum is `ℵ₁` and `2 ^ ℵ₂ ≤ 2 ^ ℵ₁`, then the Cantor
cube of weight `ℵ₂` is an example. -/
theorem op10826_of_equalPowers :
    ((𝔠 : Cardinal.{0}) = ℵ₁ ∧ (2 : Cardinal.{0}) ^ (ℵ_ 2) ≤ 2 ^ (ℵ₁ : Cardinal.{0})) →
      FrontierMined.Curated100Frontier10826 := by
  rintro ⟨hc, hp⟩
  let ι : Type := (ℵ_ 2 : Cardinal.{0}).out
  have hι : #ι = ℵ_ 2 := mk_out _
  refine ⟨ι → Bool, inferInstance, ?_,
    ⟨inferInstance, inferInstance, Or.inr ⟨ι, id, continuous_id, Function.surjective_id⟩⟩,
    fun h ↦ ?_⟩
  · rw [mk_arrow, lift_id, lift_id, mk_bool, hι, hc]
    exact hp
  · have h1 : (ℵ_ 2 : Cardinal.{0}) ≤ ℵ₁ := by
      rw [← hι, ← hc]
      exact mk_le_continuum_of_separable
    exact absurd h1 (not_le.mpr (aleph_lt_aleph.mpr (by norm_num)))

end TopologyByExample.OpenProblems.Resolved.DyadicPowers
