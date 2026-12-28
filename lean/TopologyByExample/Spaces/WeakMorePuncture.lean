/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMorePairs
public import TopologyByExample.Theorems.WeakProductSize
public import TopologyByExample.Theorems.OrderExtra

/-!
# Limits of functions on the punctured mixed weak power

If the index set is uncountable, the values of any continuous real
function along a sequence of distinct single changes converge. A suitable
second change witnesses this convergence for the whole sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [One G] [TopologicalSpace G] {L : Set I}

theorem double_exceptions (f : C(Puncture G L, ℝ)) (i : I) :
    {j | f (doubleChange G L i j) ≠ f (singleChange G L i)}.Countable := by
  obtain ⟨U, ho, hu⟩ := (isClosed_singleton (x := f (singleChange G L i))).isGδ.eq_iInter_nat
  have h (n : ℕ) : {j | f (doubleChange G L i j) ∉ U n}.Finite := by
    have hm : f (singleChange G L i) ∈ U n :=
      mem_iInter.mp (hu ▸ mem_singleton _) n
    exact eventually_cofinite.mp
      ((f.continuous.continuousAt.tendsto.comp (doubleChange_limit i)).eventually
        ((ho n).mem_nhds hm))
  refine (countable_iUnion (fun n ↦ (h n).countable)).mono fun j hj ↦ ?_
  by_contra hn
  apply hj
  change f (doubleChange G L i j) ∈ ({f (singleChange G L i)} : Set ℝ)
  rw [hu]
  exact mem_iInter.mpr fun n ↦ Classical.byContradiction fun h' ↦ hn (mem_iUnion.mpr ⟨n, h'⟩)

variable [Uncountable I]

theorem single_values_limit (f : C(Puncture G L, ℝ)) (e : ℕ ↪ I) :
    ∃ r : ℝ, Tendsto (fun n ↦ f (singleChange G L (e n))) atTop (𝓝 r) := by
  obtain ⟨j, hj⟩ := outside (countable_iUnion fun n ↦ double_exceptions f (e n))
  have ht : Tendsto e atTop cofinite := e.injective.tendsto_cofinite.mono_left atTop_le_cofinite
  refine ⟨f (singleChange G L j), ?_⟩
  apply (f.continuous.continuousAt.tendsto.comp ((doubleChange_limit j).comp ht)).congr
  intro n
  change f (doubleChange G L j (e n)) = _
  rw [doubleChange_comm]
  exact not_ne_iff.mp fun hn ↦ hj (mem_iUnion.mpr ⟨n, hn⟩)

theorem puncture_not_realcompact [T2Space G] : ¬RealcompactSpace (Puncture G L) := by
  intro hr
  let e := Infinite.natEmbedding I
  choose r h using fun f : C(Puncture G L, ℝ) ↦ single_values_limit f e
  let u := fun n ↦ singleChange G L (e n)
  have ht : Tendsto (realEvaluation ∘ u) atTop (𝓝 r) := tendsto_pi_nhds.mpr h
  have he := hr.isClosedEmbedding_realEvaluation
  obtain ⟨x, hx⟩ := he.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun n ↦ mem_range_self (u n))
  rw [← hx, ← he.isEmbedding.tendsto_nhds_iff] at ht
  exact x.property (tendsto_nhds_unique (continuous_subtypeVal.continuousAt.tendsto.comp ht)
    (singleChange_limit.comp (e.injective.tendsto_cofinite.mono_left atTop_le_cofinite)))

theorem not_hereditarily_realcompact [T2Space G] :
    ¬HereditarilyRealcompactSpace (Mixed G L) :=
  fun h ↦ puncture_not_realcompact (h.out {x | x ≠ centre G L})

end TopologyByExample.WeakProduct.Switch
