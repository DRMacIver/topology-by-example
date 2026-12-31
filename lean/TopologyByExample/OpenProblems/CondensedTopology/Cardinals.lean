/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity

/-!
# Open splitting on the reals and cofinal families of small supports

Brian and Dow, *Small cardinals and small Efimov spaces* (arXiv:1901.06055),
Questions 6.2–6.4, ask for consistency. Each proposition states what must hold in
the proposed model. Their `𝔷` is `CompactaAndHomogeneity.minNoConvSeqWeight`.

Basak, Casarosa, Lambie-Hanson, Marun, Veličković and Vignati, *Higher derived limits,
Kurepa families and Chang's Conjecture* (arXiv:2611.18011), Definition 3.1 and
Question 5.3, ask about supports and traces bounded by the same regular cardinal.
Their Corollary 3.16 gives the families in the stated interval under `κ ^ (<κ) = κ`.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open scoped Cardinal

namespace TopologyByExample.OpenProblems.CondensedTopology

/-- Every infinite subset of the reals has infinitely many points on each side of
some member of this family of open sets. -/
def IsOpenSplittingFamily (𝒰 : Set (Set ℝ)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U) ∧
    ∀ A : Set ℝ, A.Infinite → ∃ U ∈ 𝒰, (A ∩ U).Infinite ∧ (A \ U).Infinite

/-- The open splitting number `𝔰(ℝ)` of Brian and Dow. -/
noncomputable def openSplittingNumber : Cardinal.{0} :=
  sInf {κ | ∃ 𝒰 : Set (Set ℝ), IsOpenSplittingFamily 𝒰 ∧ #𝒰 = κ}

/-- Brian–Dow 6.2. Is it consistent, relative to large cardinals, that the open splitting
number is strictly below the least weight of an infinite compact Hausdorff space without
nontrivial convergent sequences? -/
def OpenSplittingLtMinNoConvSeqWeight : Prop :=
  openSplittingNumber < CompactaAndHomogeneity.minNoConvSeqWeight

/-- Brian–Dow 6.3. Is it consistent that the open splitting number has countable cofinality? -/
def OpenSplittingCountableCofinality : Prop :=
  openSplittingNumber.ord.cof = ℵ₀

/-- Brian–Dow 6.4. Is it consistent that some set of positive Lebesgue outer measure
has cardinality strictly below the least weight of an infinite compact Hausdorff space
without nontrivial convergent sequences? -/
def NullUniformityLtMinNoConvSeqWeight : Prop :=
  CardinalCharacteristics.nullUniformityNumber < CompactaAndHomogeneity.minNoConvSeqWeight

/-- A cofinal κ-Kurepa family on `X`. The size bound on the traces applies separately
on each small set, with no bound imposed on the cardinality of the whole family. -/
def IsCofinalKurepaFamilyAt.{u} {X : Type u} (κ : Cardinal.{u}) (𝓕 : Set (Set X)) : Prop :=
  (∀ F ∈ 𝓕, #F ≤ κ) ∧
    (∀ A : Set X, #A ≤ κ → ∃ F ∈ 𝓕, A ⊆ F) ∧
    ∀ A : Set X, #A ≤ κ → #((fun F ↦ F ∩ A) '' 𝓕) ≤ κ

/-- Existence of a cofinal κ-Kurepa family on a set of cardinality θ. -/
def HasCofinalKurepaFamilyAt (κ θ : Cardinal.{0}) : Prop :=
  ∃ 𝓕 : Set (Set θ.ord.ToType), IsCofinalKurepaFamilyAt κ 𝓕

/-- Basak et al., Question 5.3, particular case. Does ZFC prove that there is a
cofinal ℵ₁-Kurepa family on ℵω? -/
def CofinalAlephOneKurepaOnAlephOmega : Prop :=
  HasCofinalKurepaFamilyAt ℵ₁ (Cardinal.aleph Ordinal.omega0)

/-- Basak et al., Question 5.3. Does ZFC prove that for every regular κ = ℵᵢ,
each θ from κ up to (but excluding) its κ-fold successor admits a cofinal κ-Kurepa family?
The upper endpoint has aleph index `i + κ.ord`. -/
def CofinalKurepaBelowIteratedSuccessor : Prop :=
  ∀ i : Ordinal.{0},
    let κ := Cardinal.aleph i
    Cardinal.IsRegular κ → ∀ θ : Cardinal.{0}, κ ≤ θ → θ < Cardinal.aleph (i + κ.ord) →
      HasCofinalKurepaFamilyAt κ θ

end TopologyByExample.OpenProblems.CondensedTopology
