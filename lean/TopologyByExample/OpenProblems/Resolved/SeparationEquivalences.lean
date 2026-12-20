/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# Equivalent formulations of four questions on separation and compactness

The two formulations of Smirnov's question differ in the spaces considered and in
the conditions on a local family. A singleton suffices at any point of a nonempty
finite Hausdorff space. In the infinite case one may discard all members of the
family whose closures miss the chosen point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.SeparationEquivalences

/-- TBE-OP-1267 and TBE-OP-0184 use the same symmetric distance condition. -/
public theorem symmetrizableDowker_iff :
    Opit2Ch18To37.DavisSymmetrizableDowkerSpaceZfc ↔
      PearlTopologyProceedings1.PearlNewClassicDavisSymmetrizableDowkerSpace :=
  Iff.rfl

/-- TBE-OP-2550 and TBE-OP-1405 use the same order topology on each factor of `ω₁ × ω₁`. -/
public theorem omegaOneSquareNormal_iff :
    EncyclopediaAndHandbook.CountablyParacompactSubspaceOmegaOneSquareNormal ↔
      RecentProgress2.KemotoSmithSzeptyckiCountablyParacompactSubspaceOmega1SquareNormal := by
  let P (a : Ordinal.{0}) : Prop :=
    letI := Preorder.topology (Ordinal.omega a).ToType
    ∀ S : Set ((Ordinal.omega a).ToType × (Ordinal.omega a).ToType),
      CountablyParacompactSpace S → NormalSpace S
  change P 1 ↔ P (↑(0 : ℕ) + 1)
  rw [Nat.cast_zero, zero_add]

/-- TBE-OP-0979 and TBE-OP-0733 express C-closedness under equivalent separation hypotheses. -/
public theorem countablyTightCClosed_iff :
    SpmAndArxivSurveys.DowEisworthConsistentRegularCountablyTightIsCClosed ↔
      Opit1SetTheoretic.DowCountablyTightCountablyCompactClosed := by
  constructor
  · intro h X _ _ _ ht
    exact h X ht
  · intro h X _ _ ht
    exact h X inferInstance inferInstance ht

/-- TBE-OP-3045 and TBE-OP-1351 give equivalent forms of Smirnov's countable Δ-base problem. -/
public theorem countableDeltaBase_iff :
    PearlTopologyProceedings2.RudinA11CompactHereditarilyNormalCountableDeltaBasePoint ↔
      PearlTopologyProceedings1.PearlClassic1CompactT5PointCountableDeltaBase := by
  constructor
  · intro h X _ hX hc h₅
    obtain ⟨x, P, hP, ho, hr⟩ := h X inferInstance hc inferInstance inferInstance
    refine ⟨x, {U ∈ P | x ∈ closure U}, hP.mono (Set.sep_subset _ _), ?_, ?_⟩
    · rintro U ⟨hU, hx⟩
      exact ⟨ho U hU, closure_nonempty_iff.mp ⟨x, hx⟩, hx⟩
    · intro W hW hx
      obtain ⟨U, hU, hUW, hxU⟩ := hr W hW hx
      exact ⟨U, ⟨hU, hxU⟩, hUW⟩
  · intro h X _ hX hc hn h₂
    rcases finite_or_infinite X with hf | hi
    · obtain ⟨x⟩ := hX
      refine ⟨x, {{x}}, Set.countable_singleton _, ?_, ?_⟩
      · exact fun U _ => isOpen_discrete U
      · exact fun W _ hx => ⟨{x}, rfl, Set.singleton_subset_iff.mpr hx,
          subset_closure (Set.mem_singleton x)⟩
    · obtain ⟨x, P, hP, ho, hr⟩ := h X hi hc ⟨⟩
      refine ⟨x, P, hP, fun U hU => (ho U hU).1, ?_⟩
      intro W hW hx
      obtain ⟨U, hU, hUW⟩ := hr W hW hx
      exact ⟨U, hU, hUW, (ho U hU).2.2⟩

end TopologyByExample.OpenProblems.Resolved.SeparationEquivalences
