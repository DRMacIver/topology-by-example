/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerRowsLocal
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CpTargetProducts
public import TopologyByExample.Theorems.TinyBundle049
public import TopologyByExample.Theorems.ClosedRefinements
import TopologyByExample.Theorems.LeafBundle026
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.TinyBundle001
import TopologyByExample.Theorems.TinyBundle045

/-!
# Spread, tightness and cellularity of row powers

The ccc holds at every exponent, whereas countable spread and countable
tightness both fail at every uncountable exponent.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.PowerRows

open WideLindelof

variable (m : Matrix) (A : Type)

/-- A row power is dense in the cube on all pairs of factors and columns. -/
theorem ccc :
    ∀ S : Set (Set (A → m.space)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have hd : DenseRange (Subtype.val : m.space → Row) := by
    rw [DenseRange, Subtype.range_val]
    exact dense m
  let f : (A × Column → Bool) → A → Row := fun u i x ↦ u (i, x)
  have hf : Continuous f :=
    continuous_pi fun i ↦ continuous_pi fun x ↦ continuous_apply (i, x)
  have hs : Surjective f := fun v ↦ ⟨uncurry v, rfl⟩
  exact ccc_of_isDenseInducing
    ⟨IsInducing.piMap fun _ : A ↦ IsInducing.subtypeVal, DenseRange.piMap fun _ ↦ hd⟩
    (ccc_of_continuous_surjective hf hs (ccc_pi_of_separable (Y := fun _ ↦ Bool)))

theorem not_spread [Uncountable A] : ¬ CountableSpread (A → m.space) :=
  fun _ ↦ not_countable (α := A) (countable_of_countableSpread_power (X := m.space))

theorem not_tight [Uncountable A] : ¬ CountablyTightSpace (A → m.space) :=
  PointwiseFunctionSpace.not_countablyTight_power

open Cardinal

/-- The obstruction in uncountable powers of the discrete naturals persists here. -/
theorem not_countablyMetacompact [Uncountable A] :
    ¬ CountablyMetacompactSpace (A → m.space) := by
  have hle : #(Ordinal.omega 1 : Ordinal.{0}).ToType ≤ #A := by
    rw [mk_toType, Ordinal.card_omega]
    exact aleph_one_le_iff.mpr aleph0_lt_mk
  obtain ⟨e⟩ := (le_def _ _).mp hle
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_nat_of_not_countablyCompact
    (not_countablyCompact m)
  intro h
  exact NaturalsPowerMetacompact.not_countablyMetacompactSpace_of_embedding e
    (IsClosedEmbedding.piMap fun _ : A ↦ hf).countablyMetacompactSpace

private theorem embeds_naturals (ha : #A = 𝔠) :
    ∃ f : NaturalsContinuumPower → (A → m.space), IsClosedEmbedding f := by
  obtain ⟨e⟩ := Cardinal.eq.mp (mk_unitInterval.trans ha.symm)
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_nat_of_not_countablyCompact
    (not_countablyCompact m)
  let g := Homeomorph.piCongrLeft (Y := fun _ : A ↦ ℕ) e
  exact ⟨_, (IsClosedEmbedding.piMap fun _ : A ↦ hf).comp g.isClosedEmbedding⟩

/-- The distance codes in the continuum power of the naturals give a closed
discrete subset in the continuum power of the rows. -/
theorem closed_discrete (ha : #A = 𝔠) :
    ∃ s : Set (A → m.space), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨g, hg⟩ := embeds_naturals m A ha
  obtain ⟨S, hS, hd, hs⟩ := NaturalsContinuumPower.closedDiscreteContinuum
  exact ⟨_, hg.isClosedMap _ hS, hd.image hg.isInducing,
    hs.trans_eq (mk_image_eq hg.injective).symm⟩

/-- The continuum power contains a closed separable subspace which fails
the Lindelöf property. -/
theorem not_metaLindelof (ha : #A = 𝔠) : ¬ MetaLindelofSpace (A → m.space) := by
  intro h
  obtain ⟨g, hg⟩ := embeds_naturals m A ha
  have := hg.metaLindelofSpace
  have := NaturalsContinuumPower.separableSpace
  have : LindelofSpace NaturalsContinuumPower := Refinements.lindelof_of_meta_separable
  have : ParacompactSpace NaturalsContinuumPower :=
    paracompactSpace_of_regularSpace_of_lindelofSpace
  exact NaturalsPowerMetacompact.not_countablyMetacompactContinuum inferInstance

end TopologyByExample.PowerRows
