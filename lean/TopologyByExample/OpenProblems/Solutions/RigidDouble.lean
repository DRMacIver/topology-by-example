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
import TopologyByExample.Spaces.RigidDoubleUltrafilter

/-!
# A rigid sequentially discrete space with two compact sheets

The construction and proofs live in `TopologyByExample.RigidDoubleUltrafilter`; this file applies
them to the catalogue statements.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.RigidDouble

open FrontierMined

private theorem witness :
    ∃ (X : Type) (_ : TopologicalSpace X), RigidDoubleUltrafilter.Profile X :=
  RigidDoubleUltrafilter.exists_space

/-- TBE-OP-6945 — rigid, sequentially discrete, not KC square. -/
public theorem op6945 : Curated100Frontier6945 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.seqDisc, h.notKCSquare⟩

/-- TBE-OP-7022 — rigid, sequentially discrete, not KC. -/
public theorem op7022 : Curated100Frontier7022 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.seqDisc, h.notKC⟩

/-- TBE-OP-7096 — rigid, sequentially discrete, not coherent. -/
public theorem op7096 : Curated100Frontier7096 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.seqDisc, h.notCoherent⟩

/-- TBE-OP-7320 — contains a copy of $\beta\mathbb{N}$, rigid, sequentially discrete. -/
public theorem op7320 : Curated100Frontier7320 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.containsBetaNat, h.rigid, h.seqDisc⟩

/-- TBE-OP-7381 — rigid, sequentially discrete, not anticompact. -/
public theorem op7381 : Curated100Frontier7381 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.seqDisc, h.notAnticompact⟩

/-- TBE-OP-7480 — rigid, unique sequential limits, not coherent. -/
public theorem op7480 : Curated100Frontier7480 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.uniqueSeqLim, h.notCoherent⟩

/-- TBE-OP-7709 — contains a copy of $\beta\mathbb{N}$, rigid, not locally relatively compact.
-/
public theorem op7709 : Curated100Frontier7709 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.containsBetaNat, h.rigid, h.notLocRelCompact⟩

/-- TBE-OP-7857 — rigid, not coherent, not strongly connected. -/
public theorem op7857 : Curated100Frontier7857 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notStronglyConnected⟩

/-- TBE-OP-7860 — contains a copy of $\beta\mathbb{N}$, rigid, not pseudocompact. -/
public theorem op7860 : Curated100Frontier7860 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.containsBetaNat, h.rigid, h.notPseudocompact⟩

/-- TBE-OP-7863 — rigid, not coherent, not path connected. -/
public theorem op7863 : Curated100Frontier7863 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notPathPreconnected⟩

/-- TBE-OP-7867 — rigid, not coherent, not connected. -/
public theorem op7867 : Curated100Frontier7867 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notPreconnected⟩

/-- TBE-OP-7961 — rigid, not coherent, not extremally disconnected. -/
public theorem op7961 : Curated100Frontier7961 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notExtremallyDisconnected⟩

/-- TBE-OP-7971 — rigid, not coherent, not ultraconnected. -/
public theorem op7971 : Curated100Frontier7971 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notUltraconnected⟩

/-- TBE-OP-8035 — contains a copy of $\beta\mathbb{N}$, rigid, not weakly locally compact. -/
public theorem op8035 : Curated100Frontier8035 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.containsBetaNat, h.rigid, h.notWeaklyLocallyCompact⟩

/-- TBE-OP-8080 — rigid, not coherent, not fully T₄. -/
public theorem op8080 : Curated100Frontier8080 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notFullyT4⟩

/-- TBE-OP-8100 — rigid, not coherent, not completely normal. -/
public theorem op8100 : Curated100Frontier8100 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notCompletelyNormal⟩

/-- TBE-OP-8210. The envelope is rigid and sober but fails coherence. -/
public theorem op8210 : Curated100Frontier8210 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.sober, h.notCoherent⟩

/-- TBE-OP-8220. Sobriety supplies well-filteredness. -/
public theorem op8220 : Curated100Frontier8220 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.wellFiltered, h.notCoherent⟩

/-- TBE-OP-8211 — rigid, not coherent, not compact. -/
public theorem op8211 : Curated100Frontier8211 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notCompact⟩

/-- TBE-OP-8212 — rigid, not coherent, not pseudocompact. -/
public theorem op8212 : Curated100Frontier8212 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notPseudocompact⟩

/-- TBE-OP-8278 — contains a copy of $\beta\mathbb{N}$, rigid, not second category. -/
public theorem op8278 : Curated100Frontier8278 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.containsBetaNat, h.rigid, not_not_intro h.meagre⟩

/-- TBE-OP-8318 — contains a copy of $\beta\mathbb{N}$, rigid, failing ccc. -/
public theorem op8318 : Curated100Frontier8318 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.containsBetaNat, h.rigid, h.notCCC⟩

/-- TBE-OP-8348 — rigid, not coherent, not second countable. -/
public theorem op8348 : Curated100Frontier8348 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notSecondCountable⟩

/-- TBE-OP-8349 — rigid, not coherent, not simply connected. -/
public theorem op8349 : Curated100Frontier8349 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notSimplyConnected⟩

/-- TBE-OP-8355 — contains a copy of $\beta\mathbb{N}$, rigid, with no nontrivial convergent
sequence. -/
public theorem op8355 : Curated100Frontier8355 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.containsBetaNat, h.rigid, h.notHasNontrivialSeq⟩

