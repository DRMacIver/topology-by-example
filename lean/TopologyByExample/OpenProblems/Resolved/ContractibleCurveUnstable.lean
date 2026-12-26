/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37Part02
public import TopologyByExample.Theorems.DendroidTreeRetractions

/-!
# Unstable points of contractible curves

Use Deklan Webster's small tree retractions for dendroids. Trimming
the finite tree gives maps arbitrarily close to the identity omitting
every endpoint of the original dendroid at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved

open scoped unitInterval

open HoustonAndNadlerContinua


/-- Every endpoint of any dendroid is unstable for the identity. -/
theorem dendroid_unstable {X : Type} [MetricSpace X] (hX : IsDendroid X)
    {e : X} (he : Dendroids.IsEnd e) : IsUnstableMapAt (id : X → X) e := by
  have : Nontrivial X := hX.1.1.1
  refine ⟨continuous_id, fun ε hε ↦ ?_⟩
  obtain ⟨f, -, hf, hb⟩ := Dendroids.twoBranches_retraction (Y := X)
    (Solutions.TbeOp0058.knaster X hX) hε
  refine ⟨f, f.continuous, hf, ?_⟩
  rintro ⟨x, hx⟩
  change f x = e at hx
  exact (Dendroids.end_iff_no_branches hX e).mp he (hx ▸ hb x)

/-- Every contractible curve has an unstable point. -/
theorem kuperbergContractibleCurveHasUnstablePoint :
    KuperbergContractibleCurveHasUnstablePoint := by
  rintro X _ hX ⟨x, H, hc, h₀, h₁⟩
  have : Nontrivial X := hX.1.1.1
  have : CompactSpace X := hX.1.1.2.1
  have : DimAtMostOneSpace X := ⟨DimBasic.coveringDimLe_iff.mp hX.2.1⟩
  have : ContractibleSpace X :=
    (contractible_iff_id_nullhomotopic X).mpr ⟨x, ⟨{
      toContinuousMap := ⟨fun z ↦ H z.swap, hc.comp continuous_swap⟩
      map_zero_left := h₀
      map_one_left := h₁
    }⟩⟩
  have hd : Dendroids.Dendroid X := Dendroids.of_contractible
  obtain ⟨e, he, -⟩ := Dendroids.exists_isEnd hd x x
  exact ⟨e, dendroid_unstable hd he⟩

end TopologyByExample.OpenProblems.Resolved
