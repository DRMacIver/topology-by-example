/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.ConvergenceModels.TowerFamily
import TopologyByExample.Forcing.Bridge.AgreementInSyntax
import TopologyByExample.Forcing.Bridge.MillerPrinciplesBridge
import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Large tower families in a transitive model

The existence of a tower family with more than `𝔠` chains is stated for a transitive model of ZFC
and expressed by a closed sentence of set theory. In the universe of all sets the sentence is
equivalent to the existence of a large tower family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TowerFamily

open TransitiveModel
open MillerBridge (R U)

/-- Only boundedly many natural numbers belong to both `a` and `b`. -/
@[expose] def AlmostDisjoint (a b : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ n ∈ a, k ∈ n → n ∉ b

/-- The sets `A` and `B` of the model `M` form a tower family. -/
structure IsTowerFamilyIn (M : Set ZFSet.{u}) (A B : ZFSet.{u}) : Prop where
  infinite : ∀ a ∈ A, IsInfiniteSubOmega a
  nested : ∀ a ∈ A, ∀ b ∈ A, AlmostSubset a b ∨ AlmostSubset b a ∨ AlmostDisjoint a b
  bound : ∀ S ∈ M, S ⊆ A → (∃ l ∈ A, ∀ a ∈ S, AlmostSubset l a) →
    ∃ g ∈ A, (∀ a ∈ S, AlmostSubset g a) ∧ ∀ l ∈ A, (∀ a ∈ S, AlmostSubset l a) → AlmostSubset l g
  subset : ∀ C ∈ B, C ⊆ A
  chain : ∀ C ∈ B, ∀ a ∈ C, ∀ b ∈ C, AlmostSubset a b ∨ AlmostSubset b a
  separated : ∀ C ∈ B, ∀ D ∈ B, C ≠ D → ∃ a ∈ C, ∃ b ∈ D, AlmostDisjoint a b

/-- The model `M` contains a tower family with more than `𝔠` chains. -/
@[expose] def LargeTowerFamilyIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ A ∈ M, ∃ B ∈ M, IsTowerFamilyIn M A B ∧
    ¬ HasInjectionIn M B (powersetIn M ZFSet.omega)

section Universe

open UniverseCode Set Filter Cardinal

private theorem almostSubset_iff {A B : Set ℕ} :
    Forcing.AlmostSubset (R.enc A) (R.enc B) ↔ A ⊆* B := by
  rw [MillerBridge.almost_iff]
  constructor
  · rintro ⟨k, hk⟩
    exact (finite_Iio k).subset fun n hn ↦ not_le.mp fun h ↦ hn.2 (hk n hn.1 h)
  · intro h
    obtain ⟨m, hm⟩ := h.bddAbove
    exact ⟨m + 1, fun n hn hmn ↦ by_contra fun hB ↦ absurd (hm ⟨hn, hB⟩) (by omega)⟩

private theorem almostDisjoint_iff {A B : Set ℕ} :
    AlmostDisjoint (R.enc A) (R.enc B) ↔ (A ∩ B).Finite := by
  rw [AlmostDisjoint, nat.ex_iff]
  constructor
  · rintro ⟨k, hk⟩
    exact (finite_Iic k).subset fun n hn ↦ not_lt.mp fun h ↦
      hk _ (nat.enc_mem.mpr hn.1) (zfNat_mem_iff.mpr h) (nat.enc_mem.mpr hn.2)
  · intro h
    obtain ⟨m, hm⟩ := h.bddAbove
    refine ⟨m, fun n hn hmn hB ↦ ?_⟩
    obtain ⟨n, hnA, rfl⟩ := nat.mem_subsetCode.mp hn
    exact absurd (hm ⟨hnA, nat.enc_mem.mp hB⟩) (not_le.mpr (zfNat_mem_iff.mp hmn))

private theorem subsetCode_subset {α : Type} {X : ZFSet.{0}} (c : UniverseCode α X)
    {S T : Set α} : c.subsetCode S ⊆ c.subsetCode T ↔ S ⊆ T := by
  constructor
  · exact fun h _ ha ↦ c.enc_mem.mp (h (c.enc_mem.mpr ha))
  · intro h x hx
    obtain ⟨a, ha, rfl⟩ := c.mem_subsetCode.mp hx
    exact c.enc_mem.mpr (h ha)

private theorem isTowerFamily_iff {A : Set (Set ℕ)} {B : Set (Set (Set ℕ))} :
    IsTowerFamilyIn U (R.subsetCode A) (R.pow.subsetCode B) ↔ IsTowerFamily A B := by
  have hb (S : Set (Set ℕ)) (l : Set ℕ) : (∀ a ∈ R.subsetCode S, Forcing.AlmostSubset (R.enc l) a) ↔
      ∀ a ∈ S, l ⊆* a := R.all_subset_iff.trans (forall₂_congr fun _ _ ↦ almostSubset_iff)
  have hbound (S : Set (Set ℕ)) : ((∃ l ∈ R.subsetCode A, ∀ a ∈ R.subsetCode S,
      Forcing.AlmostSubset l a) → ∃ g ∈ R.subsetCode A, (∀ a ∈ R.subsetCode S,
        Forcing.AlmostSubset g a) ∧ ∀ l ∈ R.subsetCode A, (∀ a ∈ R.subsetCode S,
          Forcing.AlmostSubset l a) → Forcing.AlmostSubset l g) ↔
      ((∃ l ∈ A, ∀ a ∈ S, l ⊆* a) →
        ∃ g ∈ A, (∀ a ∈ S, g ⊆* a) ∧ ∀ l ∈ A, (∀ a ∈ S, l ⊆* a) → l ⊆* g) := by
    simp only [R.ex_subset_iff, hb]
    refine imp_congr_right fun _ ↦ exists_congr fun g ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ R.all_subset_iff.trans (forall₂_congr fun l _ ↦ ?_)
    rw [hb, almostSubset_iff]
  have hp {C : Set (Set ℕ)} : R.pow.enc C = R.subsetCode C := rfl
  constructor
  · intro h
    refine ⟨fun a ha ↦ MillerBridge.infinite_iff.mp (h.infinite _ (R.enc_mem.mpr ha)),
      fun a ha b hb ↦ ?_, fun S hS ↦ (hbound S).mp (h.bound _ (mem_univ _)
        ((subsetCode_subset R).mpr hS)),
      fun C hC ↦ (subsetCode_subset R).mp (h.subset _ (R.pow.enc_mem.mpr hC)),
      fun C hC a ha b hb ↦ ?_, fun C hC D hD hne ↦ ?_⟩
    · have := h.nested _ (R.enc_mem.mpr ha) _ (R.enc_mem.mpr hb)
      rwa [almostSubset_iff, almostSubset_iff, almostDisjoint_iff] at this
    · have := h.chain _ (R.pow.enc_mem.mpr hC) _ (R.enc_mem.mpr ha) _ (R.enc_mem.mpr hb)
      rwa [almostSubset_iff, almostSubset_iff] at this
    · have := h.separated _ (R.pow.enc_mem.mpr hC) _ (R.pow.enc_mem.mpr hD)
        (R.pow.inj.ne hne)
      simpa only [hp, R.ex_subset_iff, almostDisjoint_iff] using this
  · intro h
    refine ⟨R.all_subset_iff.mpr fun a ha ↦ MillerBridge.infinite_iff.mpr (h.infinite a ha),
      R.all_subset_iff.mpr fun a ha ↦ R.all_subset_iff.mpr fun b hb ↦ ?_, fun S _ hS ↦ ?_,
      R.pow.all_subset_iff.mpr fun C hC ↦ (subsetCode_subset R).mpr (h.subset C hC),
      R.pow.all_subset_iff.mpr fun C hC ↦ R.all_subset_iff.mpr fun a ha ↦
        R.all_subset_iff.mpr fun b hb ↦ ?_,
      R.pow.all_subset_iff.mpr fun C hC ↦ R.pow.all_subset_iff.mpr fun D hD hne ↦ ?_⟩
    · rw [almostSubset_iff, almostSubset_iff, almostDisjoint_iff]
      exact h.nested a ha b hb
    · have hSP : S ⊆ powersetIn U ZFSet.omega := fun x hx ↦ by
        obtain ⟨a, -, rfl⟩ := R.mem_subsetCode.mp (hS hx)
        exact R.mem a
      obtain ⟨S, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hSP)
      exact (hbound S).mpr (h.bound S ((subsetCode_subset R).mp hS))
    · rw [almostSubset_iff, almostSubset_iff]
      exact h.chain C hC a ha b hb
    · have := h.separated C hC D hD fun he ↦ hne (he ▸ rfl)
      simpa only [hp, R.ex_subset_iff, almostDisjoint_iff] using this

