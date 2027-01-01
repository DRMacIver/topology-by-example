/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.FiniteSubcover
public import TopologyByExample.Theorems.Condensed.Comparison
import TopologyByExample.Theorems.Condensed.SingleCover
import TopologyByExample.Theorems.Condensed.LocalLifting
import TopologyByExample.Theorems.CompactTests.CofiniteObstruction

/-!
# The condensed set of the cofinite naturals

The obstruction to a universal compact probe rules out quasicompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory

namespace TopologyByExample.CondensedTopology.Ordinary

/-- The cofinite naturals give a compact T₁ space whose condensed set is not quasicompact. -/
theorem not_quasicompact_cofiniteNat : ¬ Quasicompact (obj (CofiniteTopology ℕ)) := by
  intro h
  obtain ⟨K, e, he⟩ := h.exists_epi
  obtain ⟨f, hf⟩ := exists_universal_probe e
  obtain ⟨T, r, g, hr, _⟩ := hf (CompHaus.of Unit)
    (ContinuousMap.const _ (CofiniteTopology.of 0))
  obtain ⟨t, _⟩ := hr ()
  let : Nonempty K := ⟨g t⟩
  obtain ⟨q, hq⟩ := Cofinite.exists_obstruction f
  obtain ⟨S, a, b, ha, hb⟩ := hf (CompHaus.of (K × OnePoint ℕ)) q
  exact hq S a b ha hb

/-- The condensed set of the cofinite naturals is not categorically compact. -/
theorem not_isFinitelyPresentable_cofiniteNat :
    ¬ IsFinitelyPresentable.{1} (obj (CofiniteTopology ℕ)) :=
  fun _ ↦ not_quasicompact_cofiniteNat quasicompact_of_isFinitelyPresentable

end TopologyByExample.CondensedTopology.Ordinary
