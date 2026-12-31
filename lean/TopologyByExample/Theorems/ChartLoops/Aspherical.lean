/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Paths
public import TopologyByExample.Theorems.ChartLoops.Lifted
public import TopologyByExample.Theorems.AsphericalUnion

/-!
# Asphericity through the simply connected cover

Each lifted chart and each lifted side has trivial positive homology.
Mayer–Vietoris gives vanishing of all higher homology upstairs. Simple
connectivity deals with degree one, so the Hurewicz theorem applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

namespace Cover

open AsphericalCW AsphericalUnion CategoryTheory

variable {X ι : Type} [TopologicalSpace X] [LinearOrder ι] [WellFoundedLT ι]
    (C : Cover X ι)

include C

/-- The simply connected cover is acyclic. -/
theorem acyclic {E : Type} [TopologicalSpace E] [SimplyConnectedSpace E] {f : E → X}
    (hf : IsCoveringMap f) : AcyclicSpace E where
  pathConnected := inferInstance
  vanish n hn := by
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    cases k with
    | zero => exact (simplyConnected_trivialFirstHomology (X := E)).out
    | succ k =>
      refine C.lifted ℤ hf.continuous ?_ k
      intro S _ hs m
      have : AsphericalSpace S := CWComplexes.contractible_aspherical
      have hi : PiOneInjective S := by
        intro s p q _
        have h : Subsingleton (HomotopyGroup.Pi 1 S s) :=
          (HomotopyGroup.pi1EquivFundamentalGroup (x := s)).injective.subsingleton
        exact Quotient.exact (h.elim (Quotient.mk _ p) (Quotient.mk _ q))
      exact ModuleCat.isZero_iff_subsingleton.mp
        (singularHomology_isZero_preimage hi hf ℤ m)

/-- Local path connectedness permits use of the path-class covering.
All homotopy groups in degrees at least two vanish. -/
theorem aspherical [LocallyPathConnectedSpace X] : AsphericalSpace X where
  out x n hn := by
    have hs : Semilocal X := by
      intro z
      obtain ⟨i, hi⟩ := C.covers z
      exact ⟨_, (C.isOpen i).mem_nhds hi,
        fun _ _ p q hp hq ↦ Path.Homotopic.Quotient.eq.mpr (C.parallel i p q hp hq)⟩
    have hp := PathCover.covering hs x
    have hsc := PathCover.simplyConnected_of_covering hp
    have := (hurewiczAcyclic _ (C.acyclic hp) hsc).out
      (⟨x, .refl x⟩ : PathCover x) n hn
    exact (CWComplexes.coveringHomotopyGroupEquiv hp ⟨x, .refl x⟩ hn).symm.injective.subsingleton

end Cover

end TopologyByExample.ChartLoops
