/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactSplitting
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.TinyBundle012
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Small compact spaces and the continuum threshold

Below the continuum compactness forces sequential compactness. Thus a
sequentially discrete space of size at most continuum with an infinite
compact subset already has a compact example of size exactly continuum.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SmallCompactQuestions

open FrontierMined CompactHausdorff

/-- TBE-OP-9469. A compact space below the continuum is sequentially compact. -/
public theorem not_op9469 : ¬ Curated100Frontier9469 := by
  rintro ⟨X, t, hs, hc, hn⟩
  exact hn (CompactSplitting.sequential hs)

/-- TBE-OP-11101. In particular, small Corson compacta are scattered. -/
public theorem not_op11101 : ¬ Curated100Frontier11101 := by
  rintro ⟨X, t, hs, hc, hn⟩
  obtain ⟨_, _, _⟩ := hc.out
  exact hn (CompactSplitting.scattered hs)

/-- TBE-OP-7432. Both compact saturated sets are finite. -/
public theorem not_op7432 : ¬ Curated100Frontier7432 := by
  rintro ⟨X, t, hs, hd, hn⟩
  have := CompactSplitting.anticompact hs sequentiallyDiscrete_not_hasNontrivialConvergentSequence
  exact hn coherentSpace_of_anticompactSpace

/-- TBE-OP-7826. Anticompactness also gives well-filteredness. -/
public theorem not_op7826 : ¬ Curated100Frontier7826 := by
  rintro ⟨X, t, hs, hd, hn⟩
  have := CompactSplitting.anticompact hs sequentiallyDiscrete_not_hasNontrivialConvergentSequence
  exact hn anticompact_wellFilteredSpace

private theorem from_sigma {X : Type} [TopologicalSpace X]
    [SequentiallyDiscreteSpace X] [SigmaCompactSpace X] (hc : Cardinal.mk X = Cardinal.continuum) :
    Curated100Frontier7194 := by
  refine ⟨X, inferInstance, hc, inferInstance, fun ha ↦ ?_⟩
  have hcount : (univ : Set X).Countable := by
    rw [← iUnion_compactCovering X]
    exact countable_iUnion fun n ↦
      (AnticompactSpace.finite_of_isCompact _ (isCompact_compactCovering X n)).countable
  have h := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hcount)
  rw [hc] at h
  exact (not_le.mpr Cardinal.aleph0_lt_continuum) h

/-- TBE-OP-8064. An infinite compact subspace already has size continuum. -/
public theorem op8064_iff_op7194 : Curated100Frontier8064 ↔ Curated100Frontier7194 := by
  constructor
  · rintro ⟨X, t, hc, hk, hd⟩
    exact from_sigma hc
  rintro ⟨X, t, hc, hd, hn⟩
  obtain ⟨K, hk, hi⟩ : ∃ K : Set X, IsCompact K ∧ K.Infinite := by
    by_contra! h
    exact hn ⟨h⟩
  have := SequentiallyDiscreteSpace.subtype K
  have := isCompact_iff_compactSpace.mp hk
  have : Infinite K := infinite_coe_iff.mpr hi
  refine ⟨K, inferInstance, le_antisymm ?_ ?_, inferInstance, inferInstance⟩
  · exact (Cardinal.mk_le_of_injective Subtype.val_injective).trans_eq hc
  · exact CompactSplitting.lower sequentiallyDiscrete_not_hasNontrivialConvergentSequence

/-- TBE-OP-8273. The compact subspace is also weakly locally compact. -/
public theorem op8273_iff_op7194 : Curated100Frontier8273 ↔ Curated100Frontier7194 := by
  constructor
  · rintro ⟨X, t, hc, hd, hs, hl⟩
    exact from_sigma hc
  intro h
  obtain ⟨X, t, hc, hk, hd⟩ := op8064_iff_op7194.mpr h
  exact ⟨X, t, hc, hd, inferInstance, inferInstance⟩

/-- TBE-OP-8485. An uncountable σ-compact space has an infinite compact subspace. -/
public theorem op8485_iff_op7194 : Curated100Frontier8485 ↔ Curated100Frontier7194 := by
  constructor
  · rintro ⟨X, t, hc, hd, hs⟩
    exact from_sigma hc
  intro h
  obtain ⟨X, t, hc, hk, hd⟩ := op8064_iff_op7194.mpr h
  exact ⟨X, t, hc, hd, inferInstance⟩

assert_standard_axioms not_op9469
assert_standard_axioms not_op11101
assert_standard_axioms not_op7432
assert_standard_axioms not_op7826
assert_standard_axioms op8064_iff_op7194
assert_standard_axioms op8273_iff_op7194
assert_standard_axioms op8485_iff_op7194

end TopologyByExample.OpenProblems.Solutions.SmallCompactQuestions
