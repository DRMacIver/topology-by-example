/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.RigidTreeProperties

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
