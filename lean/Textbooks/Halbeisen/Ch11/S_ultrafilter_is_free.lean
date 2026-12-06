/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.ultrafilter_is_free: ultrafilters on `[ω]^ω` are free

The item states that every ultrafilter on `[ω]^ω` is free. An ultrafilter on `[ω]^ω` is an ultrafilter `U` on
`ω` (a Lean `Ultrafilter ℕ`) with `U ⊆ [ω]^ω`, that is, all of its members are infinite
(`IsFilterInInfSubsets`). The conclusion is the glossary predicate `IsFreeUltrafilter`: `U` lies in `[ω]^ω` and
contains the Fréchet filter, so every set with finite complement belongs to `U`.

No deferred parts are formalized. No hypothesis is added beyond `U ⊆ [ω]^ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.S.ultrafilter_is_free. An ultrafilter on `ω` all of whose members are infinite is free: it
contains every set whose complement is finite (the Fréchet filter). -/
theorem ultrafilter_is_free (U : Ultrafilter ℕ) (hU : IsFilterInInfSubsets (U : Filter ℕ)) :
    IsFreeUltrafilter U := by
  refine ⟨hU, Filter.le_def.2 fun s hs => ?_⟩
  by_contra hns
  have hcompl : sᶜ ∈ (U : Filter ℕ) := (Ultrafilter.compl_mem_iff_notMem).2 hns
  exact (hU sᶜ hcompl) (Filter.mem_cofinite.mp hs)

end Halbeisen