private theorem large_iff {B : Set (Set (Set ℕ))} :
    ¬ HasInjectionIn U (R.pow.subsetCode B) (powersetIn U ZFSet.omega) ↔ 𝔠 < #B := by
  have hc : ZFSet.card (powersetIn U ZFSet.omega.{0}) = 𝔠 := by
    rw [powersetIn_univ, card_powerset_omega]
  rw [hasInjectionIn_univ_iff, R.pow.card_subsetCode, hc, not_le]

/-- In the universe of all sets the internal statement says that there is a tower family with more
than `𝔠` chains. -/
theorem largeTowerFamilyIn_univ :
    LargeTowerFamilyIn (univ : Set ZFSet.{0}) ↔ TopologyByExample.LargeTowerFamily := by
  constructor
  · rintro ⟨A, -, B, -, h, hc⟩
    obtain ⟨A, rfl⟩ := (R.pow.mem_iff A).mp (mem_powersetIn_univ.mpr fun a ha ↦
      mem_powersetIn_univ.mpr (h.infinite a ha).1)
    obtain ⟨B, rfl⟩ := (R.pow.pow.mem_iff B).mp (mem_powersetIn_univ.mpr fun C hC ↦
      mem_powersetIn_univ.mpr fun a ha ↦ mem_powersetIn_univ.mpr
        (h.infinite a (h.subset C hC ha)).1)
    exact ⟨A, B, isTowerFamily_iff.mp h, large_iff.mp hc⟩
  · rintro ⟨A, B, h, hc⟩
    exact ⟨_, mem_univ _, _, mem_univ _, isTowerFamily_iff.mpr h, large_iff.mpr hc⟩

