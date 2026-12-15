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
import TopologyByExample.Spaces.OrderedRigidity
import TopologyByExample.Theorems.OrderedTreeProperties
import TopologyByExample.Theorems.OrderedCountableClosed
import TopologyByExample.Theorems.CountableObstructions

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
    (fun hh ↦ (CountableClosed.notLocallyInjectivelyPathConnected closed crowded) (@TopologyByExample.LocallyArcConnectedSpace.locallyInjectivelyPathConnectedSpace _ _ hh))⟩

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
