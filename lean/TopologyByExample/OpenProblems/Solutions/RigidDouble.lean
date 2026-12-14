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
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Theorems.RigidEnvelopeProperties
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.CuratedPruningPass2
import Mathlib.Order.Filter.Ultrafilter.Cardinality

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
