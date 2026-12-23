/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TopologicalPrinciples
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.InternalForms.Codes

/-!
# Selective ultrafilters with pseudointersections of `ℵ₁` members in a transitive model

The principle `SU` says that there is a selective nonprincipal ultrafilter on the natural numbers in
which every family of at most `ℵ₁` members has a pseudointersection belonging to the ultrafilter. We
state it for a transitive model of ZFC, we express it by a closed sentence of set theory, and we
show that in the universe of all sets the statement is `SU`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The set `U` of sets of natural numbers is a nonprincipal ultrafilter in the model `M`: all its
members are infinite, it is closed under supersets, any two members contain a common member, and
each set of natural numbers belongs to `U` or is disjoint from a member of `U`. -/
@[expose] def IsFreeUltrafilterIn (M : Set ZFSet.{u}) [TransitiveModel M] (U : ZFSet.{u}) : Prop :=
  (∀ A ∈ U, ∀ k ∈ ZFSet.omega, ∃ n ∈ A, k ∈ n) ∧
    (∀ A ∈ U, ∀ B ∈ powersetIn M ZFSet.omega, A ⊆ B → B ∈ U) ∧
    (∀ A ∈ U, ∀ B ∈ U, ∃ C ∈ U, C ⊆ A ∧ C ⊆ B) ∧
    ∀ A ∈ powersetIn M ZFSet.omega, A ∈ U ∨ ∃ B ∈ U, ∀ n ∈ A, n ∉ B

/-- In the model `M` there is a selective nonprincipal ultrafilter on `ω` in which each family of at
most `ℵ₁` members has a pseudointersection belonging to the ultrafilter. -/
@[expose] def SelectivePseudointersectionsIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ U ∈ M, U ⊆ powersetIn M ZFSet.omega ∧ IsFreeUltrafilterIn M U ∧
    (∀ f ∈ M, ZFSet.IsFunc ZFSet.omega ZFSet.omega f → ∃ H ∈ U,
      (∃ k ∈ ZFSet.omega, ∀ n ∈ H, ZFSet.pair n k ∈ f) ∨
      ∀ n ∈ H, ∀ m ∈ H, ∀ k ∈ ZFSet.omega, ZFSet.pair n k ∈ f → ZFSet.pair m k ∈ f → n = m) ∧
    ∀ F ∈ M, F ⊆ U → HasInjectionIn M F (aleph1In M) →
      ∃ P ∈ U, ∀ A ∈ F, ∃ k ∈ ZFSet.omega, ∀ n ∈ P, k ∈ n → n ∈ A

section Syntax

open PureDelta0

private def UltraAt (U p w : ZFSet.{u}) : Prop :=
  (∀ A ∈ U, ∀ k ∈ w, ∃ n ∈ A, k ∈ n) ∧ (∀ A ∈ U, ∀ B ∈ p, A ⊆ B → B ∈ U) ∧
    (∀ A ∈ U, ∀ B ∈ U, ∃ C ∈ U, C ⊆ A ∧ C ⊆ B) ∧ ∀ A ∈ p, A ∈ U ∨ ∃ B ∈ U, ∀ n ∈ A, n ∉ B

private theorem ultraAt_def (U p w : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ UltraAt (ρ U) (ρ p) (ρ w)) :=
  (ball U (ball (w + 1) (bex 1 (mem 1 0)))).and
    ((ball U (ball (p + 1) ((subset 1 0).imp (mem 0 (U + 2))))).and
      ((ball U (ball (U + 1) (bex (U + 2) ((subset 0 2).and (subset 0 1))))).and
        (ball p ((mem 0 (U + 1)).or (bex (U + 1) (ball 1 (mem 0 1).not))))))

private def Statement (T : Set ZFSet.{u}) (_ o p w : ZFSet.{u}) : Prop :=
  ∃ U ∈ T, U ⊆ p ∧ UltraAt U p w ∧
    (∀ f ∈ T, ZFSet.IsFunc w w f → ∃ H ∈ U, (∃ k ∈ w, ∀ n ∈ H, ZFSet.pair n k ∈ f) ∨
      ∀ n ∈ H, ∀ m ∈ H, ∀ k ∈ w, ZFSet.pair n k ∈ f → ZFSet.pair m k ∈ f → n = m) ∧
    ∀ F ∈ T, F ⊆ U → HasInjectionIn T F o →
      ∃ P ∈ U, ∀ A ∈ F, ∃ k ∈ w, ∀ n ∈ P, k ∈ n → n ∈ A

private theorem statement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Statement T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .ex ((subset 0 3).toPureFormula.and ((ultraAt_def 0 3 4).toPureFormula.and
    ((PureFormula.all ((isFunc 5 5 0).imp (bex 1 ((bex 6 (ball 1 (pair_mem 0 1 3))).or
      (ball 0 (ball 1 (ball 8 ((pair_mem 2 0 4).imp ((pair_mem 1 0 4).imp
        (eq 2 1))))))))).toPureFormula).and
    (.all ((subset 0 1).toPureFormula.imp ((PureFormula.hasInjectionIn 0 3).imp
      (bex 1 (ball 1 (bex 7 (ball 2 ((mem 1 0).imp (mem 0 2)))))).toPureFormula))))))

