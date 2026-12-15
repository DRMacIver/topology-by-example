/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidTreeAttachment
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.NaturalsPowerMetacompact
public import TopologyByExample.Theorems.SeparableCompression
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Rigid spaces with a prescribed closed retract

The power of the discrete natural numbers gives a failure of countable metacompactness,
whereas the Stone–Čech compactification of the natural numbers gives a σ-compact example.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.RigidTreeAttachment

open Space

-- Both base spaces are separable; as global instances they let the attached spaces below
-- carry their topologies outside this file.
attribute [instance] NaturalsContinuumPower.separableSpace StoneCechNaturals.separableSpace

/-- The tree attached to the power of the natural numbers indexed by the unit interval. -/
abbrev Power := Space NaturalsContinuumPower

/-- The tree attached to the Stone–Čech compactification of the natural numbers. -/
abbrev Stone := Space (Ultrafilter ℕ)

namespace Power

/-- Normality would transfer to the closed copy of the original power. -/
theorem not_normal : ¬NormalSpace Power :=
  fun _ ↦ NaturalsContinuumPower.not_normalSpace base_closedEmbedding.normalSpace

/-- Countable metacompactness would likewise transfer. -/
theorem not_countablyMetacompact : ¬CountablyMetacompactSpace Power :=
  fun _ ↦ NaturalsPowerMetacompact.not_countablyMetacompactContinuum
    base_closedEmbedding.countablyMetacompactSpace

/-- The retract admits an unbounded continuous real function. -/
theorem not_pseudocompact : ¬PseudocompactSpace Power := fun _ ↦
  NaturalsContinuumPower.not_pseudocompactSpace
    (.of_surjective continuous_proj fun z ↦ ⟨base z, rfl⟩)

/-- Weak local compactness is inherited by closed subspaces. -/
theorem not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace Power := fun _ ↦
  NaturalsContinuumPower.not_weaklyLocallyCompactSpace
    base_closedEmbedding.weaklyLocallyCompactSpace

/-- The base contains a convergent sequence which does not stabilize. -/
theorem not_sequentiallyDiscrete : ¬SequentiallyDiscreteSpace Power := by
  intro h
  apply NaturalsContinuumPower.not_sequentiallyDiscreteSpace
  refine ⟨fun s x hx ↦ ?_⟩
  exact (h.eventually_eq_of_tendsto (base ∘ s) (base x)
    ((continuous_base.tendsto x).comp hx)).mono (fun _ he ↦ base.inj he)

/-- Countable local bases would restrict to countable local bases in the power. -/
theorem not_firstCountable : ¬FirstCountableTopology Power := fun _ ↦
  NaturalsContinuumPower.not_firstCountableTopology
    base_closedEmbedding.isEmbedding.firstCountableTopology

/-- The cardinality exceeds the continuum by the embedded power. -/
theorem continuum_lt : 𝔠 < #Power := by
  have h := Cardinal.mk_le_of_injective
    (base_closedEmbedding (Z := NaturalsContinuumPower)).injective
  rw [NaturalsContinuumPower.cardinality] at h
  exact (cantor _).trans_le h

/-- A coarser metric topology would be separable and have size at most continuum. -/
theorem not_submetrizable : ¬SubmetrizableSpace Power := by
  intro h
  have : SeparableCompression Power := SeparableCompression.of_separable
  exact continuum_lt.not_ge SeparableCompression.cardinality

/-- The closed embedding carries an uncountable discrete subspace into the extension. -/
theorem not_hereditarilySeparable : ¬HereditarilySeparableSpace Power := by
  intro h
  have : CountableSpread Power := countableSpread_of_hereditarilySeparable
  have : CountableSpread NaturalsContinuumPower :=
    countableSpread_of_embedding base_closedEmbedding.isEmbedding
  obtain ⟨D, _, hd, hc⟩ := NaturalsContinuumPower.closedDiscreteContinuum
  exact aleph0_lt_continuum.not_ge (hc.trans (mk_le_aleph0_iff.mpr
    (CountableSpread.out D hd).to_subtype))

end Power

namespace Stone

/-- The base is a closed copy of βℕ. -/
theorem containsBetaNat : ContainsBetaNat Stone :=
  ⟨base, base_closedEmbedding.isEmbedding⟩

/-- A countable tightness bound would restrict to βℕ. -/
theorem not_countablyTight : ¬CountablyTightSpace Stone := by
  have := containsBetaNat
  exact CompactHausdorff.containsBetaNat_not_countablyTight

end Stone

end TopologyByExample.RigidTreeAttachment
