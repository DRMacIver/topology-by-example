/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.CuratedPruningPass2Spaces
import TopologyByExample.Spaces.OmegaOneTopNoetherian
import TopologyByExample.Theorems.WellOrderUpperSets

/-!
# Noetherian spaces on well-orders

The upper-set topology on a well-order is Noetherian, rigid and a P-space; the countable
ordinals with an upper-set endpoint are Noetherian, rigid, a P-space and not countably tight.
The reusable mathematics lives in `TopologyByExample.Theorems.WellOrderUpperSets` and
`TopologyByExample.Spaces.OmegaOneTopNoetherian`; this file applies it to the catalogue
statements.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.WellOrderTails

open FrontierMined

private abbrev Big := Topology.WithUpperSet SupercontinuumWellOrder

private theorem big : 2 ^ 𝔠 < #Big := SupercontinuumWellOrder.card_gt

private theorem weight : ¬WeightAtMostContinuum Big :=
  not_weightAtMostContinuum_withUpperSet _ ((cantor 𝔠).trans big)

private theorem continuum_example : Curated100Frontier10946 :=
  ⟨Topology.WithUpperSet ContinuumWellOrder, inferInstance, ContinuumWellOrder.card_eq,
    inferInstance, inferInstance⟩

private abbrev Last := OmegaOneTopNoetherian

private theorem tight : ¬CountablyTightSpace Last := OmegaOneTopNoetherian.not_countablyTightSpace

private theorem seq : ¬SequentialSpace Last := OmegaOneTopNoetherian.not_sequentialSpace

private theorem frechet : ¬FrechetUrysohnSpace Last :=
  OmegaOneTopNoetherian.not_frechetUrysohnSpace

private theorem first : ¬FirstCountableTopology Last :=
  OmegaOneTopNoetherian.not_firstCountableTopology

public section

/-- TBE-OP-9759. Noetherian, rigid, cardinality exceeding $2^{\mathfrak{c}}$. -/
theorem op9759 : Curated100Frontier9759 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, big.not_ge⟩

/-- TBE-OP-10194. Alexandrov, Noetherian, weight exceeding $\mathfrak{c}$. -/
theorem op10194 : Curated100Frontier10194 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10216. First countable, hereditarily Lindelöf, weight exceeding $\mathfrak{c}$. -/
theorem op10216 : Curated100Frontier10216 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10340. Noetherian, rigid, weight exceeding $\mathfrak{c}$. -/
theorem op10340 : Curated100Frontier10340 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10596. Hereditarily Lindelöf, P-space, weight exceeding $\mathfrak{c}$. -/
theorem op10596 : Curated100Frontier10596 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10597. Hereditarily Lindelöf, rigid, weight exceeding $\mathfrak{c}$. -/
theorem op10597 : Curated100Frontier10597 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10649. Alexandrov, hereditarily Lindelöf, weight exceeding $\mathfrak{c}$. -/
theorem op10649 : Curated100Frontier10649 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10775. Noetherian, rigid, cardinality at least $\mathfrak{c}$. -/
theorem op10775 : Curated100Frontier10775 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, (lt_trans (cantor _) big).not_gt⟩

/-- TBE-OP-10844. First countable, Noetherian, weight exceeding $\mathfrak{c}$. -/
theorem op10844 : Curated100Frontier10844 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10864. Noetherian, P-space, weight exceeding $\mathfrak{c}$. -/
theorem op10864 : Curated100Frontier10864 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10881. Hereditarily Lindelöf, rigid, cardinality exceeding $2^{\mathfrak{c}}$. -/
theorem op10881 : Curated100Frontier10881 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, big.not_ge⟩

/-- TBE-OP-10946. Cardinality equal to $\mathfrak{c}$, Noetherian, rigid. -/
theorem op10946 : Curated100Frontier10946 :=
  continuum_example

/-- TBE-OP-7926. Noetherian, rigid, uncountable tightness. -/
theorem op7926 : Curated100Frontier7926 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-8127. Core-compact, P-space, not first countable. -/
theorem op8127 : Curated100Frontier8127 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-8398. Locally compact, P-space, not first countable. -/
theorem op8398 : Curated100Frontier8398 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-8798. Core-compact, P-space, not Fréchet–Urysohn. -/
theorem op8798 : Curated100Frontier8798 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-8811. Noetherian, P-space, not sequential. -/
theorem op8811 : Curated100Frontier8811 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-8812. Noetherian, rigid, not sequential. -/
theorem op8812 : Curated100Frontier8812 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-8893. Noetherian, P-space, not Fréchet–Urysohn. -/
theorem op8893 : Curated100Frontier8893 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-8936. Locally compact, P-space, not Fréchet–Urysohn. -/
theorem op8936 : Curated100Frontier8936 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-9009. Noetherian, P-space, uncountable tightness. -/
theorem op9009 : Curated100Frontier9009 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-9085. Locally compact, P-space, uncountable tightness. -/
theorem op9085 : Curated100Frontier9085 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-9130. Locally compact, P-space, not sequential. -/
theorem op9130 : Curated100Frontier9130 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-9135. Noetherian, rigid, not Fréchet–Urysohn. -/
theorem op9135 : Curated100Frontier9135 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-9165. Noetherian, P-space, not first countable. -/
theorem op9165 : Curated100Frontier9165 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-9392. Core-compact, P-space, not sequential. -/
theorem op9392 : Curated100Frontier9392 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-9584. Hereditarily Lindelöf, rigid, uncountable tightness. -/
theorem op9584 : Curated100Frontier9584 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-9728. Noetherian, rigid, not first countable. -/
theorem op9728 : Curated100Frontier9728 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-9903. Core-compact, P-space, uncountable tightness. -/
theorem op9903 : Curated100Frontier9903 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

end

end TopologyByExample.OpenProblems.Solutions.WellOrderTails