/-- A closed sentence expressing in every transitive model that there is a selective ultrafilter
with pseudointersections of `ℵ₁` members. -/
theorem SelectivePseudointersectionsIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M],
      Satisfies M φ ↔ SelectivePseudointersectionsIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2 statement_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open Set Cardinal Filter UniverseCode UltrafilterProperties

private noncomputable abbrev R := nat.pow

/-- The conditions for the family of members of a nonprincipal ultrafilter. -/
private def IsFree (S : Set (Set ℕ)) : Prop :=
  (∀ A ∈ S, ∀ k, ∃ n ∈ A, k < n) ∧ (∀ A ∈ S, ∀ B, A ⊆ B → B ∈ S) ∧
    (∀ A ∈ S, ∀ B ∈ S, ∃ C ∈ S, C ⊆ A ∧ C ⊆ B) ∧ ∀ A, A ∈ S ∨ ∃ B ∈ S, ∀ n ∈ A, n ∉ B

private theorem exists_ultrafilter_iff {Q : Set (Set ℕ) → Prop} :
    (∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite ∧ Q {A | A ∈ U}) ↔ ∃ S, IsFree S ∧ Q S := by
  constructor
  · rintro ⟨U, hU, h⟩
    refine ⟨_, ⟨fun A hA k ↦ ?_, fun A hA B hB ↦ mem_of_superset hA hB, fun A hA B hB ↦
      ⟨_, inter_mem hA hB, inter_subset_left, inter_subset_right⟩, fun A ↦ ?_⟩, h⟩
    · have := U.neBot
      have hk : (Iic k)ᶜ ∈ U := hU (finite_Iic k).compl_mem_cofinite
      obtain ⟨n, hn, hkn⟩ := U.nonempty_of_mem (inter_mem hA hk)
      exact ⟨n, hn, not_le.mp hkn⟩
    · refine (U.mem_or_compl_mem A).imp_right fun h ↦ ⟨_, h, fun n hn (hn' : n ∈ Aᶜ) ↦ hn' hn⟩
  · rintro ⟨S, ⟨h₁, h₂, h₃, h₄⟩, h⟩
    have hu : Set.univ ∈ S := (h₄ Set.univ).elim id fun ⟨B, hB, h⟩ ↦
      let ⟨n, hn, _⟩ := h₁ B hB 0
      (h n (mem_univ n) hn).elim
    let L : Filter ℕ :=
      { sets := S
        univ_sets := hu
        sets_of_superset := fun {A B} hA hB ↦ h₂ A hA B hB
        inter_sets := fun {A B} hA hB ↦
          let ⟨C, hC, hA', hB'⟩ := h₃ A hA B hB
          h₂ C hC _ (subset_inter hA' hB') }
    have hL (A : Set ℕ) : A ∈ L ↔ A ∈ S := Iff.rfl
    refine ⟨Ultrafilter.ofComplNotMemIff L fun A ↦ ?_, fun A hA ↦ ?_, h⟩
    · rw [hL, hL]
      constructor
      · intro hA
        obtain hA' | ⟨B, hB, h⟩ := h₄ A
        · exact hA'
        · exact (hA (h₂ B hB _ fun n hn hn' ↦ h n hn' hn)).elim
      · intro hA hA'
        obtain ⟨C, hC, h, h'⟩ := h₃ A hA _ hA'
        obtain ⟨n, hn, -⟩ := h₁ C hC 0
        exact h' hn (h hn)
    · change A ∈ S
      obtain hA' | ⟨B, hB, h⟩ := h₄ A
      · exact hA'
      · obtain ⟨m, hm⟩ := (mem_cofinite.mp hA).bddAbove
        obtain ⟨n, hn, hmn⟩ := h₁ B hB m
        by_cases hnA : n ∈ A
        · exact (h n hnA hn).elim
        · exact (hmn.not_ge (hm hnA)).elim

private theorem free_iff {S : Set (Set ℕ)} :
    IsFreeUltrafilterIn (univ : Set ZFSet.{0}) (R.subsetCode S) ↔ IsFree S := by
  simp only [IsFreeUltrafilterIn, IsFree, R.all_subset_iff, R.ex_subset_iff, R.all_iff,
    nat.all_iff]
  refine and_congr ?_ (and_congr ?_ (and_congr ?_ ?_))
  · exact forall₂_congr fun A _ ↦ forall_congr' fun k ↦ nat.ex_subset_iff.trans
      (exists_congr fun n ↦ and_congr_right fun _ ↦ nat_mem_nat)
  · exact forall₂_congr fun A _ ↦ forall_congr' fun B ↦
      imp_congr nat.subsetCode_subset_iff R.enc_mem
  · exact forall₂_congr fun A _ ↦ forall₂_congr fun B _ ↦ exists_congr fun C ↦
      and_congr_right fun _ ↦ and_congr nat.subsetCode_subset_iff nat.subsetCode_subset_iff
  · exact forall_congr' fun A ↦ or_congr R.enc_mem (exists_congr fun B ↦ and_congr_right fun _ ↦
      nat.all_subset_iff.trans (forall₂_congr fun n _ ↦ not_congr nat.enc_mem))

