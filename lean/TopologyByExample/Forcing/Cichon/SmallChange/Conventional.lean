/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Change
public import TopologyByExample.Forcing.Cichon.InternalCategory.TreeNon
public import TopologyByExample.Forcing.Cichon.SmallChange.Bits
public import TopologyByExample.Forcing.Cichon.SmallChange.Charts

/-!
# Tree presentations and properties of the universe

For a model with the coding tables, the Cichoń values give all four
null minima using the original null codes. They also give both meagre
minima defined through trees on Cantor space, five properties of
the original universe table and the test for continuum ℵ₂. The argument does not prescribe any
particular strict comparisons between the entries.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Cichon

open Filter Reflection Thinning

/-- Consequences of the Cichoń values, stated in the original presentations. -/
structure Conventional (N : Set ZFSet.{u}) [TransitiveModel N] (v : Fin 10 → ZFSet.{u}) : Prop where
  /-- The two null predicates agree. -/
  null : NullIn N = TreeNullIn N
  /-- The null codes define a proper σ-ideal. -/
  nullIdeal : SigmaIdealIn N (cantorRealsIn N) (TreeNullIn N)
  /-- Additivity via null codes. -/
  addNull : LeastSizeIn N (AdditiveIn N (TreeNullIn N)) (v 1)
  /-- Covering via null codes. -/
  covNull : LeastSizeIn N (CoveringIn (cantorRealsIn N) (TreeNullIn N)) (v 2)
  /-- Uniformity via null codes. -/
  nonNull : LeastSizeIn N (NonIn (cantorRealsIn N) (TreeNullIn N)) (v 7)
  /-- Cofinality via null codes. -/
  cofNull : LeastSizeIn N (CofinalIn N (TreeNullIn N)) (v 8)
  /-- Covering via nowhere dense trees on Cantor space. -/
  covMeagre : LeastSizeIn N (Cantor.TreeCover N) (v 5)
  /-- Uniformity via nowhere dense trees on Cantor space. -/
  nonMeagre : LeastSizeIn N (Cantor.TreeNon N) (v 4)
  /-- The continuum hypothesis. -/
  ch : CHIn N ↔ v 9 = aleph1In N
  /-- Continuum the second uncountable cardinal. -/
  aleph2 : ContinuumEqAleph2In N ↔ v 9 = aleph2In N
  /-- Bounding number the first uncountable cardinal. -/
  bounding : BoundingNumberEqAleph1In N ↔ v 3 = aleph1In N
  /-- Dominating number the first uncountable cardinal. -/
  dominating : DominatingNumberEqAleph1In N ↔ v 6 = aleph1In N
  /-- Meagre covering the first uncountable cardinal. -/
  meagreCovering : MeagreCoveringEqAleph1In N ↔ v 5 = aleph1In N
  /-- Meagre uniformity the first uncountable cardinal. -/
  meagreUniformity : MeagreUniformityEqAleph1In N ↔ v 4 = aleph1In N

theorem ExactIn.conventional {N : Set ZFSet.{u}} [TransitiveModel N] {v : Fin 10 → ZFSet.{u}}
    (h : ExactIn N v) (hc : CodeCharts N) : Conventional N v := by
  have hm := h.meagreIdeal
  have hcω := hm.cov_uncountable h.covMeagre
  have hnω := hm.non_uncountable h.nonMeagre
  have hv : LeastSizeIn N (Cantor.TreeCover N) (v 5) :=
    h.covMeagre.change hcω fun _ hK => hc.meagre.covering h.meagreTest hK
  have hn : LeastSizeIn N (Cantor.TreeNon N) (v 4) :=
    h.nonMeagre.change hnω fun _ hK _ _ => hc.meagre.uniformity hm hK
  refine ⟨hc.null, ?_, ?_, ?_, ?_, ?_, hv, hn, h.ch_iff, h.aleph2_iff,
    h.bounding_iff, h.dominating_iff, (hv.aleph1_iff hcω).symm, (hn.aleph1_iff hnω).symm⟩
  · rw [← hc.null]
    exact h.nullIdeal
  · rw [← hc.null]
    exact h.addNull
  · rw [← hc.null]
    exact h.covNull
  · rw [← hc.null]
    exact h.nonNull
  · rw [← hc.null]
    exact h.cofNull

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B] {p : Targets.{u} 4}

/-- All generics over sufficiently closed hulls give the conventional values.
The charts remain available for further extensions preserving reals. -/
theorem Forces.all_generics_conventional (h : Forces B p) (hc : BooleanCCC B) :
    ∀ᶠ s in hulls, ∀ P : ForcingPoset s.model.carrier,
      Restriction s (BooleanForcing.poset B) P → HasCCC s.model.carrier P →
        ∀ G, ∀ hG : IsGeneric P G, CodeCharts (s.model.extend P hG).carrier ∧
          Conventional (s.model.extend P hG).carrier (entries s p) := by
  filter_upwards [h.all_generics hc, eventually_all_generics (eventually_codeCharts hc)]
    with s he hs P hr hp G hG
  obtain ⟨_, _, ht⟩ := hs P hr hp G hG
  exact ⟨ht, (he P hr hp G hG).conventional ht⟩

end TopologyByExample.Forcing.Cichon
