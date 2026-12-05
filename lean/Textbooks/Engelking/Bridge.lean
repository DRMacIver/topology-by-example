/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary
import TopologyByExample.Theorems.GridProperties

/-!
# Canonical bridge for Engelking, *General Topology* (revised ed., 1989)

Thin Tier-2 adapter connecting raw `Engelking.Glossary` predicates to the canonical
Mathlib and `TopologyByExample` predicates. Raw proofs under `lean/Textbooks/Engelking/`
stay unedited; once a bridge lemma below is proved and compiled under the pinned
toolchain, mark its entry `status: proved` in `manifest.yaml`.

Note: the raw Engelking import was compiled against Lean `v4.36.0` / Mathlib `v4.36.0`;
verify compatibility under the repository's pinned toolchain (`lean-toolchain`) when
building `lake build Engelking`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace Engelking.Bridge

universe u

variable {X : Type u} [TopologicalSpace X]

-- Start with direct re-exports of bridges already proved in `Engelking.Glossary`:
-- theorem secondCountable_iff : Engelking.SecondCountable X ↔ SecondCountableTopology X :=
--   Engelking.secondCountable_iff
--
-- theorem isCompactSpace_iff : Engelking.IsCompactSpace X ↔ T2Space X ∧ CompactSpace X := Iff.rfl
-- theorem isSigmaCompactSpace_iff :
--     Engelking.IsSigmaCompactSpace X ↔ T2Space X ∧ SigmaCompactSpace X := Iff.rfl
-- theorem isSequentiallyCompactSpace_iff :
--     Engelking.IsSequentiallyCompactSpace X ↔ T2Space X ∧ SeqCompactSpace X := Iff.rfl
-- theorem isExtremallyDisconnected_iff :
--     Engelking.IsExtremallyDisconnected X ↔ T2Space X ∧ ExtremallyDisconnected X := Iff.rfl

end Engelking.Bridge
