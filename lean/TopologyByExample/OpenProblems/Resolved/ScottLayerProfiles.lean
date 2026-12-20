/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RootedScottFamilies
public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.OpenProblems.Resolved.ScottComparisons
import TopologyByExample.Theorems.FirstScottSobriety
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.SparseTwin047
import TopologyByExample.Operators.SparseTwin001
import TopologyByExample.Operators.SparseTwin002
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# The two first-countable coherent Scott profiles

Any two nonempty open sets contain a common point at a sufficiently high level.
Nevertheless each point misses one of a countable collection of dense open tests.
Thus there is no generic point and the space is not Baire. Discrete summands
let us impose noncompactness and vary second countability.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ScottLayerProfiles

open RootedScottFamilies DomainProfiles

/-- The family of subsets of a singleton at the prescribed level. -/
def tip (n : ℕ) : Point where
  level := n
  tree := {a | a ⊆ ({n} : Finset ℕ)}
  empty := Finset.empty_subset _
  root a ha := Finset.insert_subset (Finset.mem_singleton_self n) ha
  lower a ha i hi := (Finset.mem_singleton.mp (ha hi)).ge
  down a ha b hb := hb.trans ha
  noBranch f hf := by
    refine ⟨{0, 1}, fun h => ?_⟩
    have h₀ := Finset.mem_singleton.mp
      (h (Finset.mem_image_of_mem f (by simp : 0 ∈ ({0, 1} : Finset ℕ))))
    have h₁ := Finset.mem_singleton.mp
      (h (Finset.mem_image_of_mem f (by simp : 1 ∈ ({0, 1} : Finset ℕ))))
    exact (hf Nat.zero_lt_one).ne (h₀.trans h₁.symm)

private theorem inter {U V : Set Point} (ho : IsOpen U) (hv : IsOpen V)
    (hu : U.Nonempty) (hw : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨n, hn, hm⟩ := ((high ho hu).and (high hv hw)).exists
  exact ⟨tip n, hn _ le_rfl, hm _ le_rfl⟩

private def test (n : ℕ) : Set Point := {x | {n} ∉ x.tree}

private theorem test_nonempty (n : ℕ) : (test n).Nonempty := by
  refine ⟨tip (n + 1), fun h => ?_⟩
  exact (Nat.lt_succ_self n).ne (Finset.mem_singleton.mp (h (Finset.mem_singleton_self n)))

private theorem misses (x : Point) : x ∉ test x.level := fun h =>
  h (x.root ∅ x.empty)

/-- The dense open tests have empty intersection. -/
theorem not_baireSpace : ¬ BaireSpace Point := by
  intro h
  have : Nonempty Point := ⟨tip 0⟩
  have : PreirreducibleSpace Point := .of_forall_nonempty_inter @inter
  have ho (n : ℕ) : IsOpen (test n) := open_test _
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho (fun n => (ho n).dense (test_nonempty n))).nonempty
  exact misses x (mem_iInter.mp hx _)

/-- A generic point would belong to every test. -/
theorem not_wellFilteredSpace : ¬ WellFilteredSpace Point := by
  intro h
  have : SoberSpace Point := OpenProblemTheorems.soberSpace_of_firstCountable_of_wellFiltered
  have : PreirreducibleSpace Point := .of_forall_nonempty_inter @inter
  have : IrreducibleSpace Point := ⟨⟨tip 0⟩⟩
  let x := genericPoint Point
  obtain ⟨y, hy⟩ := test_nonempty x.level
  exact misses x ((genericPoint_specializes y).mem_open (open_test _) hy)

/-- TBE-OP-6112. A countable discrete summand excludes compactness. -/
theorem secondCountable : DomainProfile00001000100000010000110 := by
  have hnc : ¬ CoreCompactSpace Point := by
    intro h
    have : SoberSpace Point := FirstScott.soberSpace_of_coreCompact
    exact not_wellFilteredSpace wellFilteredSpace_of_soberSpace
  have hnl : ¬ LocallyCompactSpace Point := fun _ => hnc coreCompactSpace_of_locallyCompactSpace
  have ht : ¬ TDSpace Point := by
    intro h
    have : AlexandrovDiscrete Point := alexandrovDiscrete_of_tdSpace_of_scott
    have : BSpace Point := bSpace_of_alexandrovDiscrete
    have : CSpace Point := cSpace_of_bSpace
    exact hnl locallyCompactSpace_of_cSpace
  have hu : ¬ Countable Point := fun _ => hnl CountableScott.locallyCompactSpace_of_firstCountable
  have : DSpace ℕ := dSpace_of_t1Space
  have : BSpace ℕ := bSpace_of_alexandrovDiscrete
  have : CSpace ℕ := cSpace_of_bSpace
  have : ScottTopologySpace ℕ := scottTopologySpace_of_cSpace_of_dSpace
  have : CoherentSpace ℕ := ⟨fun _ _ h _ h' _ => h.inter_right h'.isClosed⟩
  exact ⟨Point ⊕ ℕ, inferInstance, inferInstance, inferInstance,
    fun h => not_wellFilteredSpace (wellFilteredSpace_sum_iff.mp h).1, inferInstance,
    fun h => hnc (coreCompactSpace_sum_iff.mp h).1,
    fun _ => Set.infinite_univ (isCompact_iff_finite.mp
      ((IsClosedEmbedding.inr (X := Point) (Y := ℕ)).compactSpace.isCompact_univ)),
    inferInstance, inferInstance, fun _ => not_baireSpace (IsOpenEmbedding.inl (Y := ℕ)).baireSpace,
    fun h => ht (tdSpace_sum_iff.mp h).1, fun h => hu (countable_sum_iff.mp h).1, inferInstance⟩

/-- TBE-OP-6110. A further uncountable discrete summand excludes second countability. -/
theorem firstCountable : DomainProfile00001000100000010000100 :=
  ScottComparisons.dropSecondCountability secondCountable

end TopologyByExample.OpenProblems.Resolved.ScottLayerProfiles
