/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardSeparation
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.SizeTwoGapResolutions

/-!
# Cardinal functions of standard spaces

Open singletons give the lower bounds for cellularity. At the added point
of a Fort space, any injective sequence of ordinary points gives a local
π-base of singletons. The cofinite and cocountable topologies instead
require large local π-bases at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open _root_.OnePoint

theorem cofinite_pseudocharacter : #(CofiniteTopology ℝ) ≤
    pseudocharacter (CofiniteTopology ℝ) :=
  mk_le_pseudocharacter (CofiniteTopology.of 0) fun _ ho hx ↦
    (CofiniteTopology.isOpen_iff.mp ho ⟨_, hx⟩).countable

theorem cofinite_piCharacter : (𝔠 : Cardinal) ≤ piCharacter (CofiniteTopology ℝ) :=
  mk_real.ge.trans (mk_congr CofiniteTopology.of).le |>.trans <|
    mk_le_piCharacter (CofiniteTopology.of (0 : ℝ)) fun _ ho hn ↦
    (CofiniteTopology.isOpen_iff.mp ho hn).countable

theorem cocountable_pseudocharacter :
    #(CocountableTopology ℝ) ≤ pseudocharacter (CocountableTopology ℝ) :=
  mk_le_pseudocharacter (CocountableTopology.of 0) fun _ ho hx ↦
    CocountableTopology.isOpen_iff.mp ho ⟨_, hx⟩

theorem cocountable_piCharacter :
    (𝔠 : Cardinal) ≤ piCharacter (CocountableTopology ℝ) :=
  mk_real.ge.trans (mk_congr CocountableTopology.of).le |>.trans <|
    mk_le_piCharacter (CocountableTopology.of (0 : ℝ)) fun _ ho ↦
    CocountableTopology.isOpen_iff.mp ho

theorem cocountable_hereditaryDensity : hereditaryDensity (CocountableTopology ℝ) ≤ ℵ₁ :=
  hereditaryDensity_le_aleph_one fun _ ho ↦ CocountableTopology.isOpen_iff.mp ho

theorem cocountable_networkWeight :
    networkWeight (CocountableTopology ℝ) = countableSeparation ℝ :=
  networkWeight_cocountable ℝ

open RealsCocountablePoint in
theorem cocountablePoint_pseudocharacter :
    (𝔠 : Cardinal) ≤ pseudocharacter RealsCocountablePoint := by
  refine mk_real.ge.trans ((mk_le_of_injective ofReal_injective).trans ?_)
  apply mk_le_pseudocharacter RealsCocountablePoint.infty
  intro U ho hx
  refine (((RealsCocountablePoint.isOpen_iff.mp ho).2 hx).image ofReal).mono ?_
  intro y hy
  rcases eq_infty_or_exists y with rfl | ⟨x, rfl⟩
  · exact (hy hx).elim
  exact ⟨x, hy, rfl⟩

theorem excludedPoint_cellularity : (𝔠 : Cardinal.{0}) ≤
    cellularity (OpenExtension (WithDiscreteTopology ℝ)) := by
  have h : #(WithDiscreteTopology ℝ) = 𝔠 :=
    (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real
  exact h.ge.trans (mk_le_cellularity_of_isolated OpenExtension.some_injective
    OpenExtension.isOpen_singleton_some)

theorem fort_cellularity :
    (𝔠 : Cardinal.{0}) ≤ cellularity (OnePoint (WithDiscreteTopology ℝ)) := by
  have h : #(WithDiscreteTopology ℝ) = 𝔠 :=
    (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real
  exact h.ge.trans (mk_le_cellularity_of_isolated OnePoint.coe_injective
    FortSpaces.isOpen_singleton_coe)

theorem fort_pseudocharacter : #(OnePoint (WithDiscreteTopology ℝ)) ≤
    pseudocharacter (OnePoint (WithDiscreteTopology ℝ)) := by
  apply mk_le_pseudocharacter ∞
  intro U ho hx
  exact (Filter.mem_cofinite.mp (FortSpaces.nhds_infty_le_cofinite (ho.mem_nhds hx))).countable

theorem fort_piCharacter_of_infinite {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    [Infinite X] : piCharacter (OnePoint X) = ℵ₀ := by
  refine le_antisymm (piCharacter_le_of_closure le_rfl ?_) (aleph0_le_piCharacter _)
  intro x hn
  cases x with
  | coe x => exact (hn (FortSpaces.isOpen_singleton_coe x)).elim
  | infty =>
    let f : ℕ → OnePoint X := OnePoint.some ∘ Infinite.natEmbedding X
    have hi : Function.Injective f := OnePoint.coe_injective.comp
      (Infinite.natEmbedding X).injective
    refine ⟨range f, le_aleph0_iff_set_countable.mpr (countable_range _), ?_,
      mem_closure_of_tendsto (FortSpaces.tendsto_infty_of_injective hi)
        (Filter.Eventually.of_forall fun n ↦ mem_range_self n)⟩
    rintro _ ⟨n, rfl⟩
    exact FortSpaces.isOpen_singleton_coe _

theorem fort_piCharacter : piCharacter (OnePoint (WithDiscreteTopology ℝ)) = ℵ₀ :=
  fort_piCharacter_of_infinite

open SizeTwoGapResolutions

theorem discrete_super : #DiscreteSuperContinuum = 2 ^ ((2 : Cardinal.{0}) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv SuperContinuum ⊥)]
  simp only [SuperContinuum, mk_set, mk_real]

theorem indiscrete_super : #(WithTopology SuperContinuum ⊤) = 2 ^ ((2 : Cardinal.{0}) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv SuperContinuum ⊤)]
  simp only [SuperContinuum, mk_set, mk_real]

end TopologyByExample.Cardinals.Standard
