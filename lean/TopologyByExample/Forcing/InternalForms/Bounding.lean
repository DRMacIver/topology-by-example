/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import TopologyByExample.Forcing.Bridge.AgreementInSyntax

/-!
# The equation `𝔟 = 𝔠` in a transitive model

Since `𝔟 ≤ 𝔠`, the equation `𝔟 = 𝔠` says that every unbounded family of functions has the size of
the continuum. This is stated for a transitive model of ZFC and expressed by a closed sentence of
set theory. In the universe of all sets it is the equation `𝔟 = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The equation `𝔟 = 𝔠` in the model `M`: the power set of `ω` injects into each unbounded family
of functions from `ω` to `ω`. -/
@[expose] def BoundingNumberEqContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ F ∈ M, IsUnboundedIn M F → HasInjectionIn M (powersetIn M ZFSet.omega) F

section Syntax

open PureDelta0 MillerSyntax SparseAgreementIn

private def LeAt (w f g : ZFSet.{u}) : Prop :=
  ∃ N ∈ w, ∀ n ∈ w, N ⊆ n → ∀ x ∈ w, ZFSet.pair n x ∈ f → ∀ y ∈ w, ZFSet.pair n y ∈ g → x ⊆ y

private theorem le_def (w f g : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ LeAt (ρ w) (ρ f) (ρ g)) :=
  bex w (ball (w + 1) ((subset 1 0).imp (ball (w + 2) ((pair_mem 1 0 (f + 3)).imp
    (ball (w + 3) ((pair_mem 2 0 (g + 4)).imp (subset 1 0)))))))

private theorem le_iff {f g : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (hg : ZFSet.IsFunc ZFSet.omega ZFSet.omega g) :
    LeAt ZFSet.omega f g ↔ EventuallyLe f g := by
  refine exists_congr fun N ↦ and_congr_right fun _ ↦ forall_congr' fun n ↦
    imp_congr_right fun hn ↦ imp_congr_right fun _ ↦ ?_
  exact (output_iff hf hn (fun x ↦ ∀ y ∈ ZFSet.omega, ZFSet.pair n y ∈ g → x ⊆ y)).trans
    (output_iff hg hn (fun y ↦ apply f n ⊆ y))

private def Statement : Body.{0} := fun M w _ P W _ _ ↦
  ∀ F ∈ M, (F ⊆ W ∧ ∀ g ∈ W, ∃ f ∈ F, ¬ LeAt w f g) → HasInjectionIn M P F

private theorem statement_def : Expressible Statement :=
  .all (((subset 0 3).and (ball 3 (bex 1 (le_def 8 0 1).not))).toPureFormula.imp
    (PureFormula.hasInjectionIn 4 0))

/-- A closed sentence expressing `𝔟 = 𝔠` in every transitive model. -/
theorem BoundingNumberEqContinuumIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M],
      (Satisfies M φ ↔ BoundingNumberEqContinuumIn M) := by
  refine MillerSyntax.closed statement_def BoundingNumberEqContinuumIn fun M _ ↦ ?_
  refine forall₂_congr fun F _ ↦ imp_congr (and_congr_right fun hF ↦ ?_) Iff.rfl
  exact forall₂_congr fun g hg ↦ exists_congr fun f ↦ and_congr_right fun hf ↦
    not_congr (le_iff (mem_omegaFunsIn.mp (hF hf)).2 (mem_omegaFunsIn.mp hg).2)

end Syntax

open CardinalCharacteristics Cardinal

/-- In the universe of all sets the internal equation is `𝔟 = 𝔠`. -/
theorem boundingNumberEqContinuumIn_univ_iff :
    BoundingNumberEqContinuumIn (Set.univ : Set ZFSet.{0}) ↔ boundingNumber = 𝔠 := by
  have hu {F : Set (ℕ → ℕ)} :
      IsUnboundedIn (Set.univ : Set ZFSet.{0}) (codeNatFunFamily F) ↔ IsUnbounded F := by
    refine (and_iff_right (codeNatFunFamily_subset F)).trans ⟨?_, fun h g hg ↦ ?_⟩
    · rintro h ⟨g, hg⟩
      obtain ⟨f, hf, hfg⟩ := h _ (codeNatFun_mem_omegaFunsIn g)
      have he := codeNatFun_decodeNatFun (codeNatFunFamily_subset F hf)
      rw [← he] at hf hfg
      exact hfg (eventuallyLe_codeNatFun_iff.mpr
        (hg _ (codeNatFun_mem_codeNatFunFamily_iff.mp hf)))
    · have h' : ¬ ∀ f ∈ F, f ≤ᶠ[Filter.atTop] decodeNatFun g := fun hf ↦ h ⟨_, hf⟩
      push Not at h'
      obtain ⟨f, hf, hfg⟩ := h'
      refine ⟨_, codeNatFun_mem_codeNatFunFamily_iff.mpr hf, fun hle ↦ hfg ?_⟩
      rwa [← codeNatFun_decodeNatFun hg, eventuallyLe_codeNatFun_iff] at hle
  constructor
  · intro h
    refine boundingNumber_le_continuum.antisymm ?_
    obtain ⟨F, hF, hc⟩ := exists_unbounded_cardinal_eq
    have := h _ (Set.mem_univ _) (hu.mpr hF)
    rwa [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, card_codeNatFunFamily,
      hc] at this
  · intro h F _ hF
    have he : codeNatFunFamily {f | codeNatFun f ∈ F} = F := by
      ext g
      refine ⟨fun hg ↦ ?_, fun hg ↦ ?_⟩
      · obtain ⟨-, f, hf, rfl⟩ := ZFSet.mem_sep.mp hg
        exact hf
      · have he := codeNatFun_decodeNatFun (hF.1 hg)
        rw [← he] at hg ⊢
        exact codeNatFun_mem_codeNatFunFamily_iff.mpr hg
    rw [← he] at hF ⊢
    rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, card_codeNatFunFamily, ← h]
    exact (hu.mp hF).boundingNumber_le

end TopologyByExample.Forcing
