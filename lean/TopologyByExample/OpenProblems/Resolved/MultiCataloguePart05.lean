/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Deklan Webster
-/
module

import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Order.WellQuasiOrder
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.Algebra.IsUniformGroup.Defs
import Mathlib.Topology.Order.SuccPred
public import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.DefinitionBridges
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Spaces.CompactHausdorffBatch7NyikosBella
import TopologyByExample.Spaces.CuratedPruningPass2Spaces
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Spaces.MarkedBalogh
import TopologyByExample.Spaces.OmegaOnePlusOne
import TopologyByExample.Spaces.OrderedRigidity
public import TopologyByExample.Spaces.RealcompactBetaBouquet
import TopologyByExample.Spaces.RealsContinuumPower
import TopologyByExample.Spaces.RigidWellOrderForest
public import TopologyByExample.Spaces.RudinTree
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ChainBases
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.ContractibleOrder
import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CountableObstructions
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryMainClosures
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.LocallyConnectedOrder
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.NoetherianDispersion
import TopologyByExample.Theorems.OrderedCountableClosed
import TopologyByExample.Theorems.OrderedTreeProperties
public import TopologyByExample.Theorems.PContinuumPointHomogeneity
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PerfectOrderParacompact
import TopologyByExample.Theorems.PiCharacterTransfers
public import TopologyByExample.Theorems.PointClosureGDelta
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RigidEnvelopeProperties
import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.WeightBounds
import TopologyByExample.Theorems.WeightConstructions
import TopologyByExample.Theorems.WellOrderUpperSets
import all TopologyByExample.Theorems.OrderMoreUpper
import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.CoverMore

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart05`

Consolidated from 25 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: NoetherianDispersion.lean
section _Consolidated_001

/-!
# Size obstructions for Noetherian spaces

Biconnected Noetherian spaces are finite. This also applies when a single point
disperses the space. For a countable dispersion set the complement is finite,
so the whole space is countable.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.NoetherianDispersion

open FrontierMined CompactHausdorff

/-- TBE-OP-7490 — biconnected, Noetherian, not anticompact. -/
public theorem op7490 : ¬ Curated100Frontier7490 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (⟨fun s _ ↦ s.toFinite⟩)

/-- TBE-OP-7676 — biconnected, Noetherian, not second countable. -/
public theorem op7676 : ¬ Curated100Frontier7676 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-7683 — biconnected, Noetherian, not first countable. -/
public theorem op7683 : ¬ Curated100Frontier7683 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-7707 — biconnected, Noetherian, not countable. -/
public theorem op7707 : ¬ Curated100Frontier7707 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-7737 — has a dispersion point, Noetherian, not second countable. -/
public theorem op7737 : ¬ Curated100Frontier7737 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-7776 — has a dispersion point, Noetherian, not cardinality at most
$2^{\mathfrak{c}}$. -/
public theorem op7776 : ¬ Curated100Frontier7776 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))

/-- TBE-OP-7806 — has a dispersion point, Noetherian, not weight at most $\mathfrak{c}$. -/
public theorem op7806 : ¬ Curated100Frontier7806 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (countable_weightAtMostContinuum)

/-- TBE-OP-7861 — has a dispersion point, Noetherian, not anticompact. -/
public theorem op7861 : ¬ Curated100Frontier7861 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (⟨fun s _ ↦ s.toFinite⟩)

/-- TBE-OP-8120 — has a dispersion point, Noetherian, not countable tightness. -/
public theorem op8120 : ¬ Curated100Frontier8120 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (⟨fun s _ h ↦ ⟨s, Subset.rfl, s.to_countable, h⟩⟩)

/-- TBE-OP-8157 — has a dispersion point, Noetherian, not cardinality less than $\mathfrak{c}$.
-/
public theorem op8157 : ¬ Curated100Frontier8157 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- TBE-OP-8169 — has a dispersion point, Noetherian, not Fréchet–Urysohn. -/
public theorem op8169 : ¬ Curated100Frontier8169 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8320 — has a dispersion point, Noetherian, not radial. -/
public theorem op8320 : ¬ Curated100Frontier8320 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (frechetUrysohn_radial)

/-- TBE-OP-8332 — has a dispersion point, Noetherian, not sequential. -/
public theorem op8332 : ¬ Curated100Frontier8332 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8343 — has a dispersion point, Noetherian, not hereditarily separable. -/
public theorem op8343 : ¬ Curated100Frontier8343 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (countable_hereditarilySeparable)

/-- TBE-OP-8498 — cardinality equal to $\mathfrak{c}$, has a dispersion point, Noetherian. -/
public theorem op8498 : ¬ Curated100Frontier8498 := by
  rintro ⟨X, _, h, _, _⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact (mk_le_aleph0.trans_lt aleph0_lt_continuum).ne h

/-- TBE-OP-8522 — has a countable dispersion set, Noetherian, not countable. -/
public theorem op8522 : ¬ Curated100Frontier8522 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8647 — biconnected, Noetherian, not cardinality less than $\mathfrak{c}$. -/
public theorem op8647 : ¬ Curated100Frontier8647 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- TBE-OP-8667 — biconnected, Noetherian, not Fréchet–Urysohn. -/
public theorem op8667 : ¬ Curated100Frontier8667 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8708 — biconnected, Noetherian, not separable. -/
public theorem op8708 : ¬ Curated100Frontier8708 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8761 — biconnected, Noetherian, not cardinality at most $2^{\mathfrak{c}}$. -/
public theorem op8761 : ¬ Curated100Frontier8761 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))

/-- TBE-OP-8762 — biconnected, Noetherian, not countable tightness. -/
public theorem op8762 : ¬ Curated100Frontier8762 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (⟨fun s _ h ↦ ⟨s, Subset.rfl, s.to_countable, h⟩⟩)

/-- TBE-OP-8852 — biconnected, Noetherian, not weight at most $\mathfrak{c}$. -/
public theorem op8852 : ¬ Curated100Frontier8852 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (countable_weightAtMostContinuum)

/-- TBE-OP-8868 — biconnected, Noetherian, not sequential. -/
public theorem op8868 : ¬ Curated100Frontier8868 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8869 — biconnected, Noetherian, not hereditarily separable. -/
public theorem op8869 : ¬ Curated100Frontier8869 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (countable_hereditarilySeparable)

/-- TBE-OP-9055 — biconnected, cardinality equal to $\mathfrak{c}$, Noetherian. -/
public theorem op9055 : ¬ Curated100Frontier9055 := by
  rintro ⟨X, _, _, h, _⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact (mk_le_aleph0.trans_lt aleph0_lt_continuum).ne h

/-- TBE-OP-9115 — biconnected, Noetherian, not path connected. -/
public theorem op9115 : ¬ Curated100Frontier9115 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (pathPreconnectedSpace_of_locallyPathConnectedSpace)

/-- TBE-OP-9270 — biconnected, Noetherian, not radial. -/
public theorem op9270 : ¬ Curated100Frontier9270 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (frechetUrysohn_radial)

/-- TBE-OP-9376 — biconnected, Noetherian, not P-space. -/
public theorem op9376 : ¬ Curated100Frontier9376 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (alexandrov_pSpace)

/-- TBE-OP-9496 — biconnected, Noetherian, not Baire. -/
public theorem op9496 : ¬ Curated100Frontier9496 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (SizeTwoGapResolutions.baireSpace_of_finite)

/-- TBE-OP-9525 — has a dispersion point, Noetherian, not P-space. -/
public theorem op9525 : ¬ Curated100Frontier9525 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (alexandrov_pSpace)

/-- TBE-OP-9877 — has a countable dispersion set, Noetherian, not cardinality at most
$2^{\mathfrak{c}}$. -/
public theorem op9877 : ¬ Curated100Frontier9877 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))

/-- TBE-OP-9881 — has a countable dispersion set, Noetherian, not cardinality less than
$\mathfrak{c}$. -/
public theorem op9881 : ¬ Curated100Frontier9881 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- TBE-OP-10026 — has a countable dispersion set, Noetherian, not hereditarily separable. -/
public theorem op10026 : ¬ Curated100Frontier10026 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (countable_hereditarilySeparable)

/-- TBE-OP-10090 — has a countable dispersion set, Noetherian, not weight at most
$\mathfrak{c}$. -/
public theorem op10090 : ¬ Curated100Frontier10090 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (countable_weightAtMostContinuum)

/-- TBE-OP-10379 — has a countable dispersion set, Noetherian, not countable tightness. -/
public theorem op10379 : ¬ Curated100Frontier10379 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (⟨fun s _ h ↦ ⟨s, Subset.rfl, s.to_countable, h⟩⟩)

/-- TBE-OP-10658 — cardinality equal to $\mathfrak{c}$, has a countable dispersion set,
Noetherian. -/
public theorem op10658 : ¬ Curated100Frontier10658 := by
  rintro ⟨X, _, h, _, _⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact (mk_le_aleph0.trans_lt aleph0_lt_continuum).ne h

/-- TBE-OP-10756 — has a countable dispersion set, Noetherian, not separable. -/
public theorem op10756 : ¬ Curated100Frontier10756 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (inferInstance)

end TopologyByExample.OpenProblems.Solutions.NoetherianDispersion

end _Consolidated_001

-- Source: NoetherianSemiregularNotNormal.lean
section _Consolidated_002

/-!
# A Noetherian semiregular space that is not normal

Let `P` be the five-point poset with minimal elements `a`, `b` and maximal elements `c₁`, `c₂`,
`c₃`, ordered by `a < c₁`, `a < c₂`, `b < c₂` and `b < c₃`, with the topology whose open sets
are the upper sets. The space is finite, hence Noetherian. The smallest neighbourhood `Ici x` of
each point `x` is regular open, so the regular open sets form a base and the space is
semiregular. The points `a` and `b` are closed, but every open set containing `a` and every open
set containing `b` contain `c₂`, so the space is not normal, and in particular not completely
normal. This answers TBE-OP-9426 and TBE-OP-9885 positively.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.NoetherianSemiregularNotNormal

open FrontierMined

/-- The five-point poset with `a < c₁`, `a < c₂`, `b < c₂` and `b < c₃`. -/
inductive FivePoint : Type
  /-- The minimal point below `c₁` and `c₂`. -/
  | a
  /-- The minimal point below `c₂` and `c₃`. -/
  | b
  /-- The maximal point above `a` only. -/
  | c₁
  /-- The maximal point above both `a` and `b`. -/
  | c₂
  /-- The maximal point above `b` only. -/
  | c₃
  deriving DecidableEq, Fintype

namespace FivePoint

/-- The order relation of `FivePoint`, as a Boolean function. -/
def leB : FivePoint → FivePoint → Bool
  | a, a | b, b | c₁, c₁ | c₂, c₂ | c₃, c₃ => true
  | a, c₁ | a, c₂ | b, c₂ | b, c₃ => true
  | _, _ => false

instance : PartialOrder FivePoint where
  le x y := leB x y = true
  le_refl x := by cases x <;> rfl
  le_trans x y z := by cases x <;> cases y <;> cases z <;> decide
  le_antisymm x y := by cases x <;> cases y <;> decide

instance : DecidableRel (α := FivePoint) (· ≤ ·) := fun x y ↦
  inferInstanceAs (Decidable (leB x y = true))

/-- `FivePoint` carries the upper set topology. -/
instance : TopologicalSpace FivePoint := Topology.upperSet FivePoint

instance : Topology.IsUpperSet FivePoint := ⟨rfl⟩

/-- In the upper set topology, a point lies in the interior of the closure of `s` if and only
if every point above it lies below some point of `s`. -/
theorem mem_interior_closure_iff {s : Set FivePoint} {x : FivePoint} :
    x ∈ interior (closure s) ↔ ∀ y, x ≤ y → ∃ z ∈ s, y ≤ z := by
  rw [← compl_compl (interior _), ← closure_compl, mem_compl_iff,
    Topology.IsUpperSet.closure_eq_lowerClosure, Topology.IsUpperSet.closure_eq_lowerClosure]
  simp only [SetLike.mem_coe, mem_lowerClosure, mem_compl_iff, not_exists, not_and]
  refine forall_congr' fun y ↦ ⟨fun h hxy ↦ ?_, fun h hs hxy ↦ ?_⟩
  · by_contra hne
    exact h (fun z hz hyz ↦ hne ⟨z, hz, hyz⟩) hxy
  · obtain ⟨z, hz, hyz⟩ := h hxy
    exact hs z hz hyz

/-- The smallest neighbourhood of each point is regular open. -/
theorem interior_closure_Ici (x : FivePoint) : interior (closure (Ici x)) = Ici x := by
  ext y
  rw [mem_interior_closure_iff, mem_Ici]
  simp only [mem_Ici]
  revert x y
  decide

instance : SemiregularSpace FivePoint := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun u hu ↦ ?_) fun x u hx hu ↦ ?_⟩
  · rw [← show interior (closure u) = u from hu]
    exact isOpen_interior
  · refine ⟨Ici x, interior_closure_Ici x, self_mem_Ici, fun y hy ↦ ?_⟩
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hu) hy hx

/-- `FivePoint` is not normal: the closed points `a` and `b` have no disjoint neighbourhoods. -/
theorem not_normalSpace : ¬NormalSpace FivePoint := by
  intro h
  have hclosed (x : FivePoint) (hx : ∀ y, y ≤ x → y = x) : IsClosed ({x} : Set FivePoint) :=
    Topology.IsUpperSet.isClosed_iff_isLower.2 fun y z hzy hy ↦ by
      rw [mem_singleton_iff] at hy ⊢
      subst hy
      exact hx z hzy
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
    normal_separation (hclosed a (by decide)) (hclosed b (by decide))
      (disjoint_singleton.2 (by decide))
  have hU' := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU
  have hV' := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV
  have h₁ : c₂ ∈ U := hU' (show a ≤ c₂ by decide) (haU rfl)
  have h₂ : c₂ ∈ V := hV' (show b ≤ c₂ by decide) (hbV rfl)
  exact hUV.notMem_of_mem_left h₁ h₂

end FivePoint

open FivePoint

/-- TBE-OP-9426. There is a Noetherian semiregular space that is not normal. -/
theorem op9426 : Curated100Frontier9426 :=
  ⟨FivePoint, inferInstance, inferInstance, inferInstance, not_normalSpace⟩

/-- TBE-OP-9885. There is a Noetherian semiregular space that is not completely normal. -/
theorem op9885 : Curated100Frontier9885 :=
  ⟨FivePoint, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_normalSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.NoetherianSemiregularNotNormal

end
end _Consolidated_002

-- Source: OdLikePlanarModels.lean
section _Consolidated_003

/-!
# Models of simple triods and four-ods

Explicit homeomorphisms relate the planar models to the finite coordinate-axis models.
They identify the four-od instance of Lewis’s hierarchy with the Cook–Ingram–Lelek question.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public noncomputable section

open Set Function TopologicalSpace
open TopologyByExample.OpenProblems
open Opit1GeneralContinuaAlgCp Opit2Ch18To37
namespace TopologyByExample.OpenProblems.Solutions.OdLike

namespace Od3

private abbrev K := ↥Opit1GeneralContinuaAlgCp.simpleTriodSet
private abbrev S := SimpleModSpace 3

private def signedArm (p : ℝ × ℝ) : Fin 3 → ℝ :=
  ![p.1, -p.1, p.2]

private lemma arm_le (p : K) (i : Fin 3) : signedArm p i ≤ 1 := by
  rcases p.property with h | h
  all_goals fin_cases i <;> simp [signedArm] <;> grind

private def arm (p : K) (i : Fin 3) : unitInterval :=
  ⟨max (signedArm p i) 0, le_max_right _ _, max_le (arm_le p i) zero_le_one⟩

private lemma arm_cont (i : Fin 3) : Continuous (fun p : K ↦ arm p i) := by
  apply Continuous.subtype_mk
  fin_cases i <;> dsimp [signedArm] <;> fun_prop

private def encode (p : K) : S :=
  ⟨arm p, by
    intro i j hi hj
    have hpos (k : Fin 3) (hk : arm p k ≠ 0) : 0 < signedArm p k := by
      contrapose! hk
      exact Subtype.ext (max_eq_right hk)
    have hi' := hpos i hi
    have hj' := hpos j hj
    rcases p.property with h | h
    all_goals fin_cases i <;> fin_cases j <;> simp_all [signedArm] <;> grind⟩

private def coords (a : S) : ℝ × ℝ :=
  ((a.val 0 : ℝ) - a.val 1, (a.val 2 : ℝ))

private lemma sparse (a : S) (i j : Fin 3) (h : i ≠ j) :
    (a.val i : ℝ) = 0 ∨ (a.val j : ℝ) = 0 := by
  by_contra! hn
  exact h (a.property i j (fun h ↦ hn.1 (congrArg Subtype.val h))
    (fun h ↦ hn.2 (congrArg Subtype.val h)))

private lemma decode_mem (a : S) : coords a ∈ Opit1GeneralContinuaAlgCp.simpleTriodSet := by
  change (_ ∧ _ ∧ _) ∨ (_ ∧ _ ∧ _) ∨ (_ ∧ _ ∧ _)
  dsimp [coords]
  have hb0 := (a.val 0).property
  have hb1 := (a.val 1).property
  have hs01 := sparse a 0 1 (by decide)
  have hb2 := (a.val 2).property
  have hs02 := sparse a 0 2 (by decide)
  have hs12 := sparse a 1 2 (by decide)
  grind

private def decode (a : S) : K := ⟨coords a, decode_mem a⟩

private lemma encode_decode (a : S) : encode (decode a) = a := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  have hb0 := (a.val 0).property
  have hb1 := (a.val 1).property
  have hs01 := sparse a 0 1 (by decide)
  have hb2 := (a.val 2).property
  have hs02 := sparse a 0 2 (by decide)
  have hs12 := sparse a 1 2 (by decide)
  fin_cases i <;> simp [encode, arm, signedArm, decode, coords, max_def] <;> grind

private lemma decode_encode (p : K) : decode (encode p) = p := by
  apply Subtype.ext
  apply Prod.ext
  all_goals
    rcases p.property with h | h
    all_goals simp [decode, coords, encode, arm, signedArm, max_def]; grind

/-- The planar model of the simple 3-od is homeomorphic to the coordinate-axis model. -/
def planarEquiv : ↥Opit1GeneralContinuaAlgCp.simpleTriodSet ≃ₜ SimpleModSpace 3 where
  toFun := encode
  invFun := decode
  left_inv := decode_encode
  right_inv := encode_decode
  continuous_toFun := (continuous_pi (fun i ↦ arm_cont i)).subtype_mk _
  continuous_invFun := by
    apply Continuous.subtype_mk
    unfold coords
    have h (i : Fin 3) : Continuous (fun a : S ↦ (a.val i : ℝ)) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)
    exact (h 0 |>.sub (h 1)).prodMk (h 2)

end Od3

namespace Od4

private abbrev K := ↥Opit1GeneralContinuaAlgCp.simpleFourOdSet
private abbrev S := SimpleModSpace 4

private def signedArm (p : ℝ × ℝ) : Fin 4 → ℝ :=
  ![p.1, -p.1, p.2, -p.2]

private lemma arm_le (p : K) (i : Fin 4) : signedArm p i ≤ 1 := by
  rcases p.property with h | h
  all_goals fin_cases i <;> simp [signedArm] <;> grind

private def arm (p : K) (i : Fin 4) : unitInterval :=
  ⟨max (signedArm p i) 0, le_max_right _ _, max_le (arm_le p i) zero_le_one⟩

private lemma arm_cont (i : Fin 4) : Continuous (fun p : K ↦ arm p i) := by
  apply Continuous.subtype_mk
  fin_cases i <;> dsimp [signedArm] <;> fun_prop

private def encode (p : K) : S :=
  ⟨arm p, by
    intro i j hi hj
    have hpos (k : Fin 4) (hk : arm p k ≠ 0) : 0 < signedArm p k := by
      contrapose! hk
      exact Subtype.ext (max_eq_right hk)
    have hi' := hpos i hi
    have hj' := hpos j hj
    rcases p.property with h | h
    all_goals fin_cases i <;> fin_cases j <;> simp_all [signedArm] <;> grind⟩

private def coords (a : S) : ℝ × ℝ :=
  ((a.val 0 : ℝ) - a.val 1, (a.val 2 : ℝ) - a.val 3)

private lemma sparse (a : S) (i j : Fin 4) (h : i ≠ j) :
    (a.val i : ℝ) = 0 ∨ (a.val j : ℝ) = 0 := by
  by_contra! hn
  exact h (a.property i j (fun h ↦ hn.1 (congrArg Subtype.val h))
    (fun h ↦ hn.2 (congrArg Subtype.val h)))

private lemma decode_mem (a : S) : coords a ∈ Opit1GeneralContinuaAlgCp.simpleFourOdSet := by
  change (_ ∧ _ ∧ _) ∨ (_ ∧ _ ∧ _)
  dsimp [coords]
  have hb0 := (a.val 0).property
  have hb1 := (a.val 1).property
  have hs01 := sparse a 0 1 (by decide)
  have hb2 := (a.val 2).property
  have hs02 := sparse a 0 2 (by decide)
  have hs12 := sparse a 1 2 (by decide)
  have hb3 := (a.val 3).property
  have hs03 := sparse a 0 3 (by decide)
  have hs13 := sparse a 1 3 (by decide)
  have hs23 := sparse a 2 3 (by decide)
  grind

private def decode (a : S) : K := ⟨coords a, decode_mem a⟩

private lemma encode_decode (a : S) : encode (decode a) = a := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  have hb0 := (a.val 0).property
  have hb1 := (a.val 1).property
  have hs01 := sparse a 0 1 (by decide)
  have hb2 := (a.val 2).property
  have hs02 := sparse a 0 2 (by decide)
  have hs12 := sparse a 1 2 (by decide)
  have hb3 := (a.val 3).property
  have hs03 := sparse a 0 3 (by decide)
  have hs13 := sparse a 1 3 (by decide)
  have hs23 := sparse a 2 3 (by decide)
  fin_cases i <;> simp [encode, arm, signedArm, decode, coords, max_def] <;> grind

private lemma decode_encode (p : K) : decode (encode p) = p := by
  apply Subtype.ext
  apply Prod.ext
  all_goals
    rcases p.property with h | h
    all_goals simp [decode, coords, encode, arm, signedArm, max_def]; grind

/-- The planar model of the simple 4-od is homeomorphic to the coordinate-axis model. -/
def planarEquiv : ↥Opit1GeneralContinuaAlgCp.simpleFourOdSet ≃ₜ SimpleModSpace 4 where
  toFun := encode
  invFun := decode
  left_inv := decode_encode
  right_inv := encode_decode
  continuous_toFun := (continuous_pi (fun i ↦ arm_cont i)).subtype_mk _
  continuous_invFun := by
    apply Continuous.subtype_mk
    unfold coords
    have h (i : Fin 4) : Continuous (fun a : S ↦ (a.val i : ℝ)) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)
    exact (h 0 |>.sub (h 1)).prodMk ((h 2).sub (h 3))

end Od4

/-- Composing with a target homeomorphism preserves the fibers of each approximating map. -/
theorem kLike_congr {A B X : Type} [TopologicalSpace A] [TopologicalSpace B] [MetricSpace X]
    (e : A ≃ₜ B) (h : IsKLikeContinuum A X) : IsKLikeContinuum B X := by
  refine ⟨h.1, fun ε hε ↦ ?_⟩
  obtain ⟨f, hf, hsur, hd⟩ := h.2 ε hε
  refine ⟨e ∘ f, e.continuous.comp hf, e.surjective.comp hsur, fun b x y hx hy ↦ ?_⟩
  exact hd (f x) x y rfl (e.injective (hy.trans hx.symm))

/-- The fourth level of the simple-od hierarchy gives the Cook–Ingram–Lelek example. -/
theorem hierarchy_implies_four_triod :
    LewisAtriodicNOdLikeHierarchy → CookIngramLelekAtriodicSimpleFourOdNotTriodLike := by
  intro h
  obtain ⟨X, m, ha, h4, h3⟩ := h 3 (by decide)
  exact ⟨X, m, ha, kLike_congr Od4.planarEquiv.symm h4, fun h ↦ h3 (kLike_congr Od3.planarEquiv h)⟩
assert_standard_axioms hierarchy_implies_four_triod
end TopologyByExample.OpenProblems.Solutions.OdLike

end
end _Consolidated_003

-- Source: OrderedBlocks.lean
section _Consolidated_004

/-!
# A linearly ordered P-space with no point-finite refinement

Take the lexicographic sum of integer blocks indexed by the ordinals below
ω₂. Delete the negative integers in precisely those blocks whose index has
uncountable cofinality. Only the first points of these blocks can be
nonisolated. A countable intersection of their neighbourhoods still covers
a left-hand tail, giving a P-space.

Cover this space by bounded initial segments. A point-finite refinement
would assign to each block index i an upper bound g(i) on the indices
reached by sets containing its zero. Take an increasing ω₁-sequence of
indices, each beyond all earlier bounds. At its supremum a, any open set
containing the first point of the block must contain some earlier zero,
contradicting the bound at that zero.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Order

namespace TopologyByExample.OpenProblems.Solutions.OrderedBlocks

open FrontierMined

private abbrev J : Type := (aleph 1).ord.ToType
private abbrev K : Type := (succ (aleph 1)).ord.ToType

private theorem small_bound {A B : Type} [LinearOrder B] (h : #A < Order.cof B)
    (f : A → B) : ∃ b, ∀ a, f a < b := by
  have hn : ¬IsCofinal (range f) := fun hc ↦
    h.not_ge ((Order.cof_le hc).trans mk_range_le)
  obtain ⟨b, hb⟩ := not_isCofinal_iff.mp hn
  exact ⟨b, fun a ↦ hb _ (mem_range_self a)⟩

private theorem bound_J (f : ℕ → J) : ∃ j, ∀ n, f n < j := by
  refine small_bound ?_ f
  rw [mk_nat, Ordinal.cof_toType, isRegular_aleph_one.cof_ord]
  exact aleph0_lt_aleph_one

private theorem bound_K {A : Type} (ha : #A ≤ #J) (f : A → K) :
    ∃ b, ∀ a, f a < b := by
  refine small_bound (ha.trans_lt ?_) f
  rw [mk_ord_toType, Ordinal.cof_toType, (isRegular_succ (aleph0_le_aleph 1)).cof_ord]
  exact lt_succ _

private def Good (a : K) : Prop := (∃ b, b < a) ∧
  ∀ f : ℕ → K, (∀ n, f n < a) → ∃ b < a, ∀ n, f n < b

private theorem limit (g : K → K) :
    ∃ a, Good a ∧ ∀ b < a, ∃ i < a, b < i ∧ g i < a := by
  classical
  have hJ : Nonempty J := by
    apply mk_ne_zero_iff.mp
    rw [mk_ord_toType]
    exact (aleph_pos _).ne'
  obtain ⟨j₀⟩ := hJ
  let step (j : J) (F : ∀ i, i < j → K) : K :=
    (bound_K (mk_subtype_le (· < j)) (fun i ↦ max (F i i.property) (g (F i i.property)))).choose
  let f := wellFounded_lt.fix (C := fun _ : J ↦ K) step
  have inc (i j : J) (h : i < j) : max (f i) (g (f i)) < f j := by
    rw [show f j = step j (fun k _ ↦ f k) from wellFounded_lt.fix_eq step j]
    exact (bound_K (mk_subtype_le (· < j)) (fun k ↦ max (f k) (g (f k)))).choose_spec ⟨i,h⟩
  let S := upperBounds (range f)
  have hs : S.Nonempty := by
    obtain ⟨b, hb⟩ := bound_K le_rfl f
    exact ⟨b, by rintro _ ⟨j, rfl⟩; exact (hb j).le⟩
  let a := wellFounded_lt.min S hs
  have ha : a ∈ S := wellFounded_lt.min_mem S hs
  have gt (i) : max (f i) (g (f i)) < a := by
    obtain ⟨j, hj⟩ := bound_J (fun _ ↦ i)
    exact (inc i j (hj 0)).trans_le (ha (mem_range_self _))
  have co (b) (hb : b < a) : ∃ i, b < f i := by
    by_contra! h
    exact wellFounded_lt.not_lt_min S (by rintro _ ⟨j, rfl⟩; exact h j) hb
  refine ⟨a, ⟨⟨_, gt j₀⟩, ?_⟩, ?_⟩
  · intro u hu
    choose i hi using fun n ↦ co _ (hu n)
    obtain ⟨j, hj⟩ := bound_J i
    exact ⟨f j, (le_max_left _ _).trans_lt (gt j),
      fun n ↦ (hi n).trans ((le_max_left _ _).trans_lt (inc _ _ (hj n)))⟩
  · intro b hb
    obtain ⟨j, hj⟩ := co _ hb
    exact ⟨f j, (le_max_left _ _).trans_lt (gt j), hj, (le_max_right _ _).trans_lt (gt j)⟩


private abbrev X := {p : K ×ₗ ℤ // Good (ofLex p).1 → 0 ≤ (ofLex p).2}

private noncomputable instance : TopologicalSpace X := Preorder.topology X
private instance : OrderTopology X := ⟨rfl⟩

private def idx (x : X) := (ofLex x.val).1
private def num (x : X) := (ofLex x.val).2
private def zero (a : K) : X := ⟨toLex (a, 0), fun _ ↦ le_rfl⟩

private theorem lt {x y : X} : x < y ↔ idx x < idx y ∨ idx x = idx y ∧ num x < num y :=
  Prod.Lex.lt_iff

private theorem idx_mono : Monotone idx := by
  intro x y h
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  exact (lt.mp h).elim LT.lt.le fun e ↦ e.1.le

private theorem le_of_idx {x y : X} (h : idx x = idx y) (k : num x ≤ num y) : x ≤ y :=
  Prod.Lex.le_iff.mpr (.inr ⟨h, k⟩)

private theorem left (x : X) :
    (∃ y, y < x) ∧ ∀ f : ℕ → X, (∀ n, f n < x) → ∃ y < x, ∀ n, f n ≤ y := by
  by_cases hx : Good (idx x) ∧ num x = 0
  · obtain ⟨a, ha⟩ := hx.1.1
    refine ⟨⟨zero a, lt.mpr (.inl ha)⟩, fun f hf ↦ ?_⟩
    have hh (n) : idx (f n) < idx x := by
      rcases lt.mp (hf n) with h | ⟨e,h⟩
      · exact h
      have hp : 0 ≤ num (f n) := (f n).property (show Good (idx (f n)) from e.symm ▸ hx.1)
      exact (h.not_ge (hx.2.le.trans hp)).elim
    obtain ⟨b, hb, h⟩ := hx.1.2 _ hh
    exact ⟨zero b, lt.mpr (.inl hb), fun n ↦ (lt.mpr (.inl (h n))).le⟩
  · have hprev : Good (idx x) → 0 ≤ num x - 1 := by
      intro h
      have : 0 ≤ num x := x.property h
      have : num x ≠ 0 := fun e ↦ hx ⟨h, e⟩
      omega
    let y : X := ⟨toLex (idx x, num x - 1), hprev⟩
    have hy : y < x := lt.mpr (.inr ⟨rfl, sub_one_lt _⟩)
    refine ⟨⟨_, hy⟩, fun f hf ↦ ⟨y, hy, fun n ↦ ?_⟩⟩
    rcases lt.mp (hf n) with h | ⟨e,h⟩
    · exact ((lt (x := f n) (y := y)).mpr (.inl h)).le
    · exact le_of_idx e (show num (f n) ≤ num x - 1 by omega)

private theorem tail {x y : X} (h : y < x) : Ioc y x ∈ 𝓝 x := by
  let z : X := ⟨toLex (idx x, num x + 1), fun h ↦
    (show 0 ≤ num x from x.property h).trans (le_add_of_nonneg_right zero_le_one)⟩
  have hz : x < z := lt.mpr (.inr ⟨rfl, lt_add_one _⟩)
  refine Filter.mem_of_superset (Ioo_mem_nhds h hz) fun w hw ↦ ⟨hw.1, ?_⟩
  rcases lt.mp hw.2 with h | ⟨e,h⟩
  · exact ((lt (x := w) (y := x)).mpr (.inl h)).le
  · change num w < num x + 1 at h
    exact le_of_idx e (by omega)

private instance : PSpace X where
  isOpen_of_isGδ S hs := by
    obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    choose f hf hsub using fun n ↦ exists_Ioc_subset_of_mem_nhds
      ((hu n).mem_nhds (mem_iInter.mp hx n)) (left x).1
    obtain ⟨y, hy, h⟩ := (left x).2 f hf
    exact Filter.mem_of_superset (tail hy) fun _ hz ↦ mem_iInter.mpr fun n ↦
      hsub n ⟨(h n).trans_lt hz.1, hz.2⟩

private instance : SequentiallyDiscreteSpace X := PSpace.sequentiallyDiscreteSpace
private instance : AnticompactSpace X := anticompactSpace_of_pSpace_of_t1Space

private theorem not_meta : ¬MetacompactSpace X := by
  intro h
  let U (x : X) := Iio x
  have ho : ∀ u ∈ range U, IsOpen u := by rintro _ ⟨x, rfl⟩; exact isOpen_Iio
  have hc : ⋃₀ range U = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    let z : X := ⟨toLex (idx x, num x + 1), fun h ↦
      (show 0 ≤ num x from x.property h).trans (le_add_of_nonneg_right zero_le_one)⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self z, lt.mpr (.inr ⟨rfl, lt_add_one _⟩)⟩
  obtain ⟨V, hv, he, hf, hr⟩ := h.pointFinite_refinement _ ho hc
  have bound (v : V) : ∃ i : K, ∀ x ∈ v.val, idx x ≤ i := by
    obtain ⟨_, ⟨y, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨idx y, fun _ hx ↦ idx_mono (le_of_lt (hs hx))⟩
  choose B hB using bound
  have hK : Nonempty K := mk_ne_zero_iff.mp (by rw [mk_ord_toType]; exact (succ_pos _).ne')
  choose g hg using fun i : K ↦ ((hf (zero i)).image B).bddAbove
  obtain ⟨a, ha, h⟩ := limit g
  obtain ⟨v, hV, hva⟩ := mem_sUnion.mp (show zero a ∈ ⋃₀ V by rw [he]; trivial)
  obtain ⟨y, hy, hsub⟩ := exists_Ioc_subset_of_mem_nhds
    ((hv v hV).mem_nhds hva) (left _).1
  have hb : idx y < a := by
    rcases lt.mp hy with h | ⟨e,h⟩
    · exact h
    exact ((show 0 ≤ num y from y.property (show Good (idx y) from e.symm ▸ ha)).not_gt h).elim
  obtain ⟨i, hi, hbi, hgi⟩ := h _ hb
  have hvi : zero i ∈ v := hsub
    ⟨lt.mpr (.inl hbi), ((lt (x := zero i) (y := zero a)).mpr (.inl hi)).le⟩
  exact hgi.not_ge ((hB ⟨v, hV⟩ _ hva).trans (hg i (mem_image_of_mem B
    (show (⟨v, hV⟩ : V) ∈ {u : V | zero i ∈ u.val} from hvi))))

private theorem not_para : ¬ParacompactSpace X := fun _ ↦ not_meta inferInstance
private theorem not_hered : ¬HereditarilyParacompactSpace X :=
  fun _ ↦ not_para CompactHausdorff.hereditarilyParacompact_paracompact

public section

/-- TBE-OP-7439. Linearly ordered, sequentially discrete, not paracompact. -/
theorem op7439 : Curated100Frontier7439 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_para⟩

/-- TBE-OP-8133. Linearly ordered, sequentially discrete, not hereditarily paracompact. -/
theorem op8133 : Curated100Frontier8133 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_hered⟩

/-- TBE-OP-8204. Linearly ordered, $P$-space, not paracompact. -/
theorem op8204 : Curated100Frontier8204 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_para⟩

/-- TBE-OP-8243. Anticompact, linearly ordered, not paracompact. -/
theorem op8243 : Curated100Frontier8243 :=
  ⟨X, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_para⟩

/-- TBE-OP-8515. Linearly ordered, $P$-space, not metacompact. -/
theorem op8515 : Curated100Frontier8515 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_meta⟩

/-- TBE-OP-8547. Anticompact, linearly ordered, not metacompact. -/
theorem op8547 : Curated100Frontier8547 :=
  ⟨X, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_meta⟩

/-- TBE-OP-8605. Linearly ordered, sequentially discrete, not metacompact. -/
theorem op8605 : Curated100Frontier8605 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_meta⟩

/-- TBE-OP-9054. Anticompact, linearly ordered, not hereditarily paracompact. -/
theorem op9054 : Curated100Frontier9054 :=
  ⟨X, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_hered⟩

/-- TBE-OP-9735. Linearly ordered, $P$-space, not hereditarily paracompact. -/
theorem op9735 : Curated100Frontier9735 :=
  ⟨X, inferInstance, ⟨inferInstance, inferInstance⟩, inferInstance, not_hered⟩

end

end TopologyByExample.OpenProblems.Solutions.OrderedBlocks

end _Consolidated_004

-- Source: OrderedRigidity.lean
section _Consolidated_005

/-!
# Rigid spaces with an order topology

The same order on finite words supplies all the witnesses below. Distinct
regular labels determine how many points are needed to approach each word,
so every homeomorphism fixes every word. All countable sets are closed,
while each vertex is approached from both sides.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.OrderedRigidity

open FrontierMined Spaces.OrderedTree

private theorem ordered : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- TBE-OP-6766 — nontrivial, linearly orderable, rigid. -/
theorem op6766 : Curated100Frontier6766 :=
  ⟨X, inferInstance, inferInstance, ordered, inferInstance⟩

/-- TBE-OP-6866 — linearly orderable, rigid, not sequential. -/
theorem op6866 : Curated100Frontier6866 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSequential closed crowded⟩

/-- TBE-OP-6894 — linearly orderable, rigid, not countable chain condition. -/
theorem op6894 : Curated100Frontier6894 :=
  ⟨X, inferInstance, ordered, inferInstance,
    notCCC⟩

/-- TBE-OP-6959 — linearly orderable, rigid, not Lindelöf. -/
theorem op6959 : Curated100Frontier6959 :=
  ⟨X, inferInstance, ordered, inferInstance,
    notLindelof⟩

/-- TBE-OP-7077 — linearly orderable, rigid, not separable. -/
theorem op7077 : Curated100Frontier7077 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSeparable closed⟩

/-- TBE-OP-7123 — linearly orderable, rigid, not perfectly normal. -/
theorem op7123 : Curated100Frontier7123 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notPerfectlyNormal closed crowded⟩

/-- TBE-OP-7216 — linearly orderable, rigid, not cardinality at most $2^{\mathfrak{c}}$. -/
theorem op7216 : Curated100Frontier7216 :=
  ⟨X, inferInstance, ordered, inferInstance,
    huge.not_ge⟩

/-- TBE-OP-7346 — linearly orderable, rigid, not weight at most $\mathfrak{c}$. -/
theorem op7346 : Curated100Frontier7346 :=
  ⟨X, inferInstance, ordered, inferInstance,
    notWeight⟩

/-- TBE-OP-7412 — linearly orderable, rigid, not countable. -/
theorem op7412 : Curated100Frontier7412 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notCountable⟩

/-- TBE-OP-7540 — linearly orderable, rigid, not second countable. -/
theorem op7540 : Curated100Frontier7540 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSecondCountable closed⟩

/-- TBE-OP-7728 — linearly orderable, rigid, not compact. -/
theorem op7728 : Curated100Frontier7728 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notCompact closed⟩

/-- TBE-OP-7874 — linearly orderable, rigid, not has a σ-locally finite base. -/
theorem op7874 : Curated100Frontier7874 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSigmaLocallyFiniteBase closed crowded⟩

/-- TBE-OP-7883 — linearly orderable, rigid, not completely metrizable. -/
theorem op7883 : Curated100Frontier7883 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notCompletelyMetrizable closed crowded⟩

/-- TBE-OP-7888 — linearly orderable, rigid, not σ-locally compact. -/
theorem op7888 : Curated100Frontier7888 :=
  ⟨X, inferInstance, ordered, inferInstance,
    fun h ↦ CountableClosed.notSigmaCompact closed h.1⟩

/-- TBE-OP-7919 — linearly orderable, rigid, not Baire. -/
theorem op7919 : Curated100Frontier7919 :=
  ⟨X, inferInstance, ordered, inferInstance,
    notBaire⟩

/-- TBE-OP-8006 — linearly orderable, rigid, not weakly locally compact. -/
theorem op8006 : Curated100Frontier8006 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notWeaklyLocallyCompact closed crowded⟩

/-- TBE-OP-8018 — linearly orderable, rigid, not σ-compact. -/
theorem op8018 : Curated100Frontier8018 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSigmaCompact closed⟩

/-- TBE-OP-8062 — linearly orderable, rigid, not CW-complex. -/
theorem op8062 : Curated100Frontier8062 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notCW closed crowded⟩

/-- TBE-OP-8190 — linearly orderable, rigid, not sequentially compact. -/
theorem op8190 : Curated100Frontier8190 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSeqCompact closed⟩

/-- TBE-OP-8251 — linearly orderable, rigid, not cardinality less than $\mathfrak{c}$. -/
theorem op8251 : Curated100Frontier8251 :=
  ⟨X, inferInstance, ordered, inferInstance,
    ((Cardinal.cantor _).trans huge).le.not_gt⟩

/-- TBE-OP-8261 — linearly orderable, rigid, not extremally disconnected. -/
theorem op8261 : Curated100Frontier8261 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notExtremallyDisconnected⟩

/-- TBE-OP-8389 — linearly orderable, rigid, not locally arc connected. -/
theorem op8389 : Curated100Frontier8389 :=
  ⟨X, inferInstance, ordered, inferInstance,
    (fun _ ↦ CountableClosed.notLocallyInjectivelyPathConnected closed crowded inferInstance)⟩

/-- TBE-OP-8445 — linearly orderable, rigid, not path connected. -/
theorem op8445 : Curated100Frontier8445 :=
  ⟨X, inferInstance, ordered, inferInstance,
    fun _ ↦ CountableClosed.notPreconnected closed inferInstance⟩

/-- TBE-OP-8710 — linearly orderable, rigid, not submetrizable. -/
theorem op8710 : Curated100Frontier8710 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notSubmetrizable closed crowded⟩

/-- TBE-OP-8728 — linearly orderable, rigid, not locally connected. -/
theorem op8728 : Curated100Frontier8728 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notLocallyConnected closed crowded⟩

/-- TBE-OP-8778 — linearly orderable, rigid, not connected. -/
theorem op8778 : Curated100Frontier8778 :=
  ⟨X, inferInstance, ordered, inferInstance,
    CountableClosed.notPreconnected closed⟩

end TopologyByExample.OpenProblems.Solutions.OrderedRigidity

end
end _Consolidated_005

-- Source: OrdinalGrid.lean
section _Consolidated_006

/-!
# A rigid Noetherian P-space that is not radial

Adjoin a greatest point to the grid ω₁ × ω₂ in its product order.
The open sets are the upper sets other than the singleton at the top.
Regularity of the two cardinals gives the P-space property, while the
difference in cofinalities prevents a well-ordered family in the grid
from tending to the new point.

Every subset has only finitely many minimal elements, which ensures
compactness. Rigidity follows because an order automorphism preserves
the longer of the two axes, then each horizontal row.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.OrdinalGrid

open FrontierMined

private abbrev A := (ℵ₁ : Cardinal.{0}).ord.ToType
private abbrev B := (Order.succ ℵ₁ : Cardinal.{0}).ord.ToType
private abbrev Grid := A × B
private abbrev X := WithTop Grid

private theorem sizeA : #A = ℵ₁ := mk_ord_toType _
private theorem sizeB : #B = Order.succ ℵ₁ := mk_ord_toType _

private theorem cofA : Order.cof A = ℵ₁ :=
  (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord

private theorem cofB : Order.cof B = Order.succ ℵ₁ :=
  (Ordinal.cof_toType _).trans (isRegular_succ aleph0_lt_aleph_one.le).cof_ord

private theorem bound {I J : Type} [LinearOrder J] (f : I → J) (h : #I < Order.cof J) :
    ∃ b : J, ∀ i, f i < b := by
  by_contra! he
  have hc : IsCofinal (range f) := by
    intro b
    obtain ⟨i, hi⟩ := he b
    exact ⟨_, mem_range_self i, hi⟩
  exact h.not_ge ((Order.cof_le hc).trans mk_range_le)

noncomputable local instance botA : OrderBot A :=
  have : Nonempty A := mk_ne_zero_iff.mp (by
    rw [sizeA]
    exact (aleph0_pos.trans aleph0_lt_aleph_one).ne')
  WellFoundedLT.toOrderBot A

noncomputable local instance botB : OrderBot B := WellFoundedLT.toOrderBot B

local instance gridTopology : TopologicalSpace X where
  IsOpen U := IsUpperSet U ∧ (⊤ ∈ U → ∃ p : Grid, (p : X) ∈ U)
  isOpen_univ := ⟨isUpperSet_univ, fun _ ↦ ⟨⊥, trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨b, hb⟩ := hV.2 h.2
    exact ⟨a ⊔ b, hU.1 (WithTop.coe_le_coe.mpr le_sup_left) ha,
      hV.1 (WithTop.coe_le_coe.mpr le_sup_right) hb⟩
  isOpen_sUnion S hS := by
    refine ⟨isUpperSet_sUnion (fun U h ↦ (hS U h).1), fun h ↦ ?_⟩
    obtain ⟨U, hU, ht⟩ := mem_sUnion.mp h
    obtain ⟨a, ha⟩ := (hS U hU).2 ht
    exact ⟨a, mem_sUnion.mpr ⟨U, hU, ha⟩⟩

private theorem tail (p : Grid) : IsOpen (Ici (p : X)) :=
  ⟨IsUpperSet.Ici _, fun _ ↦ ⟨p, self_mem_Ici⟩⟩

private instance : PSpace X where
  isOpen_of_isGδ := by
    intro S h
    obtain ⟨U, ho, rfl⟩ := h.eq_iInter_nat
    refine ⟨isUpperSet_iInter (fun n ↦ (ho n).1), fun ht ↦ ?_⟩
    choose p hp using fun n ↦ (ho n).2 (mem_iInter.mp ht n)
    obtain ⟨a, ha⟩ := bound (fun n ↦ (p n).1) (by rw [cofA, mk_nat]; exact aleph0_lt_aleph_one)
    obtain ⟨b, hb⟩ := bound (fun n ↦ (p n).2) (by
      rw [cofB, mk_nat]
      exact aleph0_lt_aleph_one.trans (Order.lt_succ _))
    exact ⟨(a, b), mem_iInter.mpr fun n ↦
      (ho n).1 (WithTop.coe_le_coe.mpr ⟨(ha n).le, (hb n).le⟩) (hp n)⟩

private theorem no_limit {S : Type} [LinearOrder S] [Nonempty S] (p : S → Grid)
    (hc : Tendsto (fun s ↦ (p s : X)) atTop (𝓝 ⊤)) : False := by
  have stages (a : A) : ∃ s : S, ∀ t ≥ s, a ≤ (p t).1 := by
    obtain ⟨s, hst⟩ := eventually_atTop.mp
      (hc.eventually ((tail (a, ⊥)).mem_nhds (mem_Ici.mpr le_top)))
    refine ⟨s, fun t hts ↦ ?_⟩
    have he : ((a, ⊥) : Grid) ≤ p t :=
      WithTop.coe_le_coe.mp (hst t hts)
    exact he.1
  choose s hs' using stages
  obtain ⟨b, hb⟩ := bound (fun a ↦ (p (s a)).2) (by rw [sizeA, cofB]; exact Order.lt_succ _)
  obtain ⟨u, hu⟩ := eventually_atTop.mp
    (hc.eventually ((tail (⊥, b)).mem_nhds (mem_Ici.mpr le_top)))
  obtain ⟨a, ha⟩ := bound (fun _ : Unit ↦ (p u).1) (by
    rw [cofA]
    exact mk_le_aleph0.trans_lt aleph0_lt_aleph_one)
  have hl : u < s a := lt_of_not_ge fun he ↦ (ha ()).not_ge (hs' a u he)
  have he : ((⊥, b) : Grid) ≤ p (s a) :=
    WithTop.coe_le_coe.mp (hu (s a) hl.le)
  exact (hb a).not_ge he.2

private theorem not_radial : ¬RadialSpace X := by
  intro h
  let T := range fun p : Grid ↦ (p : X)
  have ht : ⊤ ∈ closure T := by
    apply mem_closure_iff.mpr
    intro U ho hu
    obtain ⟨p, hp⟩ := ho.2 hu
    exact ⟨_, hp, mem_range_self p⟩
  obtain ⟨S, hne, lo, wf, hs, hc⟩ := h.out T ⊤ ht
  choose p hp using fun s : S ↦ hs s.property
  exact no_limit p (hc.congr fun s ↦ (hp s).symm)

private theorem wqo : WellQuasiOrderedLE X := by
  refine ⟨fun f ↦ ?_⟩
  by_cases h : ∃ n, f (n+1) = ⊤
  · obtain ⟨n, hn⟩ := h
    exact ⟨n, n + 1, Nat.lt_succ_self _, hn.symm ▸ le_top⟩
  push Not at h
  let g (n) := (f (n+1)).untop (h n)
  obtain ⟨m, n, hmn, he⟩ := wellQuasiOrdered_le g
  refine ⟨m+1, n+1, Nat.succ_lt_succ hmn, ?_⟩
  simpa only [g, WithTop.coe_untop] using WithTop.coe_le_coe.mpr he

private instance : NoetherianSpace X := by
  rw [noetherianSpace_iff_isCompact]
  intro S
  let M := {x : X | Minimal (· ∈ S) x}
  have := wqo
  have hm : M.Finite := WellQuasiOrderedLE.finite_of_isAntichain (by
    intro x hx y hy hne hle
    exact hne (le_antisymm hle (hy.2 hx.1 hle)))
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  obtain ⟨t, ht⟩ := hm.isCompact.elim_finite_subcover U ho (fun _ h ↦ hcov h.1)
  refine ⟨t, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hmin⟩ := exists_minimal_le_of_wellFoundedLT (· ∈ S) x hx
  obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (ht hmin)
  exact mem_iUnion₂.mpr ⟨i, hi, (ho i).1 hy hu⟩

private instance : HereditarilyLindelofSpace X :=
  ⟨fun S _ ↦ (noetherianSpace_iff_isCompact.mp inferInstance S).isLindelof⟩

private instance : LocallyCompactSpace X where
  local_compact_nhds _ N h := ⟨N, h, subset_rfl, noetherianSpace_iff_isCompact.mp inferInstance N⟩

private instance : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace


/- On the longer axis each point has a linearly ordered principal ideal.
An order automorphism taking any such point off the axis would embed
the entire long axis into the short axis. -/
private theorem axes (e : Grid ≃o Grid) (b : B) :
    (e (⊥, b)).1 = ⊥ ∨ (e (⊥, b)).2 = ⊥ := by
  let p := e (⊥, b)
  have chain (x y : Grid) (hx : x ≤ p) (hy : y ≤ p) : x ≤ y ∨ y ≤ x := by
    have hx' : (e.symm x).1 ≤ ⊥ := (e.symm_apply_le.mpr hx).1
    have hy' : (e.symm y).1 ≤ ⊥ := (e.symm_apply_le.mpr hy).1
    rcases le_total (e.symm x).2 (e.symm y).2 with h | h
    · exact Or.inl (e.symm.le_iff_le.mp ⟨hx'.trans bot_le, h⟩)
    · exact Or.inr (e.symm.le_iff_le.mp ⟨hy'.trans bot_le, h⟩)
  rcases chain (p.1, ⊥) (⊥, p.2) ⟨le_rfl, bot_le⟩ ⟨bot_le, le_rfl⟩ with h | h
  · exact Or.inl (le_antisymm h.1 bot_le)
  · exact Or.inr (le_antisymm h.2 bot_le)

private theorem long_axis (e : Grid ≃o Grid) (b : B) : (e (⊥, b)).1 = ⊥ := by
  by_contra hn
  have short (c : B) : (e (⊥, c)).2 = ⊥ := by
    rcases axes e (max b c) with h | h
    · exact (hn (le_antisymm (((e.monotone
        (show ((⊥, b) : Grid) ≤ (⊥, max b c) from ⟨le_rfl, le_max_left _ _⟩)).1).trans h.le)
        bot_le)).elim
    · exact le_antisymm (((e.monotone
        (show ((⊥, c) : Grid) ≤ (⊥, max b c) from ⟨le_rfl, le_max_right _ _⟩)).2).trans h.le)
        bot_le
  have hi : Function.Injective (fun c : B ↦ (e (⊥, c)).1) := by
    intro x y h
    exact (Prod.mk.inj (e.injective (Prod.ext h ((short x).trans (short y).symm)))).2
  have hle := mk_le_of_injective hi
  rw [sizeA, sizeB] at hle
  exact (Order.lt_succ _).not_ge hle

private theorem axis_le (e : Grid ≃o Grid) (b : B) : (⊥, b) ≤ e (⊥, b) := by
  have h : StrictMono (fun c : B ↦ (e (⊥, c)).2) := by
    intro c d hcd
    refine lt_of_not_ge fun hdc ↦ hcd.not_ge (e.le_iff_le.mp
      (show e (⊥, d) ≤ e (⊥, c) from ?_)).2
    exact ⟨(long_axis e d).le.trans bot_le, hdc⟩
  exact ⟨bot_le, h.le_apply⟩

private theorem snd_fixed (e : Grid ≃o Grid) (p : Grid) : (e p).2 = p.2 := by
  have le (g : Grid ≃o Grid) (x : Grid) : x.2 ≤ (g x).2 :=
    ((axis_le g x.2).trans (g.monotone (show (⊥, x.2) ≤ x from ⟨bot_le, le_rfl⟩))).2
  exact le_antisymm (by simpa using le e.symm (e p)) (le e p)

private theorem grid_fixed (e : Grid ≃o Grid) (p : Grid) : e p = p := by
  have le (g : Grid ≃o Grid) (x : Grid) : x ≤ g x := by
    have h : StrictMono (fun a : A ↦ (g (a, x.2)).1) := by
      intro a b hab
      refine lt_of_not_ge fun hba ↦ hab.not_ge (g.le_iff_le.mp
        (show g (b, x.2) ≤ g (a, x.2) from ?_)).1
      exact ⟨hba, by rw [snd_fixed, snd_fixed]⟩
    exact ⟨h.le_apply, (snd_fixed g x).ge⟩
  exact le_antisymm (by simpa using le e.symm (e p)) (le e p)

private theorem fixed (e : X ≃o X) (x : X) : e x = x := by
  induction x using WithTop.recTopCoe with
  | top => exact e.map_top
  | coe p =>
    have maps (g : X ≃o X) (q : Grid) : ∃ r : Grid, g q = r := by
      have hl := g.strictMono (WithTop.coe_lt_top q)
      rw [g.map_top] at hl
      exact ⟨_, (WithTop.coe_untop _ hl.ne).symm⟩
    choose f hf using maps e
    choose r hr using maps e.symm
    let g : Grid ≃o Grid := {
      toFun := f
      invFun := r
      left_inv := fun q ↦ WithTop.coe_injective (by
        rw [← hr, ← hf, OrderIso.symm_apply_apply])
      right_inv := fun q ↦ WithTop.coe_injective (by
        rw [← hf, ← hr, OrderIso.apply_symm_apply])
      map_rel_iff' := by
        intro a b
        change f a ≤ f b ↔ a ≤ b
        rw [← WithTop.coe_le_coe, ← hf, ← hf, e.le_iff_le, WithTop.coe_le_coe] }
    exact (hf p).trans (congrArg (fun q : Grid ↦ (q : X)) (grid_fixed g p))

private theorem order (x y : X) : x ≤ y ↔ ∀ U : Set X, IsOpen U → x ∈ U → y ∈ U := by
  refine ⟨fun h _ ho ↦ ho.1 h, fun h ↦ ?_⟩
  induction x using WithTop.recTopCoe with
  | coe a => exact h _ (tail a) self_mem_Ici
  | top =>
    induction y using WithTop.recTopCoe with
    | top => exact le_rfl
    | coe b =>
      obtain ⟨c, hc⟩ := exists_gt b.2
      have he : ((⊥, c) : Grid) ≤ b :=
        WithTop.coe_le_coe.mp (h _ (tail (⊥, c)) (mem_Ici.mpr le_top))
      exact (hc.not_ge he.2).elim

private instance : RigidSpace X where
  out e := by
    have mono (f : X ≃ₜ X) {x y} (h : x ≤ y) : f x ≤ f y :=
      (order _ _).mpr fun U ho hx ↦ (order _ _).mp h _ (ho.preimage f.continuous) hx
    let g : X ≃o X := {
      toEquiv := e.toEquiv
      map_rel_iff' := by
        intro x y
        change e x ≤ e y ↔ x ≤ y
        exact ⟨fun h ↦ by simpa using mono e.symm h, mono e⟩ }
    exact Homeomorph.ext (fixed g)

public section

/-- TBE-OP-9020. Noetherian, P-space, not radial. -/
theorem op9020 : Curated100Frontier9020 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9248. Noetherian, rigid, not radial. -/
theorem op9248 : Curated100Frontier9248 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9568. Locally compact, P-space, not radial. -/
theorem op9568 : Curated100Frontier9568 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9981. P-space, rigid, not radial. -/
theorem op9981 : Curated100Frontier9981 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10081. Core-compact, P-space, not radial. -/
theorem op10081 : Curated100Frontier10081 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10441. Hereditarily Lindelöf, P-space, not radial. -/
theorem op10441 : Curated100Frontier10441 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

end

end TopologyByExample.OpenProblems.Solutions.OrdinalGrid

end _Consolidated_006

-- Source: OrdinalWeight.lean
section _Consolidated_007


/-!
# Long well-orders in the upper topology

Every nonempty open set has a least element and hence belongs to every
basis. Distinct points below the last produce distinct open rays. We
also consider the cofinite and cocountable topologies for the variants
involving paths and sequences.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.OrdinalWeight

open FrontierMined RightOrderSourceRepresentatives CompactHausdorff
open SizeTwoGapResolutions WithUpper

private abbrev X (A : Type) := WithUpper (WithTop A)

variable {A : Type} [LinearOrder A] [WellFoundedLT A]

private instance : NoetherianSpace (X A) := upper_noetherian
private instance : HereditarilyLindelofSpace (X A) := hereditarilyLindelofSpace_of_noetherian
private instance : SoberSpace (X A) := upper_sober fun S _ ↦ by
  obtain ⟨x,hx,hs⟩ := WellFounded.has_min (wellFounded_lt (α := WithTop A))
    (upperBounds S) ⟨⊤,fun _ _ ↦ le_top⟩
  exact ⟨x,hx,fun y hy ↦ le_of_not_gt (hs y hy)⟩

private instance : WellFilteredSpace (X A) := wellFilteredSpace_of_soberSpace

omit [WellFoundedLT A] in
private theorem hyper : PreirreducibleSpace (X A) := by
  constructor
  intro U V hu hv hU hV
  obtain ⟨x,_,hx⟩ := hU
  obtain ⟨y,_,hy⟩ := hV
  exact ⟨max x y,trivial,IsUpper.isUpperSet_of_isOpen hu (le_max_left _ _) hx,
    IsUpper.isUpperSet_of_isOpen hv (le_max_right _ _) hy⟩

omit [WellFoundedLT A] in
private theorem complete_normal : CompletelyNormalSpace (X A) := by
  constructor
  intro S T hS hT
  rcases S.eq_empty_or_nonempty with rfl|⟨x,hx⟩
  · simp
  rcases T.eq_empty_or_nonempty with rfl|⟨y,hy⟩
  · simp
  rcases le_total x y with h|h
  · exact (disjoint_left.mp hT hx (closure_mono (singleton_subset_iff.mpr hy)
      (by rw [IsUpper.closure_singleton]; exact h))).elim
  exact (disjoint_left.mp hS (closure_mono (singleton_subset_iff.mpr hx)
    (by rw [IsUpper.closure_singleton]; exact h)) hy).elim

private theorem rigid : RigidSpace (X A) := by
  constructor
  intro e
  let f : WithTop A ≃o WithTop A := {
    toEquiv := (toUpper.trans e.toEquiv).trans toUpper.symm
    map_rel_iff' := by
      intro x y
      change e (toUpper x) ≤ e (toUpper y) ↔ toUpper x ≤ toUpper y
      rw [← IsUpper.specializes_iff,← IsUpper.specializes_iff]
      exact e.isEmbedding.isInducing.specializes_iff }
  ext x
  exact congrArg toUpper (DFunLike.congr_fun (Subsingleton.elim f (OrderIso.refl _)) (ofUpper x))

private theorem lower (h : 𝔠 < #A) : ¬WeightAtMostContinuum (X A) := by
  intro hw
  obtain ⟨B,hb,hc⟩ := hw.out
  let r (a : A) := Ioi (toUpper (a : WithTop A))
  have mem (a : A) : r a ∈ B := by
    have wf : WellFoundedLT (X A) := inferInstanceAs (WellFoundedLT (WithTop A))
    obtain ⟨x,hx,hm⟩ := WellFounded.has_min wf (r a)
      ⟨toUpper (⊤ : WithTop A),WithTop.coe_lt_top a⟩
    obtain ⟨U,hu,hs,hsu⟩ := hb.exists_subset_of_mem_open hx isOpen_Ioi
    rw [← Set.Subset.antisymm hsu (fun z hz ↦
      IsUpper.isUpperSet_of_isOpen (hb.isOpen hu) (le_of_not_gt (hm z hz)) hs)]
    exact hu
  let f (a : A) : B := ⟨r a,mem a⟩
  have hf : Function.Injective f := by
    intro a b he
    have h' : r a = r b := congrArg Subtype.val he
    apply le_antisymm
    · by_contra! hba
      have hh : toUpper (a : WithTop A) ∈ r b := WithTop.coe_lt_coe.mpr hba
      rw [← h'] at hh
      exact lt_irrefl (toUpper (a : WithTop A)) hh
    by_contra! hab
    have hh : toUpper (b : WithTop A) ∈ r a := WithTop.coe_lt_coe.mpr hab
    rw [h'] at hh
    exact lt_irrefl (toUpper (b : WithTop A)) hh
  exact h.not_ge ((mk_le_of_injective hf).trans hc)

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType
private abbrev K : Type := ((2 : Cardinal) ^ 𝔠).ord.ToType

private theorem large : 2 ^ 𝔠 < #J := by
  rw [mk_ord_toType]
  exact Order.lt_succ _

private theorem size : ¬ #(X J) ≤ 2 ^ 𝔠 :=
  (large.trans_le (mk_le_of_injective (f := fun j : J ↦ toUpper (j : WithTop J))
    (toUpper.injective.comp WithTop.coe_injective))).not_ge

private theorem upper : #(X K) ≤ 2 ^ 𝔠 := by
  change #(Option K) ≤ 2 ^ 𝔠
  rw [mk_option, mk_ord_toType, add_one_eq (aleph0_le_continuum.trans (cantor 𝔠).le)]

private theorem weight : ¬WeightAtMostContinuum (X K) :=
  lower (by rw [mk_ord_toType]; exact cantor _)

private abbrev Co := CofiniteTopology J
private abbrev Cc := CocountableTopology J

private instance : Uncountable J := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans large)

private instance : InjectivelyPathConnectedSpace Co :=
  ArcExampleCoverage.cofinite_arc ((cantor _).le.trans large.le)
private instance : HereditarilyLindelofSpace Co := hereditarilyLindelofSpace_of_noetherian
private instance : HereditarilyLindelofSpace Cc := CoverMore.cocountable J
private instance : SequentiallyDiscreteSpace Cc := AnticompactSpace.sequentiallyDiscreteSpace

private theorem no_co : ¬WeightAtMostContinuum Co := fun _ ↦
  large.not_ge ((mk_congr (CofiniteTopology.of (X := J))).le.trans
    weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum)

private theorem no_cc : ¬WeightAtMostContinuum Cc := fun _ ↦
  large.not_ge ((mk_congr (WithTopology.equiv J (cocountableTopology J))).symm.le.trans
    weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum)


/-- TBE-OP-8138. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op8138 : Curated100Frontier8138 :=
  ⟨X K,inferInstance,inferInstance,inferInstance,weight⟩

/-- TBE-OP-9972. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op9972 : Curated100Frontier9972 :=
  ⟨X K,inferInstance,complete_normal,hyper,weight⟩

/-- TBE-OP-10031. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10031 : Curated100Frontier10031 :=
  ⟨X K,inferInstance,inferInstance,inferInstance,weight⟩

/-- TBE-OP-10109. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10109 : Curated100Frontier10109 :=
  ⟨X K,inferInstance,inferInstance,inferInstance,weight⟩

/-- TBE-OP-10426. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10426 : Curated100Frontier10426 :=
  ⟨X K,inferInstance,upper,inferInstance,weight⟩

/-- TBE-OP-10740. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10740 : Curated100Frontier10740 :=
  ⟨X K,inferInstance,complete_normal,inferInstance,weight⟩

/-- TBE-OP-10827. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10827 : Curated100Frontier10827 :=
  ⟨X K,inferInstance,upper,inferInstance,weight⟩

/-- TBE-OP-10943. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10943 : Curated100Frontier10943 :=
  ⟨X K,inferInstance,upper,rigid,weight⟩

/-- TBE-OP-8848. The upper topology on a very long well-order with a top. -/
public theorem op8848 : Curated100Frontier8848 :=
  ⟨X J,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-9878. The upper topology on a very long well-order with a top. -/
public theorem op9878 : Curated100Frontier9878 :=
  ⟨X J,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-8720. A cofinite space admits injective paths. -/
public theorem op8720 : Curated100Frontier8720 :=
  ⟨Co,inferInstance,inferInstance,inferInstance,no_co⟩

/-- TBE-OP-10654. A cofinite space admits injective paths. -/
public theorem op10654 : Curated100Frontier10654 :=
  ⟨Co,inferInstance,inferInstance,inferInstance,no_co⟩

/-- TBE-OP-9243. The cocountable topology on a large index set. -/
public theorem op9243 : Curated100Frontier9243 :=
  ⟨Cc,inferInstance,inferInstance,inferInstance,no_cc⟩

/-- TBE-OP-10094. The cocountable topology on a large index set. -/
public theorem op10094 : Curated100Frontier10094 :=
  ⟨Cc,inferInstance,inferInstance,inferInstance,no_cc⟩

/-- TBE-OP-10258. The cocountable topology on a large index set. -/
public theorem op10258 : Curated100Frontier10258 :=
  ⟨Cc,inferInstance,inferInstance,sequentiallyDiscrete_not_hasNontrivialConvergentSequence,no_cc⟩

/-- TBE-OP-10279. The cocountable topology on a large index set. -/
public theorem op10279 : Curated100Frontier10279 :=
  ⟨Cc,inferInstance,inferInstance,inferInstance,no_cc⟩

end TopologyByExample.OpenProblems.Solutions.OrdinalWeight

end _Consolidated_007

-- Source: PathOrders.lean
section _Consolidated_008

/-!
# Size bounds and local properties of linearly ordered spaces

In an order topology, a path joining two endpoints covers the interval
between them. Thus each bounded interval has cardinality at most continuum
and cannot contain uncountably many pairwise disjoint nonempty open sets.

If no family indexed by the reals is cofinal we can recursively choose a strictly
increasing sequence of continuum many disjoint open intervals and still
bound them all above. This contradicts the second observation. Applying the
same argument to the reversed order bounds the cardinality of the space,
and hence its weight.

The local compactness and first countability consequences use the existing
theorems on locally connected and path-connected orders.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.PathOrders

open FrontierMined

variable {X : Type} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

private theorem cofinal [PathPreconnectedSpace X] (a : X) :
    ∃ f : ℝ → X, ∀ x, ∃ i, x ≤ f i := by
  classical
  by_contra! h
  choose bound hb using h
  let next (x : X) := bound (fun _ ↦ x)
  have hn (x : X) : x < next x := hb (fun _ ↦ x) 0
  let step (i : ℝ) (F : ∀ j, WellOrderingRel j i → X) :=
    bound (fun j ↦ if hji : WellOrderingRel j i then next (next (F j hji)) else a)
  have wf : WellFounded (WellOrderingRel : ℝ → ℝ → Prop) := WellOrderingRel.isWellOrder.wf
  let f := wf.fix (C := fun _ ↦ X) step
  have hstart (i) : a < f i := by
    have hs := hb (fun j ↦ if _ : WellOrderingRel j i then next (next (f j)) else a) i
    rw [show f i = step i (fun j _ ↦ f j) from wf.fix_eq step i]
    simpa [step, wf.irrefl.irrefl i] using hs
  have hinc (i j) (hij : WellOrderingRel i j) : next (next (f i)) < f j := by
    have hs := hb (fun k ↦ if _ : WellOrderingRel k j then next (next (f k)) else a) i
    rw [show f j = step j (fun k _ ↦ f k) from wf.fix_eq step j]
    simpa [step, hij] using hs
  let b := bound (fun i ↦ next (next (f i)))
  obtain ⟨p⟩ := PathPreconnectedSpace.joined a b
  have hp : Icc a b ⊆ range p :=
    (isPreconnected_range p.continuous).Icc_subset ⟨0, p.source⟩ ⟨1, p.target⟩
  obtain ⟨D, hc, hd⟩ := exists_countable_dense I
  have hit (i) : ∃ t : D, p t ∈ Ioo (f i) (next (next (f i))) := by
    obtain ⟨t, ht⟩ := hp (show next (f i) ∈ Icc a b from
      ⟨((hstart i).trans (hn _)).le, ((hn _).trans (hb (fun k ↦ next (next (f k))) i)).le⟩)
    obtain ⟨s, hs, hsd⟩ := hd.inter_open_nonempty _
      ((isOpen_Ioo (a := f i) (b := next (next (f i)))).preimage p.continuous)
      ⟨t, by rw [mem_preimage, ht]; exact ⟨hn _, hn _⟩⟩
    exact ⟨⟨s, hsd⟩, hs⟩
  choose t ht using hit
  have hne (i j) (hij : WellOrderingRel i j) : t i ≠ t j :=
    fun h ↦ (((ht i).2.trans (hinc i j hij)).trans (ht j).1).ne (by rw [h])
  have hi : Function.Injective t := fun i j hij ↦
    Std.Trichotomous.trichotomous (r := WellOrderingRel) i j
      (fun h ↦ hne i j h hij) (fun h ↦ hne j i h hij.symm)
  have : Countable D := hc
  exact not_countable (Function.Injective.countable hi)

private theorem interval_size [PathPreconnectedSpace X] (a b : X) : #(Icc a b) ≤ 𝔠 := by
  obtain ⟨p⟩ := PathPreconnectedSpace.joined a b
  have hp : Icc a b ⊆ range p :=
    (isPreconnected_range p.continuous).Icc_subset ⟨0, p.source⟩ ⟨1, p.target⟩
  exact (mk_le_mk_of_subset hp).trans (mk_range_le.trans
    ((mk_subtype_le _).trans mk_real.le))

private theorem union_size {X : Type} (S : ℝ × ℝ → Set X) (hs : ∀ i, #(S i) ≤ 𝔠) :
    #(⋃ i, S i) ≤ 𝔠 := by
  have hr : #(ℝ × ℝ) = 𝔠 := by
    rw [mk_prod, mk_real, lift_id, mul_eq_self aleph0_le_continuum]
  refine (mk_iUnion_le S).trans ?_
  rw [hr]
  have hk : (⨆ i, #(S i)) ≤ 𝔠 := ciSup_le hs
  exact (mul_le_mul' le_rfl hk).trans (mul_eq_self aleph0_le_continuum).le

private theorem card [PathPreconnectedSpace X] : #X ≤ 𝔠 := by
  rcases isEmpty_or_nonempty X with h | ⟨⟨a⟩⟩
  · simp
  obtain ⟨f, hf⟩ := cofinal a
  have : PathPreconnectedSpace Xᵒᵈ := (inferInstance : PathPreconnectedSpace X)
  obtain ⟨g, hg⟩ := cofinal (OrderDual.toDual a)
  let S (p : ℝ × ℝ) := Icc (OrderDual.ofDual (g p.1)) (f p.2)
  have hc : (⋃ p, S p) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := hg (OrderDual.toDual x)
    obtain ⟨j, hj⟩ := hf x
    exact mem_iUnion.mpr ⟨(i, j), hi, hj⟩
  rw [← mk_univ, ← hc]
  exact union_size S fun p ↦ interval_size (OrderDual.ofDual (g p.1)) (f p.2)

private theorem weight (h : #X ≤ 𝔠) : WeightAtMostContinuum X :=
  ⟨ClopenPatterns.WeightAtMost.order aleph0_le_continuum h⟩

public section

/-- Locally connected orders are locally compact Hausdorff and hence locally relatively compact. -/
theorem op7361 : ¬Curated100Frontier7361 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_locallyConnectedSpace_orderTopology
  exact h inferInstance

/-- Simply connected orders are locally compact. -/
theorem op7411 : ¬Curated100Frontier7411 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_preconnectedSpace_orderTopology
  exact h inferInstance

/-- Simply connected orders are Baire. -/
theorem op7504 : ¬Curated100Frontier7504 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_preconnectedSpace_orderTopology
  exact h inferInstance

/-- Simply connected orders are first countable and hence sequential. -/
theorem op7700 : ¬Curated100Frontier7700 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : PathPreconnectedSpace Y := ⟨PathConnectedSpace.joined⟩
  have : FirstCountableTopology Y := firstCountableTopology_of_pathPreconnected_orderTopology
  exact h inferInstance

/-- The fixed point property implies preconnectedness and hence the Baire property in orders. -/
theorem op7955 : ¬Curated100Frontier7955 := by
  rintro ⟨Y, _, _, ⟨o, ho⟩, h⟩
  have : PreconnectedSpace Y := PolishSpaces.fixedPointProperty_preconnected
  have : LocallyCompactSpace Y := locallyCompactSpace_of_preconnectedSpace_orderTopology
  exact h inferInstance

/-- Locally connected orders are Baire. -/
theorem op8447 : ¬Curated100Frontier8447 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_locallyConnectedSpace_orderTopology
  exact h inferInstance

/-- Preconnected orders are Baire. -/
theorem op8470 : ¬Curated100Frontier8470 := by
  rintro ⟨Y, _, _, ⟨o, ho⟩, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_preconnectedSpace_orderTopology
  exact h inferInstance

/-- Arc-connected orders have weight at most continuum. -/
theorem op9552 : ¬Curated100Frontier9552 := by
  rintro ⟨Y, _, _, ⟨o, ho⟩, h⟩
  exact h (weight card)

/-- Simply connected orders have cardinality at most continuum. -/
theorem op9630 : ¬Curated100Frontier9630 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : PathPreconnectedSpace Y := ⟨PathConnectedSpace.joined⟩
  exact h (card.trans (cantor _).le)

/-- Arc-connected orders have cardinality at most continuum. -/
theorem op9673 : ¬Curated100Frontier9673 := by
  rintro ⟨Y, _, _, ⟨o, ho⟩, h⟩
  exact h (card.trans (cantor _).le)

/-- Orders of size continuum have weight at most continuum. -/
theorem op9786 : ¬Curated100Frontier9786 := by
  rintro ⟨Y, _, he, ⟨o, ho⟩, h⟩
  exact h (weight he.le)

/-- Simply connected orders have weight at most continuum. -/
theorem op10105 : ¬Curated100Frontier10105 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : PathPreconnectedSpace Y := ⟨PathConnectedSpace.joined⟩
  exact h (weight card)

end

end TopologyByExample.OpenProblems.Solutions.PathOrders

end _Consolidated_008

-- Source: PerfectNormalSequences.lean
section _Consolidated_009

/-!
# Sequences in perfectly normal spaces: two catalogue statements

Both statements below ask for a perfectly normal space, with no T₁ assumption, in which sequences
fail to do what they do when points are Gδ. Neither exists, because in a perfectly normal space the
closure of every point is a Gδ set, which is all the classical arguments need
(`TopologyByExample.RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace` and
`TopologyByExample.hasNontrivialConvergentSequence_of_not_anticompactSpace`).

* `op10489`: there is no perfectly normal radial space that is not sequential.
* `op10679`: there is no perfectly normal space with an infinite compact subset and no nontrivial
  convergent sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormalSequences

open FrontierMined

/-- TBE-OP-10489 is false: a perfectly normal radial space is Fréchet–Urysohn, hence
sequential. -/
theorem op10489 : ¬Curated100Frontier10489 := by
  rintro ⟨X, _, _, _, hseq⟩
  have := RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace (X := X)
  exact hseq inferInstance

/-- TBE-OP-10679 is false: a perfectly normal space with an infinite compact subset has a
nontrivial convergent sequence. -/
theorem op10679 : ¬Curated100Frontier10679 := by
  rintro ⟨X, _, _, hac, hseq⟩
  exact hseq (hasNontrivialConvergentSequence_of_not_anticompactSpace hac)

end TopologyByExample.OpenProblems.Solutions.PerfectNormalSequences

end
end _Consolidated_009

-- Source: PerfectOrder.lean
section _Consolidated_010

/-!
# TBE-OP-9697 and TBE-OP-10444: perfectly normal linearly ordered spaces

TBE-OP-9697 asks for a linearly orderable, perfectly normal space that is not paracompact, and
TBE-OP-10444 for one that is not metacompact. There is none: a linearly ordered space in which
every closed set is a `Gδ` set is paracompact
(`TopologyByExample.paracompactSpace_of_orderTopology_of_isGδ`), and a paracompact space is
metacompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.PerfectOrder

open FrontierMined

/-- **TBE-OP-9697.** No linearly orderable, perfectly normal space fails to be paracompact. -/
theorem op9697 : ¬ Curated100Frontier9697 := by
  rintro ⟨X, _, ⟨o, hot⟩, hpn, hnp⟩
  exact hnp paracompactSpace_of_orderTopology_of_perfectlyNormalSpace

/-- **TBE-OP-10444.** No linearly orderable, perfectly normal space fails to be metacompact. -/
theorem op10444 : ¬ Curated100Frontier10444 := by
  rintro ⟨X, _, ⟨o, hot⟩, hpn, hnm⟩
  have : ParacompactSpace X := paracompactSpace_of_orderTopology_of_perfectlyNormalSpace
  exact hnm inferInstance

end TopologyByExample.OpenProblems.Solutions.PerfectOrder

end
end _Consolidated_010

-- Source: PointStars.lean
section _Consolidated_011

/-!
# What point-star refinements imply without separation assumptions

A fully T₄ pseudocompact space is compact. If an open cover had no finite
subcover, a point-star refinement would separate the terms of a sequence.
Numbering those terms extends continuously to the closure of the sequence
and then, by normality, to the entire space.

Also, every singleton closure in a fully T₄ space contains a point to which
every other point in that closure specializes. This forces regularity for
homogeneous spaces and bounds the fibres of real evaluation for spaces
without injective convergent sequences.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PointStars

open FrontierMined

variable {X : Type} [TopologicalSpace X]

private theorem compact [FullyT4Space X] [PseudocompactSpace X] : CompactSpace X := by
  classical
  constructor
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨V,hv,hvc,hvs⟩ := FullyT4Space.pointStar_refinement (range U)
    (by rintro _ ⟨x,rfl⟩; exact ho _) (by rw [sUnion_range]; exact univ_subset_iff.mp hcov)
  have hp (x : X) : ∃ i, ∀ v ∈ V, x ∈ v → v ⊆ U i := by
    obtain ⟨_,⟨i,rfl⟩,hi⟩ := hvs x
    exact ⟨i,hi⟩
  choose i hi using hp
  by_contra hn
  push Not at hn
  obtain ⟨x,_,hx⟩ := exists_seq_of_forall_finset_exists (fun _ : X ↦ True)
    (fun x y ↦ y ∉ U (i x)) fun s _ ↦ by
      obtain ⟨y,_,hy⟩ := not_subset.mp (hn (s.image i))
      exact ⟨y,trivial,fun z hz h ↦ hy (mem_iUnion₂.mpr
        ⟨_,Finset.mem_image_of_mem i hz,h⟩)⟩
  have unique {v : Set X} (h : v ∈ V) {n m : ℕ} (hn : x n ∈ v) (hm : x m ∈ v) : n = m := by
    rcases lt_trichotomy n m with he|he|he
    · exact (hx n m he (hi _ v h hn hm)).elim
    · exact he
    · exact (hx m n he (hi _ v h hm hn)).elim
  let S := closure (range x)
  have label (y : S) : ∃ n, ∀ v ∈ V, y.val ∈ v → x n ∈ v := by
    obtain ⟨u,hu,hy⟩ := mem_sUnion.mp (show y.val ∈ ⋃₀ V by rw [hvc]; trivial)
    obtain ⟨_,hn,⟨n,rfl⟩⟩ := mem_closure_iff.mp y.property u (hv u hu) hy
    refine ⟨n,fun v h h' ↦ ?_⟩
    obtain ⟨_,⟨hm,hv'⟩,⟨m,rfl⟩⟩ := mem_closure_iff.mp y.property _
      ((hv u hu).inter (hv v h)) ⟨hy,h'⟩
    exact unique hu hm hn ▸ hv'
  choose a ha using label
  have hc : Continuous (fun y : S ↦ (a y : ℝ)) := by
    apply continuous_iff_continuousAt.mpr
    intro y
    obtain ⟨v,h,h'⟩ := mem_sUnion.mp (show y.val ∈ ⋃₀ V by rw [hvc]; trivial)
    apply tendsto_const_nhds.congr'
    filter_upwards [((hv v h).preimage (continuous_subtypeVal (p := (· ∈ S)))).mem_nhds h']
      with z hz
    exact congrArg Nat.cast (unique h (ha y v h h') (ha z v h hz))
  let g : C(S,ℝ) := ⟨_,hc⟩
  obtain ⟨G,hg⟩ := g.exists_restrict_eq isClosed_closure
  obtain ⟨M,hM⟩ := PseudocompactSpace.bddAbove_and_bddBelow_range G |>.1
  obtain ⟨n,hn⟩ := exists_nat_gt M
  let y : S := ⟨x n,subset_closure (mem_range_self n)⟩
  obtain ⟨v,h,h'⟩ := mem_sUnion.mp (show x n ∈ ⋃₀ V by rw [hvc]; trivial)
  have he : G (x n) = (n : ℝ) := (DFunLike.congr_fun hg y).trans
    (congrArg Nat.cast (unique h (ha y v h h') h'))
  exact hn.not_ge (hM ⟨_,he⟩)

private theorem root [FullyT4Space X] (x : X) :
    ∃ y : X, x ⤳ y ∧ ∀ z : X, x ⤳ z → z ⤳ y := by
  classical
  let V := {U : Set X | IsOpen U ∧ ¬ closure ({x} : Set X) ⊆ U}
  by_contra hn
  have hcov : ⋃₀ V = univ := by
    apply eq_univ_of_forall
    intro y
    by_cases h : x ⤳ y
    · have hex : ∃ z, x ⤳ z ∧ ¬ z ⤳ y := by
        by_contra! hz
        exact hn ⟨y,h,hz⟩
      obtain ⟨z,hz,h⟩ := hex
      rw [specializes_iff_forall_open] at h
      push Not at h
      obtain ⟨U,ho,hy,hz'⟩ := h
      exact mem_sUnion.mpr ⟨U,⟨ho,fun h ↦ hz' (h hz.mem_closure)⟩,hy⟩
    exact mem_sUnion.mpr ⟨_,⟨isClosed_closure.isOpen_compl,
      fun h ↦ h (subset_closure (mem_singleton x)) (subset_closure (mem_singleton x))⟩,
      fun hy ↦ h (specializes_iff_mem_closure.mpr hy)⟩
  obtain ⟨W,ho,hw,hstar⟩ := FullyT4Space.pointStar_refinement V (fun _ h ↦ h.1) hcov
  obtain ⟨U,hu,hs⟩ := hstar x
  apply hu.2
  intro y hy
  obtain ⟨w,h,h'⟩ := mem_sUnion.mp (show y ∈ ⋃₀ W by rw [hw]; trivial)
  exact hs w h (specializes_iff_forall_open.mp (specializes_iff_mem_closure.mpr hy)
    _ (ho w h) h') h'

private theorem regular [FullyT4Space X] [HomogeneousSpace X] : RegularSpace X := by
  have : R0Space X := by
    refine ⟨⟨fun x y h ↦ ?_⟩⟩
    obtain ⟨p,hp,hr⟩ := root x
    obtain ⟨e,he⟩ := HomogeneousSpace.out x p
    have h' : e x ⤳ e y := h.map e.continuous
    have hu : e y ⤳ p := hr _ (hp.trans (he ▸ h'))
    simpa [← he] using hu.map e.symm.continuous
  infer_instance

private theorem finite_inter {Y ι : Type} [Nonempty ι] (S : ι → Set Y)
    (hd : Directed (· ⊇ ·) S) (hn : ∀ i, (S i).Nonempty) (hf : ∀ i, (S i).Finite) :
    (⋂ i, S i).Nonempty := by
  let : TopologicalSpace Y := ⊥
  have : DiscreteTopology Y := ⟨rfl⟩
  exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed S hd hn
    (fun i ↦ (hf i).isCompact) (fun _ ↦ isClosed_discrete _)

/-- First intersect the compact images in a Hausdorff space, then intersect within
a single finite fibre. -/
private theorem filtered {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {f : X → Y} (hc : Continuous f) (hf : ∀ x, {z | f z = f x}.Finite) :
    WellFilteredSpace X := by
  refine ⟨fun K hn hd hk U ho hsub ↦ ?_⟩
  by_contra h
  push Not at h
  have : Nonempty K := hn.to_subtype
  let S (i : K) := i.val ∩ Uᶜ
  have hdir : Directed (· ⊇ ·) S := by
    intro i j
    obtain ⟨A,ha,h1,h2⟩ := hd _ i.property _ j.property
    exact ⟨⟨A,ha⟩,inter_subset_inter_left _ h1,inter_subset_inter_left _ h2⟩
  have hn' (i : K) : (S i).Nonempty := not_subset.mp (h i i.property) |>.imp fun _ h ↦ h
  let F (i : K) := f '' S i
  have hk' (i : K) : IsCompact (F i) :=
    ((hk i i.property).1.inter_right ho.isClosed_compl).image hc
  have hd' : Directed (· ⊇ ·) F := by
    intro i j
    obtain ⟨k,hk,hk'⟩ := hdir i j
    exact ⟨k,image_mono hk,image_mono hk'⟩
  obtain ⟨y,hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F
    hd' (fun i ↦ (hn' i).image _) hk' (fun i ↦ (hk' i).isClosed)
  obtain ⟨i⟩ := (inferInstance : Nonempty K)
  obtain ⟨x,_,rfl⟩ := mem_iInter.mp hy i
  let G (j : K) := S j ∩ {z | f z = f x}
  have hd'' : Directed (· ⊇ ·) G := by
    intro i j
    obtain ⟨k,hk,hk'⟩ := hdir i j
    exact ⟨k,inter_subset_inter_left _ hk,inter_subset_inter_left _ hk'⟩
  have hg (j : K) : (G j).Nonempty := by
    obtain ⟨z,hz,he⟩ := mem_iInter.mp hy j
    exact ⟨z,hz,he⟩
  obtain ⟨z,hz⟩ := finite_inter G hd'' hg (fun _ ↦ (hf x).subset inter_subset_right)
  exact (mem_iInter.mp hz i).1.2 (hsub (mem_sInter.mpr fun A ha ↦
    (mem_iInter.mp hz ⟨A,ha⟩).1.1))

private theorem fibres [FullyT4Space X] (h : ¬ HasNontrivialConvergentSequence X) (x : X) :
    {z | realEvaluation z = realEvaluation x}.Finite := by
  obtain ⟨y,hy,hr⟩ := root x
  have hf : {z | z ⤳ y}.Finite := by
    by_contra hn
    let e := Set.Infinite.natEmbedding _ hn
    refine h ⟨fun n ↦ (e n).val,y,Subtype.val_injective.comp e.injective,?_⟩
    exact tendsto_nhds.mpr fun U ho hu ↦ Eventually.of_forall fun n ↦
      specializes_iff_forall_open.mp (e n).property U ho hu
  apply hf.subset
  intro z hz
  by_contra hn
  have hd : Disjoint (closure ({x} : Set X)) (closure {z}) := by
    refine disjoint_left.mpr fun w hx hw ↦ hn ?_
    exact (specializes_iff_mem_closure.mpr hw).trans (hr w (specializes_iff_mem_closure.mpr hx))
  obtain ⟨f,hx,hz',_⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_closure isClosed_closure hd
  have he : f z = f x := congrFun hz f
  exact zero_ne_one (α := ℝ) ((hx (subset_closure rfl)).symm.trans
    (he.symm.trans (hz' (subset_closure rfl))))

private theorem hereditary [RegularSpace X] [HereditarilyParacompactSpace X] :
    CompletelyNormalSpace X := by
  apply CompletelyNormalSpace.of_forall_normalSpace
  intro S
  have : ParacompactSpace S := HereditarilyParacompactSpace.out S
  infer_instance

/-- TBE-OP-7893. Compactness gives both parts. -/
public theorem op7893 : ¬ Curated100Frontier7893 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : CompactSpace Y := compact
  exact hn ⟨inferInstance,inferInstance⟩

/-- TBE-OP-8951. A fully T₄ pseudocompact space is compact. -/
public theorem op8951 : ¬ Curated100Frontier8951 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : CompactSpace Y := compact
  exact hn inferInstance

/-- TBE-OP-9152. Compactness implies the Lindelöf property. -/
public theorem op9152 : ¬ Curated100Frontier9152 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : CompactSpace Y := compact
  exact hn inferInstance

/-- TBE-OP-10025. Homogeneity makes specialization symmetric. -/
public theorem op10025 : ¬ Curated100Frontier10025 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn regular

/-- TBE-OP-10128. Every subspace is regular and paracompact. -/
public theorem op10128 : ¬ Curated100Frontier10128 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-10537. Topological groups are regular without a Hausdorff hypothesis. -/
public theorem op10537 : ¬ Curated100Frontier10537 := by
  rintro ⟨Y, t, h, k, hn⟩
  obtain ⟨g,hg⟩ := h.out
  exact hn hereditary

/-- TBE-OP-10628. A clopen basis gives regularity. -/
public theorem op10628 : ¬ Curated100Frontier10628 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-10753. Regularity implies semiregularity. -/
public theorem op10753 : ¬ Curated100Frontier10753 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : RegularSpace Y := regular
  exact hn inferInstance

/-- TBE-OP-10754. Regular spaces are well-filtered. -/
public theorem op10754 : ¬ Curated100Frontier10754 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : RegularSpace Y := regular
  exact hn regular_wellFilteredSpace

/-- TBE-OP-10755. Real evaluation has finite fibres. -/
public theorem op10755 : ¬ Curated100Frontier10755 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn (filtered continuous_realEvaluation (fibres k))

/-- TBE-OP-10781. Regular spaces are coherent. -/
public theorem op10781 : ¬ Curated100Frontier10781 := by
  rintro ⟨Y, t, h, k, hn⟩
  have : RegularSpace Y := regular
  exact hn SizeTwoGapResolutions.coherentSpace_of_regular

end TopologyByExample.OpenProblems.Solutions.PointStars

end _Consolidated_011

-- Source: ProperSpecializations.lean
section _Consolidated_012

/-!
# Accumulation points from proper specializations

In a homogeneous space a single proper specialization supplies one at
every point. Thus every nonempty subset has an accumulation point.

For a rigid example take the disjoint union of the nonzero finite
multiples of ω in the lower-set topology. Each point specializes to its
successor. Every homeomorphism preserves ranks within the well-orders,
so the order types distinguish the components. Their indices give an
unbounded continuous real function.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ProperSpecializations

open FrontierMined Topology.IsLowerSet

private theorem acc {X : Type} [TopologicalSpace X] {s : Set X} {x y : X} (hx : x ∈ s)
    (h : x ⤳ y) (hne : x ≠ y) : AccPt y (𝓟 s) := by
  apply accPt_iff_nhds.mpr
  intro U hu
  obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hu
  exact ⟨x, ⟨hv (h.mem_open ho hy), hx⟩, hne⟩

private theorem t1_of_homogeneous {X : Type} [TopologicalSpace X] [HomogeneousSpace X]
    (h : ¬∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : T1Space X := by
  refine t1Space_iff_specializes_imp_eq.mpr ?_
  intro x y hxy
  by_contra hne
  apply h
  intro s hs
  obtain ⟨z, hz⟩ := hs.nonempty
  obtain ⟨e, he⟩ := HomogeneousSpace.out x z
  exact ⟨e y, acc (he.symm ▸ hz : e x ∈ s) (hxy.map e.continuous) (e.injective.ne hne)⟩

private abbrev Rank := ℕ ×ₗ ℕ

@[ext]
private structure X where
  row : ℕ
  rank : Rank
  bound : (ofLex rank).1 ≤ row

private instance : PartialOrder X where
  le x y := x.row = y.row ∧ x.rank ≤ y.rank
  le_refl x := ⟨rfl, le_rfl⟩
  le_trans x y z h k := ⟨h.1.trans k.1, h.2.trans k.2⟩
  le_antisymm x y h k := X.ext h.1 (le_antisymm h.2 k.2)

private instance : TopologicalSpace X := Topology.lowerSet _
private instance : Topology.IsLowerSet X := ⟨rfl⟩

private theorem rank_lt {x y : X} (h : x < y) : x.rank < y.rank :=
  lt_of_le_not_ge h.le.2 fun he ↦ h.not_ge ⟨h.le.1.symm, he⟩

private instance : WellFoundedLT X := (InvImage.wf X.rank wellFounded_lt).mono
  fun _ _ h ↦ rank_lt h

private instance : ScatteredSpace X := Topology.IsLowerSet.scatteredSpace

private theorem accumulating (s : Set X) (hs : s.Infinite) : ∃ x, AccPt x (𝓟 s) := by
  obtain ⟨x, hx⟩ := hs.nonempty
  let y : X := ⟨x.row, toLex ((ofLex x.rank).1, (ofLex x.rank).2 + 1), x.bound⟩
  have h : x.rank < y.rank := Prod.Lex.right _ (Nat.lt_succ_self _)
  exact ⟨y, acc hx (specializes_iff_le.mpr (show x ≤ y from ⟨rfl, h.le⟩))
    (fun he ↦ h.ne (congrArg X.rank he))⟩

private theorem mono (e : X ≃ₜ X) : StrictMono e :=
  (show Monotone e from fun _ _ h ↦ specializes_iff_le.mp
    ((specializes_iff_le.mpr h).map e.continuous)).strictMono_of_injective e.injective

private theorem rank_le (e : X ≃ₜ X) (x : X) : x.rank ≤ (e x).rank := by
  induction x using WellFoundedLT.induction with
  | ind x ih =>
    by_contra! h
    have hb : (ofLex (e x).rank).1 ≤ (ofLex x.rank).1 := by
      rcases Prod.Lex.lt_iff.mp h with h | h
      · exact h.le
      · exact h.1.le
    let y : X := ⟨x.row, (e x).rank, hb.trans x.bound⟩
    have hy : y < x := lt_of_le_not_ge ⟨rfl, h.le⟩ (fun a ↦ h.not_ge a.2)
    exact (rank_lt (mono e hy)).not_ge (ih y hy)

private theorem rank_eq (e : X ≃ₜ X) (x : X) : (e x).rank = x.rank := by
  exact le_antisymm (by simpa using rank_le e.symm (e x)) (rank_le e x)

private theorem row_le (e : X ≃ₜ X) (x : X) : x.row ≤ (e x).row := by
  let y : X := ⟨x.row, toLex (x.row, 0), le_rfl⟩
  have hr : (e y).row = (e x).row := by
    rcases le_total y.rank x.rank with h | h
    · exact ((mono e).monotone (show y ≤ x from ⟨rfl, h⟩)).1
    · exact ((mono e).monotone (show x ≤ y from ⟨rfl, h⟩)).1.symm
  have h := (e y).bound
  rw [rank_eq, hr] at h
  exact h

private instance : RigidSpace X where
  out e := by
    apply Homeomorph.ext
    intro x
    exact X.ext (le_antisymm (by simpa using row_le e.symm (e x)) (row_le e x)) (rank_eq e x)

private instance : SoberSpace X where
  toT0Space := inferInstance
  sober {F} hi hc := by
    obtain ⟨x, hx, hmin⟩ := exists_minimal_of_wellFoundedLT (· ∈ F) hi.nonempty
    have ho (y : X) : IsOpen (Iic y) := isOpen_iff_isLowerSet.mpr (IsLowerSet.Iic _)
    refine ⟨x, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) ?_⟩
    intro y hy
    obtain ⟨z, hz, hzx, hzy⟩ := hi.isPreirreducible _ _ (ho x) (ho y)
      ⟨x, hx, self_mem_Iic⟩ ⟨y, hy, self_mem_Iic⟩
    exact specializes_iff_mem_closure.mp (specializes_iff_le.mpr (le_trans (hmin hz hzx) hzy))

private theorem not_pseudo : ¬PseudocompactSpace X := by
  intro h
  let f : C(X, ℝ) := ⟨fun x ↦ x.row, continuous_def.mpr fun U _ ↦
    isOpen_iff_isLowerSet.mpr fun y x h hy ↦ by
      change (x.row : ℝ) ∈ U
      rw [show x.row = y.row from h.1]
      exact hy⟩
  obtain ⟨b, hb⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  exact hn.not_ge (hb (mem_range_self (f := f) ⟨n, toLex (0, 0), Nat.zero_le _⟩))

public section

/-- TBE-OP-7588. A topological group failing limit point compactness is functionally Hausdorff. -/
theorem op7588 : ¬Curated100Frontier7588 := by
  rintro ⟨Y, t, h, hf, ha⟩
  have : BihomogeneousSpace Y := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace Y := PolishSpaces.bihomogeneous_homogeneous
  have : T1Space Y := t1_of_homogeneous ha
  obtain ⟨g, hg⟩ := h.out
  let := IsTopologicalGroup.rightUniformSpace Y
  have : CompletelyRegularSpace Y := UniformSpace.toCompletelyRegularSpace
  exact hf inferInstance

/-- TBE-OP-8768. A homogeneous non-$T_1$ space is limit point compact. -/
theorem op8768 : ¬Curated100Frontier8768 := by
  rintro ⟨_, _, _, h, ht⟩
  exact ht (t1_of_homogeneous h)

/-- TBE-OP-8844. A homogeneous non-$T_0$ space is limit point compact. -/
theorem op8844 : ¬Curated100Frontier8844 := by
  rintro ⟨Y, _, _, h, ht⟩
  have : T1Space Y := t1_of_homogeneous h
  exact ht inferInstance

/-- TBE-OP-10171. Limit point compact and scattered, not pseudocompact. -/
theorem op10171 : Curated100Frontier10171 :=
  ⟨X, inferInstance, accumulating, inferInstance, not_pseudo⟩

/-- TBE-OP-10337. Limit point compact and sober, not pseudocompact. -/
theorem op10337 : Curated100Frontier10337 :=
  ⟨X, inferInstance, accumulating, inferInstance, not_pseudo⟩

/-- TBE-OP-10434. A limit point compact d-space that is not pseudocompact. -/
theorem op10434 : Curated100Frontier10434 := by
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  exact ⟨X, inferInstance, dSpace_of_wellFilteredSpace, accumulating, not_pseudo⟩

/-- TBE-OP-11120. Limit point compact and rigid, not pseudocompact. -/
theorem op11120 : Curated100Frontier11120 :=
  ⟨X, inferInstance, accumulating, inferInstance, not_pseudo⟩

end

end TopologyByExample.OpenProblems.Solutions.ProperSpecializations

end _Consolidated_012

-- Source: PuncturedSquare.lean
section _Consolidated_013

/-!
# Failure of well-filteredness without convergent sequences of distinct terms

Delete a point p from the square of βℕ. Give the remainder X the topology
whose nonempty opens are the traces of open neighbourhoods of p.
The traces of closed neighbourhoods of p are compact. Indeed, an
ultrafilter that converges to p in the square converges to every point
of X in the new topology. These traces form a filtered family with
empty intersection.

A sequence converging to x in X can be split using disjoint open
neighbourhoods of p and x. Terms outside the neighbourhood of x
would have to converge to p in the square, so there are only finitely
many of them. The sequence therefore converges to x in the square and
is eventually constant. The same obstruction to well-filteredness
persists in the rigid envelope of X.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.PuncturedSquare

open FrontierMined DoubleUltrafilter

noncomputable section

private abbrev B := Ultrafilter ℕ
private abbrev K := B × B
private def p : K := (point, point)

private structure X where
  val : K
  ne : val ≠ p

private theorem inj : Function.Injective X.val := fun ⟨_, _⟩ ⟨_, _⟩ h ↦ by
  cases h
  rfl

private instance : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ V : Set K, IsOpen V ∧ p ∈ V ∧ x.val ∈ V ∧ X.val ⁻¹' V ⊆ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, trivial, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨A, ha, hp, hxA, huA⟩ := hu x hx.1
    obtain ⟨C, hc, hq, hxC, hvC⟩ := hv x hx.2
    exact ⟨A ∩ C, ha.inter hc, ⟨hp, hq⟩, ⟨hxA, hxC⟩, fun _ h ↦ ⟨huA h.1, hvC h.2⟩⟩
  isOpen_sUnion F hf x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨V, hv, hp, hxV, h⟩ := hf U hu x hx
    exact ⟨V, hv, hp, hxV, h.trans (subset_sUnion_of_mem hu)⟩

private theorem trace_open {V : Set K} (hv : IsOpen V) (hp : p ∈ V) :
    IsOpen (X.val ⁻¹' V) :=
  fun _ hx ↦ ⟨V, hv, hp, hx, Subset.rfl⟩

private instance : T1Space X where
  t1 x := by
    apply isOpen_compl_iff.mp
    exact fun _ hy ↦ ⟨{x.val}ᶜ, isClosed_singleton.isOpen_compl, x.ne.symm, inj.ne hy,
      fun _ h e ↦ h (congrArg X.val e)⟩

private theorem principal_ne (n : ℕ) : (pure n : B) ≠ point :=
  fun e ↦ point_notMem_range_pure ⟨n, e⟩

private def grid (a : ℕ × ℕ) : X :=
  ⟨(pure a.1, pure a.2), fun e ↦ principal_ne a.1 (congrArg Prod.fst e)⟩

private theorem nearby {S : Set K} (hs : S ∈ 𝓝 p) : ∃ a, (grid a).val ∈ S := by
  have h : DenseRange (Prod.map (pure : ℕ → B) (pure : ℕ → B)) :=
    denseRange_pure.prodMap denseRange_pure
  obtain ⟨_, hx, a, rfl⟩ := mem_closure_iff_nhds.mp (h p) S hs
  exact ⟨a, hx⟩

private theorem grid_dense : DenseRange grid := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, hp, -, hs⟩ := hu x hx
  obtain ⟨a, ha⟩ := nearby (hv.mem_nhds hp)
  exact ⟨_, hs ha, mem_range_self a⟩

private instance : SeparableSpace X := ⟨range grid, countable_range _, grid_dense⟩

private theorem compact_trace {F : Set K} (hc : IsClosed F) :
    IsCompact (X.val ⁻¹' F) := by
  refine isCompact_iff_ultrafilter_le_nhds'.mpr fun f hf ↦ ?_
  obtain ⟨r, hr, hl⟩ := hc.isCompact.ultrafilter_le_nhds' (f.map X.val) hf
  obtain ⟨x, hx, he⟩ : ∃ x ∈ X.val ⁻¹' F, r = p ∨ r = x.val := by
    by_cases h : r = p
    · obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (show X.val ⁻¹' F ∈ (f : Filter X) from hf)
      exact ⟨x, hx, .inl h⟩
    · exact ⟨⟨r, h⟩, hr, .inr rfl⟩
  refine ⟨x, hx, le_nhds_iff.mpr fun U hxU hu ↦ ?_⟩
  obtain ⟨V, hv, hp, hxV, hs⟩ := hu x hxU
  have hrV : r ∈ V := he.elim (fun e ↦ e.symm ▸ hp) (fun e ↦ e.symm ▸ hxV)
  exact mem_of_superset (show X.val ⁻¹' V ∈ (f : Filter X) from hl (hv.mem_nhds hrV)) hs

private theorem obstruction {Y : Type} [TopologicalSpace Y] [T1Space Y]
    {i : X → Y} (hi : Function.Injective i) (hc : Continuous i) : ¬WellFilteredSpace Y := by
  intro h
  let F := (fun V ↦ i '' (X.val ⁻¹' V)) '' {V : Set K | V ∈ 𝓝 p ∧ IsClosed V}
  have hn : F.Nonempty := ⟨_, univ, ⟨univ_mem, isClosed_univ⟩, rfl⟩
  have hd : DirectedOn (· ⊇ ·) F := by
    rintro _ ⟨U, ⟨hu, hcu⟩, rfl⟩ _ ⟨V, ⟨hv, hcv⟩, rfl⟩
    exact ⟨_, ⟨U ∩ V, ⟨inter_mem hu hv, hcu.inter hcv⟩, rfl⟩,
      image_mono (preimage_mono inter_subset_left), image_mono (preimage_mono inter_subset_right)⟩
  have hk : ∀ A ∈ F, IsCompact A ∧ IsSaturated A := by
    rintro _ ⟨V, ⟨-, hv⟩, rfl⟩
    exact ⟨(compact_trace hv).image hc, SmythPowerdomain.isSaturated_of_t1Space _⟩
  have he : ⋂₀ F ⊆ (∅ : Set Y) := by
    intro y hy
    obtain ⟨x, -, rfl⟩ := hy _ ⟨univ, ⟨univ_mem, isClosed_univ⟩, rfl⟩
    obtain ⟨V, hv, hcv, hs⟩ := exists_mem_nhds_isClosed_subset
      (isClosed_singleton.isOpen_compl.mem_nhds (show p ∈ {x.val}ᶜ from x.ne.symm))
    exact hs (hi.mem_set_image.mp (hy _ ⟨V, ⟨hv, hcv⟩, rfl⟩)) rfl
  obtain ⟨_, ⟨V, ⟨hv, -⟩, rfl⟩, hempty⟩ :=
    h.exists_subset_of_sInter_subset F hn hd hk ∅ isOpen_empty he
  obtain ⟨a, ha⟩ := nearby hv
  exact hempty (mem_image_of_mem i (show grid a ∈ X.val ⁻¹' V from ha))

private theorem bad : ¬WellFilteredSpace X := obstruction Function.injective_id continuous_id

private theorem square_constant {u : ℕ → K} {x : K} (h : Tendsto u atTop (𝓝 x)) :
    ∀ᶠ n in atTop, u n = x := by
  have := StoneCechNaturals.extremallyDisconnected
  have : SequentiallyDiscreteSpace B := SequentiallyDiscreteSpace.of_extremallyDisconnected
  filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuous_fst.tendsto x).comp h),
    SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuous_snd.tendsto x).comp h)] with n h₁ h₂
  exact Prod.ext h₁ h₂

private instance : SequentiallyDiscreteSpace X where
  eventually_eq_of_tendsto u x h := by
    classical
    obtain ⟨U, V, hu, hv, hx, hp, hd⟩ := t2_separation x.ne
    let w (n : ℕ) := if (u n).val ∈ U then p else (u n).val
    have hw : Tendsto w atTop (𝓝 p) := by
      apply tendsto_nhds.mpr
      intro W ho hpW
      filter_upwards [h.eventually ((trace_open (hu.union ho) (.inr hpW)).mem_nhds
        (show x.val ∈ U ∪ W from .inl hx))] with n hn
      change w n ∈ W
      unfold w
      split
      · exact hpW
      · exact Or.resolve_left hn ‹_›
    have ht : Tendsto (X.val ∘ u) atTop (𝓝 x.val) := by
      apply tendsto_nhds.mpr
      intro W ho hxW
      filter_upwards [square_constant hw, h.eventually
        ((trace_open (ho.union hv) (.inr hp)).mem_nhds (show x.val ∈ W ∪ V from .inl hxW))]
        with n hn hmem
      have hU : (u n).val ∈ U := by
        by_contra hnU
        exact (u n).ne (by simpa only [w, ite_eq_right hnU] using hn)
      exact Or.resolve_right hmem (disjoint_left.mp hd hU)
    exact (square_constant ht).mono fun _ hn ↦ inj hn


private instance : WeightAtMostContinuum X := by
  have := StoneCechNaturals.separableSpace
  obtain ⟨A, ha, hn⟩ := (CompactHausdorff.separable_regular_weightAtMostContinuum (X := K)).out
  let g (a : A × A) := X.val ⁻¹' (a.1.val ∪ a.2.val)
  refine ⟨g '' {a | p ∈ a.1.val}, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ ⟨⟨u, v⟩, h, rfl⟩
    exact trace_open ((ha.isOpen u.property).union (ha.isOpen v.property)) (.inl h)
  · intro x U hx hu
    obtain ⟨V, hv, hp, hxV, hs⟩ := hu x hx
    obtain ⟨W, hw, hpW, hW⟩ := ha.isOpen_iff.mp hv _ hp
    obtain ⟨T, ht, hxT, hT⟩ := ha.isOpen_iff.mp hv _ hxV
    exact ⟨_, ⟨(⟨W, hw⟩, ⟨T, ht⟩), hpW, rfl⟩, Or.inr hxT,
      (preimage_mono (union_subset hW hT)).trans hs⟩
  · refine mk_image_le.trans ((mk_subtype_le _).trans ?_)
    rw [mk_prod, lift_id]
    exact (mul_le_mul' hn hn).trans_eq (mul_eq_self aleph0_le_continuum)

private def row (b : B) : X :=
  ⟨(b, pure 0), fun e ↦ principal_ne 0 (congrArg Prod.snd e)⟩

private theorem row_continuous : Continuous row := by
  apply continuous_def.mpr
  intro S hs
  apply isOpen_iff_forall_mem_open.mpr
  intro b hb
  obtain ⟨V, hv, -, hx, h⟩ := hs (row b) hb
  exact ⟨_, fun _ hy ↦ h hy, hv.preimage (isEmbedding_prodMkLeft (pure 0 : B)).continuous, hx⟩

private theorem row_embedding : IsEmbedding row := by
  have hc : IsClosedEmbedding row := by
    refine .of_continuous_injective_isClosedMap row_continuous
      (fun _ _ h ↦ congrArg (Prod.fst ∘ X.val) h) ?_
    intro S hs
    let f : B → K := fun b ↦ (b, pure 0)
    have ho := (hs.isCompact.image (show Continuous f from
      (isEmbedding_prodMkLeft (pure 0 : B)).continuous)).isClosed.isOpen_compl
    have hp : p ∉ f '' S := by
      rintro ⟨b, -, e⟩
      exact (row b).ne e
    have he : (row '' S)ᶜ = X.val ⁻¹' (f '' S)ᶜ := by
      ext x
      exact not_congr ⟨fun ⟨b, hb, he⟩ ↦ ⟨b, hb, congrArg X.val he⟩,
        fun ⟨b, hb, he⟩ ↦ ⟨b, hb, inj he⟩⟩
    exact isOpen_compl_iff.mp (he.symm ▸ trace_open ho hp)
  exact hc.isEmbedding

private theorem isolated (n : ℕ) : IsOpen ({pure n} : Set B) := by
  have he : ({pure n} : Set B) = {u | {n} ∈ u} := by
    ext u
    constructor
    · rintro rfl
      exact Ultrafilter.mem_pure.mpr rfl
    · intro h
      obtain ⟨m, hm, hu⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton _) h
      exact (mem_singleton_iff.mp hm) ▸ hu
  rw [he]
  exact ultrafilter_isOpen_basic _

private theorem insert_grid (a : ℕ × ℕ) {U : Set X} (hu : IsOpen U) (hn : U.Nonempty) :
    IsOpen (insert (grid a) U) := by
  obtain ⟨x, hx⟩ := hn
  rintro y (rfl | hy)
  · obtain ⟨V, hv, hp, -, h⟩ := hu x hx
    refine ⟨_, hv.union ((isolated a.1).prod (isolated a.2)), .inl hp,
      .inr ⟨rfl, rfl⟩, ?_⟩
    rintro z (hz | hz)
    · exact .inr (h hz)
    exact .inl (inj (Prod.ext hz.1 hz.2))
  · obtain ⟨V, hv, hp, hyV, hs⟩ := hu y hy
    exact ⟨V, hv, hp, hyV, hs.trans (subset_insert _ _)⟩

private theorem not_cdh : ¬CountableDenseHomogeneousSpace X := by
  intro h
  obtain ⟨e, he⟩ := h.out (range grid) (insert (row point) (range grid)) (countable_range _)
    grid_dense ((countable_range _).insert _)
    (fun x ↦ closure_mono (subset_insert _ _) (grid_dense x))
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ : row point ∈ e '' range grid := he.symm ▸ mem_insert _ _
  let U := X.val ⁻¹' {z : K | z.2 ≠ pure 0}
  have hu : IsOpen U :=
    trace_open (isClosed_singleton.isOpen_compl.preimage continuous_snd) (principal_ne 0).symm
  have hn : (e ⁻¹' U).Nonempty :=
    ⟨e.symm (grid (0, 1)), by
      rw [mem_preimage, e.apply_symm_apply]
      exact Ultrafilter.pure_injective.ne one_ne_zero⟩
  have ho := e.isOpenMap _ (insert_grid a (hu.preimage e.continuous) hn)
  rw [image_insert_eq, ha, e.surjective.image_preimage] at ho
  have hrow : row ⁻¹' (insert (row point) U) = {point} := by
    ext b
    exact ⟨fun h ↦ row_embedding.injective (Or.resolve_right h (fun hn ↦ hn rfl)),
      fun h ↦ Or.inl (congrArg row h)⟩
  have hs := ho.preimage row_continuous
  rw [hrow] at hs
  obtain ⟨n, hn⟩ := denseRange_pure.exists_mem_open hs (singleton_nonempty _)
  exact principal_ne n hn

open Spaces.RigidEnvelope

private abbrev Y := Space X

private instance : Fact (#X ≤ 2 ^ 𝔠) := by
  constructor
  refine (mk_le_of_injective inj).trans ?_
  unfold K B
  rw [mk_prod, lift_id, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  exact (Cardinal.mul_eq_self (aleph0_le_continuum.trans (cantor 𝔠).le)).le

private instance : ContainsBetaNat Y :=
  ⟨Space.base ∘ row, baseEmbedding.isEmbedding.comp row_embedding⟩

private instance : UniqueSequentialLimitsSpace Y :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private instance : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem bad_rigid : ¬WellFilteredSpace Y :=
  obstruction baseEmbedding.injective baseEmbedding.continuous

private theorem nonsober : ¬SoberSpace Y := fun _ ↦ bad_rigid wellFilteredSpace_of_soberSpace

private theorem small : ¬¬IsMeagre (univ : Set Y) := fun h ↦ h meagre

end


public section

/-- TBE-OP-7100. Rigid, sequentially discrete, fails well-filteredness. -/
theorem op7100 : Curated100Frontier7100 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-7513. Sequentially discrete, meagre, fails well-filteredness. -/
theorem op7513 : Curated100Frontier7513 :=
  ⟨Y, inferInstance, inferInstance, small, bad_rigid⟩

/-- TBE-OP-7598. Unique sequential limits, meagre, fails well-filteredness. -/
theorem op7598 : Curated100Frontier7598 :=
  ⟨Y, inferInstance, inferInstance, small, bad_rigid⟩

/-- TBE-OP-7757. No nontrivial convergent sequence, meagre, fails well-filteredness. -/
theorem op7757 : Curated100Frontier7757 :=
  ⟨Y, inferInstance,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, small, bad_rigid⟩

/-- TBE-OP-7783. Rigid, unique sequential limits, fails well-filteredness. -/
theorem op7783 : Curated100Frontier7783 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-7791. Rigid, totally path disconnected, fails well-filteredness. -/
theorem op7791 : Curated100Frontier7791 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-8206. Rigid, T₁, fails well-filteredness. -/
theorem op8206 : Curated100Frontier8206 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-8374. Rigid, no nontrivial convergent sequence,
fails well-filteredness. -/
theorem op8374 : Curated100Frontier8374 :=
  ⟨Y, inferInstance, inferInstance,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, bad_rigid⟩

/-- TBE-OP-8738. Contains βℕ, rigid, fails well-filteredness. -/
theorem op8738 : Curated100Frontier8738 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-9072. Sequentially discrete, weight at most the continuum, fails well-filteredness. -/
theorem op9072 : Curated100Frontier9072 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-9111. Sequentially discrete, non-CDH, fails well-filteredness. -/
theorem op9111 : Curated100Frontier9111 :=
  ⟨X, inferInstance, inferInstance, not_cdh, bad⟩

/-- TBE-OP-9157. Separable, sequentially discrete, fails well-filteredness. -/
theorem op9157 : Curated100Frontier9157 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-9281. Separable, unique sequential limits, fails well-filteredness. -/
theorem op9281 : Curated100Frontier9281 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-9325. Contains βℕ, rigid, not sober. -/
theorem op9325 : Curated100Frontier9325 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, nonsober⟩

/-- TBE-OP-9919. Unique sequential limits, non-CDH, fails well-filteredness. -/
theorem op9919 : Curated100Frontier9919 :=
  ⟨X, inferInstance, inferInstance, not_cdh, bad⟩

/-- TBE-OP-10019. D-space, rigid, fails well-filteredness. -/
theorem op10019 : Curated100Frontier10019 :=
  ⟨Y, inferInstance, dSpace_of_t1Space, inferInstance, bad_rigid⟩

/-- TBE-OP-10035. Unique sequential limits, weight at most the continuum,
fails well-filteredness. -/
theorem op10035 : Curated100Frontier10035 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10389. Weight at most the continuum, no nontrivial convergent sequence,
fails well-filteredness. -/
theorem op10389 : Curated100Frontier10389 :=
  ⟨X, inferInstance, inferInstance,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, bad⟩

end

end TopologyByExample.OpenProblems.Solutions.PuncturedSquare

end _Consolidated_013

-- Source: QuadraticPGroup.lean
section _Consolidated_014

/-!
# A regular Lindelöf P-space semitopological group with discontinuous doubling

This answers the semitopological case of Open Problem 4.4.4 in
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), p. 254.

Let `V` be the direct sum of real-indexed copies of the integers, and put `G = V × ℤ`.
Label each point `(v,z)` by the integer `z + ∑ i, (v i)²`. A basic neighborhood fixes the
label and the values of the vector on any specified countable set of coordinates.
The resulting clopen neighborhoods separate points and are closed under countable
intersections at each point. For Lindelöfness, refine an open cover by choosing one such
neighborhood at each point. Enlarge a countable coordinate set in countably many stages
until it contains all the chosen coordinates of points supported on it. Restricting a
vector to this set and correcting the integer to keep its label places it in one of a
countable family of covering neighborhoods.

Translation by a fixed vector changes labels by an affine function of the coordinates in
its finite support, so each translation is continuous. Every neighborhood of zero contains
a point with vector equal to one in one fresh coordinate and integer component minus one.
Doubling this point changes its label from zero to two. Thus multiplication fails to be
jointly continuous. The paratopological case is treated separately in `TbeOp1125`.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section
open Topology TopologicalSpace Set Filter Function

namespace TopologyByExample.OpenProblems.Solutions.QuadraticPGroup

private abbrev V := ℝ →₀ ℤ
private abbrev G := V × ℤ

private def sq (v : V) : ℤ := v.sum fun _ n => n ^ 2
private def label (x : G) := x.2 + sq x.1

private theorem expand (u v : V) :
    sq (u + v) = sq u + sq v + 2 * (∑ i ∈ u.support, u i * v i) := by
  classical
  let t := u.support ∪ v.support
  have ht : (u + v).support ⊆ t := Finsupp.support_add
  have hdot : (∑ i ∈ u.support, u i * v i) = ∑ i ∈ t, u i * v i :=
    Finset.sum_subset Finset.subset_union_left (fun i _ hi => by
      simp [Finsupp.notMem_support_iff.mp hi])
  rw [hdot]
  unfold sq
  rw [(u + v).sum_of_support_subset ht _ (by simp),
    u.sum_of_support_subset (s := t) Finset.subset_union_left _ (by simp),
    v.sum_of_support_subset (s := t) Finset.subset_union_right _ (by simp)]
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  simp only [Finsupp.add_apply]
  ring

private def B (x : G) (S : Set ℝ) : Set G :=
  {y | label y = label x ∧ ∀ i ∈ S, y.1 i = x.1 i}

private theorem refl (x : G) (S : Set ℝ) : x ∈ B x S := ⟨rfl, fun _ _ => rfl⟩

private theorem anti {S T : Set ℝ} {x : G} (h : S ⊆ T) : B x T ⊆ B x S :=
  fun _ hy => ⟨hy.1, fun i hi => hy.2 i (h hi)⟩

private theorem trans {x y z : G} {S : Set ℝ} (hy : y ∈ B x S) (hz : z ∈ B y S) :
    z ∈ B x S := ⟨hz.1.trans hy.1, fun i hi => (hz.2 i hi).trans (hy.2 i hi)⟩

@[instance_reducible] private def topG : TopologicalSpace G where
  IsOpen U := ∀ x ∈ U, ∃ S : Set ℝ, S.Countable ∧ B x S ⊆ U
  isOpen_univ _ _ := ⟨∅, countable_empty, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨s, hs, h₁⟩ := hU x hx.1
    obtain ⟨t, ht, h₂⟩ := hV x hx.2
    exact ⟨s ∪ t, hs.union ht, subset_inter (fun y hy => h₁ (anti subset_union_left hy))
      (fun y hy => h₂ (anti subset_union_right hy))⟩
  isOpen_sUnion U hU x hx := by
    obtain ⟨u, hu, hx⟩ := hx
    obtain ⟨s, hs, h⟩ := hU u hu x hx
    exact ⟨s, hs, h.trans (subset_sUnion_of_mem hu)⟩

section
private local instance : TopologicalSpace G := topG

private theorem openB {x : G} {s : Set ℝ} (hs : s.Countable) : IsOpen (B x s) :=
  fun _ hy => ⟨s, hs, fun _ hz => trans hy hz⟩

private theorem nb (x : G) {u : Set G} : u ∈ 𝓝 x ↔ ∃ s : Set ℝ, s.Countable ∧ B x s ⊆ u := by
  constructor
  · intro hu
    obtain ⟨v, hvu, hvo, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨s, hs, h⟩ := hvo x hx
    exact ⟨s, hs, h.trans hvu⟩
  · rintro ⟨s, hs, h⟩
    exact mem_of_superset ((openB hs).mem_nhds (refl _ _)) h

private theorem closedB {x : G} {s : Set ℝ} (hs : s.Countable) : IsClosed (B x s) := by
  apply isOpen_compl_iff.mp
  intro y hy
  refine ⟨s, hs, fun z hz hzx => hy ?_⟩
  exact ⟨hz.1.symm.trans hzx.1, fun i hi => (hz.2 i hi).symm.trans (hzx.2 i hi)⟩

private theorem sep : T3Space G := by
  let : RegularSpace G := RegularSpace.of_exists_mem_nhds_isClosed_subset fun x u hu => by
    obtain ⟨s, hs, h⟩ := (nb x).mp hu
    exact ⟨B x s, (openB hs).mem_nhds (refl _ _), closedB hs, h⟩
  let : T1Space G := ⟨fun x => by
    apply isOpen_compl_iff.mp
    intro y hy
    let s := (↑x.1.support : Set ℝ) ∪ ↑y.1.support
    refine ⟨s, x.1.support.finite_toSet.countable.union y.1.support.finite_toSet.countable,
      fun z hz he => hy ?_⟩
    obtain rfl := mem_singleton_iff.mp he
    have hv : y.1 = z.1 := by
      ext i
      by_cases hi : i ∈ s
      · exact (hz.2 i hi).symm
      · have h₁ : i ∉ z.1.support := fun hh => hi (Or.inl hh)
        have h₂ : i ∉ y.1.support := fun hh => hi (Or.inr hh)
        exact (Finsupp.notMem_support_iff.mp h₂).trans (Finsupp.notMem_support_iff.mp h₁).symm
    exact Prod.ext hv (by have h := hz.1; unfold label at h; rw [hv] at h; omega)⟩
  exact ⟨⟩

private theorem pspace : IsPSpace G := by
  intro u hu x hx
  choose s hs hsub using fun n => hu n x (mem_iInter.mp hx n)
  refine ⟨⋃ n, s n, countable_iUnion hs, fun y hy => mem_iInter.mpr fun n => ?_⟩
  exact hsub n (anti (subset_iUnion s n) hy)

private def inside (s : Set ℝ) : Set G := {x | ↑x.1.support ⊆ s}

private theorem count_inside {s : Set ℝ} (hs : s.Countable) : (inside s).Countable := by
  classical
  let := hs.to_subtype
  let g (p : (s →₀ ℤ) × ℤ) : G := (Finsupp.extendDomain p.1, p.2)
  apply (countable_range g).mono
  intro x hx
  exact ⟨(x.1.subtypeDomain (· ∈ s), x.2),
    Prod.ext (Finsupp.extendDomain_subtypeDomain _ hx) rfl⟩

private theorem lindelof : LindelofSpace G := by
  classical
  constructor
  apply isLindelof_iff_countable_subcover.mpr
  intro ι U hopen hcover
  choose idx hidx using fun x : G => mem_iUnion.mp (hcover (mem_univ x))
  choose s hs hsub using fun x : G => hopen (idx x) x (hidx x)
  let next (S : Set ℝ) : Set ℝ := S ∪ ⋃ x ∈ inside S, s x
  let L : ℕ → Set ℝ := Nat.rec ∅ fun _ T => next T
  have hc (n : ℕ) : (L n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact ih.union ((count_inside ih).biUnion fun x _ => hs x)
  have hm : Monotone L := monotone_nat_of_le_succ fun _ => subset_union_left
  let C := ⋃ n, L n
  have fin (t : Finset ℝ) (ht : (t : Set ℝ) ⊆ C) : ∃ n, (t : Set ℝ) ⊆ L n := by
    induction t using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | insert a t _ ih =>
      obtain ⟨i, hi⟩ := mem_iUnion.mp (ht (Finset.mem_insert_self a t))
      obtain ⟨j, hj⟩ := ih (fun _ hy => ht (Finset.mem_insert_of_mem hy))
      exact ⟨max i j, fun y hy => by
        rcases Finset.mem_insert.mp hy with rfl | hy
        · exact hm (le_max_left ..) hi
        · exact hm (le_max_right ..) (hj hy)⟩
  refine ⟨idx '' inside C, (count_inside (countable_iUnion hc)).image _, ?_⟩
  intro x _
  let v := x.1.filter (· ∈ C)
  let y : G := (v, label x - sq v)
  have hy : y ∈ inside C := by
    intro i hi
    have hh := Finsupp.mem_support_iff.mp hi
    by_contra hn
    simp [y, v, hn] at hh
  obtain ⟨n, hn⟩ := fin (y.1.support) hy
  have hSC : s y ⊆ C := (show s y ⊆ L (n + 1) from
    (subset_biUnion_of_mem hn).trans subset_union_right).trans (subset_iUnion L (n + 1))
  refine mem_iUnion₂.mpr ⟨_, mem_image_of_mem idx hy, hsub y ⟨by simp [y, label], ?_⟩⟩
  intro i hi
  simp [y, v, hSC hi]

private theorem leftCont (a : G) : Continuous (fun x : G => a + x) := by
  apply continuous_def.mpr
  intro U hU x hx
  obtain ⟨s, hs, hsub⟩ := hU (a + x) hx
  refine ⟨s ∪ ↑a.1.support, hs.union a.1.support.finite_toSet.countable,
    fun y hy => hsub ⟨?_, ?_⟩⟩
  · have he : (∑ i ∈ a.1.support, a.1 i * y.1 i) = ∑ i ∈ a.1.support, a.1 i * x.1 i :=
      Finset.sum_congr rfl fun i hi => by rw [hy.2 i (Or.inr hi)]
    have hl := hy.1
    change y.2 + sq y.1 = x.2 + sq x.1 at hl
    change a.2 + y.2 + sq (a.1 + y.1) = a.2 + x.2 + sq (a.1 + x.1)
    rw [expand, expand, he]
    omega
  · intro i hi
    change a.1 i + y.1 i = a.1 i + x.1 i
    rw [hy.2 i (Or.inl hi)]

private theorem no_double : ¬ Continuous (fun x : G => x + x) := by
  classical
  intro h
  have hpre := (openB (x := (0 : G)) countable_empty).preimage h
  obtain ⟨s, hs, hsub⟩ := hpre 0 (by simpa using refl (0 : G) ∅)
  obtain ⟨i, hi⟩ : sᶜ.Nonempty := by
    apply nonempty_compl.mpr
    rintro rfl
    exact not_countable_univ (α := ℝ) hs
  let e : G := (Finsupp.single i 1, -1)
  have he : e ∈ B 0 s := by
    refine ⟨?_, fun j hj => ?_⟩
    · simp [e, label, sq, Finsupp.sum_single_index]
    · have hji : j ≠ i := fun h => hi (h ▸ hj)
      simp [e, hji.symm]
  have bad := (hsub he).1
  have hadd : Finsupp.single i (1 : ℤ) + Finsupp.single i 1 = Finsupp.single i 2 := by
    rw [← Finsupp.single_add]
    rfl
  change (-1 + -1 : ℤ) + sq (Finsupp.single i 1 + Finsupp.single i 1) = label 0 at bad
  norm_num [hadd, label, sq, Finsupp.sum_single_index] at bad

/-- The semitopological case of Open Problem 4.4.4 has a negative answer. -/
theorem not_regular_lindelof_p_semi_is_group :
    ¬ ArhangelskiiTkachenkoGroups1.At444RegularLindelofPSemiIsGroup := by
  intro h
  let : TopologicalSpace (Multiplicative G) := topG
  have hsemi : IsSemitopologicalGroup (Multiplicative G) := by
    refine ⟨fun a => leftCont a, fun a => ?_⟩
    change Continuous (fun x : G => x + Multiplicative.toAdd a)
    simpa only [add_comm (Multiplicative.toAdd a)] using leftCont (Multiplicative.toAdd a)
  let : T3Space (Multiplicative G) := sep
  let : IsTopologicalGroup (Multiplicative G) :=
    h _ hsemi inferInstance inferInstance lindelof pspace
  exact no_double (continuous_id.mul (M := Multiplicative G) continuous_id)

/-- The same group disproves the Hausdorff version in Tkachenko's later survey. -/
theorem not_hausdorff_lindelof_p_semi_is_group :
    ¬ RecentProgress3Part2.TkachenkoHausdorffLindelofPSpaceSemitopIsTopGroup := by
  intro h
  apply not_regular_lindelof_p_semi_is_group
  intro K _ _ hsemi hreg ht hl hp
  let : T3Space K := ⟨⟩
  exact h K hsemi inferInstance hl hp

end
end TopologyByExample.OpenProblems.Solutions.QuadraticPGroup

end
end
end _Consolidated_014

-- Source: RadialChains.lean
section _Consolidated_015

/-!
# Radiality from linearly ordered open sets

In a hereditarily connected space all open sets are comparable. Each point
therefore has a well-ordered decreasing neighbourhood base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RadialChains

open FrontierMined

/-- The Scott space of ω₁ + 1 is Noetherian and radial but lacks countable tightness. -/
theorem op10488 : Curated100Frontier10488 :=
  (by
    have := OmegaOneSuccScottSpace.hereditarilyConnected
    have := HereditarilyConnectedSpace.wellBased_chain (X := OmegaOneSuccScottSpace)
    exact ⟨OmegaOneSuccScottSpace, inferInstance, inferInstance, RadialMore.radial,
      fun _ ↦ omegaOneSuccScottSpace_not_countablyTightSpace
        CompactHausdorff.sequential_countablyTight⟩)

/-- Every completely normal hyperconnected space is hereditarily connected, hence radial. -/
theorem op11105 : ¬Curated100Frontier11105 := by
  rintro ⟨X, _, _, _, hn⟩
  have := hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace (X := X)
  have := HereditarilyConnectedSpace.wellBased_chain (X := X)
  exact hn RadialMore.radial

end TopologyByExample.OpenProblems.Solutions.RadialChains

end
end _Consolidated_015

-- Source: RadialQuestions.lean
section _Consolidated_016

/-!
# Two groups of questions about compact radial spaces

For radial spaces the Fréchet–Urysohn property, sequentiality and countable tightness
coincide. The separable example also witnesses the countable chain condition questions.
We keep the reverse implication out of the reductions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.RadialQuestions

open FrontierMined CompactHausdorff CompactaAndHomogeneity Cardinal

private theorem cellularity {X : Type} [TopologicalSpace X] :
    topCellularity X ≤ ℵ₀ ↔ ∀ S : Set (Set X),
      (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  constructor
  · intro h S ho hd
    apply Cardinal.mk_le_aleph0_iff.mp
    apply le_trans _ h
    refine le_csSup ?_ ⟨S, ho, hd, rfl⟩
    refine ⟨#(Set X), ?_⟩
    rintro _ ⟨T, -, -, rfl⟩
    exact Cardinal.mk_subtype_le _
  · intro h
    refine csSup_le' ?_
    rintro _ ⟨S, ho, hd, rfl⟩
    exact Cardinal.mk_le_aleph0_iff.mpr (h S ho hd)

/-- The cellularity formulation of 1776 is exactly the ccc formulation of 4820. -/
theorem op1776_iff_4820 : EgtCompactRadialCccNonFrechetZfc ↔ ChFrontier31CccAndNotFuAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hr, hm, hn⟩
    exact ⟨X, _, hc, ht, cellularity.mp hm, hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hr, cellularity.mpr hm, hn⟩

/-- On radial spaces, failure of sequentiality is equivalent to failure of countable tightness. -/
private theorem not_seq {X : Type} [TopologicalSpace X] [RadialSpace X] :
    ¬ SequentialSpace X ↔ ¬ CountablyTightSpace X :=
  not_congr ⟨fun _ ↦ sequential_countablyTight, fun _ ↦ by
    have := radial_countablyTight_frechetUrysohn (X := X)
    infer_instance⟩

private theorem not_fu {X : Type} [TopologicalSpace X] [RadialSpace X] :
    ¬ FrechetUrysohnSpace X ↔ ¬ CountablyTightSpace X :=
  not_congr ⟨fun _ ↦ sequential_countablyTight, fun _ ↦ radial_countablyTight_frechetUrysohn⟩

/-- Transfer 4820 to the tightness formulation. -/
theorem op4820_iff_4822 :
    ChFrontier31CccAndNotFuAndRadial ↔
      ChFrontier33CccAndNotCountTightAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_fu.mp hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_fu.mpr hn, hr⟩

/-- Transfer 4821 to the tightness formulation. -/
theorem op4821_iff_4822 :
    ChFrontier32CccAndNotSequentialAndRadial ↔
      ChFrontier33CccAndNotCountTightAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_seq.mp hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_seq.mpr hn, hr⟩

/-- Transfer 4841 to the tightness formulation. -/
theorem op4841_iff_4843 :
    ChFrontier40SeparableAndNotFuAndRadial ↔
      ChFrontier42SeparableAndNotCountTightAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_fu.mp hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_fu.mpr hn, hr⟩

/-- Transfer 4842 to the tightness formulation. -/
theorem op4842_iff_4843 :
    ChFrontier41SeparableAndNotSequentialAndRadial ↔
      ChFrontier42SeparableAndNotCountTightAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_seq.mp hn, hr⟩
  · rintro ⟨X, _, hc, ht, hm, hn, hr⟩
    exact ⟨X, _, hc, ht, hm, not_seq.mpr hn, hr⟩

/-- A separable example also settles all the ccc cases. -/
theorem op4822_of_4843 (h : ChFrontier42SeparableAndNotCountTightAndRadial) :
    ChFrontier33CccAndNotCountTightAndRadial := by
  obtain ⟨X, _, hc, ht, hs, hn, hr⟩ := h
  exact ⟨X, _, hc, ht, countableChainCondition_of_separableSpace, hn, hr⟩

/-- The Nyikos–Bella compactum supplies the positive side of both groups under CH. -/
theorem op4843_of_ch (h : continuum.{0} = aleph 1) :
    ChFrontier42SeparableAndNotCountTightAndRadial :=
  ⟨NyikosBellaChRadial.Space h, inferInstance, NyikosBellaChRadial.compactSpace h,
    NyikosBellaChRadial.t2Space h, NyikosBellaChRadial.separableSpace h,
    NyikosBellaChRadial.not_countablyTightSpace h, NyikosBellaChRadial.radialSpace h⟩

end TopologyByExample.OpenProblems.Solutions.RadialQuestions

end
end _Consolidated_016

-- Source: RationalSlices.lean
section _Consolidated_017

/-!
# Meagre ordered sums of rational intervals

Replace each point of a well-order by a closed rational interval. Every
fixed rational height is nowhere dense. The lower endpoints form a closed
copy of the original well-order, so a choice of index controls the size
of the space and witnesses failures of covering properties.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter Prod.Lex
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.RationalSlices

open FrontierMined

private abbrev B := Icc (0 : ℚ) 1
private abbrev X (A : Type) := A ×ₗ B
private instance : Fact ((0 : ℚ) ≤ 1) := ⟨zero_le_one⟩
private instance : Nontrivial B :=
  ⟨⟨0,le_rfl,zero_le_one⟩,⟨1,zero_le_one,le_rfl⟩,fun h ↦
    (zero_ne_one : (0 : ℚ) ≠ 1) (congrArg Subtype.val h)⟩

variable {A : Type} [LinearOrder A]

private instance : TopologicalSpace (X A) := Preorder.topology _
private instance : OrderTopology (X A) := ⟨rfl⟩

private theorem ordered (A : Type) [LinearOrder A] :
    ∃ o : LinearOrder (X A), @OrderTopology (X A) _ o.toPreorder :=
  ⟨inferInstance,inferInstance⟩

private def sectionAt (a : A) (q : B) : X A := toLex (a,q)

private theorem along (a : A) : StrictMono (sectionAt a) :=
  fun _ _ h ↦ toLex_lt_toLex.mpr (.inr ⟨rfl,h⟩)

private theorem between (a : A) {l r : B} {z : X A}
    (hz : z ∈ Ioo (sectionAt a l) (sectionAt a r)) :
    (ofLex z).1 = a ∧ (ofLex z).2 ∈ Ioo l r := by
  obtain ⟨⟨b,t⟩,rfl⟩ := toLex.surjective z
  have he : b = a := le_antisymm (monotone_fst _ _ hz.2.le) (monotone_fst _ _ hz.1.le)
  subst b
  exact ⟨rfl,(along a).lt_iff_lt.mp hz.1,(along a).lt_iff_lt.mp hz.2⟩

private theorem cont (a : A) : Continuous (sectionAt a) := by
  have hc : OrdConnected (range (sectionAt a)) := by
    constructor
    rintro _ ⟨l,rfl⟩ _ ⟨r,rfl⟩ z hz
    obtain ⟨⟨b,t⟩,rfl⟩ := toLex.surjective z
    have h : b = a := le_antisymm (monotone_fst _ _ hz.2) (monotone_fst _ _ hz.1)
    subst b
    exact ⟨t,rfl⟩
  exact ((along a).isEmbedding_of_ordConnected hc).continuous

private theorem many (q : B) {U : Set B} (hu : U ∈ 𝓝 q) : U.Infinite := by
  rcases eq_or_ne q ⊥ with h|h
  · obtain ⟨r,hr,hs⟩ := exists_Ico_subset_of_mem_nhds hu
      ⟨⊤, h.symm ▸ (bot_lt_top : (⊥ : B) < ⊤)⟩
    exact (Ioo_infinite hr).mono (Ioo_subset_Ico_self.trans hs)
  obtain ⟨l,hl,hs⟩ := exists_Ioc_subset_of_mem_nhds hu ⟨⊥,bot_lt_iff_ne_bot.mpr h⟩
  exact (Ioo_infinite hl).mono (Ioo_subset_Ioc_self.trans hs)

private theorem small (q : B) : IsNowhereDense {z : X A | (ofLex z).2 = q} := by
  let S := {z : X A | (ofLex z).2 = q}
  rw [IsNowhereDense,eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨⟨a,t⟩,rfl⟩ := toLex.surjective z
  have h := many t ((cont a).continuousAt.preimage_mem_nhds
    (mem_interior_iff_mem_nhds.mp hz))
  have hf : ({⊥,⊤,q} : Set B).Finite :=
    ((finite_singleton q).insert _).insert _
  obtain ⟨u,hu,hne⟩ := (h.sdiff hf).nonempty
  simp only [mem_insert_iff,mem_singleton_iff,not_or] at hne
  have l := bot_lt_iff_ne_bot.mpr hne.1
  have r := lt_top_iff_ne_top.mpr hne.2.1
  obtain ⟨w,hw,hwS⟩ := mem_closure_iff.mp (show sectionAt a u ∈ closure S from hu)
    _ (isOpen_Ioo.inter (isClosed_singleton (x := sectionAt a q)).isOpen_compl)
    ⟨⟨(along a) l,(along a) r⟩,fun he ↦ hne.2.2 ((along a).injective he)⟩
  have he := (between a hw.1).1
  apply hw.2
  exact ofLex.injective (Prod.ext he hwS)

private theorem meagre (A : Type) [LinearOrder A] : ¬¬IsMeagre (univ : Set (X A)) := by
  apply not_not.mpr
  exact (isMeagre_iUnion fun q ↦ (small (A := A) q).isMeagre).mono fun x _ ↦
    mem_iUnion.mpr ⟨(ofLex x).2,rfl⟩

private def lower (a : A) : X A := sectionAt a ⊥

private def proj (x : X A) : A := (ofLex x).1

private theorem cont_proj [TopologicalSpace A] [OrderTopology A] : Continuous (proj : X A → A) := by
  apply OrderTopology.continuous_iff.mpr
  intro a
  have he : proj ⁻¹' Ioi a = Ioi (sectionAt a ⊤) := by
    ext z
    obtain ⟨⟨b,t⟩,rfl⟩ := toLex.surjective z
    change a < b ↔ toLex (a,(⊤ : B)) < toLex (b,t)
    simp [toLex_lt_toLex]
  have he' : proj ⁻¹' Iio a = Iio (sectionAt a ⊥) := by
    ext z
    obtain ⟨⟨b,t⟩,rfl⟩ := toLex.surjective z
    change b < a ↔ toLex (b,t) < toLex (a,(⊥ : B))
    simp [toLex_lt_toLex]
  rw [he,he']
  exact ⟨isOpen_Ioi,isOpen_Iio⟩

private theorem closed_lower [TopologicalSpace A] [OrderTopology A] [SuccOrder A] :
    IsClosedEmbedding (lower : A → X A) := by
  apply (show Function.LeftInverse proj (lower : A → X A) from fun _ ↦ rfl).isClosedEmbedding
    cont_proj
  apply OrderTopology.continuous_iff.mpr
  intro z
  obtain ⟨⟨a,t⟩,rfl⟩ := toLex.surjective z
  have he : lower ⁻¹' Ioi (toLex (a,t)) = Ioi a := by
    ext b
    change toLex (a,t) < toLex (b,(⊥ : B)) ↔ a < b
    simp [toLex_lt_toLex]
  rw [he]
  refine ⟨isOpen_Ioi,?_⟩
  rcases eq_or_ne t ⊥ with rfl|ht
  · rw [show lower ⁻¹' Iio (toLex (a,(⊥ : B))) = Iio a from by
      ext b
      change toLex (b,(⊥ : B)) < toLex (a,(⊥ : B)) ↔ b < a
      simp [toLex_lt_toLex]]
    exact isOpen_Iio
  rw [show lower ⁻¹' Iio (toLex (a,t)) = Iic a from by
    ext b
    change toLex (b,(⊥ : B)) < toLex (a,t) ↔ b ≤ a
    simp [toLex_lt_toLex,bot_lt_iff_ne_bot.mpr ht,le_iff_lt_or_eq]]
  exact SuccOrder.isOpen_Iic


private theorem not_meta : ¬MetacompactSpace (X OmegaOne) := by
  intro h
  have : MetacompactSpace OmegaOne := closed_lower.metacompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

private theorem not_real : ¬RealcompactSpace (X OmegaOne) := by
  intro h
  have : RealcompactSpace OmegaOne := RealcompactSpace.of_closedEmbedding closed_lower
  exact OmegaOne.not_compactSpace RealcompactSpace.compactSpace

private abbrev K := WithTop OmegaOne

private theorem not_homogeneous : ¬HomogeneousSpace (X K) := by
  intro h
  let U := Ioo (sectionAt (⊤ : K) ⊥) (sectionAt ⊤ ⊤)
  have hc : U.Countable := by
    apply (countable_range (sectionAt (⊤ : K))).mono
    intro z hz
    exact ⟨(ofLex z).2,ofLex.injective (Prod.ext (between _ hz).1.symm rfl)⟩
  obtain ⟨t,hl,hr⟩ := exists_between (bot_lt_top : (⊥ : B) < ⊤)
  let u := sectionAt (⊤ : K) t
  have hu : u ∈ U := ⟨along _ hl,along _ hr⟩
  choose e he using h.out u
  let V (i : X K) := e i '' U
  have ho (i : X K) : IsOpen (V i) := (e i).isOpenMap U isOpen_Ioo
  have hk : IsCompact (range (lower : K → X K)) := isCompact_range closed_lower.continuous
  obtain ⟨s,hs⟩ := hk.elim_finite_subcover V ho fun i _ ↦ mem_iUnion.mpr ⟨i,u,hu,he i⟩
  have hrange := (s.finite_toSet.countable.biUnion
    (fun i _ ↦ hc.image (e i))).mono hs
  have hi : Function.Injective (fun i : OmegaOne ↦ lower (i : K)) :=
    closed_lower.injective.comp WithTop.coe_injective
  have hc' : Countable OmegaOne := countable_univ_iff.mp
    ((hrange.preimage hi).mono fun i _ ↦ mem_range_self _)
  exact (not_countable_iff.mpr (inferInstance : Uncountable OmegaOne)) hc'

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType

private theorem size : ¬ #(X J) ≤ 2 ^ 𝔠 := by
  have h : 2 ^ 𝔠 < #J := by
    rw [mk_ord_toType]
    exact Order.lt_succ _
  have hi : Function.Injective (lower : J → X J) :=
    fun _ _ he ↦ congrArg proj he
  exact (h.trans_le (mk_le_of_injective hi)).not_ge

/-- TBE-OP-9423. A meagre ordered space with a closed copy of ω₁. -/
public theorem op9423 : Curated100Frontier9423 :=
  ⟨X OmegaOne,inferInstance,ordered _,fun _ ↦ not_meta inferInstance,meagre _⟩

/-- TBE-OP-9925. Hereditary paracompactness also fails. -/
public theorem op9925 : Curated100Frontier9925 :=
  ⟨X OmegaOne,inferInstance,ordered _,fun _ ↦
    let := CompactHausdorff.hereditarilyParacompact_paracompact (X := X OmegaOne)
    not_meta inferInstance,meagre _⟩

/-- TBE-OP-9980. The closed copy of ω₁ prevents metacompactness. -/
public theorem op9980 : Curated100Frontier9980 :=
  ⟨X OmegaOne,inferInstance,ordered _,not_meta,meagre _⟩

/-- TBE-OP-9997. A countable open interval cannot move to cover a compact uncountable set. -/
public theorem op9997 : Curated100Frontier9997 :=
  ⟨X K,inferInstance,ordered _,not_homogeneous,meagre _⟩

/-- TBE-OP-11002. A meagre ordered space of weight greater than the continuum. -/
public theorem op11002 : Curated100Frontier11002 :=
  ⟨X J,inferInstance,ordered _,meagre _,fun _ ↦ size
    CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum⟩

/-- TBE-OP-11029. A meagre ordered space of cardinality greater than 2^𝔠. -/
public theorem op11029 : Curated100Frontier11029 :=
  ⟨X J,inferInstance,ordered _,size,meagre _⟩

/-- TBE-OP-11121. The closed copy of ω₁ prevents realcompactness. -/
public theorem op11121 : Curated100Frontier11121 :=
  ⟨X OmegaOne,inferInstance,ordered _,not_real,meagre _⟩

end TopologyByExample.OpenProblems.Solutions.RationalSlices

end _Consolidated_017

-- Source: RealPowers.lean
section _Consolidated_018

/-!
# Real powers as contractible groups

The continuum power contains a closed copy of the corresponding power
of the discrete natural numbers. The latter already fails countable
metacompactness. For a copy of βℕ take the power indexed by all
continuous real functions on βℕ and use the evaluation embedding.
Both products admit coordinatewise addition and scalar contraction,
and products of open intervals give arc-connected neighbourhoods.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.RealPowers

open FrontierMined

private abbrev X := RealsContinuumPower
private abbrev Y := C(Ultrafilter ℕ, ℝ) → ℝ

private instance (ι : Type) : AdmitsTopologicalGroupStructure (ι → ℝ) :=
  ⟨inferInstanceAs (Group (Multiplicative (ι → ℝ))),
    inferInstanceAs (IsTopologicalGroup (Multiplicative (ι → ℝ)))⟩

private instance (ι : Type) : InjectivelyPathConnectedSpace (ι → ℝ) :=
  injectivelyPathConnectedSpace_of_real_vector_space

private instance (ι : Type) : LocallyInjectivelyPathConnectedSpace (ι → ℝ) := by
  have : InjectivelyPathConnectedSpace ℝ := injectivelyPathConnectedSpace_of_real_vector_space
  have : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  exact locallyInjectivelyPathConnectedSpace_pi

private instance : ContainsBetaNat Y :=
  ⟨realEvaluation, RealcompactSpace.isClosedEmbedding_realEvaluation.isEmbedding⟩

private theorem bad : ¬CountablyMetacompactSpace X :=
  RealsContinuumPower.not_countablyMetacompactSpace

private theorem not_para : ¬CountablyParacompactSpace X := fun _ ↦ bad inferInstance

private theorem not_meta : ¬MetacompactSpace X := fun _ ↦ bad inferInstance

private theorem not_full : ¬FullyT4Space X :=
  fun _ ↦ RealsContinuumPower.not_normalSpace inferInstance

private theorem not_hered : ¬HereditarilyParacompactSpace X := by
  intro _
  have : ParacompactSpace X := CompactHausdorff.hereditarilyParacompact_paracompact
  exact not_meta inferInstance

private theorem not_tight : ¬CountablyTightSpace Y :=
  CompactHausdorff.containsBetaNat_not_countablyTight

public section

/-- TBE-OP-8502. Topological group, contractible, not countably metacompact. -/
theorem op8502 : Curated100Frontier8502 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-8560. Topological group, contractible, not countably paracompact. -/
theorem op8560 : Curated100Frontier8560 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_para⟩

/-- TBE-OP-8782. Topological group, simply connected, not fully T₄. -/
theorem op8782 : Curated100Frontier8782 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_full⟩

/-- TBE-OP-8970. Topological group, simply connected, not hereditarily paracompact. -/
theorem op8970 : Curated100Frontier8970 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_hered⟩

/-- TBE-OP-9050. Topological group, contractible, not metacompact. -/
theorem op9050 : Curated100Frontier9050 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-9052. Topological group, simply connected, not countably metacompact. -/
theorem op9052 : Curated100Frontier9052 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-9144. Topological group, contractible, not fully T₄. -/
theorem op9144 : Curated100Frontier9144 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_full⟩

/-- TBE-OP-9200. Topological group, contains βℕ, contractible. -/
theorem op9200 : Curated100Frontier9200 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9318. Topological group, simply connected, not countably paracompact. -/
theorem op9318 : Curated100Frontier9318 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_para⟩

/-- TBE-OP-9543. Topological group, contains βℕ, simply connected. -/
theorem op9543 : Curated100Frontier9543 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9544. Topological group, contractible, not hereditarily paracompact. -/
theorem op9544 : Curated100Frontier9544 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_hered⟩

/-- TBE-OP-9789. Connected, realcompact, not countably metacompact. -/
theorem op9789 : Curated100Frontier9789 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10051. Topological group, arc connected, contains βℕ. -/
theorem op10051 : Curated100Frontier10051 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10054. Topological group, simply connected, not metacompact. -/
theorem op10054 : Curated100Frontier10054 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-10063. Arc connected, realcompact, not countably metacompact. -/
theorem op10063 : Curated100Frontier10063 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10189. Topological group, connected, contains βℕ. -/
theorem op10189 : Curated100Frontier10189 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10384. Realcompact, simply connected, not countably metacompact. -/
theorem op10384 : Curated100Frontier10384 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10430. Contractible, realcompact, not countably metacompact. -/
theorem op10430 : Curated100Frontier10430 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10538. Topological group, simply connected, not countably tight. -/
theorem op10538 : Curated100Frontier10538 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10643. Topological group, contains βℕ, locally arc connected. -/
theorem op10643 : Curated100Frontier10643 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10706. Locally arc connected, realcompact, not countably metacompact. -/
theorem op10706 : Curated100Frontier10706 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10720. Topological group, contains βℕ, locally connected. -/
theorem op10720 : Curated100Frontier10720 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10796. Locally connected, realcompact, not countably metacompact. -/
theorem op10796 : Curated100Frontier10796 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10810. Topological group, contractible, not countably tight. -/
theorem op10810 : Curated100Frontier10810 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_tight⟩

end

end TopologyByExample.OpenProblems.Solutions.RealPowers

end _Consolidated_018

-- Source: RealcompactBetaBouquet.lean
section _Consolidated_019

/-!
# Further properties of the realcompact bouquet over the ultrafilter space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet

open FrontierMined ListWedge

private theorem has_containsBetaNat : ContainsBetaNat BetaBouquet := inferInstance

private theorem has_hasDispersionPoint : HasDispersionPoint BetaBouquet := inferInstance

private theorem has_biconnected : BiconnectedSpace BetaBouquet :=
  inferInstance

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace BetaBouquet) := by
  intro h
  apply BetaBouquet.not_radialSpace
  exact CompactHausdorff.frechetUrysohn_radial

private theorem no_sequential : ¬(SequentialSpace BetaBouquet) := by
  intro h
  apply BetaBouquet.not_countablyTightSpace
  exact CompactHausdorff.sequential_countablyTight

/-- TBE-OP-7769 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op7769 : Curated100Frontier7769 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint,
    BetaBouquet.realcompactSpace⟩

/-- TBE-OP-8142 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op8142 : Curated100Frontier8142 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat,
    BetaBouquet.realcompactSpace⟩

/-- TBE-OP-8858 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op8858 : Curated100Frontier8858 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_hereditarilyParacompactSpace⟩

/-- TBE-OP-9311 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op9311 : Curated100Frontier9311 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_completelyNormalSpace⟩

/-- TBE-OP-9408 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op9408 : Curated100Frontier9408 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_perfectlyNormalSpace⟩

/-- TBE-OP-9583 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op9583 : Curated100Frontier9583 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_countablyTightSpace⟩

/-- TBE-OP-10046 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10046 : Curated100Frontier10046 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    no_frechetUrysohn⟩

/-- TBE-OP-10093 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10093 : Curated100Frontier10093 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    no_sequential⟩

/-- TBE-OP-10292 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10292 : Curated100Frontier10292 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, BetaBouquet.realcompactSpace,
    BetaBouquet.not_submetrizableSpace⟩

/-- TBE-OP-10297 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10297 : Curated100Frontier10297 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, BetaBouquet.realcompactSpace,
    BetaBouquet.not_radialSpace⟩

/-- TBE-OP-10323 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10323 : Curated100Frontier10323 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_submetrizableSpace⟩

/-- TBE-OP-10324 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10324 : Curated100Frontier10324 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet

end
end _Consolidated_019

-- Source: RealcompactDowkerExample.lean
section _Consolidated_020

/-!
# A realcompact completely normal Dowker space

The marked Balogh space has a continuous countable-to-one map to Cantor space,
which gives hereditary realcompactness. Its initial segments of levels obstruct
countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RealcompactDowkerExample

open FrontierMined

/-- The space is completely normal. -/
theorem op10012 : Curated100Frontier10012 :=
  (by
    have := MarkedBalogh.hereditaryRealcompact
    exact ⟨MarkedBalogh.Space, inferInstance, inferInstance, realcompact_of_hereditary,
      MarkedBalogh.not_countablyMetacompact⟩)

/-- In particular, the space is normal. -/
theorem op10383 : Curated100Frontier10383 :=
  (by
    have := MarkedBalogh.hereditaryRealcompact
    exact ⟨MarkedBalogh.Space, inferInstance, inferInstance, realcompact_of_hereditary,
      MarkedBalogh.not_countablyMetacompact⟩)

end TopologyByExample.OpenProblems.Solutions.RealcompactDowkerExample

end
end _Consolidated_020

-- Source: Rectangles.lean
section _Consolidated_021

/-!
# Labelled rectangles in the integer lattice

A point has a corner in the integer lattice and a real labelling, zero
sufficiently far to the southwest. Regard it as specifying only the labels
weakly southwest of its corner. Give the preorder of extension its upper
set topology. A spare real coordinate permits injective paths.

Any two points have a common restriction. Every principal open is regular
open, since a missing corner can always be assigned a conflicting label.
On the other hand, imposing two incomparable corners leaves a new corner
free to take infinitely many different labels. This obstructs coherence.

The space is homogeneous under translations of the lattice and of the
labels. It is locally compact and meagre. Its countable power retains
semiregularity and ultraconnectedness but has no compact neighbourhoods.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Rectangles

open FrontierMined Topology.IsUpperSet

private abbrev Grid := ℤ × ℤ

@[ext] private structure X where
  h : Grid
  f : Grid → ℝ
  r : ℝ
  small : ∃ a, ∀ i ≤ a, f i = 0

private instance : Preorder X where
  le x y := x.h ≤ y.h ∧ ∀ i ≤ x.h, x.f i = y.f i
  le_refl x := ⟨le_rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ h k :=
    ⟨h.1.trans k.1, fun i hi ↦ (h.2 i hi).trans (k.2 i (hi.trans h.1))⟩

private instance : TopologicalSpace X := Topology.upperSet _
private instance : Topology.IsUpperSet X := ⟨rfl⟩

private def blank (a : Grid) : X := ⟨a, 0, 0, 0, fun _ _ ↦ rfl⟩

private theorem low (x : X) : ∃ a, blank a ≤ x := by
  obtain ⟨a, ha⟩ := x.small
  exact ⟨a ⊓ x.h, inf_le_right, fun i hi ↦ (ha i (hi.trans inf_le_left)).symm⟩

private theorem down {a b : Grid} (h : a ≤ b) : blank a ≤ blank b :=
  ⟨h, fun _ _ ↦ rfl⟩

private theorem common (x y : X) : ∃ z, z ≤ x ∧ z ≤ y := by
  obtain ⟨a, ha⟩ := low x
  obtain ⟨b, hb⟩ := low y
  exact ⟨blank (a ⊓ b), (down inf_le_left).trans ha, (down inf_le_right).trans hb⟩

private instance : UltraconnectedSpace X := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
  obtain ⟨z, hx, hy⟩ := common x y
  exact ⟨z, specializes_iff_le.mpr hx, specializes_iff_le.mpr hy⟩

private theorem cone_open (x : X) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem cone_compact (x : X) : IsCompact (Ici x) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc self_mem_Ici)
  exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, isOpen_iff_isUpperSet.mp (ho i) h hi⟩⟩

private instance : LocallyCompactSpace X where
  local_compact_nhds x U hu := by
    obtain ⟨V, h, hv, hx⟩ := mem_nhds_iff.mp hu
    exact ⟨_, (cone_open x).mem_nhds self_mem_Ici,
      fun _ hy ↦ h (isOpen_iff_isUpperSet.mp hv hy hx), cone_compact x⟩

private instance : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace

private theorem change_label (x : X) (a : Grid) (r : ℝ) :
    ∃ y : X, y.h = x.h ⊔ a ∧ y.f = Function.update x.f a r := by
  refine ⟨⟨_, _, 0, ?_⟩, rfl, rfl⟩
  obtain ⟨b, hb⟩ := x.small
  refine ⟨b ⊓ (a.1 - 1, a.2), fun i hi ↦ ?_⟩
  have hne : i ≠ a := by
    rintro rfl
    exact (sub_one_lt _).not_ge (hi.trans inf_le_right).1
  change Function.update x.f a r i = 0
  rw [Function.update_of_ne hne]
  exact hb i (hi.trans inf_le_left)

private theorem cone_regular (x : X) : IsRegularOpen (Ici x) := by
  refine Subset.antisymm ?_ ((cone_open x).subset_interior_iff.mpr subset_closure)
  intro y hy
  have hup (z : X) (hz : y ≤ z) : ∃ w, z ≤ w ∧ x ≤ w := by
    have hc : z ∈ closure (Ici x) := interior_subset
      (isOpen_iff_isUpperSet.mp isOpen_interior hz hy)
    exact mem_closure_iff.mp hc _ (cone_open z) self_mem_Ici
  have hxy : x.h ≤ y.h := by
    by_contra h
    obtain ⟨z, he, hf⟩ := change_label y x.h (x.f x.h + 1)
    have hyz : y ≤ z := by
      refine ⟨he.symm ▸ le_sup_left, fun i hi ↦ ?_⟩
      rw [hf, Function.update_of_ne (show i ≠ x.h from fun e ↦ h (e ▸ hi))]
    obtain ⟨w, hz, hx⟩ := hup z hyz
    have hd := (hz.2 x.h (he.symm ▸ le_sup_right)).trans (hx.2 x.h le_rfl).symm
    rw [hf, Function.update_self] at hd
    exact (lt_add_one _).ne' hd
  obtain ⟨w, h₁, h₂⟩ := hup y le_rfl
  exact ⟨hxy, fun i hi ↦ (h₂.2 i hi).trans (h₁.2 i (hi.trans hxy)).symm⟩

private instance : SemiregularSpace X := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  exact fun x U hx hu ↦ ⟨_, cone_regular x, self_mem_Ici,
    fun _ hy ↦ isOpen_iff_isUpperSet.mp hu hy hx⟩


private theorem height {x y : X} (h : x ≤ y) : x.h ≤ y.h := h.1

private theorem agree {x y : X} (h : x ≤ y) (i : Grid) (hi : i ≤ x.h) :
    x.f i = y.f i := h.2 i hi

private theorem grid_sub {a b c : Grid} (h : a ≤ b + c) : a - c ≤ b :=
  ⟨sub_le_iff_le_add.mpr h.1, sub_le_iff_le_add.mpr h.2⟩

private def shift (x y z : X) : X where
  h := z.h + (y.h - x.h)
  f i := z.f (i - (y.h - x.h)) - x.f (i - (y.h - x.h)) + y.f i
  r := z.r - x.r + y.r
  small := by
    obtain ⟨a, ha⟩ := x.small
    obtain ⟨b, hb⟩ := y.small
    obtain ⟨c, hc⟩ := z.small
    refine ⟨b ⊓ ((a ⊓ c) + (y.h - x.h)), fun i hi ↦ ?_⟩
    have hs := grid_sub (hi.trans inf_le_right)
    rw [ha _ (hs.trans inf_le_left), hb _ (hi.trans inf_le_left), hc _ (hs.trans inf_le_right)]
    simp

private theorem shift_cont (x y : X) : Continuous (shift x y) := by
  apply continuous_def.mpr
  intro U hu
  apply isOpen_iff_isUpperSet.mpr
  intro z w h hz
  refine isOpen_iff_isUpperSet.mp hu (show shift x y z ≤ shift x y w from ?_) hz
  refine ⟨⟨add_le_add_left (height h).1 _, add_le_add_left (height h).2 _⟩, fun i hi ↦ ?_⟩
  have he := agree h _ (grid_sub (show i ≤ z.h + (y.h - x.h) from hi))
  simp only [shift, he]

private theorem shift_inv (x y : X) : Function.LeftInverse (shift y x) (shift x y) := by
  intro z
  have h (i : Grid) : i - (x.h - y.h) - (y.h - x.h) = i := by abel
  apply X.ext
  · dsimp [shift]; abel
  · funext i
    simp [shift, h]
  · simp [shift]

private instance : HomogeneousSpace X where
  out x y := by
    refine ⟨{
      toFun := shift x y
      invFun := shift y x
      left_inv := shift_inv x y
      right_inv := shift_inv y x
      continuous_toFun := shift_cont x y
      continuous_invFun := shift_cont y x }, ?_⟩
    change shift x y x = y
    apply X.ext
    · dsimp [shift]; abel
    · funext i; simp [shift]
    · simp [shift]

private def slice (a : Grid) (r : ℝ) : Set X := {x | a ≤ x.h ∧ x.f a = r}

private theorem slice_open (a : Grid) (r : ℝ) : IsOpen (slice a r) :=
  isOpen_iff_isUpperSet.mpr fun _ _ h k ↦ ⟨k.1.trans (height h), (agree h a k.1).symm.trans k.2⟩

private theorem marked (a : Grid) (r : ℝ) :
    ∃ y ∈ slice a r, ∀ b ≤ a, b ≠ a → blank b ≤ y := by
  obtain ⟨y, hy, hf⟩ := change_label (blank a) a r
  have he : y.h = a := hy.trans (sup_idem _)
  refine ⟨y, ⟨he.ge, by rw [hf, Function.update_self]⟩, fun b hb hn ↦
    ⟨hb.trans he.ge, fun i hi ↦ ?_⟩⟩
  have hne : i ≠ a := fun h ↦ hn (le_antisymm hb (h ▸ hi))
  rw [hf, Function.update_of_ne hne]
  rfl

private theorem not_ccc : ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hn (r) : (slice 0 r).Nonempty := (marked 0 r).imp fun _ h ↦ h.1
  have hs : (range (slice 0)).Countable := by
    apply h
    · rintro _ ⟨r, rfl⟩
      exact ⟨slice_open _ _, hn r⟩
    · rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hrs
      exact disjoint_left.mpr fun _ hr ht ↦ hrs (congrArg (slice 0) (hr.2.symm.trans ht.2))
  have hi : Function.Injective (slice 0) := by
    intro r s he
    obtain ⟨x, hx⟩ := hn r
    exact hx.2.symm.trans (show x ∈ slice 0 s from he ▸ hx).2
  exact not_countable_univ (by simpa using hs.preimage hi)

private theorem not_irred : ¬PreirreducibleSpace X :=
  fun _ ↦ not_ccc countableChainCondition_of_preirreducibleSpace

private theorem not_extreme : ¬ExtremallyDisconnected X :=
  fun _ ↦ not_irred preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

private theorem not_regular : ¬RegularSpace X := by
  intro h
  have : IndiscreteTopology X := indiscreteTopology_of_ultraconnectedSpace_of_r0Space
  exact not_irred inferInstance

private theorem incoherent : ¬CoherentSpace X := by
  intro h
  let a : Grid := (1, 0)
  let b : Grid := (0, 1)
  let c := a ⊔ b
  have hk := h.isCompact_inter _ _ (cone_compact (blank a)) (IsOpen.isSaturated (cone_open _))
    (cone_compact (blank b)) (IsOpen.isSaturated (cone_open _))
  have hc : Ici (blank a) ∩ Ici (blank b) ⊆ ⋃ r, slice c r :=
    fun x hx ↦ mem_iUnion.mpr ⟨x.f c, sup_le hx.1.1 hx.2.1, rfl⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ (slice_open c) hc
  obtain ⟨r, hr⟩ := Infinite.exists_notMem_finset s
  obtain ⟨y, hy, hY⟩ := marked c r
  obtain ⟨t, ht, ht'⟩ := mem_iUnion₂.mp (hs (show y ∈ Ici (blank a) ∩ Ici (blank b) from
    ⟨hY a le_sup_left (by decide), hY b le_sup_right (by decide)⟩))
  exact hr ((ht'.2.symm.trans hy.2) ▸ ht)


private instance : SigmaCompactSpace X where
  isSigmaCompact_univ := by
    have he : (⋃ a, Ici (blank a)) = Set.univ :=
      eq_univ_of_forall fun x ↦ mem_iUnion.mpr (low x)
    rw [← he]
    exact isSigmaCompact_iUnion_of_isCompact _ fun a ↦ cone_compact (blank a)

private theorem not_closed_compact {K : Set X} (hk : IsCompact K) (hc : IsClosed K)
    (hn : K.Nonempty) : False := by
  obtain ⟨x, hx⟩ := hn
  let U (n : ℤ) := {y : X | n ≤ y.h.1}
  have ho (n) : IsOpen (U n) :=
    isOpen_iff_isUpperSet.mpr fun _ _ h k ↦ le_trans k (height h).1
  have hcov : K ⊆ ⋃ n, U n := fun y _ ↦ mem_iUnion.mpr ⟨y.h.1, le_refl y.h.1⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ ho hcov
  obtain ⟨m, hm⟩ := s.finite_toSet.bddBelow
  obtain ⟨y, hy, hk'⟩ := common x (blank (m-1, 0))
  have hys : x ⤳ y := specializes_iff_le.mpr hy
  obtain ⟨n, hn, hny⟩ := mem_iUnion₂.mp (hs (hys.mem_closed hc hx))
  exact (sub_one_lt m).not_ge ((hm hn).trans (le_trans hny hk'.1.1))

private theorem not_relative : ¬LocallyRelativelyCompactSpace X := by
  intro h
  obtain ⟨U, _, hx, hu⟩ := h.exists_isOpen_isCompact_closure (blank 0)
  exact not_closed_compact hu isClosed_closure ⟨_, subset_closure hx⟩

private theorem not_baire : ¬BaireSpace X := by
  intro h
  let U (n : ℤ) := {x : X | n < x.h.1}
  have ho (n) : IsOpen (U n) :=
    isOpen_iff_isUpperSet.mpr fun _ _ h k ↦ lt_of_lt_of_le k (height h).1
  have hd (n) : Dense (U n) := by
    refine dense_iff_inter_open.mpr ?_
    rintro V hv ⟨x, hx⟩
    let y := { x with h := x.h ⊔ (n + 1, 0) }
    have hy : x ≤ y := ⟨le_sup_left, fun _ _ ↦ rfl⟩
    exact ⟨y, isOpen_iff_isUpperSet.mp hv hy hx,
      lt_of_lt_of_le (lt_add_one n) (show (n+1, 0) ≤ y.h from le_sup_right).1⟩
  have : Nonempty X := ⟨blank 0⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact (lt_irrefl x.h.1) (mem_iInter.mp hx x.h.1)

private abbrev Y := ℕ → X

private instance : UltraconnectedSpace Y := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
  choose z hx hy using fun n ↦ common (x n) (y n)
  exact ⟨z, specializes_pi.mpr fun n ↦ specializes_iff_le.mpr (hx n),
    specializes_pi.mpr fun n ↦ specializes_iff_le.mpr (hy n)⟩

private instance : SemiregularSpace Y := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  intro x U hx hu
  obtain ⟨s, V, hv, hs⟩ := isOpen_pi_iff.mp hu x hx
  let W (i : ℕ) := Ici (x i)
  refine ⟨Set.pi (s : Set ℕ) W, IsRegularOpen.pi s.finite_toSet (fun _ _ ↦ cone_regular _),
    fun _ _ ↦ self_mem_Ici, fun y hy ↦ hs ?_⟩
  exact fun i hi ↦ isOpen_iff_isUpperSet.mp (hv i hi).1 (hy i hi) (hv i hi).2

private theorem not_weak : ¬WeaklyLocallyCompactSpace Y := by
  classical
  intro h
  let x : Y := fun _ ↦ blank 0
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hx
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp ho _ hx
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
  have he : (fun y : Y ↦ y i) '' K = univ := by
    refine eq_univ_of_forall fun a ↦ ⟨Function.update x i a, hU (hs ?_), Function.update_self ..⟩
    intro k hk
    rw [Function.update_of_ne (show k ≠ i from fun e ↦ hi (e ▸ hk))]
    exact (hu k hk).2
  have hk' := hk.image (continuous_apply i)
  rw [he] at hk'
  exact not_closed_compact hk' isClosed_univ ⟨blank 0, trivial⟩


private theorem arcs {Z : Type} [TopologicalSpace Z] [UltraconnectedSpace Z]
    (tag : Z → ℝ) (change : Z → ℝ → Z) (he : ∀ z r, tag (change z r) = r)
    (hs : ∀ z r, change z r ⤳ z ∧ z ⤳ change z r) : InjectivelyPathConnectedSpace Z where
  exists_injective_path x y hxy := by
    classical
    obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
    let r (t : I) := (max (tag x) (tag y) + 1) + t.val
    let f (t : I) := change (p t) (r t)
    have hi : Function.Injective f := by
      intro s t h
      have h' := congrArg tag h
      simp only [f, he, r, add_right_inj] at h'
      exact Subtype.ext h'
    have h₁ (t : I) : f t ≠ x := by
      intro h
      have h' := congrArg tag h
      simp only [f, he, r] at h'
      linarith [le_max_left (tag x) (tag y), t.property.1]
    have h₂ (t : I) : f t ≠ y := by
      intro h
      have h' := congrArg tag h
      simp only [f, he, r] at h'
      linarith [le_max_right (tag x) (tag y), t.property.1]
    let g (t : I) := if t = 0 then x else if t = 1 then y else f t
    have hg : Continuous g := by
      refine continuous_def.mpr fun U hu ↦ ?_
      convert hu.preimage p.continuous using 1
      ext t
      by_cases ht : t = 0
      · simp [ht, g]
      by_cases ht' : t = 1
      · simp [ht', g]
      simp only [mem_preimage, g, ite_eq_right ht, ite_eq_right ht']
      exact ⟨(hs _ _).2.mem_open hu, (hs _ _).1.mem_open hu⟩
    refine ⟨⟨⟨g, hg⟩, by simp [g], by simp [g]⟩, ?_⟩
    intro t u e
    change g t = g u at e
    unfold g at e
    split at e <;> split at e
    all_goals grind only

private def retag (x : X) (r : ℝ) := { x with r }

private theorem below (x : X) (r : ℝ) : x ≤ retag x r :=
  ⟨le_rfl, fun _ _ ↦ rfl⟩

private theorem above (x : X) (r : ℝ) : retag x r ≤ x :=
  ⟨le_rfl, fun _ _ ↦ rfl⟩

private instance : InjectivelyPathConnectedSpace X :=
  arcs X.r retag (fun _ _ ↦ rfl) fun x r ↦
    ⟨specializes_iff_le.mpr (below x r), specializes_iff_le.mpr (above _ r)⟩

private instance : LocallyInjectivelyPathConnectedSpace X where
  exists_open x U hu hx := by
    refine ⟨Ici x, cone_open x, self_mem_Ici, fun _ h ↦ isOpen_iff_isUpperSet.mp hu h hx, ?_⟩
    have : UltraconnectedSpace (Ici x) := by
      refine ultraconnectedSpace_iff_exists_specializes.mpr fun y z ↦
        ⟨⟨x, self_mem_Ici⟩, (subtype_specializes_iff _ _).mpr (specializes_iff_le.mpr y.property),
          (subtype_specializes_iff _ _).mpr (specializes_iff_le.mpr z.property)⟩
    exact arcs (fun z ↦ z.val.r)
      (fun z r ↦ ⟨retag z.val r, le_trans z.property (below z.val r)⟩)
      (fun _ _ ↦ rfl) fun z r ↦
        ⟨(subtype_specializes_iff _ _).mpr (specializes_iff_le.mpr (below z.val r)),
          (subtype_specializes_iff _ _).mpr (specializes_iff_le.mpr (above _ r))⟩

public section

/-- TBE-OP-7208. Semiregular, ultraconnected, not weakly locally compact. -/
theorem op7208 : Curated100Frontier7208 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-8960. Arc-connected, semiregular, not coherent. -/
theorem op8960 : Curated100Frontier8960 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9744. Locally arc-connected, semiregular, not coherent. -/
theorem op9744 : Curated100Frontier9744 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9763. Homogeneous, ultraconnected, not CCC. -/
theorem op9763 : Curated100Frontier9763 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_ccc⟩

/-- TBE-OP-10331. Homogeneous, ultraconnected, not hyperconnected. -/
theorem op10331 : Curated100Frontier10331 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_irred⟩

/-- TBE-OP-10353. Core compact, semiregular, not Baire. -/
theorem op10353 : Curated100Frontier10353 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_baire⟩

/-- TBE-OP-10493. Locally compact, semiregular, not Baire. -/
theorem op10493 : Curated100Frontier10493 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_baire⟩

/-- TBE-OP-10535. Semiregular, $σ$-compact, not locally relatively compact. -/
theorem op10535 : Curated100Frontier10535 :=
  ⟨X, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_relative⟩

/-- TBE-OP-10543. Alexandrov, semiregular, not Baire. -/
theorem op10543 : Curated100Frontier10543 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_baire⟩

/-- TBE-OP-10629. Homogeneous, semiregular, not completely regular. -/
theorem op10629 : Curated100Frontier10629 :=
  ⟨X, inferInstance, inferInstance, inferInstance, (fun _ ↦ not_regular inferInstance)⟩

/-- TBE-OP-10700. Homogeneous, strongly connected, not CCC. -/
theorem op10700 : Curated100Frontier10700 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_ccc⟩

/-- TBE-OP-10783. Homogeneous, semiregular, not coherent. -/
theorem op10783 : Curated100Frontier10783 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10855. Homogeneous, semiregular, not regular. -/
theorem op10855 : Curated100Frontier10855 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_regular⟩

/-- TBE-OP-10921. Alexandrov, homogeneous, not extremally disconnected. -/
theorem op10921 : Curated100Frontier10921 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_extreme⟩

end

end TopologyByExample.OpenProblems.Solutions.Rectangles

end _Consolidated_021

-- Source: RigidBlocks.lean
section _Consolidated_022

/-!
# Rigid Alexandrov spaces assembled from initial segments

The spaces `RigidWellOrderForest I f c` (a disjoint family of reversed initial segments of a
well-order, with an optional fork and an optional chain) are developed in
`TopologyByExample.Spaces.RigidWellOrderForest`; this file applies that development to the
catalogue statements.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.RigidBlocks

open FrontierMined RigidWellOrderForest

variable {c : Bool}

private abbrev Small := RigidWellOrderForest ℕ true false

private abbrev Middle := RigidWellOrderForest ContinuumWellOrder true false

private theorem middle_card : #Middle = 𝔠 := card_eq_continuum ContinuumWellOrder.card_eq

private abbrev Big := SupercontinuumWellOrder

private instance : Uncountable Big := by
  rw [uncountable_iff_not_countable]
  exact fun _ ↦ (aleph0_le_continuum.trans_lt ((cantor 𝔠).trans
    SupercontinuumWellOrder.card_gt)).not_ge mk_le_aleph0

private abbrev Wide (c : Bool) := RigidWellOrderForest Big false c

private theorem size : 2 ^ 𝔠 < #(Wide c) :=
  SupercontinuumWellOrder.card_gt.trans_le card_le

private theorem weight : ¬WeightAtMostContinuum (Wide c) :=
  not_weightAtMostContinuum ((cantor 𝔠).trans SupercontinuumWellOrder.card_gt)

public section

/-- TBE-OP-7766. Alexandrov, rigid, not coherent. -/
theorem op7766 : Curated100Frontier7766 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-7785. Locally compact, rigid, not coherent. -/
theorem op7785 : Curated100Frontier7785 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-8044. $d$-space, rigid, not coherent. -/
theorem op8044 : Curated100Frontier8044 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-8060. Fixed-point property, rigid, not coherent. -/
theorem op8060 : Curated100Frontier8060 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-8714. Rigid, scattered, not coherent. -/
theorem op8714 : Curated100Frontier8714 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-8732. Rigid, not coherent, contains no copy of $\beta\mathbb{N}$. -/
theorem op8732 : Curated100Frontier8732 :=
  ⟨Small, inferInstance, inferInstance, not_coherentSpace, not_containsBetaNat⟩

/-- TBE-OP-9257. Rigid, second countable, not coherent. -/
theorem op9257 : Curated100Frontier9257 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9287. Countable tightness, rigid, not coherent. -/
theorem op9287 : Curated100Frontier9287 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9440. First countable, rigid, not coherent. -/
theorem op9440 : Curated100Frontier9440 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9534. Countable, rigid, not coherent. -/
theorem op9534 : Curated100Frontier9534 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9631. Rigid, has a σ-locally finite base, not coherent. -/
theorem op9631 : Curated100Frontier9631 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9663. Rigid, sequential, not coherent. -/
theorem op9663 : Curated100Frontier9663 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9716. Fréchet–Urysohn, rigid, not coherent. -/
theorem op9716 : Curated100Frontier9716 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-9882. Radial, rigid, not coherent. -/
theorem op9882 : Curated100Frontier9882 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10204. Cardinality at most $2^{\mathfrak{c}}$, rigid, not coherent. -/
theorem op10204 : Curated100Frontier10204 :=
  ⟨Small, inferInstance, (card_lt_continuum.trans (cantor _)).le, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10299. Cardinality less than $\mathfrak{c}$, rigid, not coherent. -/
theorem op10299 : Curated100Frontier10299 :=
  ⟨Small, inferInstance, card_lt_continuum, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10455. Hereditarily paracompact, rigid, not coherent. -/
theorem op10455 : Curated100Frontier10455 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10496. Hereditarily separable, rigid, not coherent. -/
theorem op10496 : Curated100Frontier10496 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10624. Has a countable dispersion set, rigid, not coherent. -/
theorem op10624 : Curated100Frontier10624 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10693. Hereditarily Lindelöf, rigid, not coherent. -/
theorem op10693 : Curated100Frontier10693 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10694. Rigid, weight at most $\mathfrak{c}$, not coherent. -/
theorem op10694 : Curated100Frontier10694 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10778. Core-compact, rigid, not coherent. -/
theorem op10778 : Curated100Frontier10778 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10884. P-space, rigid, not coherent. -/
theorem op10884 : Curated100Frontier10884 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10920. Alexandrov, hereditarily paracompact, not coherent. -/
theorem op10920 : Curated100Frontier10920 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10952. Cardinality less than $\mathfrak{c}$, hereditarily paracompact, not coherent. -/
theorem op10952 : Curated100Frontier10952 :=
  ⟨Small, inferInstance, card_lt_continuum, inferInstance, not_coherentSpace⟩

/-- TBE-OP-11032. Countable, hereditarily paracompact, not coherent. -/
theorem op11032 : Curated100Frontier11032 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-11034. Hereditarily paracompact, P-space, not coherent. -/
theorem op11034 : Curated100Frontier11034 :=
  ⟨Small, inferInstance, inferInstance, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10627. Rigid, not coherent, fails the $d$-space property. -/
theorem op10627 : Curated100Frontier10627 :=
  ⟨RigidWellOrderForest ℕ true true, inferInstance, inferInstance, not_coherentSpace, not_dSpace⟩

/-- TBE-OP-10695. Rigid, not coherent, not sober. -/
theorem op10695 : Curated100Frontier10695 :=
  ⟨RigidWellOrderForest ℕ true true, inferInstance,
    inferInstance, not_coherentSpace, not_soberSpace⟩

/-- TBE-OP-10696. Rigid, not coherent, not well-filtered. -/
theorem op10696 : Curated100Frontier10696 :=
  ⟨RigidWellOrderForest ℕ true true, inferInstance,
    inferInstance, not_coherentSpace, not_wellFilteredSpace⟩

/-- TBE-OP-8748. Rigid, scattered, not separable. -/
theorem op8748 : Curated100Frontier8748 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, not_separableSpace⟩

/-- TBE-OP-9499. Rigid, scattered, cardinality exceeding $2^{\mathfrak{c}}$. -/
theorem op9499 : Curated100Frontier9499 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, size.not_ge⟩

/-- TBE-OP-10032. Rigid, scattered, weight exceeding $\mathfrak{c}$. -/
theorem op10032 : Curated100Frontier10032 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10140. Rigid, scattered, not hereditarily separable. -/
theorem op10140 : Curated100Frontier10140 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, not_hereditarilySeparableSpace⟩

/-- TBE-OP-10777. Rigid, scattered, cardinality at least $\mathfrak{c}$. -/
theorem op10777 : Curated100Frontier10777 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, ((cantor _).trans size).not_gt⟩

/-- TBE-OP-10922. Alexandrov, rigid, fails limit point compactness. -/
theorem op10922 : Curated100Frontier10922 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, not_limitPointCompact⟩

/-- TBE-OP-10923. Alexandrov, rigid, not pseudocompact. -/
theorem op10923 : Curated100Frontier10923 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, not_pseudocompactSpace⟩

/-- TBE-OP-11153. Rigid, scattered, fails limit point compactness. -/
theorem op11153 : Curated100Frontier11153 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, not_limitPointCompact⟩

/-- TBE-OP-11155. Rigid, scattered, not pseudocompact. -/
theorem op11155 : Curated100Frontier11155 :=
  ⟨Wide false, inferInstance, inferInstance, inferInstance, not_pseudocompactSpace⟩

/-- TBE-OP-9597. Rigid, not hereditarily Lindelöf, not well-filtered. -/
theorem op9597 : Curated100Frontier9597 :=
  ⟨Wide true, inferInstance, inferInstance, not_hereditarilyLindelofSpace, not_wellFilteredSpace⟩

/-- TBE-OP-10135. Rigid, fails the $d$-space property, not hereditarily Lindelöf. -/
theorem op10135 : Curated100Frontier10135 :=
  ⟨Wide true, inferInstance, inferInstance, not_dSpace, not_hereditarilyLindelofSpace⟩

/-- TBE-OP-10243. Rigid, cardinality exceeding $2^{\mathfrak{c}}$, fails the $d$-space property. -/
theorem op10243 : Curated100Frontier10243 :=
  ⟨Wide true, inferInstance, inferInstance, size.not_ge, not_dSpace⟩

/-- TBE-OP-10248. Rigid, fails ccc, fails the $d$-space property. -/
theorem op10248 : Curated100Frontier10248 :=
  ⟨Wide true, inferInstance, inferInstance, not_countableChainCondition, not_dSpace⟩

/-- TBE-OP-10255. Rigid, fails the $d$-space property, not Lindelöf. -/
theorem op10255 : Curated100Frontier10255 :=
  ⟨Wide true, inferInstance, inferInstance, not_dSpace, not_lindelofSpace⟩

/-- TBE-OP-10345. Rigid, weight exceeding $\mathfrak{c}$, not well-filtered. -/
theorem op10345 : Curated100Frontier10345 :=
  ⟨Wide true, inferInstance, inferInstance, weight, not_wellFilteredSpace⟩

/-- TBE-OP-10368. Rigid, cardinality exceeding $2^{\mathfrak{c}}$, not well-filtered. -/
theorem op10368 : Curated100Frontier10368 :=
  ⟨Wide true, inferInstance, inferInstance, size.not_ge, not_wellFilteredSpace⟩

/-- TBE-OP-10378. Rigid, fails ccc, not well-filtered. -/
theorem op10378 : Curated100Frontier10378 :=
  ⟨Wide true, inferInstance, inferInstance, not_countableChainCondition, not_wellFilteredSpace⟩

/-- TBE-OP-10392. Rigid, not Lindelöf, not well-filtered. -/
theorem op10392 : Curated100Frontier10392 :=
  ⟨Wide true, inferInstance, inferInstance, not_lindelofSpace, not_wellFilteredSpace⟩

/-- TBE-OP-10692. Rigid, cardinality exceeding $2^{\mathfrak{c}}$, not sober. -/
theorem op10692 : Curated100Frontier10692 :=
  ⟨Wide true, inferInstance, inferInstance, size.not_ge, not_soberSpace⟩

/-- TBE-OP-10701. Rigid, fails ccc, not sober. -/
theorem op10701 : Curated100Frontier10701 :=
  ⟨Wide true, inferInstance, inferInstance, not_countableChainCondition, not_soberSpace⟩

/-- TBE-OP-10711. Rigid, fails the $d$-space property, weight exceeding $\mathfrak{c}$. -/
theorem op10711 : Curated100Frontier10711 :=
  ⟨Wide true, inferInstance, inferInstance, not_dSpace, weight⟩

/-- TBE-OP-10372. Rigid, not coherent, without a countable dispersion set. -/
theorem op10372 : Curated100Frontier10372 :=
  ⟨Middle, inferInstance, inferInstance, not_coherentSpace, not_hasCountableDispersionSet⟩

/-- TBE-OP-10427. Cardinality equal to $\mathfrak{c}$, rigid, not coherent. -/
theorem op10427 : Curated100Frontier10427 :=
  ⟨Middle, inferInstance, middle_card, inferInstance, not_coherentSpace⟩

/-- TBE-OP-10919. Alexandrov, cardinality equal to $\mathfrak{c}$, rigid. -/
theorem op10919 : Curated100Frontier10919 :=
  ⟨Middle, inferInstance, inferInstance, middle_card, inferInstance⟩

/-- TBE-OP-10948. Cardinality equal to $\mathfrak{c}$, P-space, rigid. -/
theorem op10948 : Curated100Frontier10948 :=
  ⟨Middle, inferInstance, middle_card, inferInstance, inferInstance⟩

/-- TBE-OP-10949. Cardinality equal to $\mathfrak{c}$, rigid, scattered. -/
theorem op10949 : Curated100Frontier10949 :=
  ⟨Middle, inferInstance, middle_card, inferInstance, inferInstance⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidBlocks

end _Consolidated_022

-- Source: RudinPContinuumPointsCh.lean
section _Consolidated_023

/-!
# Rudin: under CH, any two `P_𝔠`-points of `ℕ*` are autohomeomorphic

Under CH the `P_𝔠`-points of `ℕ*` are its P-points, and W. Rudin proved that any two P-points of
`ℕ*` are related by an autohomeomorphism. The main library proves this
(`StoneCechRemainder.exists_homeomorph_of_pContinuumPoint_of_ch`), which gives the statement of
TBE-OP-2557 in any model of CH (certified by `TopologyByExample.Forcing.chIndependentOfZFC`).

The same theorem refutes the statement of TBE-OP-3000 under CH (`not_op3000_of_ch`); that problem
is not credited here.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.RudinPContinuumPointsCh

/-- TBE-OP-2557: under CH, any two `P_𝔠`-points of `ℕ*` are related by an autohomeomorphism. -/
theorem op2557 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Opit1SetTheoretic.HartVanMillMaNotChPcPointsAutohomeo := fun _ _ hp hq ↦
  StoneCechRemainder.exists_homeomorph_of_pContinuumPoint_of_ch hCH hp hq

/-- Under CH the statement of TBE-OP-3000 fails: no two `P_𝔠`-points of `ℕ*` are of different
types. -/
theorem not_op3000_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ EncyclopediaAndHandbook.MaImpliesTwoNonAutohomeoPcPointsOmegaStar := by
  rintro ⟨p, q, hp, hq, h⟩
  obtain ⟨e, he⟩ := StoneCechRemainder.exists_homeomorph_of_pContinuumPoint_of_ch hCH hp hq
  exact h e he

end TopologyByExample.OpenProblems.Solutions.RudinPContinuumPointsCh

end
end _Consolidated_023

-- Source: SequentiallyDiscretePSpace.lean
section _Consolidated_024

/-!
# Sequentially discrete radial and linearly ordered spaces

A sequentially discrete space that is radial or linearly ordered is a P-space. In the linearly
ordered case it is therefore zero-dimensional, totally separated and totally disconnected. This
answers the following questions of the catalogue negatively, with no set-theoretic hypothesis.

* Not a P-space: TBE-OP-7950 (radial), 8168 (linearly ordered).
* Linearly ordered spaces: TBE-OP-8444 (not zero-dimensional), 8469 (not totally separated),
  8231 (not totally disconnected).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace

open FrontierMined

/-! ### P-spaces -/

/-- TBE-OP-7950. A radial sequentially discrete space is a P-space. -/
theorem disproved7950 : ¬ Curated100Frontier7950 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.pSpace_of_radialSpace

/-- TBE-OP-8168. A sequentially discrete linearly ordered space is a P-space. -/
theorem disproved8168 : ¬ Curated100Frontier8168 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h SequentiallyDiscreteSpace.pSpace_of_orderTopology

/-! ### Disconnectedness of linearly ordered spaces -/

/-- TBE-OP-8444. A sequentially discrete linearly ordered space is zero-dimensional. -/
theorem disproved8444 : ¬ Curated100Frontier8444 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h SequentiallyDiscreteSpace.zeroDimensionalSpace_of_orderTopology

/-- TBE-OP-8469. A sequentially discrete linearly ordered space is totally separated. -/
theorem disproved8469 : ¬ Curated100Frontier8469 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology

/-- TBE-OP-8231. A sequentially discrete linearly ordered space is totally disconnected. -/
theorem disproved8231 : ¬ Curated100Frontier8231 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  have := SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology (X := X)
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.SequentiallyDiscretePSpace

end
end _Consolidated_024

-- Source: TbeOp0218.lean
section _Consolidated_025

/-!
# A monotonically normal space which is not acyclically monotonically normal

Roscoe asked whether every monotonically normal space is acyclically monotonically normal
(TBE-OP-0218; van Mill and Reed, *Open Problems in Topology* (1990), Ch. 14, Problem 5). The
answer is negative: Rudin's cyclic monotonically normal space `TopologyByExample.RudinTree`
(M. E. Rudin, *A cyclic monotonically normal space which is not `K₀`*, Proc. Amer. Math. Soc.
119 (1993), 303-307) is monotonically normal and every monotone neighbourhood operator on it has
a cycle of three points. The space and both facts are in `TopologyByExample.Spaces.RudinTree`;
this file applies them to the catalogue statement. No novelty is claimed.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0218

/-- **TBE-OP-0218** (Roscoe's acyclic monotone normality problem) has a negative answer: Rudin's
space is monotonically normal and not acyclically monotonically normal. -/
theorem not_roscoeAcyclicMonotoneNormality :
    ¬ GeneralAndOrdered.RoscoeAcyclicMonotoneNormality := fun h =>
  RudinTree.not_acyclicallyMonotonicallyNormal
    (h RudinTree (isMonotonicallyNormal_iff_monotonicallyNormalSpace.2 inferInstance))

end TopologyByExample.OpenProblems.Solutions.TbeOp0218

end
end _Consolidated_025