/-- TBE-OP-8429 — rigid, not coherent, not limit point compact. -/
public theorem op8429 : Curated100Frontier8429 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notLimitPointCompact⟩

/-- TBE-OP-8460 — rigid, not anticompact, with no nontrivial convergent sequence. -/
public theorem op8460 : Curated100Frontier8460 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notAnticompact, h.notHasNontrivialSeq⟩

/-- TBE-OP-8517 — rigid, not Alexandrov, not coherent. -/
public theorem op8517 : Curated100Frontier8517 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notAlexandrov, h.notCoherent⟩

/-- TBE-OP-8535 — rigid, not coherent, not contractible. -/
public theorem op8535 : Curated100Frontier8535 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notContractible⟩

/-- TBE-OP-8555 — rigid, not coherent, with no nontrivial convergent sequence. -/
public theorem op8555 : Curated100Frontier8555 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notHasNontrivialSeq⟩

/-- TBE-OP-8656 — rigid, not coherent, not countably compact. -/
public theorem op8656 : Curated100Frontier8656 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notCountablyCompact⟩

/-- TBE-OP-8715 — rigid, not coherent, without the fixed-point property. -/
public theorem op8715 : Curated100Frontier8715 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notFixedPointProperty⟩

/-- TBE-OP-8730 — contains a copy of $\beta\mathbb{N}$, rigid, not coherent. -/
public theorem op8730 : Curated100Frontier8730 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.containsBetaNat, h.rigid, h.notCoherent⟩

/-- TBE-OP-8816 — contains a copy of $\beta\mathbb{N}$, rigid, not Baire. -/
public theorem op8816 : Curated100Frontier8816 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.containsBetaNat, h.rigid, h.notBaire⟩

/-- TBE-OP-8873 — contains a copy of $\beta\mathbb{N}$, rigid, not core-compact. -/
public theorem op8873 : Curated100Frontier8873 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.containsBetaNat, h.rigid, h.notCoreCompact⟩

/-- TBE-OP-8889 — rigid, not coherent, not weakly locally compact. -/
public theorem op8889 : Curated100Frontier8889 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notWeaklyLocallyCompact⟩

/-- TBE-OP-8926 — rigid, not coherent, not σ-compact. -/
public theorem op8926 : Curated100Frontier8926 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notSigmaCompact⟩

/-- TBE-OP-8927 — rigid, not coherent, not Fréchet–Urysohn. -/
public theorem op8927 : Curated100Frontier8927 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notFrechetUrysohn⟩

/-- TBE-OP-8982 — rigid, not coherent, not scattered. -/
public theorem op8982 : Curated100Frontier8982 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notScattered⟩

/-- TBE-OP-9031 — contains a copy of $\beta\mathbb{N}$, rigid, not locally compact. -/
public theorem op9031 : Curated100Frontier9031 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.containsBetaNat, h.rigid, h.notLocallyCompact⟩

/-- TBE-OP-9162 — rigid, not coherent, not σ-locally compact. -/
public theorem op9162 : Curated100Frontier9162 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notSigmaLocallyCompact⟩

/-- TBE-OP-9286 — rigid, of size at least $\mathfrak{c}$, not coherent. -/
public theorem op9286 : Curated100Frontier9286 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.card_ge_continuum, h.notCoherent⟩

/-- TBE-OP-9288 — rigid, not coherent, not countably tight. -/
public theorem op9288 : Curated100Frontier9288 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notCountablyTight⟩

/-- TBE-OP-9289 — rigid, not coherent, not a P-space. -/
public theorem op9289 : Curated100Frontier9289 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notPSpace⟩

/-- TBE-OP-9346 — rigid, not coherent, not locally path connected. -/
public theorem op9346 : Curated100Frontier9346 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notLocallyPathConnected⟩

/-- TBE-OP-9442 — rigid, not coherent, not sequential. -/
public theorem op9442 : Curated100Frontier9442 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notSequential⟩

/-- TBE-OP-9445 — rigid, not coherent, not locally connected. -/
public theorem op9445 : Curated100Frontier9445 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notLocallyConnected⟩

/-- TBE-OP-9501 — rigid, not coherent, not sequentially compact. -/
public theorem op9501 : Curated100Frontier9501 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notSeqCompact⟩

/-- TBE-OP-9883 — rigid, not coherent, not locally compact. -/
public theorem op9883 : Curated100Frontier9883 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notLocallyCompact⟩

/-- TBE-OP-9884 — rigid, not coherent, not radial. -/
public theorem op9884 : Curated100Frontier9884 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.notCoherent, h.notRadial⟩

/-- TBE-OP-9991 — rigid, of size above $2^{\mathfrak{c}}$, not coherent. -/
public theorem op9991 : Curated100Frontier9991 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.card_gt_two_pow_continuum, h.notCoherent⟩

/-- TBE-OP-10453 — rigid, of size different from $\mathfrak{c}$, not coherent. -/
public theorem op10453 : Curated100Frontier10453 := by
  obtain ⟨X, _, h⟩ := witness
  exact ⟨X, inferInstance, h.rigid, h.card_ne_continuum, h.notCoherent⟩

end TopologyByExample.OpenProblems.Solutions.RigidDouble
