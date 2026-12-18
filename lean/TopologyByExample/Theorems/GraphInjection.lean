/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.GraphInjectionHomology
public import TopologyByExample.Theorems.BouquetExtension
public import TopologyByExample.Theorems.GraphInjectionLoops
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Continuous injections of finite graphs into curves

Extend the homotopy equivalence of a finite connected graph with a bouquet to
the compact space supporting a proposed relation. Its homotopy inverse now
gives a left inverse up to homotopy. This works even for graph maps that are
only continuous injections into the original target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Topology TopologicalSpace

namespace TopologyByExample.GraphRecognition

open CWComplexes

universe u

/-- A finite connected graph in a compact Hausdorff space of dimension at most one
admits a continuous left inverse up to homotopy. -/
theorem graph_homotopy_retract {A K : Type*} [TopologicalSpace A] [TopologicalSpace K]
    [CWComplexSpace A] [CompactSpace A] [DimAtMostOneSpace A] [ConnectedSpace A]
    [CompactSpace K] [T2Space K] [DimAtMostOneSpace K] (i : C(A, K)) (hi : Injective i) :
    ∃ r : C(K, A), (r.comp i).Homotopic (ContinuousMap.id A) := by
  obtain ⟨n, ⟨b⟩⟩ := cw_compact_connected_dimAtMostOne_homotopyEquiv_bouquet (X := A)
  obtain ⟨g, hg⟩ := bouquet_extension (i.continuous.isClosedEmbedding hi) b.toFun
  have h : (b.invFun.comp g).comp i = b.invFun.comp b.toFun :=
    ContinuousMap.ext fun a ↦ congrArg b.invFun (hg a)
  exact ⟨_, h.symm ▸ b.left_inv⟩

variable {X : Type u} [TopologicalSpace X]

/-- A continuous injection of a finite connected graph induces injections on
singular homology with arbitrary commutative ring coefficients. -/
theorem graph_homology {A : Type u} [TopologicalSpace A] [CWComplexSpace A]
    [CompactSpace A] [DimAtMostOneSpace A] [ConnectedSpace A] (ht : CurveRank.Test X)
    (e : C(A, X)) (he : Injective e) (R : Type) [CommRing R] (n : ℕ) :
    Injective (singularHomologyMap R e n) := by
  have := cw_compact_metrizable (X := A)
  exact homology_injective_of_retract ht e he (fun i hi ↦ graph_homotopy_retract i hi) R n

variable {G : Type} [TopologicalSpace G] [CWComplexSpace G] [CompactSpace G]
  [DimAtMostOneSpace G] [ConnectedSpace G]

/-- A continuous injection of a finite connected graph induces an injection
on each fundamental group. -/
theorem graph_fundamental (ht : CurveRank.Test X) (e : C(G, X)) (he : Injective e) (x : G) :
    Injective (FundamentalGroup.map e x) := by
  have := cw_compact_metrizable (X := G)
  exact injective_fundamental ht e he (fun i hi ↦ graph_homotopy_retract i hi) x

/-- Commutation of two based loops in the graph can be tested in the ambient space. -/
theorem graph_commute (ht : CurveRank.Test X) (e : C(G, X)) (he : Injective e) {x : G}
    (a b : FundamentalGroup G x) :
    Commute (FundamentalGroup.map e x a) (FundamentalGroup.map e x b) ↔ Commute a b := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.map _⟩
  exact graph_fundamental ht e he x (by rw [map_mul, map_mul]; exact h.eq)

end TopologyByExample.GraphRecognition
