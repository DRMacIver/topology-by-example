/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.Spaces.ScatterRealcompact

/-!
# Perfect normality and realcompactness

The scattered rank space is perfectly normal and has cardinality continuum.
Its filter of predictions prevents a closed embedding into any power of the reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set Filter

namespace TopologyByExample.OpenProblems.Solutions.ScatteredRank

open TopologyByExample.Scatter FrontierMined

/-- TBE-OP-0959. Blair's size bound can be met in ZFC. -/
theorem op0959 : Opit2Ch18To37.BlairPerfectlyNormalNonRealcompactSmallCardZfc := by
  refine ⟨Space, inferInstance, inferInstance, inferInstance, mk_X_le, ?_⟩
  rintro ⟨_, _, _, he⟩
  exact not_realcompact (RealcompactSpace.of_isClosedEmbedding he)

/-- TBE-OP-1686. The example already has nonmeasurable cardinality. -/
theorem op1686 : ¬ EncyclopediaAndHandbook.BlairConjecturePerfectlyNormalRealcompact := by
  obtain ⟨X, _, hp, ht, hsize, hn⟩ := op0959
  intro h
  apply hn
  apply h X ht hp
  rintro ⟨u, hu, hc⟩
  have hm : BelowMeasurable X := BelowMeasurable.two_continuum (hsize.trans (cantor _).le)
  have hi : CountableInterFilter (u : Filter X) := by
    constructor
    intro S hs hS
    rcases S.eq_empty_or_nonempty with rfl | hne
    · rw [sInter_empty]
      exact univ_mem
    obtain ⟨f, rfl⟩ := hs.exists_eq_range hne
    rw [sInter_range]
    exact hc f fun n ↦ hS _ (mem_range_self n)
  obtain ⟨x, hx⟩ := hm.out u hi
  exact hu x hx

/-- TBE-OP-6834. The example is functionally Hausdorff. -/
theorem op6834 : Curated100Frontier6834 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-7270. Its path components are singletons. -/
theorem op7270 : Curated100Frontier7270 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-7278. Its connected components are singletons. -/
theorem op7278 : Curated100Frontier7278 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-7285. It is scattered. -/
theorem op7285 : Curated100Frontier7285 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-7287. Its clopen sets separate distinct points. -/
theorem op7287 : Curated100Frontier7287 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_realcompact⟩

end TopologyByExample.OpenProblems.Solutions.ScatteredRank
