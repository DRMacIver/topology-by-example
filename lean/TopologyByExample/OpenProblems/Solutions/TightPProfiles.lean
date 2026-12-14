/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Topology.Separation.Connected
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.TightP

/-!
# Countable tightness and countable dense homogeneity in P-spaces

Hereditary separability and sequentiality each imply countable tightness.
The resulting Alexandrov topology supplies the local and sequential properties
in the first four groups. The last group uses the T₁ separation axiom alone
in addition to the P-space hypothesis.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TightPProfiles

open FrontierMined CompactHausdorff


/-! ### Countably tight P-spaces -/

/-- TBE-OP-7478. Countably tight P-spaces are first countable. -/
theorem op7478 : ¬ Curated100Frontier7478 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-8376. Countably tight P-spaces are locally compact. -/
theorem op8376 : ¬ Curated100Frontier8376 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-8601. Countably tight P-spaces are Fréchet–Urysohn. -/
theorem op8601 : ¬ Curated100Frontier8601 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9062. Countably tight P-spaces are locally path connected. -/
theorem op9062 : ¬ Curated100Frontier9062 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9395. Countably tight P-spaces are weakly locally compact. -/
theorem op9395 : ¬ Curated100Frontier9395 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9685. Countably tight P-spaces are locally connected. -/
theorem op9685 : ¬ Curated100Frontier9685 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9718. Countably tight P-spaces are core-compact. -/
theorem op9718 : ¬ Curated100Frontier9718 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-9906. Countably tight P-spaces are sequential. -/
theorem op9906 : ¬ Curated100Frontier9906 := by
  rintro ⟨X, _, _, _, h⟩
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-! ### Hereditarily separable P-spaces -/

/-- TBE-OP-7972. Hereditarily separable P-spaces are first countable. -/
theorem op7972 : ¬ Curated100Frontier7972 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-8767. Hereditarily separable P-spaces are locally connected. -/
theorem op8767 : ¬ Curated100Frontier8767 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-8935. Hereditarily separable P-spaces are Fréchet–Urysohn. -/
theorem op8935 : ¬ Curated100Frontier8935 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9066. Hereditarily separable P-spaces are sequential. -/
theorem op9066 : ¬ Curated100Frontier9066 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9128. Hereditarily separable P-spaces are locally path connected. -/
theorem op9128 : ¬ Curated100Frontier9128 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9154. Hereditarily separable P-spaces are locally compact. -/
theorem op9154 : ¬ Curated100Frontier9154 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9301. Hereditarily separable P-spaces are weakly locally compact. -/
theorem op9301 : ¬ Curated100Frontier9301 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9580. Hereditarily separable P-spaces are core-compact. -/
theorem op9580 : ¬ Curated100Frontier9580 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := hereditarilySeparable_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h coreCompactSpace_of_locallyCompactSpace

/-! ### Sequential P-spaces -/

/-- TBE-OP-8215. Sequential P-spaces are first countable. -/
theorem op8215 : ¬ Curated100Frontier8215 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9456. Sequential P-spaces are locally compact. -/
theorem op9456 : ¬ Curated100Frontier9456 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9457. Sequential P-spaces are locally path connected. -/
theorem op9457 : ¬ Curated100Frontier9457 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9570. Sequential P-spaces are weakly locally compact. -/
theorem op9570 : ¬ Curated100Frontier9570 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9581. Sequential P-spaces are core-compact. -/
theorem op9581 : ¬ Curated100Frontier9581 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-9588. Sequential P-spaces are Fréchet–Urysohn. -/
theorem op9588 : ¬ Curated100Frontier9588 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9598. Sequential P-spaces are locally connected. -/
theorem op9598 : ¬ Curated100Frontier9598 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-! ### Fréchet–Urysohn P-spaces -/

/-- TBE-OP-9103. Fréchet–Urysohn P-spaces are locally compact. -/
theorem op9103 : ¬ Curated100Frontier9103 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9164. Fréchet–Urysohn P-spaces are first countable. -/
theorem op9164 : ¬ Curated100Frontier9164 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9239. Fréchet–Urysohn P-spaces are weakly locally compact. -/
theorem op9239 : ¬ Curated100Frontier9239 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9240. Fréchet–Urysohn P-spaces are locally connected. -/
theorem op9240 : ¬ Curated100Frontier9240 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-- TBE-OP-9260. Fréchet–Urysohn P-spaces are core-compact. -/
theorem op9260 : ¬ Curated100Frontier9260 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-9277. Fréchet–Urysohn P-spaces are locally path connected. -/
theorem op9277 : ¬ Curated100Frontier9277 := by
  rintro ⟨X, _, _, _, h⟩
  have : CountablyTightSpace X := sequential_countablyTight
  have : AlexandrovDiscrete X := PSpace.alexandrovDiscrete_of_countablyTightSpace
  exact h inferInstance

/-! ### T₁ P-spaces -/

/-- TBE-OP-7744. KC P-spaces are countable dense homogeneous. -/
theorem op7744 : ¬ Curated100Frontier7744 := by
  rintro ⟨X, _, _, _, h⟩
  have : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8213. Functionally Hausdorff P-spaces are countable dense homogeneous. -/
theorem op8213 : ¬ Curated100Frontier8213 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8366. Realcompact P-spaces are countable dense homogeneous. -/
theorem op8366 : ¬ Curated100Frontier8366 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8452. Totally disconnected P-spaces are countable dense homogeneous. -/
theorem op8452 : ¬ Curated100Frontier8452 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8636. Urysohn P-spaces are countable dense homogeneous. -/
theorem op8636 : ¬ Curated100Frontier8636 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8659. Hausdorff P-spaces are countable dense homogeneous. -/
theorem op8659 : ¬ Curated100Frontier8659 := by
  rintro ⟨X, _, _, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

/-- TBE-OP-8705. Fully normal T₁ P-spaces are countable dense homogeneous. -/
theorem op8705 : ¬ Curated100Frontier8705 := by
  rintro ⟨X, _, ⟨-, _⟩, _, h⟩
  exact h PSpace.countableDenseHomogeneousSpace_of_t1Space

end TopologyByExample.OpenProblems.Solutions.TightPProfiles
