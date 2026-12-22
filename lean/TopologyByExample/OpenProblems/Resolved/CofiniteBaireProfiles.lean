/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
public import TopologyByExample.Operators.CofiniteLayer

/-!
# Changing the Baire property of coherent core-compact T₁ spaces

Adjoin an infinite set of points so that every nonempty open set meets it in a
cofinite set. A subset is compact exactly when its trace on the original closed
subspace is compact. The same finite subcover argument lifts the way-below
relation. With uncountably many new points the extension is Baire. With countably
many, their singleton complements are dense open but their intersection misses
the open set of new points.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.DomainProfiles

namespace TopologyByExample.OpenProblems.Resolved.CofiniteBaireProfiles

open TopologyByExample.CofiniteLayer
public section

/-- TBE-OP-6163 and TBE-OP-6162 are equivalent in the noncompact case. -/
theorem op6163_iff_op6162 :
    DomainProfile11001000000100010000001 ↔ DomainProfile11001000000100010000000 := by
  constructor
  · rintro ⟨X, t, _, h₁, hcore, hc, hl, hcoh, _, _, _, _, hn, hf, hs, _⟩
    exact ⟨CofiniteLayer X ℕ, inferInstance, inferInstance, inferInstance, inferInstance,
      fun h ↦ hc (compactSpace_iff.mp h), not_locallyCompact hl, inferInstance,
      not_first hf, nonbaire, tdSpace_of_t1Space, dSpace_of_t1Space, not_scott hl,
      not_countable_ext hn, not_second hs, not_wellFiltered hl⟩
  · rintro ⟨X, t, _, h₁, hcore, hc, hl, hcoh, hf, _, _, _, _, hn, hs, _⟩
    have : Uncountable X := not_countable_iff.mp hn
    exact ⟨CofiniteLayer X X, inferInstance, inferInstance, inferInstance, inferInstance,
      fun h ↦ hc (compactSpace_iff.mp h), not_locallyCompact hl, inferInstance, baire,
      tdSpace_of_t1Space, dSpace_of_t1Space, not_scott hl, not_countable_ext hn,
      not_first hf, not_second hs, not_wellFiltered hl⟩

/-- TBE-OP-6165 and TBE-OP-6164 are equivalent in the compact case. -/
theorem op6165_iff_op6164 :
    DomainProfile11001000000110010000001 ↔ DomainProfile11001000000110010000000 := by
  constructor
  · rintro ⟨X, t, _, h₁, hcore, hc, hl, hcoh, _, _, _, _, hn, hf, hs, _⟩
    exact ⟨CofiniteLayer X ℕ, inferInstance, inferInstance, inferInstance, inferInstance,
      compactSpace_iff.mpr hc, not_locallyCompact hl, inferInstance,
      not_first hf, nonbaire, tdSpace_of_t1Space, dSpace_of_t1Space, not_scott hl,
      not_countable_ext hn, not_second hs, not_wellFiltered hl⟩
  · rintro ⟨X, t, _, h₁, hcore, hc, hl, hcoh, hf, _, _, _, _, hn, hs, _⟩
    have : Uncountable X := not_countable_iff.mp hn
    exact ⟨CofiniteLayer X X, inferInstance, inferInstance, inferInstance, inferInstance,
      compactSpace_iff.mpr hc, not_locallyCompact hl, inferInstance, baire,
      tdSpace_of_t1Space, dSpace_of_t1Space, not_scott hl, not_countable_ext hn,
      not_first hf, not_second hs, not_wellFiltered hl⟩

end

end TopologyByExample.OpenProblems.Resolved.CofiniteBaireProfiles