end Universe

section Syntax

open ZFFormula hiding ball bex mem subset eq
open PureDelta0 MillerSyntax SparseAgreementIn

private def DisjointAt (w a b : ZFSet.{u}) : Prop :=
  ∃ k ∈ w, ∀ n ∈ a, k ∈ n → n ∉ b

private theorem disjointAt_def (w a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ DisjointAt (ρ w) (ρ a) (ρ b)) :=
  bex w (ball (a + 1) ((mem 1 0).imp (mem 0 (b + 2)).not))

private def Statement : Body.{0} := fun M w _ P _ _ _ ↦
  ∃ A ∈ M, ∃ B ∈ M, ((∀ a ∈ A, InfiniteAt w a) ∧
    (∀ a ∈ A, ∀ b ∈ A, AlmostAt w a b ∨ AlmostAt w b a ∨ DisjointAt w a b) ∧
    (∀ S ∈ M, S ⊆ A → (∃ l ∈ A, ∀ a ∈ S, AlmostAt w l a) →
      ∃ g ∈ A, (∀ a ∈ S, AlmostAt w g a) ∧ ∀ l ∈ A, (∀ a ∈ S, AlmostAt w l a) → AlmostAt w l g) ∧
    (∀ C ∈ B, C ⊆ A) ∧ (∀ C ∈ B, ∀ a ∈ C, ∀ b ∈ C, AlmostAt w a b ∨ AlmostAt w b a) ∧
    ∀ C ∈ B, ∀ D ∈ B, C ≠ D → ∃ a ∈ C, ∃ b ∈ D, DisjointAt w a b) ∧
    ¬ HasInjectionIn M B P

private theorem statement_def : Expressible Statement := by
  -- In the scope of `A` and `B` these are the variables 1 and 0, and `ω` and `𝒫(ω)` are 7 and 5.
  have h₁ := (ball.{0} 1 (infinite_def 8 0)).toPureFormula
  have h₂ := (ball.{0} 1 (ball 2 ((almost_def 9 1 0).or
    ((almost_def 9 0 1).or (disjointAt_def 9 1 0))))).toPureFormula
  have h₃ := PureFormula.all ((subset.{0} 0 2).imp
    ((bex 2 (ball 1 (almost_def 10 1 0))).imp (bex 2 ((ball 1 (almost_def 10 1 0)).and
      (ball 3 ((ball 2 (almost_def 11 1 0)).imp (almost_def 10 0 1))))))).toPureFormula
  have h₄ := (ball.{0} 0 (subset 0 2)).toPureFormula
  have h₅ := (ball.{0} 0 (ball 0 (ball 1 ((almost_def 10 1 0).or
    (almost_def 10 0 1))))).toPureFormula
  have h₆ := (ball.{0} 0 (ball 1 ((eq 1 0).not.imp
    (bex 1 (bex 1 (disjointAt_def 11 1 0)))))).toPureFormula
  exact .ex (.ex ((h₁.and (h₂.and (h₃.and (h₄.and (h₅.and h₆))))).and (PureFormula.hasInjectionIn 0
    5).not))

/-- A closed sentence expressing the existence of a large tower family in every transitive
model. -/
theorem LargeTowerFamilyIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ LargeTowerFamilyIn M) := by
  refine MillerSyntax.closed statement_def LargeTowerFamilyIn fun M _ ↦
    exists_congr fun A ↦ and_congr_right fun _ ↦ exists_congr fun B ↦ and_congr_right fun _ ↦
      and_congr_left fun _ ↦ ?_
  exact ⟨fun ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ ↦ ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩,
    fun ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ ↦ ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩⟩

end Syntax

end TopologyByExample.Forcing.TowerFamily