private theorem selective_iff {S : Set (Set ℕ)} :
    (∀ f ∈ (univ : Set ZFSet.{0}), ZFSet.IsFunc ZFSet.omega ZFSet.omega f →
      ∃ H ∈ R.subsetCode S, (∃ k ∈ ZFSet.omega, ∀ n ∈ H, ZFSet.pair n k ∈ f) ∨
        ∀ n ∈ H, ∀ m ∈ H, ∀ k ∈ ZFSet.omega,
          ZFSet.pair n k ∈ f → ZFSet.pair m k ∈ f → n = m) ↔
    ∀ f : ℕ → ℕ, ∃ H ∈ S, (∃ k, ∀ n ∈ H, f n = k) ∨ InjOn f H := by
  refine (forall_congr' fun f ↦ forall_prop_of_true (mem_univ f)).trans
    ((nat.all_graph_iff nat).trans (forall_congr' fun f ↦ R.ex_subset_iff.trans
      (exists_congr fun H ↦ and_congr_right fun _ ↦ or_congr ?_ ?_)))
  · exact nat.ex_iff.trans (exists_congr fun k ↦ nat.all_subset_iff.trans
      (forall₂_congr fun n _ ↦ nat.pair_mem_graph nat))
  · refine nat.all_subset_iff.trans (forall₂_congr fun n _ ↦ nat.all_subset_iff.trans
      (forall₂_congr fun m _ ↦ nat.all_iff.trans ?_))
    simp only [nat.pair_mem_graph nat]
    exact ⟨fun h he ↦ nat.inj (h _ he rfl), fun h k h₁ h₂ ↦ congrArg _ (h (h₁.trans h₂.symm))⟩

private theorem pseudo_iff {S : Set (Set ℕ)} :
    (∀ F ∈ (univ : Set ZFSet.{0}), F ⊆ R.subsetCode S →
      HasInjectionIn univ F (aleph1In (univ : Set ZFSet.{0})) →
        ∃ P ∈ R.subsetCode S, ∀ A ∈ F, ∃ k ∈ ZFSet.omega, ∀ n ∈ P, k ∈ n → n ∈ A) ↔
    ∀ F : Set (Set ℕ), #F ≤ ℵ₁ → (∀ A ∈ F, A ∈ S) → ∃ P ∈ S, ∀ A ∈ F, (P \ A).Finite := by
  have hf {P A : Set ℕ} : (∃ k ∈ ZFSet.omega.{0}, ∀ n ∈ R.enc P, k ∈ n → n ∈ R.enc A) ↔
      (P \ A).Finite := by
    rw [nat.ex_iff, Set.finite_iff_bddAbove]
    refine exists_congr fun k ↦ nat.all_subset_iff.trans ?_
    simp only [nat_mem_nat]
    constructor
    · intro h n hn
      by_contra! hk
      exact hn.2 (nat.enc_mem.mp (h n hn.1 hk))
    · intro h n hn hk
      by_contra hA
      exact hk.not_ge (h ⟨hn, fun h' ↦ hA (nat.enc_mem.mpr h')⟩)
  have h {F : Set (Set ℕ)} : (∃ P ∈ R.subsetCode S, ∀ A ∈ R.subsetCode F, ∃ k ∈ ZFSet.omega.{0},
      ∀ n ∈ P, k ∈ n → n ∈ A) ↔ ∃ P ∈ S, ∀ A ∈ F, (P \ A).Finite :=
    R.ex_subset_iff.trans (exists_congr fun P ↦ and_congr_right fun _ ↦
      R.all_subset_iff.trans (forall₂_congr fun A _ ↦ hf))
  constructor
  · intro H F hF hFS
    exact h.mp (H _ (mem_univ _) (R.subsetCode_subset_iff.mpr hFS) (R.small_iff.mpr hF))
  · intro H F _ hFS hF
    obtain ⟨F, rfl⟩ := (R.pow.mem_iff F).mp
      (mem_powersetIn_univ.mpr fun x hx ↦ R.subsetCode_subset S (hFS hx))
    exact h.mpr (H F (R.small_iff.mp hF) (R.subsetCode_subset_iff.mp hFS))

/-- In the universe of all sets the internal principle is `SU`. -/
theorem selectivePseudointersectionsIn_univ_iff :
    SelectivePseudointersectionsIn (Set.univ : Set ZFSet.{0}) ↔ UniversePrinciple.SU :=
  R.ex_sub_iff.trans ((exists_congr fun _ ↦ and_congr free_iff
    (and_congr selective_iff pseudo_iff)).trans exists_ultrafilter_iff.symm)

end Universe

end TopologyByExample.Forcing
