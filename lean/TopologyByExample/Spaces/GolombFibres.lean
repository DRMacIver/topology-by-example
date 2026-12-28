/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenFibreActions
public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Spaces.SparseTwin034
public import TopologyByExample.Spaces.OrdinalPoles
import TopologyByExample.Spaces.ArithProgSuperconnected
import TopologyByExample.Theorems.HomeomorphismGroupExamples2

/-!
# Superconnected examples with discontinuous group operations

Enlarge a progression of Golomb points to rational fibres, or use
the two-pole ordinal space over the same patch in the Katětov extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.GolombFibres

open ArithProgSpace GolombSpace OpenFibres
open OpenProblems.Solutions.T2NotUrysohnSeqCompact

/-- The enlarged progression. -/
def patch : Set GolombSpace := prog 3 one

/-- A progression disjoint from the patch. -/
def other : Set GolombSpace := prog 3 (mk 2 (by decide))

private theorem hu : IsOpen patch :=
  isOpen_prog (show 0 < 3 by decide) (show Nat.Coprime 3 1 by decide)

private theorem hv : IsOpen other :=
  isOpen_prog (show 0 < 3 by decide) (show Nat.Coprime 3 2 by decide)

private theorem hn : patch.Nonempty := ⟨_, mem_prog_self _ one⟩
private theorem hm : other.Nonempty := ⟨_, mem_prog_self _ _⟩

private theorem hd : Disjoint patch other := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  exact (show ¬ Nat.ModEq 3 1 2 by decide) ((Nat.ModEq.symm hx).trans hy)

/-- The Golomb space with rational fibres on the chosen progression. -/
abbrev Rational := Space patch ℚ

instance : Nonempty Rational := ⟨fibre (mem_prog_self 3 one) 0⟩

/-- The product of the two first countable factors passes the property to the subspace. -/
theorem firstCountable : FirstCountableTopology Rational :=
  IsEmbedding.subtypeVal.firstCountableTopology

/-- The extra fibres do not separate the closures of finitely many open sets. -/
theorem superconnected_rational : SuperconnectedSpace Rational := by
  have : SuperconnectedSpace GolombSpace := ArithProgSpace.superconnected
  exact OpenFibres.superconnected hu hv hm hd

/-- Group operations already fail to be continuous on the rational actions. -/
theorem not_group_rational : ¬ CompactOpenHomeoGroup Rational :=
  fun h ↦ HomeoGroups.rat_not_compactOpenHomeoGroup (reflects hn h)

/-- The Katětov extension of the Golomb space with two-pole ordinal fibres. -/
abbrev Ordinal := Space (KatetovExtension.base '' patch) Pt

private theorem hn' : (KatetovExtension.base '' patch).Nonempty := hn.image _

instance : Nonempty Ordinal :=
  ⟨fibre (mem_image_of_mem KatetovExtension.base (mem_prog_self 3 one)) (Pt.pole true)⟩

/-- The extension remains superconnected after enlarging the patch. -/
theorem superconnected_ordinal : SuperconnectedSpace Ordinal := by
  have : Nonempty Pt := ⟨Pt.pole true⟩
  have : SuperconnectedSpace GolombSpace := ArithProgSpace.superconnected
  have : SuperconnectedSpace (KatetovExtension GolombSpace) := KatetovExtension.superconnected
  exact OpenFibres.superconnected (KatetovExtension.embedding.isOpenMap _ hu)
    (KatetovExtension.embedding.isOpenMap _ hv) (hm.image _)
    ((disjoint_image_iff KatetovExtension.embedding.injective).mpr hd)

/-- Both factors are H-closed. -/
theorem hClosed_ordinal : HClosedSpace Ordinal := by
  have : Nonempty Pt := ⟨Pt.pole true⟩
  exact OpenFibres.hClosed (KatetovExtension.embedding.isOpenMap _ hu)
    KatetovExtension.hClosed OrdinalPoles.hClosed

/-- Discontinuous inversion on the ordinal fibre obstructs the group property. -/
theorem not_group_ordinal : ¬ CompactOpenHomeoGroup Ordinal :=
  fun h ↦ OrdinalPoles.not_compactOpen (reflects hn' h)

end TopologyByExample.GolombFibres
