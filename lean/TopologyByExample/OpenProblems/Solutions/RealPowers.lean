/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.RealsContinuumPower
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.ConvexLocalArcs
import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Analysis.Convex.Contractible
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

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
