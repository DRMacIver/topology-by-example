/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Theorems.UniverseProperties.ClubDominating
import TopologyByExample.Axioms.Independence.Club
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.InternalForms.Codes

/-!
# Club dominating families of size `𝔠` in a transitive model

We state for a transitive model of ZFC that at most `𝔠` functions from `ω₁` to itself bound all
such functions on clubs, we express this by a closed sentence of set theory, and we show that in the
universe of all sets the statement has its usual meaning.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- In the model `M` there is a set of functions from `ω₁` to `ω₁`, of size at most `𝔠`, such that
each function `g` from `ω₁` to `ω₁` is bounded on a club by a member of the set. -/
@[expose] def ClubDominatingContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ F ∈ M, (∀ f ∈ F, ZFSet.IsFunc (aleph1In M) (aleph1In M) f) ∧
    HasInjectionIn M F (powersetIn M ZFSet.omega) ∧
    ∀ g ∈ M, ZFSet.IsFunc (aleph1In M) (aleph1In M) g → ∃ f ∈ F, ∃ C ∈ M, IsClubIn M C ∧
      ∀ x ∈ C, ∀ a ∈ aleph1In M, ∀ b ∈ aleph1In M,
        ZFSet.pair x a ∈ g → ZFSet.pair x b ∈ f → a ⊆ b

section Syntax

open PureDelta0

private def Statement (T : Set ZFSet.{u}) (_ o p _ : ZFSet.{u}) : Prop :=
  ∃ F ∈ T, (∀ f ∈ F, ZFSet.IsFunc o o f) ∧ HasInjectionIn T F p ∧
    ∀ g ∈ T, ZFSet.IsFunc o o g → ∃ f ∈ F, ∃ C ∈ T, ClubAt o C ∧
      ∀ x ∈ C, ∀ a ∈ o, ∀ b ∈ o, ZFSet.pair x a ∈ g → ZFSet.pair x b ∈ f → a ⊆ b

private theorem statement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Statement T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .ex ((ball 0 (isFunc 3 3 0)).toPureFormula.and ((PureFormula.hasInjectionIn 0 3).and
    (.all ((isFunc 3 3 0).toPureFormula.imp (.bex 1 (.ex ((clubAt 5 0).and
      (ball 0 (ball 6 (ball 7 ((pair_mem 2 1 5).imp ((pair_mem 2 0 4).imp
        (subset 1 0))))))).toPureFormula))))))

/-- A closed sentence expressing in every transitive model that there is a club dominating family of
at most `𝔠` functions. -/
theorem ClubDominatingContinuumIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M],
      Satisfies M φ ↔ ClubDominatingContinuumIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2 statement_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open Set UniverseCode

private noncomputable abbrev W := ord aleph1In_univ_eq_omegaOneOrd

private theorem subsetCode_eq (S : Set omegaOneOrd.ToType) :
    W.subsetCode S = (setEquivSubset omegaOneOrd S : ZFSet.{0}) := by
  ext x
  rw [W.mem_subsetCode, mem_setEquivSubset]
  rfl

private theorem ex_club {P : ZFSet.{0} → Prop} :
    (∃ C ∈ (univ : Set ZFSet.{0}), IsClubIn univ C ∧ P C) ↔
      ∃ C : Set omegaOneOrd.ToType, IsClub C ∧ P (W.subsetCode C) := by
  constructor
  · rintro ⟨C, -, hC, h⟩
    obtain ⟨C, rfl⟩ := (W.pow.mem_iff C).mp (mem_powersetIn_univ.mpr hC.1)
    exact ⟨C, isClubIn_univ_iff.mp (subsetCode_eq C ▸ hC), h⟩
  · rintro ⟨C, hC, h⟩
    exact ⟨_, mem_univ _, subsetCode_eq C ▸ isClubIn_univ_iff.mpr hC, h⟩

/-- There is a club dominating family of at most `𝔠` functions on the ordinals below `o`. -/
private def DominatingOn (o : Ordinal.{0}) : Prop :=
  ∃ F : Set (o.ToType → o.ToType), Cardinal.mk F ≤ Cardinal.continuum ∧
    ∀ g : o.ToType → o.ToType, ∃ f ∈ F, ∃ C, IsClub C ∧ ∀ x ∈ C, g x ≤ f x

/-- In the universe of all sets the internal statement says that there is a club dominating family
of at most `𝔠` functions. -/
theorem clubDominatingContinuumIn_univ_iff :
    ClubDominatingContinuumIn (Set.univ : Set ZFSet.{0}) ↔
      NSVTowers.ClubDominatingContinuum := by
  have ho : omegaOneOrd = Ordinal.omega 1 := by rw [omegaOneOrd, Nat.cast_zero, zero_add]
  change _ ↔ DominatingOn (Ordinal.omega 1)
  rw [← ho]
  have hb {f g : omegaOneOrd.ToType → omegaOneOrd.ToType} {C : Set omegaOneOrd.ToType} :
      (∀ x ∈ W.subsetCode C, ∀ a ∈ aleph1In (univ : Set ZFSet.{0}),
        ∀ b ∈ aleph1In (univ : Set ZFSet.{0}), ZFSet.pair x a ∈ W.graph W g →
          ZFSet.pair x b ∈ W.graph W f → a ⊆ b) ↔ ∀ x ∈ C, g x ≤ f x := by
    refine W.all_subset_iff.trans (forall₂_congr fun x _ ↦ ?_)
    simp only [W.all_iff, W.pair_mem_graph W, ord_subset_ord]
    exact ⟨fun h ↦ h _ _ rfl rfl, by rintro h _ _ rfl rfl; exact h⟩
  have hF {F : Set (omegaOneOrd.ToType → omegaOneOrd.ToType)} :
      (∀ g ∈ (univ : Set ZFSet.{0}), ZFSet.IsFunc (aleph1In univ) (aleph1In univ) g →
        ∃ f ∈ (W.maps W).subsetCode F, ∃ C ∈ (univ : Set ZFSet.{0}), IsClubIn univ C ∧
          ∀ x ∈ C, ∀ a ∈ aleph1In (univ : Set ZFSet.{0}), ∀ b ∈ aleph1In (univ : Set ZFSet.{0}),
            ZFSet.pair x a ∈ g → ZFSet.pair x b ∈ f → a ⊆ b) ↔
      ∀ g : omegaOneOrd.ToType → omegaOneOrd.ToType, ∃ f ∈ F, ∃ C, IsClub C ∧ ∀ x ∈ C, g x ≤ f x :=
    (forall_congr' fun g ↦ forall_prop_of_true (mem_univ g)).trans ((W.all_graph_iff W).trans
      (forall_congr' fun g ↦ (W.maps W).ex_subset_iff.trans (exists_congr fun f ↦
        and_congr_right fun _ ↦ ex_club.trans (exists_congr fun C ↦ and_congr_right fun _ ↦ hb))))
  constructor
  · rintro ⟨F, -, h₁, h₂, h₃⟩
    obtain ⟨F, rfl⟩ := ((W.maps W).pow.mem_iff F).mp (mem_powersetIn_univ.mpr fun f hf ↦
      (mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨mem_univ _, h₁ f hf⟩)
    exact ⟨F, (W.maps W).le_continuum_iff.mp h₂, hF.mp h₃⟩
  · rintro ⟨F, h₂, h₃⟩
    refine ⟨(W.maps W).subsetCode F, mem_univ _, (W.maps W).all_subset_iff.mpr fun f _ ↦
      W.isFunc_graph W f, (W.maps W).le_continuum_iff.mpr h₂, hF.mpr h₃⟩

end Universe

end TopologyByExample.Forcing
