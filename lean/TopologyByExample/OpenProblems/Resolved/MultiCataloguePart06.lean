/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster
-/
module

import Mathlib.Order.CompleteLatticeIntervals
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.Order.Sum.Order
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Topology.TietzeExtension
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.CWStar
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Spaces.IrrationalSlope
import TopologyByExample.Spaces.MADPsiSpace
import TopologyByExample.Spaces.MillerCorkscrewAttachments
import TopologyByExample.Spaces.NonseparableRigidCW
import TopologyByExample.Spaces.OrderedRigidity
import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Spaces.RigidTreeExamples
import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.SigmaProduct.LargeIndex
public import TopologyByExample.Theorems.AnticompactCoherent
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.FullParacompact
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.MetricSigmaBasis
import TopologyByExample.Theorems.OmegaBounded
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RigidEnvelopeProperties
import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.SmallClasses
import all TopologyByExample.Spaces.RigidCW
import Mathlib.Topology.Baire.BaireMeasurable
import TopologyByExample.Spaces.RigidCWComponent
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Theorems.CWSubmetrizable

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart06`

Consolidated from 11 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: RigidDispersion.lean
section _Consolidated_001

/-!
# Rigid trees and their one-point extensions

The tree is rigid because its vertices have distinct least cardinalities of
accumulating sets. Attaching a point adherent to every nonempty open set
produces a connected space. Removing that point recovers the original tree,
so it is a dispersion point. The choice of neighbourhoods at this point
controls whether compact subsets are closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.RigidDispersion

open Spaces FrontierMined

public section

/-! ## The extension by dense open sets -/

/-- TBE-OP-6948 — rigid, sequentially discrete, not Hausdorff. -/
theorem op6948 : Curated100Frontier6948 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.not_t2Space_extension true⟩

/-- TBE-OP-6953 — rigid, sequentially discrete, not Urysohn. -/
theorem op6953 : Curated100Frontier6953 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-6964 — rigid, sequentially discrete, not functionally Hausdorff. -/
theorem op6964 : Curated100Frontier6964 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7111 — biconnected, rigid, not countable. -/
theorem op7111 : Curated100Frontier7111 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notCountable⟩

/-- TBE-OP-7119 — has a dispersion point, rigid, not countable. -/
theorem op7119 : Curated100Frontier7119 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notCountable⟩

/-- TBE-OP-7140 — rigid, T₁, not functionally Hausdorff. -/
theorem op7140 : Curated100Frontier7140 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7152 — rigid, T₁, not Urysohn. -/
theorem op7152 : Curated100Frontier7152 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7248 — has a dispersion point, sequentially discrete, not countable chain
condition. -/
theorem op7248 : Curated100Frontier7248 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-7254 — has a dispersion point, sequentially discrete, not Lindelöf. -/
theorem op7254 : Curated100Frontier7254 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_lindelofSpace⟩

/-- TBE-OP-7255 — has a dispersion point, sequentially discrete, not second category. -/
theorem op7255 : Curated100Frontier7255 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, not_not_intro
    (RigidTree.isMeagre_univ_extension true)⟩

/-- TBE-OP-7257 — has a dispersion point, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. -/
theorem op7257 : Curated100Frontier7257 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.two_pow_continuum_lt_mk_extension true).not_ge⟩

/-- TBE-OP-7271 — rigid, sequentially discrete, not submetrizable. -/
theorem op7271 : Curated100Frontier7271 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7272 — rigid, sequentially discrete, not totally separated. -/
theorem op7272 : Curated100Frontier7272 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7277 — rigid, T₁, not Hausdorff. -/
theorem op7277 : Curated100Frontier7277 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.not_t2Space_extension true⟩

/-- TBE-OP-7294 — rigid, unique sequential limits, not functionally Hausdorff. -/
theorem op7294 : Curated100Frontier7294 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7300 — rigid, totally path disconnected, not Hausdorff. -/
theorem op7300 : Curated100Frontier7300 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.not_t2Space_extension true⟩

/-- TBE-OP-7301 — rigid, totally path disconnected, not functionally Hausdorff. -/
theorem op7301 : Curated100Frontier7301 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7317 — fixed-point property, rigid, not Lindelöf. -/
theorem op7317 : Curated100Frontier7317 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_lindelofSpace⟩

/-- TBE-OP-7396 — has a dispersion point, rigid, not countable tightness. -/
theorem op7396 : Curated100Frontier7396 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notCountablyTight Dispersion.closed_countable (RigidTree.crowded_extension
    true)⟩

/-- TBE-OP-7414 — has a dispersion point, rigid, not hereditarily Lindelöf. -/
theorem op7414 : Curated100Frontier7414 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_hereditarilyLindelofSpace⟩

/-- TBE-OP-7419 — has a dispersion point, rigid, not Lindelöf. -/
theorem op7419 : Curated100Frontier7419 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_lindelofSpace⟩

/-- TBE-OP-7433 — rigid, totally path disconnected, not Urysohn. -/
theorem op7433 : Curated100Frontier7433 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7437 — rigid, unique sequential limits, not Urysohn. -/
theorem op7437 : Curated100Frontier7437 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7459 — fixed-point property, rigid, not countable tightness. -/
theorem op7459 : Curated100Frontier7459 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notCountablyTight Dispersion.closed_countable (RigidTree.crowded_extension
    true)⟩

/-- TBE-OP-7464 — fixed-point property, rigid, not countable chain condition. -/
theorem op7464 : Curated100Frontier7464 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-7469 — fixed-point property, rigid, not weight at most $\mathfrak{c}$. -/
theorem op7469 : Curated100Frontier7469 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notWeight
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)
    RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-7489 — has a dispersion point, sequentially discrete, not hereditarily
Lindelöf. -/
theorem op7489 : Curated100Frontier7489 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_hereditarilyLindelofSpace⟩

/-- TBE-OP-7495 — rigid, sequentially discrete, not totally disconnected. -/
theorem op7495 : Curated100Frontier7495 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.not_totallyDisconnectedSpace_extension true)⟩

/-- TBE-OP-7498 — KC square, rigid, not Urysohn. -/
theorem op7498 : Curated100Frontier7498 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7499 — has a dispersion point, rigid, not countable chain condition. -/
theorem op7499 : Curated100Frontier7499 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-7516 — biconnected, rigid, not hereditarily Lindelöf. -/
theorem op7516 : Curated100Frontier7516 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_hereditarilyLindelofSpace⟩

/-- TBE-OP-7525 — KC square, rigid, not functionally Hausdorff. -/
theorem op7525 : Curated100Frontier7525 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7530 — KC, rigid, not Urysohn. -/
theorem op7530 : Curated100Frontier7530 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7537 — has a dispersion point, rigid, not separable. -/
theorem op7537 : Curated100Frontier7537 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notSeparable Dispersion.closed_countable⟩

/-- TBE-OP-7547 — has a dispersion point, rigid, not hereditarily separable. -/
theorem op7547 : Curated100Frontier7547 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notHereditarilySeparable Dispersion.closed_countable⟩

/-- TBE-OP-7562 — KC, rigid, not functionally Hausdorff. -/
theorem op7562 : Curated100Frontier7562 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7565 — rigid, unique sequential limits, not Hausdorff. -/
theorem op7565 : Curated100Frontier7565 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.not_t2Space_extension true⟩

/-- TBE-OP-7622 — has a dispersion point, sequentially discrete, not Baire. -/
theorem op7622 : Curated100Frontier7622 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notBaire
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-7625 — has a dispersion point, sequentially discrete, not weight at most
$\mathfrak{c}$. -/
theorem op7625 : Curated100Frontier7625 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notWeight
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)
    RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-7630 — KC square, rigid, not Hausdorff. -/
theorem op7630 : Curated100Frontier7630 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.not_t2Space_extension true⟩

/-- TBE-OP-7658 — KC, rigid, not Hausdorff. -/
theorem op7658 : Curated100Frontier7658 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.not_t2Space_extension true⟩

/-- TBE-OP-7666 — biconnected, rigid, not hereditarily separable. -/
theorem op7666 : Curated100Frontier7666 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notHereditarilySeparable Dispersion.closed_countable⟩

/-- TBE-OP-7724 — has a dispersion point, rigid, not σ-compact. -/
theorem op7724 : Curated100Frontier7724 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notSigmaCompact Dispersion.closed_countable⟩

/-- TBE-OP-7809 — fixed-point property, rigid, not cardinality at most
$2^{\mathfrak{c}}$. -/
theorem op7809 : Curated100Frontier7809 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.two_pow_continuum_lt_mk_extension true).not_ge⟩

/-- TBE-OP-7836 — has a dispersion point, rigid, not cardinality at most
$2^{\mathfrak{c}}$. -/
theorem op7836 : Curated100Frontier7836 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.two_pow_continuum_lt_mk_extension true).not_ge⟩

/-- TBE-OP-7849 — biconnected, rigid, not σ-compact. -/
theorem op7849 : Curated100Frontier7849 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notSigmaCompact Dispersion.closed_countable⟩

/-- TBE-OP-7963 — biconnected, rigid, not cardinality less than $\mathfrak{c}$. -/
theorem op7963 : Curated100Frontier7963 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, ((Cardinal.cantor _).trans
    (RigidTree.two_pow_continuum_lt_mk_extension true)).le.not_gt⟩

/-- TBE-OP-8003 — anticompact, has a dispersion point, not countable chain condition. -/
theorem op8003 : Curated100Frontier8003 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-8008 — has a dispersion point, rigid, not cardinality less than
$\mathfrak{c}$. -/
theorem op8008 : Curated100Frontier8008 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, ((Cardinal.cantor _).trans
    (RigidTree.two_pow_continuum_lt_mk_extension true)).le.not_gt⟩

/-- TBE-OP-8029 — has a dispersion point, rigid, not weight at most $\mathfrak{c}$. -/
theorem op8029 : Curated100Frontier8029 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notWeight
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)
    RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-8051 — biconnected, rigid, not countable tightness. -/
theorem op8051 : Curated100Frontier8051 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notCountablyTight Dispersion.closed_countable (RigidTree.crowded_extension
    true)⟩

/-- TBE-OP-8052 — biconnected, rigid, not Lindelöf. -/
theorem op8052 : Curated100Frontier8052 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_lindelofSpace⟩

/-- TBE-OP-8224 — anticompact, has a dispersion point, not second category. -/
theorem op8224 : Curated100Frontier8224 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, not_not_intro
    (RigidTree.isMeagre_univ_extension true)⟩

/-- TBE-OP-8239 — biconnected, rigid, not separable. -/
theorem op8239 : Curated100Frontier8239 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notSeparable Dispersion.closed_countable⟩

/-- TBE-OP-8404 — biconnected, rigid, not countable chain condition. -/
theorem op8404 : Curated100Frontier8404 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-8616 — biconnected, rigid, not weight at most $\mathfrak{c}$. -/
theorem op8616 : Curated100Frontier8616 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notWeight
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)
    RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-8617 — biconnected, rigid, not cardinality at most $2^{\mathfrak{c}}$. -/
theorem op8617 : Curated100Frontier8617 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.two_pow_continuum_lt_mk_extension true).not_ge⟩

/-- TBE-OP-8658 — rigid, not countable chain condition, not paracompact. -/
theorem op8658 : Curated100Frontier8658 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notCCC (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), RigidTree.DenseExtension.not_paracompactSpace⟩

/-- TBE-OP-8783 — anticompact, has a dispersion point, not Baire. -/
theorem op8783 : Curated100Frontier8783 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notBaire
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-8849 — rigid, not countable chain condition, not hereditarily paracompact. -/
theorem op8849 : Curated100Frontier8849 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notCCC (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true),
    RigidTree.DenseExtension.not_hereditarilyParacompactSpace⟩

/-- TBE-OP-9110 — has a dispersion point, not countable chain condition, not has a
nontrivial convergent sequence. -/
theorem op9110 : Curated100Frontier9110 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notCCC (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), CountableClosed.noSequence
    Dispersion.closed_countable⟩

/-- TBE-OP-9334 — has a dispersion point, not has a nontrivial convergent sequence, not
second category. -/
theorem op9334 : Curated100Frontier9334 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, CountableClosed.noSequence
    Dispersion.closed_countable, not_not_intro (RigidTree.isMeagre_univ_extension true)⟩

/-- TBE-OP-9435 — has a dispersion point, not Baire, not has a nontrivial convergent
sequence. -/
theorem op9435 : Curated100Frontier9435 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notBaire (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), CountableClosed.noSequence
    Dispersion.closed_countable⟩

/-- TBE-OP-9463 — anticompact, biconnected, not countable chain condition. -/
theorem op9463 : Curated100Frontier9463 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-9467 — biconnected, sequentially discrete, not countable chain condition. -/
theorem op9467 : Curated100Frontier9467 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-9498 — fixed-point property, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. -/
theorem op9498 : Curated100Frontier9498 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.two_pow_continuum_lt_mk_extension true).not_ge⟩

/-- TBE-OP-9537 — fixed-point property, sequentially discrete, not countable chain
condition. -/
theorem op9537 : Curated100Frontier9537 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-9690 — fixed-point property, sequentially discrete, not hereditarily
Lindelöf. -/
theorem op9690 : Curated100Frontier9690 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_hereditarilyLindelofSpace⟩

/-- TBE-OP-9764 — rigid, not countable chain condition, not normal. -/
theorem op9764 : Curated100Frontier9764 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notCCC (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), RigidTree.not_normalSpace_extension true⟩

/-- TBE-OP-9836 — biconnected, not countable chain condition, not has a nontrivial
convergent sequence. -/
theorem op9836 : Curated100Frontier9836 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notCCC (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), CountableClosed.noSequence
    Dispersion.closed_countable⟩

/-- TBE-OP-9852 — fixed-point property, sequentially discrete, not weight at most
$\mathfrak{c}$. -/
theorem op9852 : Curated100Frontier9852 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notWeight
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)
    RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-9977 — fixed-point property, sequentially discrete, not Lindelöf. -/
theorem op9977 : Curated100Frontier9977 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_lindelofSpace⟩

/-- TBE-OP-10400 — biconnected, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. -/
theorem op10400 : Curated100Frontier10400 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.two_pow_continuum_lt_mk_extension true).not_ge⟩

/-- TBE-OP-10499 — rigid, not completely normal, not countable chain condition. -/
theorem op10499 : Curated100Frontier10499 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_normalSpace_extension true inferInstance, Apex.notCCC (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-10559 — biconnected, sequentially discrete, not weight at most
$\mathfrak{c}$. -/
theorem op10559 : Curated100Frontier10559 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notWeight
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)
    RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-10589 — fixed-point property, not Lindelöf, not second category. -/
theorem op10589 : Curated100Frontier10589 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_lindelofSpace, not_not_intro (RigidTree.isMeagre_univ_extension
    true)⟩

/-- TBE-OP-10616 — fixed-point property, not Baire, not σ-compact. -/
theorem op10616 : Curated100Frontier10616 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notBaire (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), CountableClosed.notSigmaCompact
    Dispersion.closed_countable⟩

/-- TBE-OP-10876 — fixed-point property, not Baire, not Lindelöf. -/
theorem op10876 : Curated100Frontier10876 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notBaire (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), RigidTree.DenseExtension.not_lindelofSpace⟩

/-! ## The cofinite extension -/

/-- TBE-OP-7408 — rigid, totally path disconnected, not KC. -/
theorem op7408 : Curated100Frontier7408 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, Dispersion.not_kc_false
    (X := RigidTree.Tree)⟩

/-- TBE-OP-7416 — rigid, totally path disconnected, not KC square. -/
theorem op7416 : Curated100Frontier7416 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    Dispersion.not_kc_false (X := RigidTree.Tree) kcSpace_of_kcSquare⟩

/-- TBE-OP-7549 — rigid, T₁, not KC square. -/
theorem op7549 : Curated100Frontier7549 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    Dispersion.not_kc_false (X := RigidTree.Tree) kcSpace_of_kcSquare⟩

/-- TBE-OP-7695 — rigid, unique sequential limits, not KC. -/
theorem op7695 : Curated100Frontier7695 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, Dispersion.not_kc_false
    (X := RigidTree.Tree)⟩

/-- TBE-OP-7706 — rigid, unique sequential limits, not KC square. -/
theorem op7706 : Curated100Frontier7706 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    Dispersion.not_kc_false (X := RigidTree.Tree) kcSpace_of_kcSquare⟩

/-- TBE-OP-7869 — rigid, T₁, not KC. -/
theorem op7869 : Curated100Frontier7869 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, Dispersion.not_kc_false
    (X := RigidTree.Tree)⟩

/-- TBE-OP-9935 — has a dispersion point, unique sequential limits, not KC. -/
theorem op9935 : Curated100Frontier9935 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, Dispersion.not_kc_false
    (X := RigidTree.Tree)⟩

/-! ## Two roots -/

/-- TBE-OP-6878 — rigid, totally disconnected, not Urysohn. -/
theorem op6878 : Curated100Frontier6878 :=
  ⟨SecondRoot.X, inferInstance, inferInstance, inferInstance, fun _ ↦ SecondRoot.not_t2Space
    inferInstance⟩

/-- TBE-OP-6881 — rigid, totally disconnected, not functionally Hausdorff. -/
theorem op6881 : Curated100Frontier6881 :=
  ⟨SecondRoot.X, inferInstance, inferInstance, inferInstance, fun _ ↦ SecondRoot.not_t2Space
    inferInstance⟩

/-- TBE-OP-6938 — rigid, totally disconnected, not KC. -/
theorem op6938 : Curated100Frontier6938 :=
  ⟨SecondRoot.X, inferInstance, inferInstance, inferInstance, SecondRoot.notKC⟩

/-- TBE-OP-6939 — rigid, totally disconnected, not KC square. -/
theorem op6939 : Curated100Frontier6939 :=
  ⟨SecondRoot.X, inferInstance, inferInstance, inferInstance, fun _ ↦ SecondRoot.notKC
    kcSpace_of_kcSquare⟩

/-- TBE-OP-6943 — rigid, totally disconnected, not Hausdorff. -/
theorem op6943 : Curated100Frontier6943 :=
  ⟨SecondRoot.X, inferInstance, inferInstance, inferInstance, SecondRoot.not_t2Space⟩

/-- TBE-OP-7057 — rigid, totally disconnected, not totally separated. -/
theorem op7057 : Curated100Frontier7057 :=
  ⟨SecondRoot.X, inferInstance, inferInstance, inferInstance, fun _ ↦ SecondRoot.not_t2Space
    inferInstance⟩

/-! ## The original tree -/

/-- TBE-OP-8850 — P-space, rigid, not first countable. -/
theorem op8850 : Curated100Frontier8850 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance,
    CountableClosed.notFirstCountable (Branch.closed_countable _) RigidTree.crowded⟩

/-- TBE-OP-9623 — P-space, rigid, not sequential. -/
theorem op9623 : Curated100Frontier9623 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, CountableClosed.notSequential
    (Branch.closed_countable _) RigidTree.crowded⟩

/-- TBE-OP-9732 — P-space, rigid, not Fréchet–Urysohn. -/
theorem op9732 : Curated100Frontier9732 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, CountableClosed.notFrechet
    (Branch.closed_countable _) RigidTree.crowded⟩

/-- TBE-OP-9768 — P-space, rigid, not countable tightness. -/
theorem op9768 : Curated100Frontier9768 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance,
    CountableClosed.notCountablyTight (Branch.closed_countable _) RigidTree.crowded⟩

/-- TBE-OP-10142 — P-space, rigid, not locally compact. -/
theorem op10142 : Curated100Frontier10142 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, fun _ ↦
    CountableClosed.notWeaklyLocallyCompact (Branch.closed_countable _) RigidTree.crowded
    inferInstance⟩

/-- TBE-OP-10393 — P-space, rigid, not locally path connected. -/
theorem op10393 : Curated100Frontier10393 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, Apex.notLocPathConnected id
    IsOpenEmbedding.id RigidTree.crowded⟩

/-- TBE-OP-10445 — P-space, rigid, not weakly locally compact. -/
theorem op10445 : Curated100Frontier10445 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance,
    CountableClosed.notWeaklyLocallyCompact (Branch.closed_countable _) RigidTree.crowded⟩

/-- TBE-OP-10460 — P-space, rigid, not core-compact. -/
theorem op10460 : Curated100Frontier10460 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, CountableClosed.notCoreCompact
    (Branch.closed_countable _) RigidTree.crowded⟩

/-- TBE-OP-10473 — P-space, rigid, not locally connected. -/
theorem op10473 : Curated100Frontier10473 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, Apex.notLocallyConnected id
    IsOpenEmbedding.id RigidTree.crowded⟩

/-- TBE-OP-11013 — P-space, rigid, not pseudocompact. -/
theorem op11013 : Curated100Frontier11013 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, BranchCard.not_pseudocompact⟩

/-- TBE-OP-11065 — P-space, rigid, not limit point compact. -/
theorem op11065 : Curated100Frontier11065 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance,
    CountableClosed.notLimitPointCompact (Branch.closed_countable _)⟩

/-! ## Keeping the dense open sets -/

/-- TBE-OP-7104 — rigid, sequentially discrete, not sober. -/
theorem op7104 : Curated100Frontier7104 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-7671 — rigid, totally path disconnected, not sober. -/
theorem op7671 : Curated100Frontier7671 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-7692 — rigid, unique sequential limits, not sober. -/
theorem op7692 : Curated100Frontier7692 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-7759 — KC square, rigid, not sober. -/
theorem op7759 : Curated100Frontier7759 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-7788 — KC, rigid, not sober. -/
theorem op7788 : Curated100Frontier7788 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-8098 — anticompact, rigid, not sober. -/
theorem op8098 : Curated100Frontier8098 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-8248 — rigid, T₁, not sober. -/
theorem op8248 : Curated100Frontier8248 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-8289 — rigid, not first countable, not sober. -/
theorem op8289 : Curated100Frontier8289 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, CountableClosed.notFirstCountable DenseTree.closed
    DenseTree.crowded, OpenDense.notSober⟩

/-- TBE-OP-8335 — rigid, not Fréchet–Urysohn, not sober. -/
theorem op8335 : Curated100Frontier8335 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, CountableClosed.notFrechet DenseTree.closed
    DenseTree.crowded, OpenDense.notSober⟩

/-- TBE-OP-8391 — rigid, not sequential, not sober. -/
theorem op8391 : Curated100Frontier8391 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, CountableClosed.notSequential DenseTree.closed
    DenseTree.crowded, OpenDense.notSober⟩

/-- TBE-OP-9263 — rigid, not hereditarily Lindelöf, not sober. -/
theorem op9263 : Curated100Frontier9263 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, fun _ ↦ DenseTree.not_lindelofSpace inferInstance,
    OpenDense.notSober⟩

/-- TBE-OP-9449 — rigid, not countable tightness, not sober. -/
theorem op9449 : Curated100Frontier9449 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, CountableClosed.notCountablyTight DenseTree.closed
    DenseTree.crowded, OpenDense.notSober⟩

/-- TBE-OP-9867 — hyperconnected, sequentially discrete, not weight at most
$\mathfrak{c}$. -/
theorem op9867 : Curated100Frontier9867 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, DenseTree.not_weightAtMostContinuum⟩

/-- TBE-OP-9895 — rigid, not has a nontrivial convergent sequence, not sober. -/
theorem op9895 : Curated100Frontier9895 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, CountableClosed.noSequence DenseTree.closed,
    OpenDense.notSober⟩

/-- TBE-OP-10101 — hyperconnected, totally path disconnected, not weight at most
$\mathfrak{c}$. -/
theorem op10101 : Curated100Frontier10101 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, DenseTree.not_weightAtMostContinuum⟩

/-- TBE-OP-10229 — rigid, not sober, not weight at most $\mathfrak{c}$. -/
theorem op10229 : Curated100Frontier10229 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, OpenDense.notSober,
    DenseTree.not_weightAtMostContinuum⟩

/-- TBE-OP-10716 — rigid, not Lindelöf, not sober. -/
theorem op10716 : Curated100Frontier10716 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, DenseTree.not_lindelofSpace, OpenDense.notSober⟩

/-! ## Three roots -/

/-- TBE-OP-7011 — rigid, totally disconnected, not coherent. -/
theorem op7011 : Curated100Frontier7011 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, inferInstance, ThirdRoot.notCoherent⟩

/-- TBE-OP-7209 — rigid, totally disconnected, not unique sequential limits. -/
theorem op7209 : Curated100Frontier7209 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, inferInstance, ThirdRoot.notUS⟩

/-- TBE-OP-7358 — rigid, totally path disconnected, not coherent. -/
theorem op7358 : Curated100Frontier7358 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, inferInstance, ThirdRoot.notCoherent⟩

/-- TBE-OP-7660 — rigid, T₁, not coherent. -/
theorem op7660 : Curated100Frontier7660 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, inferInstance, ThirdRoot.notCoherent⟩

/-- TBE-OP-7933 — rigid, totally path disconnected, not unique sequential limits. -/
theorem op7933 : Curated100Frontier7933 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, inferInstance, ThirdRoot.notUS⟩

/-- TBE-OP-8536 — rigid, not coherent, not countable. -/
theorem op8536 : Curated100Frontier8536 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, CountableClosed.notCountable⟩

/-- TBE-OP-8577 — rigid, T₁, not unique sequential limits. -/
theorem op8577 : Curated100Frontier8577 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, inferInstance, ThirdRoot.notUS⟩

/-- TBE-OP-8890 — rigid, not coherent, not first countable. -/
theorem op8890 : Curated100Frontier8890 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent,
    ThirdRoot.not_firstCountableTopology⟩

/-- TBE-OP-8983 — rigid, not coherent, not second category. -/
theorem op8983 : Curated100Frontier8983 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, not_not_intro (Apex.meagre
    ThirdRoot.oldTree ThirdRoot.emb ThirdRoot.dense)⟩

/-- TBE-OP-9258 — rigid, not coherent, not Lindelöf. -/
theorem op9258 : Curated100Frontier9258 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, ThirdRoot.notLindelof⟩

/-- TBE-OP-9444 — rigid, not coherent, not hereditarily separable. -/
theorem op9444 : Curated100Frontier9444 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, fun h ↦
    ThirdRoot.not_separableSpace ((Homeomorph.separableSpace_iff (Homeomorph.Set.univ _)).mp (h.out
    univ))⟩

/-- TBE-OP-9502 — rigid, not coherent, not countable chain condition. -/
theorem op9502 : Curated100Frontier9502 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, Apex.notCCC ThirdRoot.oldTree
    ThirdRoot.emb⟩

/-- TBE-OP-9664 — rigid, not coherent, not separable. -/
theorem op9664 : Curated100Frontier9664 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, ThirdRoot.not_separableSpace⟩

/-- TBE-OP-10126 — rigid, not coherent, not core-compact. -/
theorem op10126 : Curated100Frontier10126 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, ThirdRoot.notCoreCompact⟩

/-- TBE-OP-10127 — rigid, not coherent, not hereditarily Lindelöf. -/
theorem op10127 : Curated100Frontier10127 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, fun _ ↦ ThirdRoot.notLindelof
    inferInstance⟩

/-- TBE-OP-10370 — rigid, not coherent, not weight at most $\mathfrak{c}$. -/
theorem op10370 : Curated100Frontier10370 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, Apex.notWeight
    ThirdRoot.oldTree ThirdRoot.emb RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-10879 — rigid, not Baire, not coherent. -/
theorem op10879 : Curated100Frontier10879 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, Apex.notBaire ThirdRoot.oldTree ThirdRoot.emb,
    ThirdRoot.notCoherent⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidDispersion

end _Consolidated_001

-- Source: RigidDouble.lean
section _Consolidated_002

/-!
# A rigid sequentially discrete space with two compact sheets

Split a free ultrafilter in the compactification of the naturals and
embed the resulting space in its rigid envelope. The sheets stay compact
and their intersection stays noncompact. The envelope also contains an
open tree, which supplies the local and cardinal obstructions below.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/


open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.RigidDouble

open FrontierMined Spaces.RigidEnvelope Spaces.RigidEnvelope.Space

private abbrev D := DoubleUltrafilter.Space
private abbrev Y := Space D

local instance : Fact (#D ≤ 2 ^ 𝔠) := by
  let f : Ultrafilter ℕ × Bool → D := fun p ↦ WithOrigins.mk p.1 p.2
  have hs : Function.Surjective f := by
    intro x
    obtain ⟨u, i, he⟩ := WithOrigins.exists_mk x
    exact ⟨(u, i), he⟩
  constructor
  refine (mk_le_of_surjective hs).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0, mk_bool]
  have h := aleph0_le_continuum.trans (cantor 𝔠).le
  exact (Cardinal.mul_eq_left h ((by simp : (2 : Cardinal) ≤ ℵ₀).trans h) (by simp)).le

local instance : SequentiallyDiscreteSpace D := DoubleUltrafilter.sequentiallyDiscreteSpace

local instance : UniqueSequentialLimitsSpace Y :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

local instance : ContainsBetaNat Y := by
  obtain ⟨f, hf⟩ := DoubleUltrafilter.containsBetaNat.out
  exact ⟨base ∘ f, baseEmbedding.isEmbedding.comp hf⟩

private theorem bad : ¬CoherentSpace Y :=
  notCoherent DoubleUltrafilter.not_coherentSpace

private theorem notKC : ¬KCSpace Y := fun _ ↦ bad coherentSpace_of_kcSpace

private theorem notSquare : ¬KCSquare Y := fun _ ↦ notKC kcSpace_of_kcSquare

private theorem notAnti : ¬AnticompactSpace Y :=
  fun _ ↦ notSquare kcSquare_of_t1Space_of_anticompactSpace

private theorem notHaus : ¬T2Space Y := fun _ ↦ notSquare kcSquare_of_t2Space

local instance : Nonempty Spaces.RigidEnvelope.Tree := ⟨Spaces.Branch.pt k []⟩

/-- TBE-OP-6945 — rigid, sequentially discrete, not KC square. -/
public theorem op6945 : Curated100Frontier6945 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notSquare⟩

/-- TBE-OP-7022 — rigid, sequentially discrete, not KC. -/
public theorem op7022 : Curated100Frontier7022 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notKC⟩

/-- TBE-OP-7096 — rigid, sequentially discrete, not coherent. -/
public theorem op7096 : Curated100Frontier7096 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-7320 — contains a copy of $\beta\mathbb{N}$, rigid, sequentially discrete. -/
public theorem op7320 : Curated100Frontier7320 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-7381 — rigid, sequentially discrete, not anticompact. -/
public theorem op7381 : Curated100Frontier7381 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notAnti⟩

/-- TBE-OP-7480 — rigid, unique sequential limits, not coherent. -/
public theorem op7480 : Curated100Frontier7480 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-7709 — contains a copy of $\beta\mathbb{N}$, rigid, not locally relatively compact.
-/
public theorem op7709 : Curated100Frontier7709 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notRelative⟩

/-- TBE-OP-7857 — rigid, not coherent, not strongly connected. -/
public theorem op7857 : Curated100Frontier7857 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notConnected (Z := D) inferInstance⟩

/-- TBE-OP-7860 — contains a copy of $\beta\mathbb{N}$, rigid, not pseudocompact. -/
public theorem op7860 : Curated100Frontier7860 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notPseudo⟩

/-- TBE-OP-7863 — rigid, not coherent, not path connected. -/
public theorem op7863 : Curated100Frontier7863 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notConnected (Z := D) inferInstance⟩

/-- TBE-OP-7867 — rigid, not coherent, not connected. -/
public theorem op7867 : Curated100Frontier7867 :=
  ⟨Y, inferInstance, inferInstance, bad, notConnected⟩

/-- TBE-OP-7961 — rigid, not coherent, not extremally disconnected. -/
public theorem op7961 : Curated100Frontier7961 :=
  ⟨Y, inferInstance, inferInstance, bad, notExtremal (WithOrigins.chart false (pure 0) : D)⟩

/-- TBE-OP-7971 — rigid, not coherent, not ultraconnected. -/
public theorem op7971 : Curated100Frontier7971 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notConnected (Z := D) inferInstance⟩

/-- TBE-OP-8035 — contains a copy of $\beta\mathbb{N}$, rigid, not weakly locally compact. -/
public theorem op8035 : Curated100Frontier8035 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notWeak⟩

/-- TBE-OP-8080 — rigid, not coherent, not fully T₄. -/
public theorem op8080 : Curated100Frontier8080 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notHaus inferInstance⟩

/-- TBE-OP-8100 — rigid, not coherent, not completely normal. -/
public theorem op8100 : Curated100Frontier8100 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notHaus inferInstance⟩

local instance : SoberSpace D where
  toT0Space := inferInstance
  sober := by
    intro S hs _
    obtain ⟨x, hx⟩ := hs.1
    obtain ⟨u, i, rfl⟩ := WithOrigins.exists_mk x
    have he : IsOpenEmbedding (WithOrigins.chart i : Ultrafilter ℕ → D) :=
      WithOrigins.isOpenEmbedding_chart i
    exact ⟨WithOrigins.chart i u, closure_singleton.trans
      (singleton_of_chart he hs.2 (a := u) hx).symm⟩

local instance : SoberSpace Y := sober

/-- TBE-OP-8210. The envelope is rigid and sober but fails coherence. -/
public theorem op8210 : Curated100Frontier8210 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-8220. Sobriety supplies well-filteredness. -/
public theorem op8220 : Curated100Frontier8220 :=
  ⟨Y, inferInstance, inferInstance, wellFilteredSpace_of_soberSpace, bad⟩

/-- TBE-OP-8211 — rigid, not coherent, not compact. -/
public theorem op8211 : Curated100Frontier8211 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notLindelof (Z := D) inferInstance⟩

/-- TBE-OP-8212 — rigid, not coherent, not pseudocompact. -/
public theorem op8212 : Curated100Frontier8212 :=
  ⟨Y, inferInstance, inferInstance, bad, notPseudo⟩

/-- TBE-OP-8278 — contains a copy of $\beta\mathbb{N}$, rigid, not second category. -/
public theorem op8278 : Curated100Frontier8278 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_not_intro meagre⟩

/-- TBE-OP-8318 — contains a copy of $\beta\mathbb{N}$, rigid, failing ccc. -/
public theorem op8318 : Curated100Frontier8318 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notCCC⟩

/-- TBE-OP-8348 — rigid, not coherent, not second countable. -/
public theorem op8348 : Curated100Frontier8348 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notLindelof (Z := D) inferInstance⟩

/-- TBE-OP-8349 — rigid, not coherent, not simply connected. -/
public theorem op8349 : Curated100Frontier8349 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notConnected (Z := D) inferInstance⟩

/-- TBE-OP-8355 — contains a copy of $\beta\mathbb{N}$, rigid, with no nontrivial convergent
sequence. -/
public theorem op8355 : Curated100Frontier8355 :=
  ⟨Y, inferInstance, inferInstance, inferInstance,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8429 — rigid, not coherent, not limit point compact. -/
public theorem op8429 : Curated100Frontier8429 :=
  ⟨Y, inferInstance, inferInstance, bad, notLimitPointCompact⟩

/-- TBE-OP-8460 — rigid, not anticompact, with no nontrivial convergent sequence. -/
public theorem op8460 : Curated100Frontier8460 :=
  ⟨Y, inferInstance, inferInstance, notAnti,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8517 — rigid, not Alexandrov, not coherent. -/
public theorem op8517 : Curated100Frontier8517 :=
  ⟨Y, inferInstance, inferInstance, fun h ↦ notHaus (by have := h; infer_instance), bad⟩

/-- TBE-OP-8535 — rigid, not coherent, not contractible. -/
public theorem op8535 : Curated100Frontier8535 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notConnected (Z := D) inferInstance⟩

/-- TBE-OP-8555 — rigid, not coherent, with no nontrivial convergent sequence. -/
public theorem op8555 : Curated100Frontier8555 :=
  ⟨Y, inferInstance, inferInstance, bad,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8656 — rigid, not coherent, not countably compact. -/
public theorem op8656 : Curated100Frontier8656 :=
  ⟨Y, inferInstance, inferInstance, bad, notCountablyCompact⟩

/-- TBE-OP-8715 — rigid, not coherent, without the fixed-point property. -/
public theorem op8715 : Curated100Frontier8715 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notConnected (Z := D)
    PolishSpaces.fixedPointProperty_preconnected⟩

/-- TBE-OP-8730 — contains a copy of $\beta\mathbb{N}$, rigid, not coherent. -/
public theorem op8730 : Curated100Frontier8730 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-8816 — contains a copy of $\beta\mathbb{N}$, rigid, not Baire. -/
public theorem op8816 : Curated100Frontier8816 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notBaire⟩

/-- TBE-OP-8873 — contains a copy of $\beta\mathbb{N}$, rigid, not core-compact. -/
public theorem op8873 : Curated100Frontier8873 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, notCore⟩

/-- TBE-OP-8889 — rigid, not coherent, not weakly locally compact. -/
public theorem op8889 : Curated100Frontier8889 :=
  ⟨Y, inferInstance, inferInstance, bad, notWeak⟩

/-- TBE-OP-8926 — rigid, not coherent, not σ-compact. -/
public theorem op8926 : Curated100Frontier8926 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notLindelof (Z := D) inferInstance⟩

/-- TBE-OP-8927 — rigid, not coherent, not Fréchet–Urysohn. -/
public theorem op8927 : Curated100Frontier8927 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notCountablyTight (Z := D)
    CompactHausdorff.sequential_countablyTight⟩

/-- TBE-OP-8982 — rigid, not coherent, not scattered. -/
public theorem op8982 : Curated100Frontier8982 :=
  ⟨Y, inferInstance, inferInstance, bad, Apex.notScattered node treeEmbedding crowded⟩

/-- TBE-OP-9031 — contains a copy of $\beta\mathbb{N}$, rigid, not locally compact. -/
public theorem op9031 : Curated100Frontier9031 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, fun _ ↦ notWeak (Z := D) inferInstance⟩

/-- TBE-OP-9162 — rigid, not coherent, not σ-locally compact. -/
public theorem op9162 : Curated100Frontier9162 :=
  ⟨Y, inferInstance, inferInstance, bad, fun h ↦ notWeak (Z := D) h.2⟩

/-- TBE-OP-9286 — rigid, of size at least $\mathfrak{c}$, not coherent. -/
public theorem op9286 : Curated100Frontier9286 :=
  ⟨Y, inferInstance, inferInstance, ((Cardinal.cantor _).trans huge).le.not_gt, bad⟩

/-- TBE-OP-9288 — rigid, not coherent, not countably tight. -/
public theorem op9288 : Curated100Frontier9288 :=
  ⟨Y, inferInstance, inferInstance, bad, notCountablyTight⟩

/-- TBE-OP-9289 — rigid, not coherent, not a P-space. -/
public theorem op9289 : Curated100Frontier9289 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notAnti (CountableClosed.anticompact fun _ hc ↦
    PSpace.isClosed_of_countable hc)⟩

/-- TBE-OP-9346 — rigid, not coherent, not locally path connected. -/
public theorem op9346 : Curated100Frontier9346 :=
  ⟨Y, inferInstance, inferInstance, bad, Apex.notLocPathConnected node treeEmbedding crowded⟩

/-- TBE-OP-9442 — rigid, not coherent, not sequential. -/
public theorem op9442 : Curated100Frontier9442 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notCountablyTight (Z := D)
    CompactHausdorff.sequential_countablyTight⟩

/-- TBE-OP-9445 — rigid, not coherent, not locally connected. -/
public theorem op9445 : Curated100Frontier9445 :=
  ⟨Y, inferInstance, inferInstance, bad, Apex.notLocallyConnected node treeEmbedding crowded⟩

/-- TBE-OP-9501 — rigid, not coherent, not sequentially compact. -/
public theorem op9501 : Curated100Frontier9501 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notCountablyCompact (Z := D) inferInstance⟩

/-- TBE-OP-9883 — rigid, not coherent, not locally compact. -/
public theorem op9883 : Curated100Frontier9883 :=
  ⟨Y, inferInstance, inferInstance, bad, fun _ ↦ notWeak (Z := D) inferInstance⟩

/-- TBE-OP-9884 — rigid, not coherent, not radial. -/
public theorem op9884 : Curated100Frontier9884 :=
  ⟨Y, inferInstance, inferInstance, bad, containsBetaNat_not_radialSpace⟩

/-- TBE-OP-9991 — rigid, of size above $2^{\mathfrak{c}}$, not coherent. -/
public theorem op9991 : Curated100Frontier9991 :=
  ⟨Y, inferInstance, inferInstance, huge.not_ge, bad⟩

/-- TBE-OP-10453 — rigid, of size different from $\mathfrak{c}$, not coherent. -/
public theorem op10453 : Curated100Frontier10453 :=
  ⟨Y, inferInstance, inferInstance, ((Cardinal.cantor _).trans huge).ne', bad⟩

end TopologyByExample.OpenProblems.Solutions.RigidDouble

end _Consolidated_002

-- Source: RigidGraph.lean
section _Consolidated_003

/-!
# Large rigid spaces from a bipartite graph

Use two copies of a partially ordered set, joining a left vertex i to
a right vertex j exactly when i is not below j. The order is the disjoint
sum of an infinite well-order and the same well-order with a greatest
element. Every vertex has many neighbours, and the graph is rigid under
automorphisms preserving the two sides.

Replace each edge by the project's rigid dendrite. We choose two points
whose simultaneous deletion leaves a dense connected subset. Indeed,
a countable dense family of points can be joined to a fixed point by
countably many arcs. None has interior, since an open piece of an arc
would admit a nontrivial homeomorphism supported on that piece.

In the compact version, an edge uses one coordinate on each side of a
product of dendrites. The two coordinates vary together. Taking limits
adds the coordinate axes. The open edge interiors are exactly the points
with an open neighbourhood consisting of Gδ points. The axes obstruct
complete normality by the deleted plank argument.

In the completely metrizable version, use two copies of the Banach space
of bounded real functions on the vertex set. The distance to each endpoint
is recorded at the corresponding coordinate. This gives a closed graph
with no additional axes. Every vertex now meets uncountably many branches
in each neighbourhood, distinguishing it from the interior of an edge.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.RigidGraph

open FrontierMined

private abbrev X := RigidDendrite

attribute [local instance] RigidDendrite.compactSpace RigidDendrite.secondCountableTopology
  RigidDendrite.pathConnectedSpace RigidDendrite.rigidSpace RigidDendrite.nontrivial

private theorem fixed {f : X → X} (hc : Continuous f) (hb : Function.Bijective f) (x) :
    f x = x := by
  let e := (isHomeomorph_iff_continuous_bijective.mpr ⟨hc, hb⟩).homeomorph
  exact DFunLike.congr_fun (RigidSpace.out e) x

private theorem move {a b : I} (_h : a < b) :
    ∃ g : I → I, Continuous g ∧ Function.Bijective g ∧ ∀ t, g t ≠ t ↔ t ∈ Ioo a b := by
  let F (t : I) := max (t : ℝ) (min ((3*t - a)/2) ((t+b)/2))
  have hc : Continuous F := by unfold F; fun_prop
  have hm : StrictMono F := by
    intro x y hxy
    change (x : ℝ) < y at hxy
    unfold F
    apply max_lt
    · exact hxy.trans_le (le_max_left _ _)
    refine lt_of_lt_of_le ?_ (le_max_right _ _)
    exact lt_min (lt_of_le_of_lt (min_le_left _ _) (by linarith))
      (lt_of_le_of_lt (min_le_right _ _) (by linarith))
  have eq (t : I) : F t ≠ t ↔ t ∈ Ioo a b := by
    have H : (t : ℝ) ≤ F t := le_max_left _ _
    rw [ne_comm, ← H.lt_iff_ne, mem_Ioo]
    change _ ↔ (a : ℝ) < t ∧ (t : ℝ) < b
    unfold F
    rw [lt_max_iff, lt_min_iff, or_iff_right (lt_irrefl _)]
    constructor <;> rintro ⟨h,k⟩ <;> constructor <;> linarith
  have h₀ : F 0 = 0 := by simpa using not_not.mp ((eq 0).not.mpr (by simp))
  have h₁ : F 1 = 1 := by
    simpa using not_not.mp ((eq 1).not.mpr (fun h ↦ (unitInterval.le_one b).not_gt h.2))
  let g : I → I := fun t ↦ ⟨F t, h₀ ▸ hm.monotone (unitInterval.nonneg t),
    h₁ ▸ hm.monotone (unitInterval.le_one t)⟩
  refine ⟨g, hc.subtype_mk _, ⟨fun _ _ e ↦ hm.injective (congrArg Subtype.val e), ?_⟩,
    fun t ↦ (not_congr Subtype.ext_iff).trans (eq t)⟩
  intro y
  obtain ⟨x, _, hx⟩ := intermediate_value_Icc (show (0 : I) ≤ 1 from zero_le_one)
    hc.continuousOn (show y.val ∈ Icc (F 0) (F 1) by rw [h₀,h₁]; exact y.property)
  exact ⟨x, Subtype.ext hx⟩

private theorem thin_arc {f : I → X} (hf : Continuous f) (hi : Function.Injective f) :
    IsNowhereDense (range f) := by
  classical
  have he := hf.isClosedEmbedding hi
  rw [IsNowhereDense, he.isClosed_range.closure_eq]
  by_contra hn
  obtain ⟨x,hx⟩ := ne_empty_iff_nonempty.mp hn
  obtain ⟨t,rfl⟩ := interior_subset hx
  obtain ⟨a,b,hab,hs⟩ :=
    (isOpen_interior.preimage hf).exists_Ioo_subset ⟨t,hx⟩
  obtain ⟨g,hc,hb,hg⟩ := move hab
  have ho : IsOpen (f '' Ioo a b) := by
    obtain ⟨U, hu, hu'⟩ := he.isInducing.image_eq_isOpen_inter_range isOpen_Ioo
    rw [hu']
    have sub : U ∩ range f ⊆ interior (range f) := by
      rw [← hu']
      exact image_subset_iff.mpr hs
    rw [show U ∩ range f = U ∩ interior (range f) from
      Subset.antisymm (subset_inter inter_subset_left sub)
        (inter_subset_inter_right U interior_subset)]
    exact hu.inter isOpen_interior
  let e := he.isEmbedding.toHomeomorph
  let H (z : X) := if h : z ∈ range f then f (g (e.symm ⟨z,h⟩)) else z
  have ha (u) : H (f u) = f (g u) := by
    unfold H
    rw [dite_eq_left (mem_range_self u)]
    exact congrArg (f ∘ g) (e.symm_apply_apply u)
  have hd (z) (hz : z ∉ range f) : H z = z := dite_eq_right hz
  have hcH : Continuous H := by
    have hr : ContinuousOn H (range f) := by
      refine continuousOn_iff_continuous_domRestrict.mpr
        ((hf.comp (hc.comp e.symm.continuous)).congr ?_)
      rintro ⟨_,u,rfl⟩
      exact (congrArg (f ∘ g) (e.symm_apply_apply u)).trans (ha u).symm
    have hs : ContinuousOn H (f '' Ioo a b)ᶜ := by
      refine continuous_id.continuousOn.congr ?_
      intro z hz
      by_cases h : z ∈ range f
      · obtain ⟨u,rfl⟩ := h
        rw [ha, not_not.mp ((hg u).not.mpr (fun h ↦ hz (mem_image_of_mem f h)))]
        rfl
      exact hd z h
    have h := hr.union_of_isClosed hs he.isClosed_range ho.isClosed_compl
    rw [show range f ∪ (f '' Ioo a b)ᶜ = univ from
      eq_univ_of_forall fun z ↦ (em (z ∈ f '' Ioo a b)).imp
        (fun h ↦ image_subset_range _ _ h) id] at h
    exact continuousOn_univ.mp h
  have hbH : Function.Bijective H := by
    constructor
    · intro x y h
      by_cases hx : x ∈ range f
      · obtain ⟨u,rfl⟩ := hx
        rw [ha] at h
        by_cases hy : y ∈ range f
        · obtain ⟨v,rfl⟩ := hy
          rw [ha] at h
          exact congrArg f (hb.1 (hi h))
        rw [hd _ hy] at h
        exact (hy ⟨_,h⟩).elim
      rw [hd _ hx] at h
      by_cases hy : y ∈ range f
      · obtain ⟨v,rfl⟩ := hy
        rw [ha] at h
        exact (hx ⟨_,h.symm⟩).elim
      rwa [hd _ hy] at h
    · intro z
      by_cases hz : z ∈ range f
      · obtain ⟨v,rfl⟩ := hz
        obtain ⟨u,rfl⟩ := hb.2 v
        exact ⟨_,ha u⟩
      exact ⟨z,hd z hz⟩
  obtain ⟨u,hu⟩ := exists_between hab
  exact (hg u).mpr hu (hi ((ha u).symm.trans (fixed hcH hbH _)))


private theorem anchors : ∃ a b : X, a ≠ b ∧ Dense {x | x ≠ a ∧ x ≠ b} ∧
    IsPreconnected {x | x ≠ a ∧ x ≠ b} := by
  have ha : InjectivelyPathConnectedSpace X := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  let r := denseSeq X 0
  have join (x : X) : ∃ U : Set X, r ∈ U ∧ x ∈ U ∧ IsPreconnected U ∧ IsNowhereDense U := by
    by_cases h : r = x
    · subst x
      obtain ⟨y,hy⟩ := exists_ne r
      obtain ⟨f,hf⟩ := ha.exists_injective_path _ _ hy.symm
      exact ⟨range f, ⟨0,f.source⟩, ⟨0,f.source⟩, isPreconnected_range f.continuous,
        thin_arc f.continuous hf⟩
    obtain ⟨f,hf⟩ := ha.exists_injective_path _ _ h
    exact ⟨range f, ⟨0,f.source⟩, ⟨1,f.target⟩, isPreconnected_range f.continuous,
      thin_arc f.continuous hf⟩
  choose U hr hx hu hn using fun n ↦ join (denseSeq X n)
  have hd : Dense (⋃ n, U n) :=
    (show Dense (range (denseSeq X)) from denseRange_denseSeq X).mono (by
      rintro _ ⟨n,rfl⟩; exact mem_iUnion.mpr ⟨_,hx n⟩)
  have hc : IsPreconnected (⋃ n, U n) := isPreconnected_iUnion ⟨r, mem_iInter.mpr hr⟩ hu
  have hm : IsMeagre (⋃ n, U n) := isMeagre_iUnion fun n ↦ (hn n).isMeagre
  have hd' : Dense (⋃ n, U n)ᶜ := dense_of_mem_residual hm
  obtain ⟨a,ha⟩ := hd'.nonempty
  obtain ⟨y,hy⟩ := exists_ne a
  obtain ⟨b,hb,hb'⟩ := hd'.inter_open_nonempty _ isClosed_singleton.isOpen_compl ⟨y,hy⟩
  have hs : (⋃ n, U n) ⊆ {x | x ≠ a ∧ x ≠ b} :=
    fun x hx ↦ ⟨fun h ↦ ha (h ▸ hx), fun h ↦ hb' (h ▸ hx)⟩
  exact ⟨a,b,Ne.symm hb, hd.mono hs, hc.subset_closure hs (fun x _ ↦ hd x)⟩

private noncomputable def a : X := anchors.choose
private noncomputable def b : X := anchors.choose_spec.choose
private def inner : Set X := {x | x ≠ a ∧ x ≠ b}
private theorem ab : a ≠ b := anchors.choose_spec.choose_spec.1
private theorem dense_inner : Dense inner := anchors.choose_spec.choose_spec.2.1
private theorem conn_inner : IsPreconnected inner := anchors.choose_spec.choose_spec.2.2

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType
private abbrev P := J ⊕ WithTop J

private theorem large : 2 ^ 𝔠 < #J := by
  rw [mk_ord_toType]
  exact Order.lt_succ _

private instance : Uncountable J := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans large)

private instance : NoMaxOrder J := by
  refine ⟨fun i ↦ ?_⟩
  by_contra! h
  have hco : IsCofinal ({i} : Set J) := fun j ↦ ⟨i,rfl,h j⟩
  have hle := Order.cof_le hco
  rw [mk_singleton, Ordinal.cof_toType,
    (isRegular_succ (aleph0_lt_continuum.le.trans (cantor _).le)).cof_ord] at hle
  rw [← mk_ord_toType (Order.succ ((2 : Cardinal) ^ 𝔠))] at hle
  exact (aleph0_lt_mk_iff.mpr (inferInstance : Uncountable J)).not_ge
    (hle.trans one_le_aleph0)

private def rel (i j : P) := ¬i ≤ j

private theorem many (i : P) : ∃ f : J → P, Function.Injective f ∧
    ∀ j, rel i (f j) ∧ rel (f j) i := by
  cases i with
  | inl i =>
    exact ⟨fun j ↦ Sum.inr (j : WithTop J), Sum.inr_injective.comp WithTop.coe_injective,
      fun j ↦ by simp [rel]⟩
  | inr i => exact ⟨Sum.inl, Sum.inl_injective, fun j ↦ by simp [rel]⟩


private theorem order_fixed (e : P ≃o P) (i : P) : e i = i := by
  let z : P := Sum.inr ⊤
  have ez : e z = z := by
    have hm (j : P) (hj : e z ≤ j) : j ≤ e z := by
      obtain ⟨k,rfl⟩ := e.surjective j
      rw [e.le_iff_le] at hj ⊢
      cases k <;> simp [z] at *
    cases h : e z with
    | inl x =>
      obtain ⟨y,hy⟩ := exists_gt x
      have k := hm (.inl y) (by rw [h]; exact Sum.inl_le_inl_iff.mpr hy.le)
      rw [h] at k
      exact (hy.not_ge (Sum.inl_le_inl_iff.mp k)).elim
    | inr x =>
      have k := hm z (by rw [h]; exact Sum.inr_le_inr_iff.mpr le_top)
      rw [h] at k
      exact congrArg Sum.inr (top_unique (Sum.inr_le_inr_iff.mp k))
  have cmp (i j : P) : toLex i ≤ toLex j ↔ i ≤ j ∨ (¬ i ≤ z) ∧ j ≤ z := by
    cases i <;> cases j <;> simp [z]
  let e' : Lex P ≃o Lex P := {
    toEquiv := (toLex.symm.trans e.toEquiv).trans toLex
    map_rel_iff' := by
      intro x y
      change toLex (e (ofLex x)) ≤ toLex (e (ofLex y)) ↔ toLex (ofLex x) ≤ toLex (ofLex y)
      rw [cmp, cmp, ← ez]
      simp only [e.le_iff_le]
      rw [ez] }
  exact congrArg ofLex (DFunLike.congr_fun (Subsingleton.elim e' (OrderIso.refl _)) (toLex i))

private theorem graph_fixed (l r : P → P) (hl : Function.Surjective l)
    (hr : Function.Surjective r) (h : ∀ i j, rel (l i) (r j) ↔ rel i j) :
    (∀ i, l i = i) ∧ ∀ i, r i = i := by
  have hc (i j) : l i ≤ r j ↔ i ≤ j := not_iff_not.mp (h i j)
  have hm : Monotone l := by
    intro i j hij
    obtain ⟨k,hk⟩ := hr (l j)
    exact hk ▸ (hc _ _).mpr (hij.trans ((hc _ k).mp hk.ge))
  have eq (i) : l i = r i := by
    obtain ⟨k,hk⟩ := hl (r i)
    exact le_antisymm ((hc i i).mpr le_rfl) (hk ▸ hm ((hc k i).mp hk.le))
  have ho (i j) : l i ≤ l j ↔ i ≤ j := by rw [eq j, hc]
  have hi : Function.Injective l := fun i j h ↦
    le_antisymm ((ho i j).mp h.le) ((ho j i).mp h.ge)
  let e : P ≃o P := ⟨Equiv.ofBijective l ⟨hi,hl⟩, fun {i j} ↦ ho i j⟩
  exact ⟨order_fixed e, fun i ↦ (eq i).symm.trans (order_fixed e i)⟩


private abbrev Edge := {e : P × P // rel e.1 e.2}

private structure Frame (Y : Type) [TopologicalSpace Y] where
  line : Edge → X → Y
  left : P → Y
  right : P → Y
  injL : Function.Injective left
  injR : Function.Injective right
  first : ∀ e, line e b = left e.val.1
  second : ∀ e, line e a = right e.val.2
  emb : ∀ e, IsEmbedding (line e)
  op : ∀ e, IsOpen (line e '' inner)
  unique : ∀ e f, (line e '' inner ∩ line f '' inner).Nonempty → e = f
  inv : ∀ h : Y ≃ₜ Y, ∀ e, ∀ x ∈ inner, ∃ d, h (line e x) ∈ line d '' inner
  dense : Dense (⋃ e, range (line e))

namespace Frame

variable {Y : Type} [TopologicalSpace Y] [T2Space Y] (F : Frame Y)

omit [T2Space Y] in
private theorem target (h : Y ≃ₜ Y) (e) :
    ∃ d, ∀ x ∈ inner, h (F.line e x) ∈ F.line d '' inner := by
  obtain ⟨x,hx⟩ := dense_inner.nonempty
  obtain ⟨d,hd⟩ := F.inv h e x hx
  let U := F.line d '' inner
  let V := ⋃ f ≠ d, F.line f '' inner
  let S := (h ∘ F.line e) '' inner
  have hs : IsPreconnected S :=
    conn_inner.image _ (h.continuous.comp (F.emb e).continuous).continuousOn
  have dis : Disjoint U V := by
    refine disjoint_left.mpr fun y hy hv ↦ ?_
    obtain ⟨f,hf,h⟩ := mem_iUnion₂.mp hv
    exact hf (F.unique _ _ ⟨_,h,hy⟩)
  have sub : S ⊆ U ∪ V := by
    rintro _ ⟨y,hy,rfl⟩
    obtain ⟨f,hf⟩ := F.inv h e y hy
    by_cases k : f = d
    · subst f; exact .inl hf
    exact .inr (mem_iUnion₂.mpr ⟨_,k,hf⟩)
  have hsub := hs.subset_left_of_subset_union (F.op d)
    (isOpen_iUnion fun f ↦ isOpen_iUnion fun _ ↦ F.op f) dis sub ⟨_,mem_image_of_mem _ hx,hd⟩
  exact ⟨d, fun _ hy ↦ hsub (mem_image_of_mem _ hy)⟩

private theorem extend (h : Y ≃ₜ Y) {e d}
    (he : ∀ x ∈ inner, h (F.line e x) ∈ F.line d '' inner) :
    ∀ x, h (F.line e x) ∈ range (F.line d) := by
  have hc : IsClosed {x | h (F.line e x) ∈ range (F.line d)} :=
    (isCompact_range (F.emb d).continuous).isClosed.preimage
      (h.continuous.comp (F.emb e).continuous)
  have hs : inner ⊆ {x | h (F.line e x) ∈ range (F.line d)} :=
    fun x hx ↦ image_subset_range (F.line d) inner (he x hx)
  exact fun x ↦ closure_minimal hs hc (dense_inner x)

private theorem maps (h : Y ≃ₜ Y) (e) : ∃ d, ∀ x, h (F.line e x) = F.line d x := by
  obtain ⟨d,hd⟩ := F.target h e
  obtain ⟨e',he'⟩ := F.target h.symm d
  obtain ⟨x,hx⟩ := dense_inner.nonempty
  obtain ⟨y,hy,he⟩ := hd x hx
  have hy' := he' y hy
  rw [he, h.symm_apply_apply] at hy'
  have : e' = e := F.unique _ _ ⟨_,hy',mem_image_of_mem _ hx⟩
  subst e'
  choose f hf using F.extend h hd
  have hc : Continuous f := (F.emb d).isInducing.continuous_iff.mpr
    ((h.continuous.comp (F.emb e).continuous).congr (fun x ↦ (hf x).symm))
  have hi : Function.Injective f := by
    intro x y eq
    apply (F.emb e).injective
    apply h.injective
    rw [← hf, ← hf, eq]
  have hs : Function.Surjective f := by
    intro y
    obtain ⟨x,hx⟩ := F.extend h.symm he' y
    refine ⟨x, (F.emb d).injective ?_⟩
    rw [hf, hx, h.apply_symm_apply]
  exact ⟨d, fun x ↦ (hf x).symm.trans (congrArg _ (fixed hc ⟨hi,hs⟩ x))⟩

private theorem vertices (h : Y ≃ₜ Y) : ∃ l r : P → P,
    (∀ i, h (F.left i) = F.left (l i)) ∧ ∀ i, h (F.right i) = F.right (r i) := by
  have both (i : P) : ∃ j k, h (F.left i) = F.left j ∧ h (F.right i) = F.right k := by
    obtain ⟨f,_,hf⟩ := many i
    obtain ⟨t⟩ := (inferInstance : Nonempty J)
    obtain ⟨d,hd⟩ := F.maps h ⟨(i,f t),(hf t).1⟩
    obtain ⟨e,he⟩ := F.maps h ⟨(f t,i),(hf t).2⟩
    exact ⟨_,_,by simpa only [F.first] using hd b, by simpa only [F.second] using he a⟩
  choose l r hl hr using both
  exact ⟨l,r,hl,hr⟩

include F in
private theorem rigid : RigidSpace Y := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨l,r,hl,hr⟩ := F.vertices h
  obtain ⟨l',r',hl',hr'⟩ := F.vertices h.symm
  have el (i) : l (l' i) = i := F.injL (by rw [← hl, ← hl', h.apply_symm_apply])
  have er (i) : r (r' i) = i := F.injR (by rw [← hr, ← hr', h.apply_symm_apply])
  have rels (i j) : rel (l i) (r j) ↔ rel i j := by
    constructor
    · intro H
      obtain ⟨e,he⟩ := F.maps h.symm ⟨(l i,r j),H⟩
      have ei : e.val.1 = i := F.injL (by
        rw [← F.first, ← he, F.first]
        exact (congrArg h.symm (hl i).symm).trans (h.symm_apply_apply _))
      have ej : e.val.2 = j := F.injR (by
        rw [← F.second, ← he, F.second]
        exact (congrArg h.symm (hr j).symm).trans (h.symm_apply_apply _))
      rw [← ei,← ej]
      exact e.property
    · intro H
      obtain ⟨e,he⟩ := F.maps h ⟨(i,j),H⟩
      have ei : e.val.1 = l i := F.injL (by rw [← F.first, ← he, F.first]; exact hl i)
      have ej : e.val.2 = r j := F.injR (by rw [← F.second, ← he, F.second]; exact hr j)
      rw [← ei,← ej]
      exact e.property
  obtain ⟨leq,req⟩ := graph_fixed l r (fun i ↦ ⟨_,el i⟩) (fun i ↦ ⟨_,er i⟩) rels
  have heq : (h : Y → Y) = id := by
    refine Continuous.ext_on F.dense h.continuous continuous_id ?_
    intro y hy
    obtain ⟨e,x,rfl⟩ := mem_iUnion.mp hy
    obtain ⟨d,hd⟩ := F.maps h e
    have hde : d = e := by
      refine Subtype.ext (Prod.ext (F.injL ?_) (F.injR ?_))
      · rw [← F.first, ← hd, F.first, hl, leq]
      · rw [← F.second, ← hd, F.second, hr, req]
    subst d
    exact hd x
  exact Homeomorph.ext fun x ↦ congrFun heq x

end Frame


private abbrev T := (P → X) × (P → X)

private def thin (c : X) (f : P → X) : Prop := ∀ i j, f i ≠ c → f j ≠ c → i = j

private def space : Set T := {z | thin a z.1 ∧ thin b z.2 ∧ ∀ i j, z.1 i ≠ a → z.2 j ≠ b →
  rel i j ∧ z.1 i = z.2 j}

private theorem closed_all {Z ι : Type} [TopologicalSpace Z] {p : ι → Z → Prop}
    (h : ∀ i, IsClosed {z | p i z}) : IsClosed {z | ∀ i, p i z} := by
  rw [show {z | ∀ i, p i z} = ⋂ i, {z | p i z} by ext; simp]
  exact isClosed_iInter h

private theorem closed_thin (c : X) : IsClosed {f | thin c f} := by
  refine closed_all (fun i ↦ closed_all fun j ↦ ?_)
  by_cases h : i = j
  · simp [h]
  rw [show {f : P → X | f i ≠ c → f j ≠ c → i = j} =
      {f | f i = c} ∪ {f | f j = c} by ext; simp [h]; tauto]
  exact (isClosed_eq (continuous_apply _) continuous_const).union
    (isClosed_eq (continuous_apply _) continuous_const)

private instance : CompactSpace space := by
  apply isCompact_iff_compactSpace.mp
  refine IsClosed.isCompact ?_
  unfold space
  rw [ofPred_and, ofPred_and]
  refine ((closed_thin a).preimage continuous_fst).inter
    (((closed_thin b).preimage continuous_snd).inter ?_)
  refine closed_all (fun i ↦ closed_all fun j ↦ ?_)
  rw [show {z : T | z.1 i ≠ a → z.2 j ≠ b → rel i j ∧ z.1 i = z.2 j} =
    {z | z.1 i = a} ∪ {z | z.2 j = b} ∪ ({_z : T | rel i j} ∩ {z | z.1 i = z.2 j}) by
      ext; simp; tauto]
  have hf : Continuous fun z : T ↦ z.1 i := (continuous_apply i).comp continuous_fst
  have hg : Continuous fun z : T ↦ z.2 j := (continuous_apply j).comp continuous_snd
  have ht : IsClosed {_z : T | rel i j} := by by_cases h : rel i j <;> simp [h]
  exact ((isClosed_eq hf continuous_const).union (isClosed_eq hg continuous_const)).union
    (ht.inter (isClosed_eq hf hg))

private noncomputable def spike (c : X) (i : P) (x : X) (k : P) :=
  open Classical in if k = i then x else c

@[simp] private theorem at_idx (c : X) (i : P) (x : X) : spike c i x i = x := by simp [spike]

@[simp] private theorem spike_const (c : X) (i : P) : spike c i c = fun _ ↦ c := by
  funext; simp [spike]

private theorem idx {c x : X} {i j : P} (h : spike c i x j ≠ c) : j = i := by
  by_contra hn
  exact h (by simp [spike,hn])

private theorem thin_spike (c : X) (i : P) (x : X) : thin c (spike c i x) :=
  fun _ _ h k ↦ (idx h).trans (idx k).symm

private theorem eq_spike {f : P → X} {c : X} {i : P} (h : thin c f) (hi : f i ≠ c) :
    f = spike c i (f i) := by
  funext j
  by_cases hj : f j = c
  · have hn : j ≠ i := fun he ↦ hi (he ▸ hj)
    simp [spike,hn,hj]
  rw [h j i hj hi, at_idx]

private theorem cont_spike (c : X) (i : P) : Continuous (spike c i) := by
  refine continuous_pi fun j ↦ ?_
  by_cases h : j = i
  · simp only [spike, h, ite_true]; fun_prop
  · simp only [spike, ite_eq_right h]; fun_prop

private noncomputable def row (i : P) (x : X) : space :=
  ⟨(spike a i x,fun _ ↦ b), thin_spike _ _ _, fun _ _ h ↦ (h rfl).elim,
    fun _ _ _ h ↦ (h rfl).elim⟩

private noncomputable def col (j : P) (x : X) : space :=
  ⟨(fun _ ↦ a,spike b j x), (fun _ _ h ↦ (h rfl).elim), thin_spike _ _ _,
    fun _ _ h ↦ (h rfl).elim⟩

private noncomputable def line (e : Edge) (x : X) : space :=
  ⟨(spike a e.val.1 x,spike b e.val.2 x), thin_spike _ _ _, thin_spike _ _ _, by
    intro i j hi hj
    change spike _ _ _ _ ≠ _ at hi hj
    rw [idx hi, idx hj]
    exact ⟨e.property, (at_idx _ _ _).trans (at_idx _ _ _).symm⟩⟩

private theorem line_cont (e) : Continuous (line e) :=
  ((cont_spike _ _).prodMk (cont_spike _ _)).subtype_mk _

private theorem line_inj (e) : Function.Injective (line e) := by
  intro x y h
  have he := congrArg (fun z : space ↦ z.val.1 e.val.1) h
  simpa [line] using he

private theorem row_inj {x} (hx : x ≠ a) : Function.Injective (fun i ↦ row i x) := by
  intro i j h
  apply idx (c := a) (x := x)
  have he := congrArg (fun z : space ↦ z.val.1 i) h
  simpa [row] using (show (row j x).val.1 i ≠ a from he ▸ (by simpa [row] using hx))

private theorem col_inj {x} (hx : x ≠ b) : Function.Injective (fun j ↦ col j x) := by
  intro i j h
  apply idx (c := b) (x := x)
  have he := congrArg (fun z : space ↦ z.val.2 i) h
  simpa [col] using (show (col j x).val.2 i ≠ b from he ▸ (by simpa [col] using hx))

private theorem cell {e : Edge} {z : space} :
    z ∈ line e '' inner ↔ z.val.1 e.val.1 ≠ a ∧ z.val.2 e.val.2 ≠ b := by
  constructor
  · rintro ⟨x,hx,rfl⟩
    simpa [line, inner] using hx
  · rintro ⟨h,k⟩
    have he := (z.property.2.2 _ _ h k).2
    refine ⟨_,⟨h,he ▸ k⟩,Subtype.ext (Prod.ext (eq_spike z.property.1 h).symm ?_)⟩
    change spike _ _ _ = _
    rw [he, ← eq_spike z.property.2.1 k]

private theorem cell_open (e : Edge) : IsOpen (line e '' inner) := by
  rw [show line e '' inner = {z : space | z.val.1 e.val.1 ≠ a ∧ z.val.2 e.val.2 ≠ b} from
    Set.ext (fun _ ↦ cell)]
  exact (isClosed_eq ((continuous_apply _).comp continuous_subtypeVal.fst)
    continuous_const).isOpen_compl.inter
    (isClosed_eq ((continuous_apply _).comp continuous_subtypeVal.snd)
      continuous_const).isOpen_compl

private theorem unique (e d : Edge) (h : (line e '' inner ∩ line d '' inner).Nonempty) : e = d := by
  obtain ⟨z,he,hd⟩ := h
  exact Subtype.ext (Prod.ext (z.property.1 _ _ (cell.mp he).1 (cell.mp hd).1)
    (z.property.2.1 _ _ (cell.mp he).2 (cell.mp hd).2))


private theorem axes (z : space) (hz : ¬∃ e, z ∈ line e '' inner) :
    (∃ i x, x ≠ b ∧ z = row i x) ∨ (∃ j x, x ≠ a ∧ z = col j x) ∨
      (∃ i, z = row i b) ∨ (∃ j, z = col j a) := by
  by_cases h : ∃ i, z.val.1 i ≠ a
  · obtain ⟨i,hi⟩ := h
    have he : z = row i (z.val.1 i) := by
      refine Subtype.ext (Prod.ext (eq_spike z.property.1 hi) (funext fun j ↦ ?_))
      by_contra hj
      exact hz ⟨⟨(i,j),(z.property.2.2 _ _ hi hj).1⟩,cell.mpr ⟨hi,hj⟩⟩
    by_cases e : z.val.1 i = b
    · exact .inr (.inr (.inl ⟨i,he.trans (congrArg _ e)⟩))
    exact .inl ⟨i,_,e,he⟩
  push Not at h
  by_cases k : ∃ j, z.val.2 j ≠ b
  · obtain ⟨j,hj⟩ := k
    have he : z = col j (z.val.2 j) :=
      Subtype.ext (Prod.ext (funext h) (eq_spike z.property.2.1 hj))
    by_cases e : z.val.2 j = a
    · exact .inr (.inr (.inr ⟨j,he.trans (congrArg _ e)⟩))
    exact .inr (.inl ⟨j,_,e,he⟩)
  push Not at k
  obtain ⟨i⟩ := (inferInstance : Nonempty P)
  exact .inl ⟨i,a,ab,Subtype.ext (Prod.ext ((funext h).trans (spike_const a i).symm)
    (funext k))⟩

private theorem limit_spike {f : J → P} (hf : Function.Injective f) (c x : X) :
    Tendsto (fun t ↦ spike c (f t) x) cofinite (𝓝 (fun _ ↦ c)) := by
  refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [((finite_singleton j).preimage hf.injOn).compl_mem_cofinite] with t ht
  exact (not_not.mp fun h ↦ ht (show f t = j from (idx (Ne.symm h)).symm))

private def Approachable (z : space) :=
  ∃ F : J → space, Tendsto F cofinite (𝓝 z) ∧ ∀ t, F t ≠ z ∧ ∃ e, F t ∈ range (line e)

private theorem approach :
    (∀ i x, x ≠ b → Approachable (row i x)) ∧
      ∀ j x, x ≠ a → Approachable (col j x) := by
  have L (i : P) : ∃ f : J → P, Function.Injective f ∧ ∀ j, rel i (f j) := by
    obtain ⟨f,hi,h⟩ := many i
    exact ⟨f,hi,fun j ↦ (h j).1⟩
  have R (j : P) : ∃ f : J → P, Function.Injective f ∧ ∀ i, rel (f i) j := by
    obtain ⟨f,hi,h⟩ := many j
    exact ⟨f,hi,fun i ↦ (h i).2⟩
  have row_aux (i) (x : X) (hx : x ≠ b) :
      ∃ F : J → space, Tendsto F cofinite (𝓝 (row i x)) ∧
        ∀ t, F t ≠ row i x ∧ ∃ e, F t ∈ range (line e) := by
    obtain ⟨f,hi,hf⟩ := L i
    let E (t : J) : Edge := ⟨(i, f t), hf t⟩
    refine ⟨fun t ↦ line (E t) x, tendsto_subtype_rng.mpr
      (tendsto_const_nhds.prodMk_nhds (limit_spike hi b x)), fun t ↦
      ⟨fun ht ↦ hx ?_, E t, x, rfl⟩⟩
    simpa [line,E,row] using congrArg (fun z : space ↦ z.val.2 (f t)) ht
  have col_aux (j) (x : X) (hx : x ≠ a) :
      ∃ F : J → space, Tendsto F cofinite (𝓝 (col j x)) ∧
        ∀ t, F t ≠ col j x ∧ ∃ e, F t ∈ range (line e) := by
    obtain ⟨f,hi,hf⟩ := R j
    let E (t : J) : Edge := ⟨(f t, j), hf t⟩
    refine ⟨fun t ↦ line (E t) x, tendsto_subtype_rng.mpr
      ((limit_spike hi a x).prodMk_nhds tendsto_const_nhds), fun t ↦
      ⟨fun ht ↦ hx ?_, E t, x, rfl⟩⟩
    simpa [line,E,col] using congrArg (fun z : space ↦ z.val.1 (f t)) ht
  exact ⟨row_aux,col_aux⟩

private theorem axis_closure (z : space) (hz : ¬∃ e, z ∈ line e '' inner) :
    z ∈ closure {y | Approachable y} := by
  rcases axes z hz with ⟨i,x,hx,rfl⟩ | ⟨j,x,hx,rfl⟩ | ⟨i,rfl⟩ | ⟨j,rfl⟩
  · exact subset_closure (approach.1 _ _ hx)
  · exact subset_closure (approach.2 _ _ hx)
  · have hc : Continuous (row i) :=
      ((cont_spike _ _).prodMk continuous_const).subtype_mk _
    exact closure_mono (show row i '' inner ⊆ {y | Approachable y} by
      rintro _ ⟨x,hx,rfl⟩; exact approach.1 _ _ hx.2)
      (image_closure_subset_closure_image hc (mem_image_of_mem _ (dense_inner b)))
  · have hc : Continuous (col j) :=
      (continuous_const.prodMk (cont_spike _ _)).subtype_mk _
    exact closure_mono (show col j '' inner ⊆ {y | Approachable y} by
      rintro _ ⟨x,hx,rfl⟩; exact approach.2 _ _ hx.1)
      (image_closure_subset_closure_image hc (mem_image_of_mem _ (dense_inner a)))

private theorem no_gdelta (z : space) (hz : Approachable z) : ¬IsGδ ({z} : Set space) := by
  rintro h
  obtain ⟨U,hu,he⟩ := h.eq_iInter_nat
  obtain ⟨F,hf,hs⟩ := hz
  have hc (n : ℕ) : (F ⁻¹' U n)ᶜ.Countable :=
    (mem_cofinite.mp (hf ((hu n).mem_nhds (mem_iInter.mp (he ▸ mem_singleton z) n)))).countable
  obtain ⟨t,ht⟩ : ∃ t, t ∉ ⋃ n, (F ⁻¹' U n)ᶜ := by
    by_contra! h
    exact not_countable_univ ((countable_iUnion hc).mono fun t _ ↦ h t)
  apply (hs t).1
  change F t ∈ ({z} : Set space)
  rw [he]
  exact mem_iInter.mpr fun n ↦ by_contra fun hn ↦ ht (mem_iUnion.mpr ⟨n,hn⟩)

private theorem cell_gdelta (e) (x) (hx : x ∈ inner) :
    IsGδ ({line e x} : Set space) := by
  let f (z : space) := z.val.1 e.val.1
  have hf : Continuous f := (continuous_apply _).comp continuous_subtypeVal.fst
  have he : ({line e x} : Set space) = (line e '' inner) ∩ f ⁻¹' {x} := by
    ext z
    constructor
    · rintro rfl
      exact ⟨mem_image_of_mem _ hx,at_idx _ _ _⟩
    · rintro ⟨⟨y,_,rfl⟩,hy⟩
      change f (line e y) = x at hy
      rw [← hy]
      exact congrArg _ (at_idx a e.val.1 y).symm
  rw [he]
  exact (cell_open e).isGδ.inter (isClosed_singleton.isGδ.preimage hf)

private noncomputable def compactFrame : Frame space where
  line := line
  left i := row i b
  right j := col j a
  injL := row_inj ab.symm
  injR := col_inj ab
  first e := by apply Subtype.ext; simp [line,row]
  second e := by apply Subtype.ext; simp [line,col]
  emb e := ((line_cont e).isClosedEmbedding (line_inj e)).isEmbedding
  op := cell_open
  unique := unique
  inv h e x hx := by
    by_contra hn
    obtain ⟨z, ⟨y,⟨w,hw,rfl⟩,rfl⟩, hz⟩ := mem_closure_iff.mp (axis_closure _ hn) _
      (h.isOpenMap _ (cell_open e)) (mem_image_of_mem _ (mem_image_of_mem _ hx))
    apply no_gdelta _ hz
    rw [show ({h (line e w)} : Set space) = h.symm ⁻¹' {line e w} by
      ext u; simp [h.symm_apply_eq]]
    exact (cell_gdelta _ _ hw).preimage h.symm.continuous
  dense z := by
    by_cases h : ∃ e, z ∈ line e '' inner
    · obtain ⟨e,he⟩ := h
      exact subset_closure (mem_iUnion.mpr ⟨e,image_subset_range _ _ he⟩)
    refine closure_minimal ?_ isClosed_closure (axis_closure z h)
    rintro y ⟨F,hf,hs⟩
    exact mem_closure_of_tendsto hf (Eventually.of_forall fun t ↦
      mem_iUnion.mpr (hs t).2)

private instance : RigidSpace space := compactFrame.rigid

private abbrev Γ := Bool × P × ℕ

private noncomputable def code (z : space) (t : Γ) : ℝ := if t.1 then
    ((z.val.1 t.2.1).val t.2.2 : ℝ) - (a.val t.2.2 : ℝ)
  else ((z.val.2 t.2.1).val t.2.2 : ℝ) - (b.val t.2.2 : ℝ)

private instance : CorsonCompactSpace space := by
  refine ⟨inferInstance,inferInstance, Γ, code, ?_, ?_⟩
  · have hc : Continuous code := by
      refine continuous_pi ?_
      rintro ⟨_ | _,i,n⟩
      · exact (continuous_subtypeVal.comp ((continuous_apply n).comp (continuous_subtypeVal.comp
          ((continuous_apply i).comp continuous_subtypeVal.snd)))).sub continuous_const
      · exact (continuous_subtypeVal.comp ((continuous_apply n).comp (continuous_subtypeVal.comp
          ((continuous_apply i).comp continuous_subtypeVal.fst)))).sub continuous_const
    refine (hc.isClosedEmbedding ?_).isEmbedding
    intro x y h
    refine Subtype.ext (Prod.ext (funext fun i ↦ Subtype.ext (funext fun n ↦ Subtype.ext ?_))
      (funext fun j ↦ Subtype.ext (funext fun n ↦ Subtype.ext ?_)))
    · exact sub_left_inj.mp (show ((x.val.1 i).val n : ℝ) - (a.val n : ℝ) = _
        from congrFun h (true,i,n))
    · exact sub_left_inj.mp (show ((x.val.2 j).val n : ℝ) - (b.val n : ℝ) = _
        from congrFun h (false,j,n))
  · intro z
    have one {c : X} {f : P → X} (hf : thin c f) : ∃ i, ∀ j, f j ≠ c → j = i := by
      by_cases h : ∃ i, f i ≠ c
      · obtain ⟨i,hi⟩ := h
        exact ⟨i,fun j hj ↦ hf j i hj hi⟩
      exact ⟨Classical.arbitrary _,fun j hj ↦ (h ⟨j,hj⟩).elim⟩
    obtain ⟨i,hi⟩ := one z.property.1
    obtain ⟨j,hj⟩ := one z.property.2.1
    refine ((countable_range fun n : ℕ ↦ (true,i,n)).union
      (countable_range fun n : ℕ ↦ (false,j,n))).mono ?_
    rintro ⟨_ | _,k,n⟩ h
    · exact .inr ⟨n,by rw [hj k (fun hk ↦ h (by simp [code,hk]))]⟩
    · exact .inl ⟨n,by rw [hi k (fun hk ↦ h (by simp [code,hk]))]⟩


private theorem no_card : ¬#space ≤ 2 ^ 𝔠 :=
  (large.trans_le (mk_le_of_injective ((row_inj ab.symm).comp Sum.inl_injective))).not_ge

private theorem no_weight : ¬WeightAtMostContinuum space := fun _ ↦
  no_card CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

private theorem no_first : ¬FirstCountableTopology space := by
  intro h
  exact no_gdelta _ (approach.1 (Classical.arbitrary P) a ab) (finite_singleton _).isGδ

private theorem no_perfect : ¬PerfectlyNormalSpace space := by
  intro h
  exact no_gdelta _ (approach.1 (Classical.arbitrary P) a ab) isClosed_singleton.isGδ

private def cross (i j : J) : Edge :=
  ⟨(.inl i,.inr (j : WithTop J)),by simp [rel]⟩

private theorem no_ccc : ¬∀ U : Set (Set space), (∀ u ∈ U, IsOpen u ∧ u.Nonempty) →
    U.PairwiseDisjoint id → U.Countable := by
  intro h
  let V (i : J) := line (cross i i) '' inner
  have he (i j) (h : (V i ∩ V j).Nonempty) : i = j :=
    Sum.inl.inj (congrArg (fun e : Edge ↦ e.val.1) (unique _ _ h))
  have hn (i) : (V i).Nonempty := dense_inner.nonempty.image _
  have hi : Function.Injective V := fun i j e ↦ he i j (by rw [e, inter_self]; exact hn j)
  have hc : (range V).Countable := by
    refine h _ ?_ ?_
    · rintro _ ⟨i,rfl⟩; exact ⟨cell_open _,hn i⟩
    · rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩ h
      exact disjoint_left.mpr fun _ hi hj ↦ h (congrArg V (he i j ⟨_,hi,hj⟩))
  exact not_countable_univ ((hc.preimage hi).mono fun i _ ↦
    (show V i ∈ range V from mem_range_self i))


private theorem no_cn : ¬CompletelyNormalSpace space := by
  intro h
  obtain ⟨x,hx⟩ := dense_inner.nonempty
  let L := range (fun i : J ↦ row (.inl i) x)
  let R := range (fun j : J ↦ col (.inr (j : WithTop J)) x)
  have h₁ : Disjoint (closure L) R := by
    refine disjoint_left.mpr ?_
    rintro _ hz ⟨j,rfl⟩
    have he : closure L ⊆ {z : space | z.val.2 = fun _ ↦ b} :=
      closure_minimal (by rintro _ ⟨_,rfl⟩; rfl)
        (isClosed_eq continuous_subtypeVal.snd continuous_const)
    exact hx.2 (by simpa [col] using congrFun (he hz) (.inr (j : WithTop J)))
  have h₂ : Disjoint L (closure R) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨i,rfl⟩ hz
    have he : closure R ⊆ {z : space | z.val.1 = fun _ ↦ a} :=
      closure_minimal (by rintro _ ⟨_,rfl⟩; rfl)
        (isClosed_eq continuous_subtypeVal.fst continuous_const)
    exact hx.1 (by simpa [row] using congrFun (he hz) (.inl i))
  obtain ⟨U,hu,V,hv,hd⟩ := Filter.disjoint_iff.mp (h.completely_normal h₁ h₂)
  have hU (i : J) : ∀ᶠ j : J in cofinite, line (cross i j) x ∈ U := by
    have ht : Tendsto (fun j ↦ line (cross i j) x) cofinite (𝓝 (row (.inl i) x)) :=
      tendsto_subtype_rng.mpr (tendsto_const_nhds.prodMk_nhds
        (limit_spike (Sum.inr_injective.comp WithTop.coe_injective) b x))
    exact ht (mem_nhdsSet_iff_forall.mp hu _ ⟨i,rfl⟩)
  have hV (j : J) : ∀ᶠ i : J in cofinite, line (cross i j) x ∈ V := by
    have ht : Tendsto (fun i ↦ line (cross i j) x) cofinite (𝓝 (col (.inr (j : WithTop J)) x)) :=
      tendsto_subtype_rng.mpr ((limit_spike Sum.inl_injective a x).prodMk_nhds tendsto_const_nhds)
    exact ht (mem_nhdsSet_iff_forall.mp hv _ ⟨j,rfl⟩)
  let k := Infinite.natEmbedding J
  have hc (n : ℕ) : {j : J | line (cross (k n) j) x ∉ U}.Countable :=
    (mem_cofinite.mp (hU (k n))).countable
  refine not_countable_univ ((countable_iUnion hc).mono ?_)
  intro j _
  obtain ⟨n,hn⟩ := (k.injective.tendsto_cofinite.eventually (hV j)).exists
  exact mem_iUnion.mpr ⟨n,fun hh ↦ disjoint_left.mp hd hh hn⟩

private theorem no_hp : ¬HereditarilyParacompactSpace space := by
  intro h
  apply no_cn
  exact CompletelyNormalSpace.of_forall_normalSpace fun s ↦ by
    have := h.out s
    infer_instance


namespace MetricGraph

private instance : TopologicalSpace P := ⊥
private instance : DiscreteTopology P := ⟨rfl⟩

private abbrev B := BoundedContinuousFunction P ℝ

private noncomputable def tag (i : P) : B :=
  open Classical in BoundedContinuousFunction.mkOfDiscrete (fun j ↦ if j = i then 1 else 0) 1
    (by intro x y; split <;> split <;> simp)

open Classical in
private theorem tag_apply (i j : P) :
    tag i j = if j = i then 1 else 0 := rfl

private theorem tag_eq (i) : tag i i = 1 := by classical simp [tag_apply]

private theorem tag_ne {i j} (h : j ≠ i) : tag i j = 0 := by classical simp [tag_apply,h]

private theorem tag_norm (i) : ‖tag i‖ = 1 := by
  refine le_antisymm ((BoundedContinuousFunction.norm_le zero_le_one).mpr fun j ↦ ?_) ?_
  · by_cases h : j = i
    · simp [h,tag_eq]
    · simp [tag_ne h]
  · simpa [tag_eq] using (tag i).norm_coe_le_norm i

private theorem eval_cont (i : P) : Continuous (fun f : B ↦ f i) :=
  (BoundedContinuousFunction.lipschitz_eval_const i).continuous

private def good (r : ℝ) (f : B) :=
  ‖f‖ = r ∧ (∀ i, f i = 0 ∨ f i = r) ∧ ∀ i j, f i ≠ 0 → f j ≠ 0 → i = j

private theorem closed_good {Z : Type} [TopologicalSpace Z] {r : Z → ℝ} {f : Z → B}
    (hr : Continuous r) (hf : Continuous f) :
    IsClosed {z | good (r z) (f z)} := by
  simp only [good,ofPred_and]
  refine (isClosed_eq hf.norm hr).inter (IsClosed.inter (closed_all fun i ↦ ?_)
    (closed_all fun i ↦ closed_all fun j ↦ ?_))
  · exact (isClosed_eq ((eval_cont i).comp hf) continuous_const).union
      (isClosed_eq ((eval_cont i).comp hf) hr)
  · by_cases h : i = j
    · simp [h]
    rw [show {z | f z i ≠ 0 → f z j ≠ 0 → i = j} = {z | f z i = 0} ∪ {z | f z j = 0}
      by ext; simp [h]; tauto]
    exact (isClosed_eq ((eval_cont i).comp hf) continuous_const).union
      (isClosed_eq ((eval_cont j).comp hf) continuous_const)

private theorem good_tag {r : ℝ} (hr : 0 ≤ r) (i : P) : good r (r • tag i) := by
  classical
  refine ⟨by rw [norm_smul, tag_norm, mul_one, Real.norm_eq_abs, abs_of_nonneg hr], ?_, ?_⟩
  · intro j
    by_cases h : j = i <;> simp [h,tag_apply]
  intro j k hj hk
  by_cases h : j = i
  · by_cases e : k = i
    · exact h.trans e.symm
    · simp [tag_ne e] at hk
  simp [tag_ne h] at hj

private theorem tag_of_good {r : ℝ} {f : B} (h : good r f) {i : P} (hi : f i ≠ 0) :
    f = r • tag i := by
  ext j
  by_cases e : j = i
  · simp [e, tag_eq, (h.2.1 i).resolve_left hi]
  have he : f j = 0 := by_contra fun h' ↦ e (h.2.2 j i h' hi)
  simp [he,tag_ne e]

private noncomputable def radius (c x : X) : ℝ :=
  let _ := metrizableSpaceMetric X
  dist c x

private theorem rad_cont (c) : Continuous (radius c) := by
  let _ := metrizableSpaceMetric X
  exact continuous_const.dist continuous_id

private theorem rad_nonneg (c x) : 0 ≤ radius c x := by
  let _ := metrizableSpaceMetric X
  exact dist_nonneg

private theorem rad_eq (c x) : radius c x = 0 ↔ x = c := by
  let _ := metrizableSpaceMetric X
  exact dist_eq_zero.trans eq_comm

private abbrev Ambient := X × B × B

private def M : Set Ambient := {z | good (radius a z.1) z.2.1 ∧ good (radius b z.1) z.2.2 ∧
  ∀ i j, z.2.1 i ≠ 0 → z.2.2 j ≠ 0 → rel i j}

private theorem closed : IsClosed M := by
  unfold M
  rw [ofPred_and,ofPred_and]
  refine (closed_good ((rad_cont a).comp continuous_fst) continuous_snd.fst).inter
    ((closed_good ((rad_cont b).comp continuous_fst) continuous_snd.snd).inter
      (closed_all fun i ↦ closed_all fun j ↦ ?_))
  by_cases h : rel i j
  · simp [h]
  rw [show {z : Ambient | z.2.1 i ≠ 0 → z.2.2 j ≠ 0 → rel i j} =
      {z | z.2.1 i = 0} ∪ {z | z.2.2 j = 0} by ext; simp [h]; tauto]
  exact (isClosed_eq ((eval_cont i).comp continuous_snd.fst) continuous_const).union
    (isClosed_eq ((eval_cont j).comp continuous_snd.snd) continuous_const)

private instance : IsCompletelyMetrizableSpace M := by
  have := RigidDendrite.isCompletelyMetrizableSpace
  exact closed.isCompletelyMetrizableSpace

private theorem idx {r : ℝ} {i j : P} (h : (r • tag i : B) j ≠ 0) : j = i := by
  by_contra hn
  simp [tag_ne hn] at h

private noncomputable def arc (e : Edge) (x : X) : M :=
  ⟨(x, radius a x • tag e.val.1, radius b x • tag e.val.2),
    good_tag (rad_nonneg a x) _, good_tag (rad_nonneg b x) _, by
      intro i j hi hj
      rw [idx hi, idx hj]
      exact e.property⟩

private theorem arc_cont (e) : Continuous (arc e) :=
  (continuous_id.prodMk (((rad_cont _).smul continuous_const).prodMk
    ((rad_cont _).smul continuous_const))).subtype_mk _

private theorem arc_inj (e) : Function.Injective (arc e) :=
  fun _ _ h ↦ congrArg (fun z : M ↦ z.val.1) h

private theorem region {e : Edge} {z : M} :
    z ∈ arc e '' inner ↔ z.val.2.1 e.val.1 ≠ 0 ∧ z.val.2.2 e.val.2 ≠ 0 := by
  constructor
  · rintro ⟨x,hx,rfl⟩
    simpa [arc,tag_eq,rad_eq,inner] using hx
  · rintro ⟨h,k⟩
    have hn {f : B} {i : P} {c} (hg : good (radius c z.val.1) f) (hi : f i ≠ 0) :
        z.val.1 ≠ c := fun he ↦ hi (((hg.2.1 i).resolve_left hi).trans ((rad_eq _ _).mpr he))
    exact ⟨z.val.1,⟨hn z.property.1 h,hn z.property.2.1 k⟩, Subtype.ext (Prod.ext rfl
      (Prod.ext (tag_of_good z.property.1 h).symm (tag_of_good z.property.2.1 k).symm))⟩

private theorem region_open (e : Edge) : IsOpen (arc e '' inner) := by
  rw [show arc e '' inner =
    {z : M | z.val.2.1 e.val.1 ≠ 0 ∧ z.val.2.2 e.val.2 ≠ 0} from Set.ext (fun _ ↦ region)]
  exact (isClosed_eq ((eval_cont _).comp continuous_subtypeVal.snd.fst)
    continuous_const).isOpen_compl.inter
    (isClosed_eq ((eval_cont _).comp continuous_subtypeVal.snd.snd)
      continuous_const).isOpen_compl

private theorem unique (e d : Edge) (h : (arc e '' inner ∩ arc d '' inner).Nonempty) : e = d := by
  obtain ⟨z,he,hd⟩ := h
  exact Subtype.ext (Prod.ext (z.property.1.2.2 _ _ (region.mp he).1 (region.mp hd).1)
    (z.property.2.1.2.2 _ _ (region.mp he).2 (region.mp hd).2))


private theorem zero_good (c : X) : good (radius c c) 0 := by
  simpa [(rad_eq c c).mpr rfl] using good_tag (rad_nonneg c c) (Classical.arbitrary P)

private noncomputable def left (i : P) : M :=
  ⟨(b, radius a b • tag i, 0), good_tag (rad_nonneg _ _) _, zero_good _, by simp⟩

private noncomputable def right (j : P) : M :=
  ⟨(a, 0, radius b a • tag j), zero_good _, good_tag (rad_nonneg _ _) _, by simp⟩

private theorem first (e) : arc e b = left e.val.1 := by
  apply Subtype.ext
  simp [arc,left,(rad_eq b b).mpr rfl]

private theorem second (e) : arc e a = right e.val.2 := by
  apply Subtype.ext
  simp [arc,right,(rad_eq a a).mpr rfl]

private theorem injL : Function.Injective left := by
  intro i j h
  apply idx (r := radius a b)
  have he := congrArg (fun z : M ↦ z.val.2.1 i) h
  simpa [left,tag_eq] using (show (left j).val.2.1 i ≠ 0 from he ▸ (by
    simp [left,tag_eq,rad_eq,ab.symm]))

private theorem injR : Function.Injective right := by
  intro i j h
  apply idx (r := radius b a)
  have he := congrArg (fun z : M ↦ z.val.2.2 i) h
  simpa [right,tag_eq] using (show (right j).val.2.2 i ≠ 0 from he ▸ (by
    simp [right,tag_eq,rad_eq,ab]))

private theorem vertex (z : M) (h : ¬∃ e, z ∈ arc e '' inner) :
    (∃ i, z = left i) ∨ ∃ j, z = right j := by
  have hz {c : X} {f : B} (hg : good (radius c z.val.1) f) (hf : ∀ i, f i = 0) :
      z.val.1 = c ∧ f = 0 := by
    have e : f = 0 := by ext i; exact hf i
    exact ⟨(rad_eq _ _).mp (hg.1.symm.trans (by rw [e,norm_zero])),e⟩
  by_cases hi : ∃ i, z.val.2.1 i ≠ 0
  · obtain ⟨i,hi⟩ := hi
    have he (j) : z.val.2.2 j = 0 := by_contra fun hj ↦
      h ⟨⟨(i,j),z.property.2.2 _ _ hi hj⟩,region.mpr ⟨hi,hj⟩⟩
    obtain ⟨hb,hh⟩ := hz z.property.2.1 he
    have ha := tag_of_good z.property.1 hi
    rw [hb] at ha
    exact .inl ⟨i,Subtype.ext (Prod.ext hb (Prod.ext ha hh))⟩
  push Not at hi
  obtain ⟨ha,hh⟩ := hz z.property.1 hi
  by_cases hj : ∃ j, z.val.2.2 j ≠ 0
  · obtain ⟨j,hj⟩ := hj
    have hb := tag_of_good z.property.2.1 hj
    rw [ha] at hb
    exact .inr ⟨j,Subtype.ext (Prod.ext ha (Prod.ext hh hb))⟩
  push Not at hj
  exact (ab (ha.symm.trans (hz z.property.2.1 hj).1)).elim

private theorem star (z : M) (h : ¬∃ e, z ∈ arc e '' inner) :
    ∃ f : J → Edge, Function.Injective f ∧ ∀ j, z ∈ range (arc (f j)) := by
  rcases vertex z h with ⟨i,rfl⟩ | ⟨k,rfl⟩
  · obtain ⟨f,hi,hf⟩ := many i
    exact ⟨fun j ↦ ⟨(i,f j),(hf j).1⟩,
      fun _ _ h ↦ hi (congrArg (fun e : Edge ↦ e.val.2) h), fun j ↦
        ⟨b,first ⟨(i,f j),(hf j).1⟩⟩⟩
  obtain ⟨f,hi,hf⟩ := many k
  exact ⟨fun j ↦ ⟨(f j,k),(hf j).2⟩,
    fun _ _ h ↦ hi (congrArg (fun e : Edge ↦ e.val.1) h), fun j ↦
      ⟨a,second ⟨(f j,k),(hf j).2⟩⟩⟩

private noncomputable def metricFrame : Frame M where
  line := arc
  left := left
  right := right
  injL := injL
  injR := injR
  first := first
  second := second
  emb e := ((arc_cont e).isClosedEmbedding (arc_inj e)).isEmbedding
  op := region_open
  unique := unique
  inv h e x hx := by
    by_contra hn
    obtain ⟨f,hi,hf⟩ := star _ hn
    have hit (j) : ∃ n, h (arc e (denseSeq X n)) ∈ arc (f j) '' inner := by
      obtain ⟨u,hu⟩ := hf j
      have hs : ((h ∘ arc e) ⁻¹' (arc (f j) '' inner)).Nonempty := by
        obtain ⟨y,hy,hy'⟩ := dense_inner.inter_open_nonempty _
          ((h.isOpenMap _ (region_open e)).preimage (arc_cont (f j)))
          ⟨u,by rw [mem_preimage,hu]; exact mem_image_of_mem _ (mem_image_of_mem _ hx)⟩
        obtain ⟨_,⟨v,_,rfl⟩,hv⟩ := hy
        exact ⟨v, y, hy', hv.symm⟩
      exact (denseRange_denseSeq X).exists_mem_open
        ((region_open (f j)).preimage (h.continuous.comp (arc_cont e))) hs
    choose n hn using hit
    have hni : Function.Injective n := by
      intro i j he
      exact hi (unique _ _ ⟨_,hn i,he.symm ▸ hn j⟩)
    exact (aleph0_lt_mk_iff.mpr (inferInstance : Uncountable J)).not_ge
      ((mk_le_of_injective hni).trans_eq mk_nat)
  dense z := by
    apply subset_closure
    by_cases h : ∃ e, z ∈ arc e '' inner
    · obtain ⟨e,he⟩ := h
      exact mem_iUnion.mpr ⟨e,image_subset_range _ _ he⟩
    obtain ⟨f,_,hf⟩ := star z h
    exact mem_iUnion.mpr ⟨_,hf (Classical.arbitrary J)⟩

private instance : RigidSpace M := metricFrame.rigid
private instance : SigmaLocallyFiniteBase M := sigmaLocallyFiniteBase_of_metrizableSpace

private theorem big : ¬#M ≤ 2 ^ 𝔠 :=
  (large.trans_le (mk_le_of_injective (injL.comp Sum.inl_injective))).not_ge

private theorem heavy : ¬WeightAtMostContinuum M := fun _ ↦
  big CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

end MetricGraph

public section

/-- TBE-OP-6862. Metrizable, rigid, weight above the continuum. -/
theorem op6862 : Curated100Frontier6862 :=
  ⟨MetricGraph.M, inferInstance, inferInstance, inferInstance, MetricGraph.heavy⟩

/-- TBE-OP-6913. Corson compact, rigid, not second countable. -/
theorem op6913 : Curated100Frontier6913 :=
  ⟨space, inferInstance, inferInstance, inferInstance, fun _ ↦ no_first inferInstance⟩

/-- TBE-OP-6925. Metrizable, rigid, size above $2^𝔠$. -/
theorem op6925 : Curated100Frontier6925 :=
  ⟨MetricGraph.M, inferInstance, inferInstance, inferInstance, MetricGraph.big⟩

/-- TBE-OP-6931. Completely metrizable, rigid, weight above the continuum. -/
theorem op6931 : Curated100Frontier6931 :=
  ⟨MetricGraph.M, inferInstance, inferInstance, inferInstance, MetricGraph.heavy⟩

/-- TBE-OP-7013. Completely metrizable, rigid, size above $2^𝔠$. -/
theorem op7013 : Curated100Frontier7013 :=
  ⟨MetricGraph.M, inferInstance, inferInstance, inferInstance, MetricGraph.big⟩

/-- TBE-OP-7108. Corson compact, rigid, weight above the continuum. -/
theorem op7108 : Curated100Frontier7108 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_weight⟩

/-- TBE-OP-7211. Corson compact, rigid, size above $2^𝔠$. -/
theorem op7211 : Curated100Frontier7211 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_card⟩

/-- TBE-OP-7236. Corson compact, rigid, fails the countable chain condition. -/
theorem op7236 : Curated100Frontier7236 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_ccc⟩

/-- TBE-OP-7262. Corson compact, rigid, not perfectly normal. -/
theorem op7262 : Curated100Frontier7262 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_perfect⟩

/-- TBE-OP-7360. Corson compact, rigid, not first countable. -/
theorem op7360 : Curated100Frontier7360 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_first⟩

/-- TBE-OP-7600. Corson compact, rigid, not completely normal. -/
theorem op7600 : Curated100Frontier7600 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_cn⟩

/-- TBE-OP-7617. Corson compact, rigid, not hereditarily paracompact. -/
theorem op7617 : Curated100Frontier7617 :=
  ⟨space, inferInstance, inferInstance, inferInstance, no_hp⟩

/-- TBE-OP-8397. Rigid, σ-locally finite base, size above $2^𝔠$. -/
theorem op8397 : Curated100Frontier8397 :=
  ⟨MetricGraph.M, inferInstance, inferInstance, inferInstance, MetricGraph.big⟩

/-- TBE-OP-8423. Rigid, σ-locally finite base, weight above the continuum. -/
theorem op8423 : Curated100Frontier8423 :=
  ⟨MetricGraph.M, inferInstance, inferInstance, inferInstance, MetricGraph.heavy⟩

/-- TBE-OP-9727. Fréchet–Urysohn, rigid, not first countable. -/
theorem op9727 : Curated100Frontier9727 :=
  ⟨space, inferInstance, CompactHausdorff.corsonCompact_frechetUrysohn, inferInstance, no_first⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidGraph

end _Consolidated_003

-- Source: RigidLevels.lean
section _Consolidated_004


/-!
# The skeleta of the rigid CW complex

In Deklan Webster's construction for TBE-OP-6698 each point of level
`n` lies in the closure of level `n+1`. Thus the skeleta are closed and
nowhere dense. Moreover vertices are in the closure of level two, yet
no sequence of points of level two converges to a vertex. Indeed, it
would eventually leave every closed cell that it meets, making its
range closed in the weak topology.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Metric
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.RigidLevels

open FrontierMined RigidCW RigidCW.Data NonseparableRigidCW

variable (D : Data)

private theorem next_level (x : D.X) :
    x ∈ closure {y : D.X | y.level = x.level + 1} := by
  have : Uncountable (D.label x).out := Cardinal.aleph0_lt_mk_iff.mp (D.index_large x)
  obtain ⟨i⟩ := (inferInstance : Nonempty (D.label x).out)
  let c := D.child x i
  let n := x.level + 1
  obtain ⟨u,hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E n))).mpr
    (show (0 : ℝ) ≤ 1 from zero_le_one)
  have h : u ∈ closure (B n) := by
    rw [B, closure_ball _ one_ne_zero]
    exact sphere_subset_closedBall hu
  have he : D.chart n c u = x :=
    (D.chart_out n c (Set.disjoint_left.mp sphere_disjoint_ball hu)).trans (D.parent_child x i)
  have hi : D.chart n c '' B n ⊆ {y : D.X | y.level = x.level + 1} := by
    rintro _ ⟨v,hv,rfl⟩
    rw [D.chart_in _ _ hv]
    rfl
  exact closure_mono hi (image_closure_subset_closure_image
    (D.continuous_chart n c) ⟨u,h,he⟩)

private theorem dense_tail (n : ℕ) :
    Dense {x : D.X | n < x.level} := by
  induction n with
  | zero =>
    intro x
    refine closure_mono ?_ (next_level D x)
    intro y hy
    change y.level = x.level + 1 at hy
    exact show 0 < y.level by omega
  | succ n ih =>
    intro x
    apply closure_minimal _ isClosed_closure (ih x)
    intro y hy
    change n < y.level at hy
    refine closure_mono ?_ (next_level D y)
    intro z hz
    change z.level = y.level + 1 at hz
    exact show n + 1 < z.level by omega

private theorem meagre : IsMeagre (univ : Set D.X) := by
  have ho (n : ℕ) : IsOpen {x : D.X | n < x.level} := by
    rw [D.open_iff]
    intro m c
    by_cases h : m ≤ n
    · rw [show D.chart m c ⁻¹' {x | n < x.level} = ∅ from
        eq_empty_iff_forall_notMem.mpr fun v ↦ ((D.chart_dim m c v).trans h).not_gt]
      exact isOpen_empty
    by_cases hn : n < (D.parent m c).level
    · rw [show D.chart m c ⁻¹' {x | n < x.level} = univ from by
        apply eq_univ_of_forall
        intro v
        change n < (D.chart m c v).level
        by_cases hv : v ∈ B m
        · rw [D.chart_in _ _ hv]; exact lt_of_not_ge h
        rw [D.chart_out _ _ hv]; exact hn]
      exact isOpen_univ
    rw [show D.chart m c ⁻¹' {x | n < x.level} = B m from by
      ext v
      change n < (D.chart m c v).level ↔ _
      by_cases hv : v ∈ B m
      · rw [D.chart_in _ _ hv]; exact iff_of_true (lt_of_not_ge h) hv
      rw [D.chart_out _ _ hv]; exact iff_of_false hn hv]
    exact isOpen_ball
  have hm (n : ℕ) : IsNowhereDense {x : D.X | n < x.level}ᶜ := by
    rw [IsNowhereDense, (ho n).isClosed_compl.closure_eq, interior_compl,
      (dense_tail D n).closure_eq, compl_univ]
  exact (isMeagre_iUnion fun n ↦ (hm n).isMeagre).mono fun x _ ↦
    mem_iUnion.mpr ⟨x.level, lt_irrefl x.level⟩

private theorem not_frechet : ¬FrechetUrysohnSpace D.X := by
  intro h
  let x : D.X := ⟨0,D.a₀⟩
  obtain ⟨f,hf,ht⟩ := mem_closure_iff_seq_limit.mp (dense_tail D 1 x)
  have hc : IsClosed (range f) := by
    rw [D.closed_iff]
    intro n c
    by_cases hn : n ≤ 1
    · rw [show D.chart n c ⁻¹' range f = ∅ from by
        apply eq_empty_iff_forall_notMem.mpr
        rintro v ⟨k,hk⟩
        have hdim : (f k).level ≤ 1 := hk.symm ▸ (D.chart_dim n c v).trans hn
        exact hdim.not_gt (hf k)]
      exact isClosed_empty
    let K := D.chart n c '' closedBall 0 1
    have hk : IsClosed K := ((isCompact_closedBall _ _).image (D.continuous_chart n c)).isClosed
    have hx : x ∉ K := by
      rintro ⟨v,_,hv⟩
      have hd : (D.chart n c v).level = 0 := congrArg X.level hv
      by_cases h' : v ∈ B n
      · rw [D.chart_in _ _ h'] at hd
        change n = 0 at hd
        omega
      rw [D.chart_out _ _ h'] at hd
      cases n with
      | zero => omega
      | succ n =>
        change n = 0 at hd
        omega
    obtain ⟨N,hN⟩ := eventually_atTop.1 (ht.eventually (hk.isOpen_compl.eventually_mem hx))
    have fin : (K ∩ range f).Finite := by
      refine ((finite_Iio N).image f).subset ?_
      rintro _ ⟨hk',k,rfl⟩
      exact ⟨k,lt_of_not_ge fun hge ↦ hN k hge hk',rfl⟩
    rw [show D.chart n c ⁻¹' range f = D.chart n c ⁻¹' (K ∩ range f) from
      Set.ext fun v ↦ ⟨fun h' ↦ ⟨D.chart_mem_closed n c v,h'⟩,fun h' ↦ h'.2⟩]
    exact fin.isClosed.preimage (D.continuous_chart n c)
  obtain ⟨k,hk⟩ := hc.mem_of_tendsto ht (Eventually.of_forall (fun n ↦ mem_range_self n))
  have h' : 1 < (f k).level := hf k
  rw [hk] at h'
  exact Nat.not_lt_zero _ h'


private theorem no_dispersion : ¬HasCountableDispersionSet D.X := by
  intro h
  obtain ⟨S,hs,hd⟩ := h.exists_set
  apply D.not_separable
  refine ⟨S,hs,fun x ↦ ?_⟩
  rw [_root_.mem_closure_iff]
  intro U hu hx
  by_contra hne
  obtain ⟨V,hv,hopen,hxV,hc⟩ :=
    let := CWComplexes.cw_locallyConnected (X := D.X)
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      inferInstance x U (hu.mem_nhds hx)
  have sub : V ⊆ Sᶜ := fun y hy hyS ↦ hne ⟨y,hv hy,hyS⟩
  have ht := hd _ sub hc.isPreconnected
  obtain ⟨y,hy,he⟩ := _root_.mem_closure_iff.mp (next_level D x) V hopen hxV
  change y.level = x.level + 1 at he
  rw [ht hy hxV] at he
  omega

private theorem no_path : ¬PathPreconnectedSpace D.X := by
  intro h
  have hc (c : D.A) : IsClopen (D.piece c) :=
    ⟨D.sector_closed 0 c isClosed_univ (fun v _ ↦ mem_zero_ball v),D.piece_open c⟩
  have hr (c : D.A) := (hc c).eq_univ (D.piece_ne c)
  apply D.not_countable
  have : Subsingleton D.A := by
    constructor
    intro i j
    obtain ⟨x,hx⟩ := D.piece_ne i
    exact D.piece_eq hx (by rw [hr j]; exact mem_univ x)
  infer_instance

private theorem no_baire : ¬BaireSpace D.X :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty (meagre D)

private theorem no_homogeneous : ¬HomogeneousSpace D.X := by
  intro h
  obtain ⟨x,y,hne⟩ := exists_pair_ne D.X
  obtain ⟨f,hf⟩ := h.out x y
  rw [RigidSpace.out f] at hf
  exact hne hf

private theorem no_baire_component (x : D.X) : ¬BaireSpace (D.Component x) := by
  intro h
  have hm := (meagre D).preimage_of_isOpenMap continuous_subtypeVal
    (D.component_clopen x).isOpen.isOpenMap_subtypeVal
  exact not_isMeagre_of_isOpen isOpen_univ ⟨⟨x,mem_connectedComponent⟩,trivial⟩ hm

private abbrev Z := cellData.X

/-- TBE-OP-7330. Rigid CW complex failing Fréchet–Urysohn. -/
public theorem op7330 : Curated100Frontier7330 :=
  ⟨Z,inferInstance,inferInstance,inferInstance,not_frechet cellData⟩

/-- TBE-OP-7461. Rigid meagre CW complex. -/
public theorem op7461 : Curated100Frontier7461 :=
  ⟨Z,inferInstance,inferInstance,inferInstance,no_baire cellData⟩

/-- TBE-OP-7964. Rigid CW complex with distinct clopen components. -/
public theorem op7964 : Curated100Frontier7964 :=
  ⟨Z,inferInstance,inferInstance,inferInstance,no_path cellData⟩

/-- TBE-OP-8503. Rigid CW complex without countable dispersion set. -/
public theorem op8503 : Curated100Frontier8503 :=
  ⟨Z,inferInstance,inferInstance,inferInstance,no_dispersion cellData⟩

/-- TBE-OP-8894. Rigid sequential space failing Fréchet–Urysohn. -/
public theorem op8894 : Curated100Frontier8894 :=
  ⟨Z,inferInstance,inferInstance,CWComplexes.cw_sequential,not_frechet cellData⟩

/-- TBE-OP-10842. Submetrizable CW complex failing Fréchet–Urysohn. -/
public theorem op10842 : Curated100Frontier10842 :=
  ⟨Z,inferInstance,inferInstance,cw_submetrizable,not_frechet cellData⟩

/-- TBE-OP-11024. Locally arc-connected rigid meagre space. -/
public theorem op11024 : Curated100Frontier11024 :=
  let x : Z := ⟨0,cellData.a₀⟩
  ⟨cellData.Component x,inferInstance,(haveI
      := cellData.component_locallyInjectivelyPathConnected x;
      .of_locallyInjectivelyPathConnectedSpace),
    cellData.component_rigid x,no_baire_component cellData x⟩

/-- TBE-OP-11060. Meagre rigid space with no countable dispersion set. -/
public theorem op11060 : Curated100Frontier11060 :=
  ⟨Z,inferInstance,inferInstance,no_dispersion cellData,not_not.mpr (meagre cellData)⟩

/-- TBE-OP-11093. Arc-connected rigid meagre space. -/
public theorem op11093 : Curated100Frontier11093 :=
  let x : Z := ⟨0,cellData.a₀⟩
  ⟨cellData.Component x,inferInstance,(haveI
      := cellData.component_injectivelyPathConnected x; .of_injectivelyPathConnectedSpace),
    cellData.component_rigid x,no_baire_component cellData x⟩

/-- TBE-OP-11112. Meagre inhomogeneous CW complex. -/
public theorem op11112 : Curated100Frontier11112 :=
  ⟨Z,inferInstance,inferInstance,no_homogeneous cellData,not_not.mpr (meagre cellData)⟩

/-- TBE-OP-11134. Meagre submetrizable CW complex. -/
public theorem op11134 : Curated100Frontier11134 :=
  ⟨Z,inferInstance,inferInstance,cw_submetrizable,no_baire cellData⟩

end TopologyByExample.OpenProblems.Solutions.RigidLevels

end _Consolidated_004

-- Source: RigidRay.lean
section _Consolidated_005

/-!
# A rigid linear continuum with an omitted endpoint

Complete the project's ordered tree by Dedekind cuts and keep the open
ray below the root. Each original vertex retains its own uncountable
minimum cardinality of a set accumulating there. Every new cut is
approached by a countable set. Thus homeomorphisms fix the dense set
of original vertices.

To recognize the new cuts, bound the length of the words. A cut
approached on both sides by words of bounded length must be an old
vertex. Indeed, the order of children on the left is a well-order, and
on the right it is its reverse. On the appropriate side we can select
the first child subtree reaching across the cut. The bounded lengths
give that subtree a minimum and maximum, so it too must approach the
cut on both sides. Passing to that subtree reduces the length bound.

The omitted root cannot be approached by a countable set. Every
countable subset of the ray is therefore bounded above and has compact
closure, whereas the ray itself has no greatest element.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.RigidRay

open FrontierMined Spaces Spaces.OrderedTree Spaces.LotKey DedekindCut

noncomputable section

private abbrev C := DedekindCut X
private instance : TopologicalSpace C := Preorder.topology C
private instance : OrderTopology C := ⟨rfl⟩

private def f (x : List J) : C := principal (pt x)

private theorem inside {a b : C} (h : a < b) : ∃ x, a < f x ∧ f x < b := by
  obtain ⟨c, h₁, h₂⟩ := exists_between h
  obtain ⟨x, hx, he⟩ := DedekindCut.lt_iff_exists.mp h₁
  exact ⟨word x, hx, he.trans_lt h₂⟩

private instance : WellFoundedLT Tie :=
  (inferInstance : IsWellOrder Tie WellOrderingRel).wf

private abbrev Index := BranchCard.I
private abbrev keyOf (x : List J) (i : Index) := code A x i

private theorem least {x : List J} {P : Index → Prop} (hp : ∃ i, P i) :
    ∃ i, P i ∧ ∀ j, P j → keyOf x i ≤ keyOf x j := by
  obtain ⟨_, ⟨i, hi, rfl⟩, h⟩ := wellFounded_lt.has_min (keyOf x '' {i | P i})
    ((show Set.Nonempty {i | P i} from hp).image _)
  exact ⟨i, hi, fun j hj ↦ le_of_not_gt (h _ (mem_image_of_mem _ hj))⟩

private def branch (x : List J) (s : Bool) (i : Index) (u : List J) :=
  f (x ++ (s, i) :: u)

private theorem below (x : List J) (i : Index) (u : List J) :
    branch x true i u < f x :=
  principal_lt_principal.mpr
    (LotOrder.before _ (key_injective A) x _ u (Sum.Lex.inl_lt_inr _ _))

private theorem above (x : List J) (i : Index) (u : List J) :
    f x < branch x false i u :=
  principal_lt_principal.mpr
    (LotOrder.after _ (key_injective A) x _ u (Sum.Lex.inr_lt_inr_iff.mpr
      (Sum.Lex.inl_lt_inr _ _)))

private theorem compare_left {x : List J} {i j : Index} (h : keyOf x i < keyOf x j)
    (u v : List J) : branch x true i u < branch x true j v :=
  principal_lt_principal.mpr (LotOrder.less _ (key_injective A) x _ _ u v
    (Sum.Lex.inl_lt_inl_iff.mpr h))

private theorem compare_right {x : List J} {i j : Index} (h : keyOf x i < keyOf x j)
    (u v : List J) : branch x false j u < branch x false i v :=
  principal_lt_principal.mpr (LotOrder.less _ (key_injective A) x _ _ u v
    (Sum.Lex.inr_lt_inr_iff.mpr (Sum.Lex.inr_lt_inr_iff.mpr h)))

private def level (x : List J) (n : ℕ) := {a : C | ∃ u : List J, u.length ≤ n ∧ f (x ++ u) = a}

private theorem extreme (x : List J) (n : ℕ) :
    ∃ a ∈ level x n, ∃ b ∈ level x n, ∀ c ∈ level x n, a ≤ c ∧ c ≤ b := by
  induction n generalizing x with
  | zero =>
    have hx : f x ∈ level x 0 := ⟨[], le_rfl, by simp⟩
    refine ⟨_, hx, _, hx, ?_⟩
    rintro _ ⟨u, h, rfl⟩
    simp [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero h)]
  | succ n ih =>
    obtain ⟨i, -, hi⟩ := least (x := x) (P := fun _ ↦ True) ⟨Classical.arbitrary _, trivial⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, _, -, hl⟩ := ih (x ++ [(true, i)])
    obtain ⟨_, -, _, ⟨v, hv, rfl⟩, hr⟩ := ih (x ++ [(false, i)])
    simp only [List.append_assoc, List.singleton_append] at hl hr
    have ha := below x i u
    have hb := above x i v
    refine ⟨_, ⟨(true, i) :: u, Nat.succ_le_succ hu, rfl⟩, _,
      ⟨(false, i) :: v, Nat.succ_le_succ hv, rfl⟩, ?_⟩
    rintro _ ⟨(_ | ⟨⟨(_ | _), j⟩, w⟩), hw, rfl⟩
    · simpa [branch] using And.intro ha.le hb.le
    · refine ⟨(ha.trans (above x j w)).le, ?_⟩
      rcases (hi j trivial).eq_or_lt with e | e
      · obtain rfl := (code A x).injective e
        exact (hr _ ⟨w, Nat.le_of_succ_le_succ hw, by simp⟩).2
      exact (compare_right e w v).le
    · refine ⟨?_, ((below x j w).trans hb).le⟩
      rcases (hi j trivial).eq_or_lt with e | e
      · obtain rfl := (code A x).injective e
        exact (hl _ ⟨w, Nat.le_of_succ_le_succ hw, by simp⟩).1
      exact (compare_left e u w).le


private def Straddle (S : Set C) (c : C) :=
  (∀ a < c, ∃ y ∈ S, a < y ∧ y < c) ∧ (∀ b > c, ∃ y ∈ S, c < y ∧ y < b)

private theorem narrow {x : List J} {j : J} {n : ℕ} {a b c : C}
    (h : Straddle (level x (n + 1)) c) (ha : a ∈ level (x ++ [j]) n)
    (hb : b ∈ level (x ++ [j]) n) (hac : a < c) (hcb : c < b) :
    Straddle (level (x ++ [j]) n) c := by
  have hh {y} (hy : y ∈ level x (n + 1)) (hay : a < y) (hyb : y < b) :
      y ∈ level (x ++ [j]) n := by
    obtain ⟨u, -, rfl⟩ := ha
    obtain ⟨v, -, rfl⟩ := hb
    obtain ⟨w, hw, rfl⟩ := hy
    by_cases hp : x ++ [j] <+: x ++ w
    · obtain ⟨t, ht⟩ := hp
      refine ⟨t, ?_, congrArg f ht⟩
      have := congrArg List.length ht
      simp only [List.length_append, List.length_singleton] at this
      omega
    have h₀ := LotOrder.outside _ (key_injective A) _ _ hp
    exact (hay.not_ge (principal_lt_principal.mpr
      ((h₀ u).mp ((h₀ v).mpr (principal_lt_principal.mp hyb)))).le).elim
  constructor
  · intro z hz
    obtain ⟨y, hy, hyz, hyc⟩ := h.1 _ (max_lt hz hac)
    exact ⟨y, hh hy (lt_of_le_of_lt (le_max_right _ _) hyz) (hyc.trans hcb),
      lt_of_le_of_lt (le_max_left _ _) hyz, hyc⟩
  · intro z hz
    obtain ⟨y, hy, hyc, hyz⟩ := h.2 _ (lt_min hz hcb)
    exact ⟨y, hh hy (hac.trans hyc) (hyz.trans_le (min_le_right _ _)),
      hyc, hyz.trans_le (min_le_left _ _)⟩

private theorem no_straddle {c : C} (hc : ∀ x, f x ≠ c) (x : List J) (n : ℕ) :
    ¬Straddle (level x n) c := by
  induction n generalizing x with
  | zero =>
    intro h
    rcases (hc x).lt_or_gt with h₁ | h₁
    · obtain ⟨_, ⟨u, hu, rfl⟩, hl, -⟩ := h.1 _ h₁
      simp [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hu)] at hl
    · obtain ⟨_, ⟨u, hu, rfl⟩, -, hl⟩ := h.2 _ h₁
      simp [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hu)] at hl
  | succ n ih =>
    intro h
    rcases (hc x).lt_or_gt with hx | hx
    · have step {y} (hy : y ∈ level x (n + 1)) (hl : f x < y) :
          ∃ i u, u.length ≤ n ∧ branch x false i u = y := by
        obtain ⟨(_ | ⟨⟨(_ | _), i⟩, u⟩), hu, rfl⟩ := hy
        · simp at hl
        · exact ⟨i, u, Nat.le_of_succ_le_succ hu, rfl⟩
        · exact ((below x i u).not_ge hl.le).elim
      obtain ⟨y, hy, hxy, hyc⟩ := h.1 _ hx
      obtain ⟨i, u, hu, rfl⟩ := step hy hxy
      obtain ⟨j, ⟨v, hv, hvc⟩, hj⟩ := least (x := x)
        (P := fun j ↦ ∃ v : List J, v.length ≤ n ∧ branch x false j v < c) ⟨i, u, hu, hyc⟩
      obtain ⟨_, -, b, hb, hmax⟩ := extreme (x ++ [(false, j)]) n
      have hv' : branch x false j v ∈ level (x ++ [(false, j)]) n :=
        ⟨v, hv, by simp [branch]⟩
      rcases lt_or_ge b c with hbc | hbc
      · obtain ⟨z, hz, hbz, hzc⟩ := h.1 _ hbc
        obtain ⟨k, w, hw, rfl⟩ := step hz
          ((above x j v).trans_le ((hmax _ hv').2.trans hbz.le))
        rcases (hj k ⟨w, hw, hzc⟩).eq_or_lt with e | e
        · obtain rfl := (code A x).injective e
          exact hbz.not_ge (hmax _ ⟨w, hw, by simp [branch]⟩).2
        exact hbz.not_ge ((compare_right e w v).le.trans (hmax _ hv').2)
      · apply ih _ (narrow h hv' hb hvc _)
        obtain ⟨_, -, rfl⟩ := hb
        exact lt_of_le_of_ne hbc (hc _).symm
    · have step {y} (hy : y ∈ level x (n + 1)) (hl : y < f x) :
          ∃ i u, u.length ≤ n ∧ branch x true i u = y := by
        obtain ⟨(_ | ⟨⟨(_ | _), i⟩, u⟩), hu, rfl⟩ := hy
        · simp at hl
        · exact ((above x i u).not_ge hl.le).elim
        · exact ⟨i, u, Nat.le_of_succ_le_succ hu, rfl⟩
      obtain ⟨y, hy, hyc, hxy⟩ := h.2 _ hx
      obtain ⟨i, u, hu, rfl⟩ := step hy hxy
      obtain ⟨j, ⟨v, hv, hvc⟩, hj⟩ := least (x := x)
        (P := fun j ↦ ∃ v : List J, v.length ≤ n ∧ c < branch x true j v) ⟨i, u, hu, hyc⟩
      obtain ⟨a, ha, _, -, hmin⟩ := extreme (x ++ [(true, j)]) n
      have hv' : branch x true j v ∈ level (x ++ [(true, j)]) n :=
        ⟨v, hv, by simp [branch]⟩
      rcases lt_or_ge c a with hca | hca
      · obtain ⟨z, hz, hzc, hza⟩ := h.2 _ hca
        obtain ⟨k, w, hw, rfl⟩ := step hz
          (hza.trans_le ((hmin _ hv').1.trans (below x j v).le))
        rcases (hj k ⟨w, hw, hzc⟩).eq_or_lt with e | e
        · obtain rfl := (code A x).injective e
          exact hza.not_ge (hmin _ ⟨w, hw, by simp [branch]⟩).1
        exact hza.not_ge ((hmin _ hv').1.trans (compare_left e v w).le)
      · apply ih _ (narrow h ha hv' _ hvc)
        obtain ⟨_, -, rfl⟩ := ha
        exact lt_of_le_of_ne hca (hc _)


-- An original vertex cannot lie in the closure of a countable set missing it.
private def Remote (c : C) :=
  ∀ S : Set C, S.Countable → c ∈ closure S → c ∈ S

private theorem remote_old {c : C} (h : Remote c) : ∃ x, f x = c := by
  by_contra! hc
  have leftClose : ∃ n, ∀ a < c, ∃ y ∈ level [] n, a < y ∧ y < c := by
    by_contra! h'
    choose a ha hs using h'
    have hl : IsLUB (range a) c := by
      refine ⟨by rintro _ ⟨n, rfl⟩; exact (ha n).le, fun z hz ↦ le_of_not_gt fun hz' ↦ ?_⟩
      obtain ⟨u, hzu, huc⟩ := inside hz'
      exact huc.not_ge (hs u.length (f u) ⟨u, le_rfl, rfl⟩
        ((hz (mem_range_self _)).trans_lt hzu))
    obtain ⟨n, hn⟩ := h _ (countable_range a) (hl.mem_closure (range_nonempty _))
    exact (ha n).ne hn
  have rightClose : ∃ n, ∀ b > c, ∃ y ∈ level [] n, c < y ∧ y < b := by
    by_contra! h'
    choose b hb ht using h'
    have hr : IsGLB (range b) c := by
      refine ⟨by rintro _ ⟨n, rfl⟩; exact (hb n).le, fun z hz ↦ le_of_not_gt fun hz' ↦ ?_⟩
      obtain ⟨u, hcu, huz⟩ := inside hz'
      exact (huz.trans_le (hz (mem_range_self _))).not_ge
        (ht u.length (f u) ⟨u, le_rfl, rfl⟩ hcu)
    obtain ⟨n, hn⟩ := h _ (countable_range b) (hr.mem_closure (range_nonempty _))
    exact (hb n).ne hn.symm
  obtain ⟨n, hn⟩ := leftClose
  obtain ⟨m, hm⟩ := rightClose
  apply no_straddle hc [] (max n m)
  constructor
  · intro a ha
    obtain ⟨_, ⟨u, hu, rfl⟩, h₁, h₂⟩ := hn a ha
    exact ⟨_, ⟨u, hu.trans (le_max_left _ _), rfl⟩, h₁, h₂⟩
  · intro b hb
    obtain ⟨_, ⟨u, hu, rfl⟩, h₁, h₂⟩ := hm b hb
    exact ⟨_, ⟨u, hu.trans (le_max_right _ _), rfl⟩, h₁, h₂⟩

-- Move each member of S strictly towards the vertex to obtain an old vertex.
private theorem lower_bound (x : List J) {S : Set C} (hn : f x ∉ S) (hc : f x ∈ closure S) :
    LotCard.label x ≤ #S := by
  have near (y : S) : ∃ z : X, z ≠ pt x ∧
      (y.val < principal z ∧ z < pt x ∨ pt x < z ∧ principal z < y.val) := by
    rcases lt_or_gt_of_ne (show y.val ≠ f x from fun e ↦ hn (e ▸ y.property)) with h | h
    · obtain ⟨z, hz, h'⟩ := inside h
      have ht := principal_lt_principal.mp h'
      exact ⟨pt z, ht.ne, Or.inl ⟨hz, ht⟩⟩
    · obtain ⟨z, hz, h'⟩ := inside h
      have ht := principal_lt_principal.mp hz
      exact ⟨pt z, ht.ne.symm, Or.inr ⟨ht, h'⟩⟩
  choose g hg hf using near
  refine (lower x (S := range g) ?_ ?_).trans mk_range_le
  · rintro ⟨y, hy⟩
    exact hg y hy
  apply mem_closure_iff.mpr
  intro U ho hx
  obtain ⟨a, b, ⟨ha, hb⟩, h⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hx)
  obtain ⟨y, ⟨hy, hz⟩, hs⟩ := mem_closure_iff.mp hc _ isOpen_Ioo
    (show f x ∈ Ioo (principal a) (principal b) from
      ⟨principal_lt_principal.mpr ha, principal_lt_principal.mpr hb⟩)
  refine ⟨_, h ?_, mem_range_self (f := g) ⟨y, hs⟩⟩
  rcases hf ⟨y, hs⟩ with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
  · exact ⟨principal_lt_principal.mp (hy.trans h₁), h₂.trans hb⟩
  exact ⟨ha.trans h₁, principal_lt_principal.mp (h₂.trans hz)⟩

private theorem old_remote (x : List J) : Remote (f x) := by
  intro S hs hc
  by_contra hn
  exact (LotCard.large x).not_ge ((lower_bound x hn hc).trans
    (mk_le_aleph0_iff.mpr hs.to_subtype))

private abbrev Y := ↥(Iio (f []))

private theorem high (y : Y) : y.val < f [] := y.property

private theorem old_image (e : Y ≃ₜ Y) (x : List J) (y : Y) (hx : y.val = f x) :
    ∃ z, f z = (e y).val := by
  apply remote_old
  intro S hs hc
  have ho : IsOpenMap (Subtype.val : Y → C) := isOpen_Iio.isOpenMap_subtypeVal
  have he : e y ∈ closure ((Subtype.val : Y → C) ⁻¹' S) :=
    ho.preimage_closure_subset_closure_preimage hc
  let g : Y → C := Subtype.val ∘ e.symm
  have hmem := image_closure_subset_closure_image (show Continuous g from
    continuous_subtypeVal.comp e.symm.continuous) (mem_image_of_mem g he)
  have hg : g (e y) = f x := by simp [g, hx]
  rw [hg] at hmem
  obtain ⟨a, ha, h⟩ := old_remote x _ ((hs.preimage Subtype.val_injective).image g) hmem
  have h' : e.symm a = y := Subtype.ext (h.trans hx.symm)
  rw [← h', e.apply_symm_apply]
  exact ha


private theorem le_image (e : Y ≃ₜ Y) (x z : List J) (y : Y)
    (hx : f x = y.val) (hz : f z = (e y).val) :
    LotCard.label z ≤ LotCard.label x := by
  let v (a : A x) : Y := ⟨principal (lo x a),
    (principal_lt_principal.mpr (lo_lt x a)).trans (hx.trans_lt (high y))⟩
  have hw : y ∈ closure (range v) := by
    rw [closure_subtype, ← range_comp, ← hx]
    have h := image_closure_subset_closure_image
      (DedekindCut.continuous_principal (α := X)) (mem_image_of_mem _ (witness x))
    rw [← range_comp] at h
    exact h
  let g : Y → C := Subtype.val ∘ e
  have hm := image_closure_subset_closure_image
    (show Continuous g from continuous_subtypeVal.comp e.continuous) (mem_image_of_mem g hw)
  change g y ∈ closure (g '' range v) at hm
  rw [show g y = f z from hz.symm] at hm
  refine (lower_bound z ?_ hm).trans (mk_image_le.trans (mk_range_le.trans (sizeA x).le))
  rintro ⟨_, ⟨a, rfl⟩, he⟩
  have h : v a = y := e.injective (Subtype.ext (he.trans hz))
  exact (principal_lt_principal.mpr (lo_lt x a)).ne ((congrArg Subtype.val h).trans hx.symm)

private instance : Nonempty Y := ⟨⟨_, below [] (Classical.arbitrary _) []⟩⟩
private instance : NoMaxOrder Y where
  exists_gt y := by
    obtain ⟨a, ha, hb⟩ := inside (high y)
    exact ⟨⟨_, hb⟩, ha⟩

private instance : RigidSpace Y where
  out e := by
    let D := {y : Y | ∃ x, f x = y.val}
    have hd : Dense D := by
      apply dense_of_exists_between
      intro a b hab
      obtain ⟨x, ha, hb⟩ := inside (show a.val < b.val from hab)
      exact ⟨⟨_, hb.trans (high b)⟩, ⟨x, rfl⟩, ha, hb⟩
    apply Homeomorph.ext
    have he : D ⊆ {y | e y = y} := by
      rintro y ⟨x, hx⟩
      obtain ⟨z, hz⟩ := old_image e x y hx.symm
      have he := LotCard.inj (le_antisymm (le_image e x z y hx hz)
        (le_image e.symm z x (e y) hz (by simpa using hx)))
      exact Subtype.ext (hz.symm.trans ((congrArg f he).trans hx))
    exact fun x ↦ closure_minimal he (isClosed_eq e.continuous continuous_id) (hd x)

private theorem bdd (S : Set Y) (hs : S.Countable) : BddAbove S := by
  by_contra hn
  have h := not_bddAbove_iff.mp hn
  have hl : IsLUB (Subtype.val '' S) (f []) := by
    constructor
    · rintro _ ⟨y, -, rfl⟩
      exact (high y).le
    · intro z hz
      by_contra! hz'
      obtain ⟨y, hy, hzy⟩ := h (⟨z, hz'⟩ : Y)
      exact hzy.not_ge (hz (mem_image_of_mem _ hy))
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨a, ha, -⟩ := h y
  obtain ⟨t, -, ht⟩ := old_remote [] _ (hs.image Subtype.val)
    (hl.mem_closure ⟨_, mem_image_of_mem _ ha⟩)
  exact (high t).ne ht

private instance : OrderBot Y where
  bot := ⟨⊥, bot_lt_of_lt (high (Classical.arbitrary Y))⟩
  bot_le _ := show (⊥ : C) ≤ _ from bot_le

private instance : Inhabited Y := ⟨⊥⟩

private instance : CountablyCompactSpace Y :=
  countablyCompactSpace_of_omegaBounded (omegaBounded_of_countable_bddAbove bdd)

private theorem not_compact : ¬CompactSpace Y := by
  intro _
  obtain ⟨y, -, hy⟩ := isCompact_univ.exists_isGreatest (univ_nonempty (α := Y))
  obtain ⟨z, hz⟩ := exists_gt y
  exact hz.not_ge (hy (mem_univ z))

private theorem not_meta : ¬MetacompactSpace Y :=
  fun _ ↦ not_compact compactSpace_of_metacompactSpace_of_countablyCompactSpace

private theorem not_para : ¬ParacompactSpace Y := fun _ ↦ not_meta inferInstance

private theorem not_real : ¬RealcompactSpace Y := by
  intro _
  have : PseudocompactSpace Y := .of_countablyCompactSpace
  exact not_compact RealcompactSpace.compactSpace

private theorem not_seq : ¬SequentiallyDiscreteSpace Y := by
  intro _
  obtain ⟨u, hu⟩ := Nat.exists_strictMono Y
  have he := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    (tendsto_atTop_ciSup hu.monotone (bdd _ (countable_range u)))
  obtain ⟨n, hn⟩ := eventually_atTop.1 he
  exact (hu (Nat.lt_succ_self n)).ne ((hn n le_rfl).trans (hn (n+1) (Nat.le_succ n)).symm)

private theorem no_dispersion : ¬HasCountableDispersionSet Y := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  obtain ⟨x, hx⟩ := bdd D hd
  obtain ⟨y, hy⟩ := exists_gt x
  obtain ⟨z, hz⟩ := exists_gt y
  have hs : Icc y z ⊆ Dᶜ := fun _ hp hq ↦ hy.not_ge (hp.1.trans (hx hq))
  exact hz.ne (ht _ hs isPreconnected_Icc (left_mem_Icc.mpr hz.le) (right_mem_Icc.mpr hz.le))


private theorem ordered : ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

end

public section

/-- TBE-OP-6858. A rigid linearly ordered space failing paracompactness. -/
theorem op6858 : Curated100Frontier6858 :=
  ⟨Y, inferInstance, ordered, inferInstance, not_para⟩

/-- TBE-OP-7014. A rigid linearly ordered space failing metacompactness. -/
theorem op7014 : Curated100Frontier7014 :=
  ⟨Y, inferInstance, ordered, inferInstance, not_meta⟩

/-- TBE-OP-7045. A rigid linearly ordered space failing hereditary paracompactness. -/
theorem op7045 : Curated100Frontier7045 :=
  ⟨Y, inferInstance, ordered, inferInstance,
    fun _ ↦ not_para CompactHausdorff.hereditarilyParacompact_paracompact⟩

/-- TBE-OP-7318. A rigid linearly ordered space failing realcompactness. -/
theorem op7318 : Curated100Frontier7318 :=
  ⟨Y, inferInstance, ordered, inferInstance, not_real⟩

/-- TBE-OP-8205. A rigid linearly ordered space failing total separation. -/
theorem op8205 : Curated100Frontier8205 :=
  ⟨Y, inferInstance, ordered, inferInstance, fun _ ↦ no_dispersion inferInstance⟩

/-- TBE-OP-8218. A rigid linearly ordered space of nonzero dimension. -/
theorem op8218 : Curated100Frontier8218 :=
  ⟨Y, inferInstance, ordered, inferInstance, fun _ ↦ no_dispersion inferInstance⟩

/-- TBE-OP-8256. A rigid linearly ordered space failing the P-space property. -/
theorem op8256 : Curated100Frontier8256 :=
  ⟨Y, inferInstance, ordered, inferInstance, fun _ ↦ not_seq PSpace.sequentiallyDiscreteSpace⟩

/-- TBE-OP-8371. A rigid linearly ordered space failing total disconnectedness. -/
theorem op8371 : Curated100Frontier8371 :=
  ⟨Y, inferInstance, ordered, inferInstance, fun _ ↦ no_dispersion inferInstance⟩

/-- TBE-OP-8388. A rigid linearly ordered space with a strictly increasing convergent sequence. -/
theorem op8388 : Curated100Frontier8388 :=
  ⟨Y, inferInstance, ordered, inferInstance, not_seq⟩

/-- TBE-OP-8446. A rigid linearly ordered space with an infinite compact subspace. -/
theorem op8446 : Curated100Frontier8446 :=
  ⟨Y, inferInstance, ordered, inferInstance,
    fun _ ↦ not_seq AnticompactSpace.sequentiallyDiscreteSpace⟩

/-- TBE-OP-8525. A rigid linearly ordered space without a countable dispersion set. -/
theorem op8525 : Curated100Frontier8525 :=
  ⟨Y, inferInstance, ordered, inferInstance, no_dispersion⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidRay

end _Consolidated_005

-- Source: RigidReal.lean
section _Consolidated_006

/-!
# Realcompactness and separation for rigid tree attachments

Attaching the rigid tree to Z gives a closed subspace of the product of
Z with the same attachment to a singleton. Over the base point of the
second factor we keep the entire first factor. Over each tree point we
keep only its prescribed approximation in Z. This preserves regularity
and realcompactness. The closed copy of Z also detects failures of
realcompactness, separation and covering properties.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.RigidReal

open RigidTreeAttachment RigidTreeAttachment.Space S2MillerRefinements

attribute [local instance] NaturalsContinuumPower.separableSpace

noncomputable section

variable {Z : Type} [TopologicalSpace Z] [SeparableSpace Z] [Nonempty Z]

private def collapse : Space Z → Space Unit
  | base _ => base ()
  | tree t => tree t

private theorem collapse_continuous : Continuous (collapse : Space Z → Space Unit) := by
  refine continuous_def.mpr fun S h ↦ ⟨h.1, ?_⟩
  intro z hz
  obtain ⟨U, -, hu, n, hn⟩ := h.2 () hz
  refine ⟨univ, isOpen_univ, trivial, n, ?_⟩
  rintro (x | t) ⟨-, ht⟩
  · exact hz
  · exact hn ⟨show proj (tree t : Space Unit) ∈ U from
      (Subsingleton.elim () _ : () = proj (tree t : Space Unit)) ▸ hu, ht⟩

private def pair (x : Space Z) := (proj x, collapse x)

private theorem pair_inducing : IsInducing (pair (Z := Z)) := by
  apply isInducing_iff_nhds.mpr
  intro x
  refine le_antisymm (map_le_iff_le_comap.mp
    ((continuous_proj.prodMk collapse_continuous).tendsto x)) ?_
  intro S hS
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hS
  cases x with
  | base z =>
    obtain ⟨V, hv, hz, n, hn⟩ := ho.2 z hx
    exact ⟨V ×ˢ tailSet Unit n, (hv.prod (tail_clopen n).2).mem_nhds ⟨hz, trivial⟩,
      by rintro (y | t) ⟨h, ht⟩ <;> exact hu (hn ⟨h, ht⟩)⟩
  | tree t =>
    have hv := (tree_openEmbedding (Z := Unit)).isOpenMap _ ho.1
    refine ⟨univ ×ˢ (tree '' (tree ⁻¹' U)), (isOpen_univ.prod hv).mem_nhds
      ⟨trivial, t, hx, rfl⟩, ?_⟩
    rintro (z | s) ⟨-, r, hr, e⟩
    · cases e
    · obtain rfl := tree.inj e
      exact hu hr

private theorem pair_closed [T2Space Z] : IsClosedEmbedding (pair (Z := Z)) := by
  refine ⟨⟨pair_inducing, ?_⟩, ?_⟩
  · rintro (x | x) (y | y) h
    · exact congrArg base (congrArg Prod.fst h)
    · cases congrArg Prod.snd h
    · cases congrArg Prod.snd h
    · exact congrArg tree (tree.inj (congrArg Prod.snd h))
  · let A : Set (Z × Tree) := {p | p.1 ≠ proj (tree p.2 : Space Z)}
    have ho : IsOpen A := isOpen_ne_fun continuous_fst
      (continuous_proj.comp (tree_openEmbedding.continuous.comp continuous_snd))
    have he : (range (pair (Z := Z)))ᶜ = Prod.map id tree '' A := by
      ext ⟨z, x⟩
      constructor
      · intro h
        cases x with
        | base u => exact (h ⟨base z, rfl⟩).elim
        | tree t => exact ⟨(z, t), fun e ↦ h ⟨tree t, Prod.ext e.symm rfl⟩, rfl⟩
      · rintro ⟨⟨y, t⟩, ht, e⟩ ⟨s, hs⟩
        have h := hs.trans e.symm
        cases s with
        | base u => cases congrArg Prod.snd h
        | tree r =>
          obtain rfl := tree.inj (congrArg Prod.snd h)
          exact ht (congrArg Prod.fst h.symm)
    apply isOpen_compl_iff.mp
    rw [he]
    exact ((Homeomorph.refl Z).isOpenMap.prodMap tree_openEmbedding.isOpenMap) _ ho


private instance : RealcompactSpace Power := by
  let : Countable (Space Unit) :=
    Function.Surjective.countable (f := Sum.elim (base : Unit → Space Unit) tree)
      (by rintro (x | t)
          · exact ⟨.inl x, rfl⟩
          · exact ⟨.inr t, rfl⟩)
  have : RealcompactSpace (Space Unit) := realcompactSpace_of_lindelofSpace
  have : RealcompactSpace ℕ := realcompactSpace_of_lindelofSpace
  exact .of_closedEmbedding pair_closed

private instance : Nonempty MADPsiSpace := ⟨PsiSpace.nat 0⟩

private theorem mad_nonreal : ¬RealcompactSpace (Space MADPsiSpace) :=
  fun _ ↦ MADPsiSpace.not_realcompactSpace (.of_closedEmbedding base_closedEmbedding)

private instance : Nonempty RatNiemytzkiCorkscrew := ⟨.neg⟩

private abbrev Screw := Space RatNiemytzkiCorkscrew

private instance : RegularSpace Screw := pair_inducing.regularSpace

private theorem nonfunctional : ¬FunctionallyHausdorffSpace Screw :=
  fun _ ↦ RatNiemytzkiCorkscrew.not_functionallyHausdorffSpace
    (.of_injective_continuous base_closedEmbedding.injective continuous_base)

end

open FrontierMined

public section

/-- TBE-OP-6921. A rigid zero-dimensional space failing realcompactness. -/
theorem op6921 : Curated100Frontier6921 :=
  ⟨Space MADPsiSpace, inferInstance, inferInstance, inferInstance, mad_nonreal⟩

/-- TBE-OP-7259. A realcompact rigid space failing full normality. -/
theorem op7259 : Curated100Frontier7259 :=
  ⟨Power, inferInstance, inferInstance, inferInstance,
    fun h ↦ Power.not_normal (normalSpace_of_fullyNormalSpace h)⟩

/-- TBE-OP-7329. A realcompact rigid space failing countable metacompactness. -/
theorem op7329 : Curated100Frontier7329 :=
  ⟨Power, inferInstance, inferInstance, inferInstance, Power.not_countablyMetacompact⟩

/-- TBE-OP-7340. A regular rigid space failing complete regularity. -/
theorem op7340 : Curated100Frontier7340 :=
  ⟨Screw, inferInstance, inferInstance, inferInstance, fun _ ↦ nonfunctional inferInstance⟩

/-- TBE-OP-7465. A regular rigid space failing functional Hausdorff separation. -/
theorem op7465 : Curated100Frontier7465 :=
  ⟨Screw, inferInstance, inferInstance, inferInstance, nonfunctional⟩

/-- TBE-OP-7468. A realcompact rigid space failing normality. -/
theorem op7468 : Curated100Frontier7468 :=
  ⟨Power, inferInstance, inferInstance, inferInstance, Power.not_normal⟩

/-- TBE-OP-7473. A realcompact rigid space failing countable paracompactness. -/
theorem op7473 : Curated100Frontier7473 :=
  ⟨Power, inferInstance, inferInstance, inferInstance,
    fun _ ↦ Power.not_countablyMetacompact inferInstance⟩

/-- TBE-OP-7474. A realcompact rigid space failing metacompactness. -/
theorem op7474 : Curated100Frontier7474 :=
  ⟨Power, inferInstance, inferInstance, inferInstance,
    fun _ ↦ Power.not_countablyMetacompact inferInstance⟩

/-- TBE-OP-7481. A rigid Urysohn space failing functional Hausdorff separation. -/
theorem op7481 : Curated100Frontier7481 :=
  ⟨Screw, inferInstance, inferInstance, inferInstance, nonfunctional⟩

/-- TBE-OP-7492. A rigid Hausdorff space failing functional Hausdorff separation. -/
theorem op7492 : Curated100Frontier7492 :=
  ⟨Screw, inferInstance, inferInstance, inferInstance, nonfunctional⟩

/-- TBE-OP-7751. A rigid Hausdorff space failing Urysohn separation. -/
theorem op7751 : Curated100Frontier7751 :=
  ⟨Space IrrationalSlope, inferInstance, inferInstance, inferInstance,
    fun _ ↦ IrrationalSlope.not_t25Space base_closedEmbedding.isEmbedding.t25Space⟩

/-- TBE-OP-7988. A completely regular rigid space failing realcompactness. -/
theorem op7988 : Curated100Frontier7988 :=
  ⟨Space MADPsiSpace, inferInstance, inferInstance, inferInstance, mad_nonreal⟩

/-- TBE-OP-8941. A regular rigid space failing realcompactness. -/
theorem op8941 : Curated100Frontier8941 :=
  ⟨Space MADPsiSpace, inferInstance, inferInstance, inferInstance, mad_nonreal⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidReal

end _Consolidated_006

-- Source: SequentiallyDiscreteAnticompact.lean
section _Consolidated_007

/-!
# Sequentially discrete spaces whose compact subsets are finite

A sequentially discrete space is `T₁`. If it is moreover countable, hereditarily Lindelöf,
scattered, radial, linearly ordered, perfectly normal or submetrizable, all its compact subsets
are finite, that is, the space is anticompact. An anticompact space is coherent and
well-filtered, and an anticompact `T₁` space is KC and has KC square. This answers the following
questions of the catalogue negatively, with no set-theoretic hypothesis.

* Countable spaces: TBE-OP-7450 (not anticompact), 7091 (not KC), 7306 (not KC square),
  7060 (not coherent), 7335 (not well-filtered).
* Hereditarily Lindelöf spaces: TBE-OP-8207 (not anticompact), 8467 (not KC), 8442 (not KC
  square), 8191 (not coherent), 8166 (not well-filtered).
* Scattered spaces: TBE-OP-8490 (not anticompact), 8270 (not KC), 8484 (not KC square),
  7875 (not coherent).
* Radial spaces: TBE-OP-8459 (not anticompact), 8454 (not KC), 8662 (not KC square),
  8365 (not coherent), 8333 (not well-filtered).
* Linearly ordered spaces: TBE-OP-8815 (not anticompact).
* Perfectly normal spaces: TBE-OP-9430 (not anticompact).
* Submetrizable spaces: TBE-OP-10116 (not anticompact).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact

open FrontierMined

/-! ### Countable spaces -/

/-- TBE-OP-7450. A countable sequentially discrete space is anticompact. -/
theorem disproved7450 : ¬ Curated100Frontier7450 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_countable

/-- TBE-OP-7091. A countable sequentially discrete space is KC. -/
theorem disproved7091 : ¬ Curated100Frontier7091 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := X)
  exact h kcSpace_of_anticompactSpace_of_t1Space

/-- TBE-OP-7306. A countable sequentially discrete space has KC square. -/
theorem disproved7306 : ¬ Curated100Frontier7306 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := X)
  exact h kcSquare_of_t1Space_of_anticompactSpace

/-- TBE-OP-7060. A countable sequentially discrete space is coherent. -/
theorem disproved7060 : ¬ Curated100Frontier7060 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := X)
  exact h coherentSpace_of_anticompactSpace

/-- TBE-OP-7335. A countable sequentially discrete space is well-filtered. -/
theorem disproved7335 : ¬ Curated100Frontier7335 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_countable (X := X)
  exact h anticompact_wellFilteredSpace

/-! ### Hereditarily Lindelöf spaces -/

/-- TBE-OP-8207. A hereditarily Lindelöf sequentially discrete space is anticompact. -/
theorem disproved8207 : ¬ Curated100Frontier8207 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace

/-- TBE-OP-8467. A hereditarily Lindelöf sequentially discrete space is KC. -/
theorem disproved8467 : ¬ Curated100Frontier8467 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace (X := X)
  exact h kcSpace_of_anticompactSpace_of_t1Space

/-- TBE-OP-8442. A hereditarily Lindelöf sequentially discrete space has KC square. -/
theorem disproved8442 : ¬ Curated100Frontier8442 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace (X := X)
  exact h kcSquare_of_t1Space_of_anticompactSpace

/-- TBE-OP-8191. A hereditarily Lindelöf sequentially discrete space is coherent. -/
theorem disproved8191 : ¬ Curated100Frontier8191 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace (X := X)
  exact h coherentSpace_of_anticompactSpace

/-- TBE-OP-8166. A hereditarily Lindelöf sequentially discrete space is well-filtered. -/
theorem disproved8166 : ¬ Curated100Frontier8166 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace (X := X)
  exact h anticompact_wellFilteredSpace

/-! ### Scattered spaces -/

/-- TBE-OP-8490. A scattered sequentially discrete space is anticompact. -/
theorem disproved8490 : ¬ Curated100Frontier8490 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace

/-- TBE-OP-8270. A scattered sequentially discrete space is KC. -/
theorem disproved8270 : ¬ Curated100Frontier8270 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace (X := X)
  exact h kcSpace_of_anticompactSpace_of_t1Space

/-- TBE-OP-8484. A scattered sequentially discrete space has KC square. -/
theorem disproved8484 : ¬ Curated100Frontier8484 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace (X := X)
  exact h kcSquare_of_t1Space_of_anticompactSpace

/-- TBE-OP-7875. A scattered sequentially discrete space is coherent. -/
theorem disproved7875 : ¬ Curated100Frontier7875 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace (X := X)
  exact h coherentSpace_of_anticompactSpace

/-! ### Radial spaces -/

/-- TBE-OP-8459. A radial sequentially discrete space is anticompact. -/
theorem disproved8459 : ¬ Curated100Frontier8459 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace

/-- TBE-OP-8454. A radial sequentially discrete space is KC. -/
theorem disproved8454 : ¬ Curated100Frontier8454 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace (X := X)
  exact h kcSpace_of_anticompactSpace_of_t1Space

/-- TBE-OP-8662. A radial sequentially discrete space has KC square. -/
theorem disproved8662 : ¬ Curated100Frontier8662 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace (X := X)
  exact h kcSquare_of_t1Space_of_anticompactSpace

/-- TBE-OP-8365. A radial sequentially discrete space is coherent. -/
theorem disproved8365 : ¬ Curated100Frontier8365 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace (X := X)
  exact h coherentSpace_of_anticompactSpace

/-- TBE-OP-8333. A radial sequentially discrete space is well-filtered. -/
theorem disproved8333 : ¬ Curated100Frontier8333 := by
  rintro ⟨X, _, _, _, h⟩
  have := SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace (X := X)
  exact h anticompact_wellFilteredSpace

/-! ### Linearly ordered, perfectly normal and submetrizable spaces -/

/-- TBE-OP-8815. A sequentially discrete linearly ordered space is anticompact. -/
theorem disproved8815 : ¬ Curated100Frontier8815 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_orderTopology

/-- TBE-OP-9430. A perfectly normal sequentially discrete space is anticompact. -/
theorem disproved9430 : ¬ Curated100Frontier9430 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_perfectlyNormalSpace

/-- TBE-OP-10116. A submetrizable sequentially discrete space is anticompact. -/
theorem disproved10116 : ¬ Curated100Frontier10116 := by
  rintro ⟨X, _, _, _, h⟩
  exact h SequentiallyDiscreteSpace.anticompactSpace_of_submetrizableSpace

end TopologyByExample.OpenProblems.Solutions.SequentiallyDiscreteAnticompact

end
end _Consolidated_007

-- Source: SharedPeak.lean
section _Consolidated_008

/-!
# Semiregular spaces with a common maximal point over every arm

For each arm take a minimal point with two maximal successors, one private
and one shared by all arms. The upper-set topology is semiregular because
the maximal successors distinguish the order. A monotone self-map either
fixes the shared point or fixes a point on the arm containing its image.
With two arms the minima cannot be separated. With countably many arms,
any refinement of the cover by arms has infinite multiplicity at the
shared point.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SharedPeak

open FrontierMined Topology.IsUpperSet

private inductive Crown (I : Type)
  | base (i : I)
  | leaf (i : I)
  | peak
  deriving Countable

open Crown

variable {I : Type}

private def below : Crown I → Crown I → Prop
  | base i, base j => i = j
  | base i, leaf j => i = j
  | base _, peak => True
  | leaf i, leaf j => i = j
  | peak, peak => True
  | _, _ => False

private instance : PartialOrder (Crown I) where
  le := below
  le_refl x := by cases x <;> simp [below]
  le_trans x y z h k := by
    cases x <;> cases y <;> cases z <;> simp only [below] at h k ⊢ <;> exact h.trans k
  le_antisymm x y h k := by
    cases x <;> cases y <;> simp only [below] at h k <;> simp [h]

private instance : TopologicalSpace (Crown I) := Topology.upperSet _
private instance : Topology.IsUpperSet (Crown I) := ⟨rfl⟩

private theorem peak_max : IsMax (peak : Crown I) := by
  intro x h
  cases x <;> first | exact le_rfl | exact False.elim h

private theorem leaf_max (i : I) : IsMax (leaf i) := by
  intro x h
  cases x with
  | leaf j => exact (show i = j from h).symm
  | _ => exact False.elim h

private theorem cone_open (x : Crown I) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem cone_regular (x : Crown I) : interior (closure (Ici x)) = Ici x := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (cone_open x))
  intro y hy
  have h (z : Crown I) (hz : IsMax z) (hyz : y ≤ z) : x ≤ z := by
    have hcl := interior_subset (isOpen_iff_isUpperSet.mp isOpen_interior hyz hy)
    obtain ⟨w, hw, hx⟩ := mem_closure_iff.mp hcl _ (cone_open z) self_mem_Ici
    exact le_trans hx (hz hw)
  cases y with
  | peak => exact h _ peak_max le_rfl
  | leaf i => exact h _ (leaf_max i) le_rfl
  | base i =>
    have a := h _ (leaf_max i) rfl
    have b := h _ peak_max trivial
    cases x with
    | base j => exact a
    | leaf j => exact False.elim b
    | peak => exact False.elim a

private instance : SemiregularSpace (Crown I) where
  isTopologicalBasis :=
    isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h ▸ isOpen_interior)
      fun x _ hx ho ↦ ⟨Ici x, cone_regular x, self_mem_Ici,
        fun _ hy ↦ isOpen_iff_isUpperSet.mp ho hy hx⟩

private instance : FixedPointProperty (Crown I) where
  out f hf := by
    have hm : Monotone f := fun _ _ h ↦ specializes_iff_le.mp ((specializes_iff_le.mpr h).map hf)
    cases he : f peak with
    | peak => exact ⟨_, he⟩
    | base i =>
      have h := hm (show base i ≤ peak from trivial)
      rw [he] at h
      refine ⟨base i, ?_⟩
      cases hx : f (base i) <;> rw [hx] at h
      · exact congrArg base h
      · exact False.elim h
      · exact False.elim h
    | leaf i =>
      have h := hm (show base i ≤ peak from trivial)
      rw [he] at h
      cases hx : f (base i) <;> rw [hx] at h
      · exact ⟨_, hx.trans (congrArg base h)⟩
      · have he' := hx.trans (congrArg leaf h)
        have h' := hm (show base i ≤ leaf i from rfl)
        rw [he'] at h'
        exact ⟨_, le_antisymm (leaf_max i h') h'⟩
      · exact False.elim h

private theorem arm_finite (i : I) : (Ici (base i)).Finite := by
  refine ((finite_singleton (peak : Crown I)).insert (leaf i) |>.insert (base i)).subset ?_
  intro x hx
  cases x with
  | base j => exact Or.inl (congrArg base (show i = j from hx).symm)
  | leaf j => exact Or.inr (Or.inl (congrArg leaf (show i = j from hx).symm))
  | peak => exact Or.inr (Or.inr rfl)

private theorem in_arm [Nonempty I] (x : Crown I) : ∃ i, x ∈ Ici (base i) := by
  cases x with
  | base i => exact ⟨i, self_mem_Ici⟩
  | leaf i => exact ⟨i, rfl⟩
  | peak => exact ⟨Classical.arbitrary I, trivial⟩

private instance [Nonempty I] : WeaklyLocallyCompactSpace (Crown I) where
  exists_compact_mem_nhds x := by
    obtain ⟨i, hi⟩ := in_arm x
    exact ⟨_, (arm_finite i).isCompact, (cone_open _).mem_nhds hi⟩

private abbrev Two := Crown Bool
private abbrev Many := Crown ℕ

private instance : Finite Two := by
  apply finite_univ_iff.mp
  exact (finite_iUnion (fun i : Bool ↦ arm_finite i)).subset fun x _ ↦ mem_iUnion.mpr (in_arm x)

private instance : HereditarilyParacompactSpace Two := ⟨fun _ ↦ inferInstance⟩

private theorem not_normal : ¬NormalSpace Two := by
  intro h
  have hc (i : Bool) : IsClosed ({base i} : Set Two) := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_isUpperSet.mpr
    rintro x y hxy hx he
    rw [show y = base i from he] at hxy
    cases x with
    | base j => exact hx (congrArg base hxy)
    | _ => exact False.elim hxy
  obtain ⟨U, V, hu, hv, h₁, h₂, hd⟩ := normal_separation (hc false) (hc true) (by simp)
  exact hd.notMem_of_mem_left (isOpen_iff_isUpperSet.mp hu
    (show base false ≤ peak from trivial) (h₁ rfl))
    (isOpen_iff_isUpperSet.mp hv (show base true ≤ peak from trivial) (h₂ rfl))

private theorem not_complete : ¬CompletelyNormalSpace Two := fun _ ↦ not_normal inferInstance
private theorem not_full : ¬FullyT4Space Two := fun _ ↦ not_normal inferInstance

private theorem not_countablyMeta : ¬CountablyMetacompactSpace Many := by
  intro h
  let U := range fun i : ℕ ↦ Ici (base i)
  have ho : ∀ u ∈ U, IsOpen u := by rintro _ ⟨i, rfl⟩; exact cone_open _
  have hc : ⋃₀ U = Set.univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (in_arm x)
  obtain ⟨V, hv, he, hf, hr⟩ := h.pointFinite_refinement U (countable_range _) ho hc
  have hchoose (i : ℕ) : ∃ v : V, base i ∈ v.val := by
    obtain ⟨v, h₁, h₂⟩ := mem_sUnion.mp (show base i ∈ ⋃₀ V by rw [he]; trivial)
    exact ⟨⟨v, h₁⟩, h₂⟩
  choose g hg using hchoose
  have hi : Function.Injective g := by
    intro i j e
    obtain ⟨_, ⟨k, rfl⟩, hsub⟩ := hr _ (g i).property
    have h₁ : k = i := hsub (hg i)
    have h₂ : k = j := hsub (by rw [e]; exact hg j : base j ∈ (g i).val)
    exact h₁.symm.trans h₂
  apply infinite_range_of_injective hi
  refine (hf peak).subset ?_
  rintro _ ⟨i, rfl⟩
  exact isOpen_iff_isUpperSet.mp (hv _ (g i).property) (show base i ≤ peak from trivial) (hg i)

private theorem not_meta : ¬MetacompactSpace Many := fun _ ↦ not_countablyMeta inferInstance
private theorem not_countablyPara : ¬CountablyParacompactSpace Many :=
  fun _ ↦ not_countablyMeta inferInstance

private theorem small : #Many < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum

public section

/-- TBE-OP-8065. Countable, semiregular, not countably metacompact. -/
theorem op8065 : Curated100Frontier8065 :=
  ⟨Many, inferInstance, inferInstance, inferInstance, not_countablyMeta⟩

/-- TBE-OP-8477. Semiregular, σ-compact, weakly locally compact, not countably metacompact. -/
theorem op8477 : Curated100Frontier8477 :=
  ⟨Many, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_countablyMeta⟩

/-- TBE-OP-8493. Semiregular, σ-compact, not countably metacompact. -/
theorem op8493 : Curated100Frontier8493 :=
  ⟨Many, inferInstance, inferInstance, inferInstance, not_countablyMeta⟩

/-- TBE-OP-8622. Size below the continuum, semiregular, not metacompact. -/
theorem op8622 : Curated100Frontier8622 :=
  ⟨Many, inferInstance, small, inferInstance, not_meta⟩

/-- TBE-OP-8669. Size below the continuum, semiregular, not countably metacompact. -/
theorem op8669 : Curated100Frontier8669 :=
  ⟨Many, inferInstance, small, inferInstance, not_countablyMeta⟩

/-- TBE-OP-9212. Hereditarily paracompact, semiregular, not completely normal. -/
theorem op9212 : Curated100Frontier9212 :=
  ⟨Two, inferInstance, inferInstance, inferInstance, not_complete⟩

/-- TBE-OP-9276. Finite, semiregular, not fully $T_4$. -/
theorem op9276 : Curated100Frontier9276 :=
  ⟨Two, inferInstance, inferInstance, inferInstance, not_full⟩

/-- TBE-OP-9481. Semiregular, σ-compact, weakly locally compact, not countably paracompact. -/
theorem op9481 : Curated100Frontier9481 :=
  ⟨Many, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_countablyPara⟩

/-- TBE-OP-9652. Hereditarily paracompact, semiregular, not normal. -/
theorem op9652 : Curated100Frontier9652 :=
  ⟨Two, inferInstance, inferInstance, inferInstance, not_normal⟩

/-- TBE-OP-9815. Fixed-point property, semiregular, not countably paracompact. -/
theorem op9815 : Curated100Frontier9815 :=
  ⟨Many, inferInstance, inferInstance, inferInstance, not_countablyPara⟩

/-- TBE-OP-10221. Fixed-point property, semiregular, not normal. -/
theorem op10221 : Curated100Frontier10221 :=
  ⟨Two, inferInstance, inferInstance, inferInstance, not_normal⟩

/-- TBE-OP-10381. Fixed-point property, semiregular, not countably metacompact. -/
theorem op10381 : Curated100Frontier10381 :=
  ⟨Many, inferInstance, inferInstance, inferInstance, not_countablyMeta⟩

/-- TBE-OP-10498. Finite, semiregular, not completely normal. -/
theorem op10498 : Curated100Frontier10498 :=
  ⟨Two, inferInstance, inferInstance, inferInstance, not_complete⟩

end

end TopologyByExample.OpenProblems.Solutions.SharedPeak

end _Consolidated_008

-- Source: SigmaGroup/SigmaCases.lean
section _Consolidated_009

/-!
# Catalogue applications of a countably compact group with countable supports

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SigmaGroup

open FrontierMined TopologyByExample.SigmaProduct

private theorem no_sigmaCompact : ¬(SigmaCompactSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_lindelof
  exact inferInstance

private theorem has_bihomogeneous : BihomogeneousSpace LargeIndex.Space := by
  have := LargeIndex.has_admitsTopologicalGroupStructure
  exact PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

private theorem has_homogeneous : HomogeneousSpace LargeIndex.Space := by
  have := has_bihomogeneous
  exact PolishSpaces.bihomogeneous_homogeneous

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_lindelof
  exact inferInstance

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem no_sigmaLocallyFiniteBase : ¬(SigmaLocallyFiniteBase LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_firstCountable
  exact inferInstance

private theorem has_sequential : SequentialSpace LargeIndex.Space := by
  have := LargeIndex.has_frechetUrysohn
  exact inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace LargeIndex.Space := by
  have := LargeIndex.has_totallySeparated
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_separable
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_fullyT4 : ¬(FullyT4Space LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_paracompact
  exact FullyT4Space.paracompactSpace

private theorem no_locallyCompact : ¬(LocallyCompactSpace LargeIndex.Space) := by
  intro h
  apply LargeIndex.no_weaklyLocallyCompact
  exact weaklyLocallyCompactSpace_of_locallyCompactSpace

private theorem has_radial : RadialSpace LargeIndex.Space := by
  have := LargeIndex.has_frechetUrysohn
  exact CompactHausdorff.frechetUrysohn_radial

private theorem has_sober : SoberSpace LargeIndex.Space := by
  have := LargeIndex.has_t2
  exact soberSpace_of_t2Space

private theorem no_coreCompact : ¬(CoreCompactSpace LargeIndex.Space) := by
  intro h
  have := has_sober
  apply no_locallyCompact
  exact locallyCompactSpace_of_sober_of_coreCompact

private theorem has_pseudocompact : PseudocompactSpace LargeIndex.Space := by
  have := LargeIndex.has_countablyCompact
  exact inferInstance

private theorem no_locallyRelativelyCompact : ¬(LocallyRelativelyCompactSpace LargeIndex.Space)
    := by
  intro h
  apply LargeIndex.no_weaklyLocallyCompact
  exact inferInstance

/-- TBE-OP-6912 follows from the countable support subgroup of a Boolean cube. -/
theorem op6912 : Curated100Frontier6912 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_sigmaCompact⟩

/-- TBE-OP-7206 follows from the countable support subgroup of a Boolean cube. -/
theorem op7206 : Curated100Frontier7206 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_sigmaCompact⟩

/-- TBE-OP-7493 follows from the countable support subgroup of a Boolean cube. -/
theorem op7493 : Curated100Frontier7493 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_hereditarilyLindelof⟩

/-- TBE-OP-7506 follows from the countable support subgroup of a Boolean cube. -/
theorem op7506 : Curated100Frontier7506 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_totallySeparated, LargeIndex.no_realcompact⟩

/-- TBE-OP-7602 follows from the countable support subgroup of a Boolean cube. -/
theorem op7602 : Curated100Frontier7602 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7610 follows from the countable support subgroup of a Boolean cube. -/
theorem op7610 : Curated100Frontier7610 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countableTightness, no_hereditarilyParacompact⟩

/-- TBE-OP-7616 follows from the countable support subgroup of a Boolean cube. -/
theorem op7616 : Curated100Frontier7616 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7624 follows from the countable support subgroup of a Boolean cube. -/
theorem op7624 : Curated100Frontier7624 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countableTightness, LargeIndex.no_perfectlyNormal⟩

/-- TBE-OP-7650 follows from the countable support subgroup of a Boolean cube. -/
theorem op7650 : Curated100Frontier7650 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_sequential, LargeIndex.no_completelyNormal⟩

/-- TBE-OP-7653 follows from the countable support subgroup of a Boolean cube. -/
theorem op7653 : Curated100Frontier7653 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, no_hereditarilyParacompact⟩

/-- TBE-OP-7654 follows from the countable support subgroup of a Boolean cube. -/
theorem op7654 : Curated100Frontier7654 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_hereditarilyParacompact⟩

/-- TBE-OP-7678 follows from the countable support subgroup of a Boolean cube. -/
theorem op7678 : Curated100Frontier7678 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, LargeIndex.no_perfectlyNormal⟩

/-- TBE-OP-7682 follows from the countable support subgroup of a Boolean cube. -/
theorem op7682 : Curated100Frontier7682 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, LargeIndex.no_completelyNormal⟩

/-- TBE-OP-7697 follows from the countable support subgroup of a Boolean cube. -/
theorem op7697 : Curated100Frontier7697 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, LargeIndex.no_completelyNormal⟩

/-- TBE-OP-7701 follows from the countable support subgroup of a Boolean cube. -/
theorem op7701 : Curated100Frontier7701 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, LargeIndex.no_firstCountable⟩

/-- TBE-OP-7750 follows from the countable support subgroup of a Boolean cube. -/
theorem op7750 : Curated100Frontier7750 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, has_totallyDisconnected,
    LargeIndex.no_realcompact⟩

/-- TBE-OP-7764 follows from the countable support subgroup of a Boolean cube. -/
theorem op7764 : Curated100Frontier7764 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_hereditarilySeparable⟩

/-- TBE-OP-7778 follows from the countable support subgroup of a Boolean cube. -/
theorem op7778 : Curated100Frontier7778 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_totallySeparated,
    LargeIndex.no_realcompact⟩

/-- TBE-OP-7779 follows from the countable support subgroup of a Boolean cube. -/
theorem op7779 : Curated100Frontier7779 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    LargeIndex.no_separable⟩

/-- TBE-OP-7782 follows from the countable support subgroup of a Boolean cube. -/
theorem op7782 : Curated100Frontier7782 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_sequential, no_hereditarilyParacompact⟩

/-- TBE-OP-7790 follows from the countable support subgroup of a Boolean cube. -/
theorem op7790 : Curated100Frontier7790 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_totallyDisconnected, LargeIndex.no_realcompact⟩

/-- TBE-OP-7811 follows from the countable support subgroup of a Boolean cube. -/
theorem op7811 : Curated100Frontier7811 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countableTightness, no_fullyT4⟩

/-- TBE-OP-7870 follows from the countable support subgroup of a Boolean cube. -/
theorem op7870 : Curated100Frontier7870 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countablyCompact, no_locallyCompact⟩

/-- TBE-OP-7894 follows from the countable support subgroup of a Boolean cube. -/
theorem op7894 : Curated100Frontier7894 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure, has_radial,
    no_hereditarilyParacompact⟩

/-- TBE-OP-7915 follows from the countable support subgroup of a Boolean cube. -/
theorem op7915 : Curated100Frontier7915 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7951 follows from the countable support subgroup of a Boolean cube. -/
theorem op7951 : Curated100Frontier7951 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_countablyCompact, has_homogeneous,
    no_coreCompact⟩

/-- TBE-OP-7960 follows from the countable support subgroup of a Boolean cube. -/
theorem op7960 : Curated100Frontier7960 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_countablyCompact, has_homogeneous,
    LargeIndex.no_weaklyLocallyCompact⟩

/-- TBE-OP-7973 follows from the countable support subgroup of a Boolean cube. -/
theorem op7973 : Curated100Frontier7973 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_pseudocompact, LargeIndex.no_weaklyLocallyCompact⟩

/-- TBE-OP-7974 follows from the countable support subgroup of a Boolean cube. -/
theorem op7974 : Curated100Frontier7974 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure, has_radial,
    no_fullyT4⟩

/-- TBE-OP-7975 follows from the countable support subgroup of a Boolean cube. -/
theorem op7975 : Curated100Frontier7975 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, no_hereditarilySeparable⟩

/-- TBE-OP-7984 follows from the countable support subgroup of a Boolean cube. -/
theorem op7984 : Curated100Frontier7984 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_coreCompact⟩

/-- TBE-OP-7995 follows from the countable support subgroup of a Boolean cube. -/
theorem op7995 : Curated100Frontier7995 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, LargeIndex.no_separable⟩

/-- TBE-OP-8002 follows from the countable support subgroup of a Boolean cube. -/
theorem op8002 : Curated100Frontier8002 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_sequential, no_fullyT4⟩

/-- TBE-OP-8049 follows from the countable support subgroup of a Boolean cube. -/
theorem op8049 : Curated100Frontier8049 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, no_fullyT4⟩

/-- TBE-OP-8106 follows from the countable support subgroup of a Boolean cube. -/
theorem op8106 : Curated100Frontier8106 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_countablyCompact, has_homogeneous,
    no_locallyCompact⟩

/-- TBE-OP-8146 follows from the countable support subgroup of a Boolean cube. -/
theorem op8146 : Curated100Frontier8146 :=
  ⟨LargeIndex.Space, inferInstance, has_homogeneous, LargeIndex.has_sequentiallyCompact,
    no_locallyCompact⟩

/-- TBE-OP-8186 follows from the countable support subgroup of a Boolean cube. -/
theorem op8186 : Curated100Frontier8186 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, LargeIndex.no_metacompact⟩

/-- TBE-OP-8303 follows from the countable support subgroup of a Boolean cube. -/
theorem op8303 : Curated100Frontier8303 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_countablyCompact, has_homogeneous,
    no_locallyRelativelyCompact⟩

/-- TBE-OP-8307 follows from the countable support subgroup of a Boolean cube. -/
theorem op8307 : Curated100Frontier8307 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure, has_radial,
    LargeIndex.no_completelyNormal⟩

/-- TBE-OP-8351 follows from the countable support subgroup of a Boolean cube. -/
theorem op8351 : Curated100Frontier8351 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_normal, LargeIndex.no_paracompact⟩

/-- TBE-OP-8386 follows from the countable support subgroup of a Boolean cube. -/
theorem op8386 : Curated100Frontier8386 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_countableTightness, LargeIndex.no_metacompact⟩

/-- TBE-OP-8541 follows from the countable support subgroup of a Boolean cube. -/
theorem op8541 : Curated100Frontier8541 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_frechetUrysohn, LargeIndex.no_firstCountable⟩

/-- TBE-OP-8904 follows from the countable support subgroup of a Boolean cube. -/
theorem op8904 : Curated100Frontier8904 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    has_sequential, LargeIndex.no_metacompact⟩

/-- TBE-OP-9294 follows from the countable support subgroup of a Boolean cube. -/
theorem op9294 : Curated100Frontier9294 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_normal, LargeIndex.no_metacompact⟩

/-- TBE-OP-9316 follows from the countable support subgroup of a Boolean cube. -/
theorem op9316 : Curated100Frontier9316 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure,
    LargeIndex.has_sequentiallyCompact, LargeIndex.no_weightAtMostC⟩

/-- TBE-OP-9320 follows from the countable support subgroup of a Boolean cube. -/
theorem op9320 : Curated100Frontier9320 :=
  ⟨LargeIndex.Space, inferInstance, LargeIndex.has_admitsTopologicalGroupStructure, has_radial,
    LargeIndex.no_metacompact⟩

end TopologyByExample.OpenProblems.Solutions.SigmaGroup

end
end _Consolidated_009

-- Source: SphereSigns.lean
section _Consolidated_010

/-!
# A finite model of the two-sphere

Record the signs of the nonzero coordinates of a point on the unit sphere.
The finite space of sign patterns carries the upper set topology for
inclusion of signed supports. We prove that every continuous family of
patterns over a metric space lifts to the sphere, even with a prescribed
lift on a nonempty closed subset.

For each positive or negative part, use Tietze extension to keep the
prescribed values and impose zeros wherever this sign is absent. Add
distance to that closed set to ensure strict positivity elsewhere. Then
subtract the negative parts from the positive ones and normalize.

Lifting loops with endpoints prescribed proves simple connectivity.
Lifting homotopies relative to the ends and boundary of a cube detects
the nontrivial higher homotopy of the sphere.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Metric
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.SphereSigns

open FrontierMined Topology.IsUpperSet

private abbrev E := EuclideanSpace ℝ (Fin 3)
private abbrev S := EuclSphere 2
private abbrev Tag := Fin 3 × Bool

private def signs (x : S) : Set Tag :=
  {p | if p.2 then 0 < x.val p.1 else 0 < -x.val p.1}

private abbrev X := range signs
private instance : TopologicalSpace X := Topology.upperSet _
private instance : Topology.IsUpperSet X := ⟨rfl⟩

private def q : C(S, X) where
  toFun x := ⟨signs x, mem_range_self _⟩
  continuous_toFun := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    have ho (p : Tag) : IsOpen {y : S | p ∈ signs y} := by
      rcases p with ⟨i, t⟩
      have h : Continuous fun y : S ↦ y.val i :=
        (PiLp.continuous_apply 2 (fun _ : Fin 3 ↦ ℝ) i).comp continuous_subtypeVal
      cases t
      · exact isOpen_lt continuous_const h.neg
      · exact isOpen_lt continuous_const h
    have hi := (signs x).toFinite.isOpen_biInter (f := fun p ↦ {y | p ∈ signs y}) fun p _ ↦ ho p
    refine Filter.mem_of_superset (hi.mem_nhds (mem_iInter₂.mpr (fun _ h ↦ h))) ?_
    intro y hy
    exact isOpen_iff_isUpperSet.mp hu (show signs x ⊆ signs y from fun _ hp ↦
      mem_iInter₂.mp hy _ hp) hx

private theorem surj : Function.Surjective q := by
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl⟩

variable {A : Type} [MetricSpace A] {D : Set A}

private theorem part (hd : IsClosed D) (hn : D.Nonempty) {f : A → ℝ}
    (hf : ContinuousOn f D) (ho : IsOpen {x | 0 < f x}) :
    ∃ g : C(A, ℝ), (∀ x ∈ D, g x = max (f x) 0) ∧
      (∀ x, 0 < f x → 0 < g x) ∧ ∀ x, f x ≤ 0 → g x = 0 := by
  let Z := {x | 0 < f x}ᶜ
  let K := D ∪ Z
  have hk : IsClosed K := hd.union ho.isClosed_compl
  have hne : K.Nonempty := hn.mono subset_union_left
  have hc : ContinuousOn (fun x ↦ max (f x) 0) K := by
    refine (hf.sup (continuousOn_const (c := (0 : ℝ)))).union_of_isClosed ?_ hd ho.isClosed_compl
    exact continuousOn_const.congr fun _ hx ↦ max_eq_right (le_of_not_gt hx)
  let F : C(K, ℝ) := ⟨_, continuousOn_iff_continuous_domRestrict.mp hc⟩
  obtain ⟨G, he⟩ := ContinuousMap.exists_restrict_eq hk F
  let g : C(A, ℝ) := ⟨fun x ↦ |G x| + infDist x K,
    G.continuous.abs.add (continuous_infDist_pt _)⟩
  have eq (x : A) (hx : x ∈ K) : g x = max (f x) 0 := by
    have e : G x = max (f x) 0 := DFunLike.congr_fun he ⟨x, hx⟩
    change |G x| + infDist x K = _
    rw [e, infDist_zero_of_mem hx, add_zero, abs_of_nonneg (le_max_right _ _)]
  refine ⟨g, fun x hx ↦ eq x (.inl hx), ?_, ?_⟩
  · intro x hx
    by_cases h : x ∈ K
    · rw [eq x h, max_eq_left hx.le]
      exact hx
    exact add_pos_of_nonneg_of_pos (abs_nonneg _) ((hk.notMem_iff_infDist_pos hne).mp h)
  · intro x hx
    exact (eq x (.inr (not_lt.mpr hx))).trans (max_eq_right hx)

private theorem coord (hd : IsClosed D) (hn : D.Nonempty) {f : A → ℝ}
    (hf : ContinuousOn f D) (hp : IsOpen {x | 0 < f x}) (hm : IsOpen {x | 0 < -f x}) :
    ∃ g : C(A, ℝ), EqOn g f D ∧ ∀ x,
      (0 < g x ↔ 0 < f x) ∧ (0 < -g x ↔ 0 < -f x) := by
  obtain ⟨p, ep, pp, zp⟩ := part hd hn hf hp
  obtain ⟨m, em, pm, zm⟩ := part hd hn hf.neg hm
  refine ⟨p - m, ?_, fun x ↦ ?_⟩
  · intro x hx
    change p x - m x = f x
    rw [ep x hx, em x hx, Pi.neg_apply]
    rcases le_total 0 (f x) with h | h
    · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), sub_zero]
    · rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), zero_sub, neg_neg]
  · simp only [ContinuousMap.sub_apply]
    rcases lt_trichotomy 0 (f x) with h | h | h
    · have := pp x h
      rw [zm x (neg_nonpos.mpr h.le)]
      constructor <;> constructor <;> intro <;> linarith
    · rw [zp x h.ge, zm x (neg_nonpos.mpr h.le)]
      simp [h.symm]
    · have := pm x (neg_pos.mpr h)
      rw [zp x h.le]
      constructor <;> constructor <;> intro <;> linarith


private theorem lift (hd : IsClosed D) (hn : D.Nonempty) (u : C(A, X)) (v : A → S)
    (hv : ContinuousOn v D) (he : ∀ a ∈ D, q (v a) = u a) :
    ∃ g : C(A, S), EqOn g v D ∧ ∀ a, q (g a) = u a := by
  classical
  choose r hr using surj
  let f (a : A) := if a ∈ D then v a else r (u a)
  have ev (a : A) (ha : a ∈ D) : f a = v a := ite_eq_left ha
  have hf : ContinuousOn f D := hv.congr ev
  have ef (a : A) : q (f a) = u a := by
    by_cases ha : a ∈ D
    · exact (congrArg q (ev a ha)).trans (he a ha)
    · simp [f, ha, hr]
  have ho (p : Tag) : IsOpen {a | p ∈ signs (f a)} := by
    have h : IsOpen {x : X | p ∈ x.val} :=
      isOpen_iff_isUpperSet.mpr (fun _ _ h hp ↦ h hp)
    have eq : {a | p ∈ signs (f a)} = u ⁻¹' {x | p ∈ x.val} := by
      ext a
      change p ∈ (q (f a)).val ↔ p ∈ (u a).val
      rw [ef]
    rw [eq]
    exact h.preimage u.continuous
  choose w ew hw using fun i : Fin 3 ↦ coord hd hn
    (f := fun a ↦ (f a).val i)
    (((PiLp.continuous_apply 2 (fun _ : Fin 3 ↦ ℝ) i).comp
      continuous_subtypeVal).comp_continuousOn hf)
    (ho (i, true)) (ho (i, false))
  let W (a : A) : E := WithLp.toLp 2 (fun i ↦ w i a)
  have hW : Continuous W := (PiLp.continuous_toLp 2 (fun _ : Fin 3 ↦ ℝ)).comp
    (continuous_pi fun i ↦ (w i).continuous)
  have hnW (a : A) : 0 < ‖W a‖ := by
    refine norm_pos_iff.mpr ?_
    intro h
    have hz : (f a).val = 0 := by
      ext i
      have e : w i a = 0 := congrArg (fun v : E ↦ v i) h
      have h₁ := (hw i a).1
      have h₂ := (hw i a).2
      rw [e] at h₁ h₂
      change (f a).val i = 0
      exact le_antisymm (le_of_not_gt (fun hp ↦ (lt_irrefl _) (h₁.mpr hp)))
        (le_of_not_gt (fun hn ↦ by simpa using h₂.mpr (neg_pos.mpr hn)))
    have eq := mem_sphere_zero_iff_norm.mp (f a).property
    simp [hz] at eq
  let g : C(A, S) := ⟨fun a ↦ ⟨‖W a‖⁻¹ • W a, mem_sphere_zero_iff_norm.mpr (by
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr (hnW a)),
        inv_mul_cancel₀ (hnW a).ne'])⟩,
    ((hW.norm.inv₀ (fun a ↦ (hnW a).ne')).smul hW).subtype_mk _⟩
  refine ⟨g, ?_, fun a ↦ ?_⟩
  · intro a ha
    have eq : W a = (f a).val := by ext i; exact ew i ha
    apply Subtype.ext
    change ‖W a‖⁻¹ • W a = (v a).val
    rw [eq, ev a ha, mem_sphere_zero_iff_norm.mp (v a).property, inv_one, one_smul]
  · rw [← ef a]
    apply Subtype.ext
    ext ⟨i,t⟩
    have hp := inv_pos.mpr (hnW a)
    cases t
    · change 0 < -(‖W a‖⁻¹ * w i a) ↔ 0 < -(f a).val i
      rw [← mul_neg, mul_pos_iff_of_pos_left hp]
      exact (hw i a).2
    · change 0 < ‖W a‖⁻¹ * w i a ↔ 0 < (f a).val i
      rw [mul_pos_iff_of_pos_left hp]
      exact (hw i a).1


private instance : SimplyConnectedSpace X := by
  have : SimplyConnectedSpace S := CWManifolds.sphere_simplyConnected
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨surj.pathConnectedSpace q.continuous, fun x p ↦ ?_⟩
  obtain ⟨b, rfl⟩ := surj x
  have he : ∀ t ∈ ({0,1} : Set I), q b = p.toContinuousMap t := by
    rintro _ (rfl | h)
    · exact p.source.symm
    · rw [mem_singleton_iff.mp h]
      exact p.target.symm
  obtain ⟨g, eg, hg⟩ := lift (Set.toFinite _).isClosed ⟨0, by simp⟩ p.toContinuousMap
    (fun _ ↦ b) continuousOn_const he
  let l : Path b b := ⟨g, eg (by simp), eg (by simp)⟩
  have e : l.map q.continuous = p := by ext1; exact funext hg
  rw [← e]
  exact (SimplyConnectedSpace.paths_homotopic l (Path.refl b)).map q

private theorem reflects [Nonempty A] (hd : IsClosed D) {u v : C(A, S)} {b : S}
    (hu : ∀ x ∈ D, u x = b) (hv : ∀ x ∈ D, v x = b)
    (h : (q.comp u).HomotopicRel (q.comp v) D) : u.HomotopicRel v D := by
  classical
  obtain ⟨H⟩ := h
  let B := {p : I × A | p.1 = 0}
  let C := {p : I × A | p.1 = 1}
  let T := (Prod.snd : I × A → A) ⁻¹' D
  let F (p : I × A) := if p.1 = 1 then v p.2 else u p.2
  have hB : IsClosed B := isClosed_singleton.preimage continuous_fst
  have hC : IsClosed C := isClosed_singleton.preimage continuous_fst
  have hT : IsClosed T := hd.preimage continuous_snd
  have eB (p : I × A) (hp : p ∈ B) : F p = u p.2 := by
    simp [F, show p.1 = 0 from hp]
  have eC (p : I × A) (hp : p ∈ C) : F p = v p.2 :=
    ite_eq_left (show p.1 = 1 from hp)
  have eT (p : I × A) (hp : p ∈ T) : F p = u p.2 := by
    simp [F, hu _ hp, hv _ hp]
  have hf : ContinuousOn F (B ∪ T ∪ C) :=
    ((u.continuous.comp continuous_snd).continuousOn.congr (fun p hp ↦
      Or.elim hp (eB p) (eT p))).union_of_isClosed
        ((v.continuous.comp continuous_snd).continuousOn.congr eC) (hB.union hT) hC
  have eq : ∀ p ∈ B ∪ T ∪ C, q (F p) = H.toContinuousMap p := by
    rintro ⟨t,x⟩ ((ht | hx) | ht)
    · rw [eB _ ht, show t = 0 from ht]
      exact (H.map_zero_left x).symm
    · rw [eT _ hx]
      exact (H.prop' t x hx).symm
    · rw [eC _ ht, show t = 1 from ht]
      exact (H.map_one_left x).symm
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨g, eg, -⟩ := lift ((hB.union hT).union hC)
    ⟨(0, a), .inl (.inl rfl)⟩ H.toContinuousMap F hf eq
  exact ⟨{
    toContinuousMap := g
    map_zero_left := fun x ↦ (eg (.inl (.inl rfl))).trans (eB (0,x) rfl)
    map_one_left := fun x ↦ (eg (.inr rfl)).trans (eC (1,x) rfl)
    prop' := fun t x hx ↦ (eg (.inl (.inr hx))).trans (eT (t,x) hx) }⟩

private theorem higher : ¬AsphericalSpace X := by
  intro he
  apply CWManifolds.sphere_not_aspherical
  refine ⟨fun b n hn ↦ ⟨fun p r ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ p r fun u v ↦ Quotient.sound ?_
  let proj (w : GenLoop (Fin n) S b) : GenLoop (Fin n) X (q b) :=
    ⟨q.comp w.val, fun t ht ↦ congrArg q (w.property t ht)⟩
  have eq := (he.out (q b) n hn).elim
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (q b)) (proj u))
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (q b)) (proj v))
  have hd : IsClosed (Cube.boundary (Fin n)) := by
    have h : Cube.boundary (Fin n) =
        ⋃ i : Fin n, (fun x : Fin n → I ↦ x i) ⁻¹' {0, 1} := by
      ext x
      simp [Cube.boundary]
    rw [h]
    exact isClosed_iUnion_of_finite fun i ↦ (Set.toFinite _).isClosed.preimage (continuous_apply i)
  exact reflects hd u.property v.property (Quotient.exact eq)

private theorem not_contr : ¬ContractibleSpace X := fun _ ↦
  higher CWComplexes.contractible_aspherical


private instance : PSpace X where
  isOpen_of_isGδ S hs := by
    obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
    exact isOpen_iInter hu

private instance : ScatteredSpace X where
  eq_empty_of_preperfect U h := by
    by_contra hs
    obtain ⟨x, hx, hm⟩ := U.toFinite.exists_maximal (ne_empty_iff_nonempty.mp hs)
    have ho : IsOpen (Ici x) := isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
    obtain ⟨y, ⟨hy, hys⟩, ne⟩ := accPt_iff_nhds.mp (h x hx) _ (ho.mem_nhds self_mem_Ici)
    exact ne (le_antisymm (hm hys hy) hy)

private theorem small : #X < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum

public section

/-- TBE-OP-8643. Finite, not aspherical. -/
theorem op8643 : Curated100Frontier8643 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-9462. Admitting a countable dispersion set, not aspherical. -/
theorem op9462 : Curated100Frontier9462 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-9740. Countable, not aspherical. -/
theorem op9740 : Curated100Frontier9740 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-10154. Size below the continuum, not aspherical. -/
theorem op10154 : Curated100Frontier10154 :=
  ⟨X, inferInstance, small, higher⟩

/-- TBE-OP-10156. A $P$-space, not aspherical. -/
theorem op10156 : Curated100Frontier10156 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-10158. Not aspherical, not admitting a nontrivial convergent sequence. -/
theorem op10158 : Curated100Frontier10158 :=
  ⟨X, inferInstance, higher, CompactHausdorff.finite_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10180. Alexandrov, not aspherical. -/
theorem op10180 : Curated100Frontier10180 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-10182. Anticompact, not aspherical. -/
theorem op10182 : Curated100Frontier10182 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-10246. Finite, simply connected, not contractible. -/
theorem op10246 : Curated100Frontier10246 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_contr⟩

/-- TBE-OP-10511. Noetherian, not aspherical. -/
theorem op10511 : Curated100Frontier10511 :=
  ⟨X, inferInstance, inferInstance, higher⟩

/-- TBE-OP-10785. A $P$-space, simply connected, not contractible. -/
theorem op10785 : Curated100Frontier10785 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_contr⟩

/-- TBE-OP-10786. Simply connected, not contractible, no nontrivial convergent sequence. -/
theorem op10786 : Curated100Frontier10786 :=
  ⟨X, inferInstance, inferInstance, not_contr,
    CompactHausdorff.finite_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10815. Alexandrov, simply connected, not contractible. -/
theorem op10815 : Curated100Frontier10815 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_contr⟩

/-- TBE-OP-10818. Anticompact, simply connected, not contractible. -/
theorem op10818 : Curated100Frontier10818 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_contr⟩

/-- TBE-OP-10907. Scattered, not aspherical. -/
theorem op10907 : Curated100Frontier10907 :=
  ⟨X, inferInstance, inferInstance, higher⟩

end

end TopologyByExample.OpenProblems.Solutions.SphereSigns

end _Consolidated_010

-- Source: StarWeight.lean
section _Consolidated_011

/-!
# The weight of a CW star

The centre has character strictly greater than the number of spokes.
Given one candidate neighbourhood per spoke, cut each spoke short
enough to exclude a point from the corresponding neighbourhood.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open TopologicalSpace Function
open Set hiding center
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.StarWeight

open FrontierMined CWStar

private theorem card_le (ι : Type) : #ι ≤ #(CWStar ι) := by
  apply mk_le_of_injective (f := tip)
  intro i j h
  simpa only [tip_eq, pt.injEq, and_true] using h

private theorem card : #(CWStar ℝ) = 𝔠 := by
  apply le_antisymm _ (mk_real.symm.le.trans (card_le ℝ))
  let f : CWStar ℝ → ℝ × ℝ
    | center => (0,0)
    | pt i r => (i,r.val)
  have hf : Injective f := by
    rintro (_ | ⟨i,r⟩) (_ | ⟨j,s⟩) h
    · rfl
    · exact (s.property.1.ne (congrArg Prod.snd h)).elim
    · exact (r.property.1.ne' (congrArg Prod.snd h)).elim
    · exact congrArg₂ pt (congrArg Prod.fst h) (Subtype.ext (congrArg Prod.snd h))
  simpa only [mk_prod,mk_real,lift_id,continuum_mul_self] using mk_le_of_injective hf

private theorem weight : ¬WeightAtMostContinuum (CWStar ℝ) := by
  intro h
  obtain ⟨B,hb,hcard⟩ := h.out
  obtain ⟨V,hV,-⟩ := hb.exists_subset_of_mem_open (mem_univ center) isOpen_univ
  have : Nonempty B := ⟨⟨V,hV⟩⟩
  obtain ⟨e⟩ := (Cardinal.le_def B ℝ).mp (hcard.trans_eq mk_real.symm)
  let U := Function.invFun e
  have aux (i : ℝ) : ∃ r : Ioc (0 : ℝ) 1, center ∈ (U i).val → pt i r ∈ (U i).val := by
    by_cases hi : center ∈ (U i).val
    · obtain ⟨d,hd,hs⟩ := exists_starNbhd_subset (hb.isOpen (U i).property) hi
      have hpos := lt_min (hd i) zero_lt_one
      refine ⟨⟨min (d i) 1 / 2,half_pos hpos,
        (half_lt_self hpos).le.trans (min_le_right _ _)⟩,fun _ ↦ hs ?_⟩
      exact (half_lt_self hpos).trans_le (min_le_left _ _)
    exact ⟨⟨1,zero_lt_one,le_rfl⟩,fun h' ↦ (hi h').elim⟩
  choose r hr using aux
  obtain ⟨A,ha,hc,hs⟩ := hb.exists_subset_of_mem_open (a := center)
    (show center ∈ starNbhd (fun i ↦ (r i).val) from trivial)
    (isOpen_starNbhd (fun i ↦ (r i).property.1))
  let i := e ⟨A,ha⟩
  have he : U i = ⟨A,ha⟩ := Function.leftInverse_invFun e.injective _
  have hp := hr i
  rw [he] at hp
  exact (lt_irrefl (r i).val) (hs (hp hc))

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType

private theorem large : ¬ #(CWStar J) ≤ 2 ^ 𝔠 := by
  have h : 2 ^ 𝔠 < #J := by
    rw [mk_ord_toType]
    exact Order.lt_succ _
  exact (h.trans_le (card_le J)).not_ge

private instance (ι : Type) : ContractibleSpace (CWStar ι) := CWStar.contractibleSpace

/-- TBE-OP-8534. Large CW-complex with the fixed point property. -/
public theorem op8534 : Curated100Frontier8534 :=
  ⟨CWStar J,inferInstance,cwComplexSpace,fixedPointProperty,large⟩

/-- TBE-OP-9231. The star on continuum many spokes has larger weight. -/
public theorem op9231 : Curated100Frontier9231 :=
  ⟨CWStar ℝ,inferInstance,card,cwComplexSpace,weight⟩

/-- TBE-OP-9532. Large contractible CW-complex. -/
public theorem op9532 : Curated100Frontier9532 :=
  ⟨CWStar J,inferInstance,inferInstance,cwComplexSpace,large⟩

/-- TBE-OP-9578. Large simply connected CW-complex. -/
public theorem op9578 : Curated100Frontier9578 :=
  ⟨CWStar J,inferInstance,cwComplexSpace,inferInstance,large⟩

/-- TBE-OP-10014. Contractible CW-complex of weight greater than the continuum. -/
public theorem op10014 : Curated100Frontier10014 :=
  ⟨CWStar ℝ,inferInstance,inferInstance,cwComplexSpace,weight⟩

/-- TBE-OP-10018. CW-complex of large weight with the fixed point property. -/
public theorem op10018 : Curated100Frontier10018 :=
  ⟨CWStar ℝ,inferInstance,cwComplexSpace,fixedPointProperty,weight⟩

/-- TBE-OP-10086. Simply connected CW-complex of weight greater than the continuum. -/
public theorem op10086 : Curated100Frontier10086 :=
  ⟨CWStar ℝ,inferInstance,cwComplexSpace,inferInstance,weight⟩

end TopologyByExample.OpenProblems.Solutions.StarWeight

end _Consolidated_011
