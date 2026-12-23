/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.UltrafilterCoherence

/-!
# A hyperconnected space with discrete convergent sequences

The construction and proofs live in `TopologyByExample.UltrafilterCoherence`; this file applies
them to the catalogue statements.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.UltrafilterCoherence

open FrontierMined

public section

/-- TBE-OP-7193. Sequentially discrete, not coherent, not second category. -/
theorem op7193 : Curated100Frontier7193 := by
  obtain ⟨X, _, hSD, _, _, _, _, _, _, _, hNC, _, _, hM⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hSD, hNC, not_not_intro hM⟩

/-- TBE-OP-7896. Not coherent, not has a nontrivial convergent sequence, not second category. -/
theorem op7896 : Curated100Frontier7896 := by
  obtain ⟨X, _, _, _, _, _, _, _, _, _, hNC, hNS, _, hM⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hNC, hNS, not_not_intro hM⟩

/-- TBE-OP-8262. Biconnected, sequentially discrete, not coherent. -/
theorem op8262 : Curated100Frontier8262 := by
  obtain ⟨X, _, hSD, _, hB, _, _, _, _, _, hNC, _, _, _⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hB, hSD, hNC⟩

/-- TBE-OP-8491. Connected, sequentially discrete, not coherent. -/
theorem op8491 : Curated100Frontier8491 := by
  obtain ⟨X, _, hSD, _, _, _, hC, _, _, _, hNC, _, _, _⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hC, hSD, hNC⟩

/-- TBE-OP-8633. Hyperconnected, sequentially discrete, not coherent. -/
theorem op8633 : Curated100Frontier8633 := by
  obtain ⟨X, _, hSD, _, _, hH, _, _, _, _, hNC, _, _, _⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hH, hSD, hNC⟩

/-- TBE-OP-8956. Locally connected, sequentially discrete, not coherent. -/
theorem op8956 : Curated100Frontier8956 := by
  obtain ⟨X, _, hSD, _, _, _, _, hLC, _, _, hNC, _, _, _⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hLC, hSD, hNC⟩

/-- TBE-OP-8957. Sequentially discrete, strongly connected, not coherent. -/
theorem op8957 : Curated100Frontier8957 := by
  obtain ⟨X, _, hSD, _, _, _, _, _, hSC, _, hNC, _, _, _⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hSD, hSC, hNC⟩

/-- TBE-OP-9109. Sequentially discrete, weight at most $\mathfrak{c}$, not coherent. -/
theorem op9109 : Curated100Frontier9109 := by
  obtain ⟨X, _, hSD, _, _, _, _, _, _, hW, hNC, _, _, _⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hSD, hW, hNC⟩

/-- TBE-OP-9441. Locally connected, unique sequential limits, not coherent. -/
theorem op9441 : Curated100Frontier9441 := by
  obtain ⟨X, _, _, hUS, _, _, _, hLC, _, _, hNC, _, _, _⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hLC, hUS, hNC⟩

/-- TBE-OP-9928. Biconnected, unique sequential limits, not coherent. -/
theorem op9928 : Curated100Frontier9928 := by
  obtain ⟨X, _, _, hUS, hB, _, _, _, _, _, hNC, _, _, _⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hB, hUS, hNC⟩

/-- TBE-OP-10373. Weight at most $\mathfrak{c}$, not coherent, not has a nontrivial convergent
  sequence. -/
theorem op10373 : Curated100Frontier10373 := by
  obtain ⟨X, _, _, _, _, _, _, _, _, hW, hNC, hNS, _, _⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hW, hNC, hNS⟩

/-- TBE-OP-10409. Hyperconnected, unique sequential limits, not coherent. -/
theorem op10409 : Curated100Frontier10409 := by
  obtain ⟨X, _, _, hUS, _, hH, _, _, _, _, hNC, _, _, _⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hH, hUS, hNC⟩

/-- TBE-OP-10457. Unique sequential limits, weight at most $\mathfrak{c}$, not coherent. -/
theorem op10457 : Curated100Frontier10457 := by
  obtain ⟨X, _, _, hUS, _, _, _, _, _, hW, hNC, _, _, _⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hUS, hW, hNC⟩

/-- TBE-OP-11097. Biconnected, not coherent, not sober. -/
theorem op11097 : Curated100Frontier11097 := by
  obtain ⟨X, _, _, _, hB, _, _, _, _, _, hNC, _, hNSob, _⟩ :=
    TopologyByExample.UltrafilterCoherence.exists_space
  exact ⟨X, inferInstance, hB, hNC, hNSob⟩

/-- TBE-OP-8966. Unique sequential limits imply coherence on a countable space. -/
theorem op8966 : ¬Curated100Frontier8966 := by
  rintro ⟨Y, _, hY, hL, h⟩
  exact h (TopologyByExample.UltrafilterCoherence.countable_coherent Y)

end

end TopologyByExample.OpenProblems.Solutions.UltrafilterCoherence
