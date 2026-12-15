/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.CuratedPruningPass2Spaces
import TopologyByExample.Spaces.RigidWellOrderForest
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.WellOrderUpperSets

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
