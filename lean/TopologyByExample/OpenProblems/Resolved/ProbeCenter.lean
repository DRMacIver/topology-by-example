/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProbeMatrix
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Algebra.Ring.Basic

/-!
# The center with the topology of the rational probes

On each countable family of vectors all rational tests are available.
If a sequence tends to zero, the integer-valued tests given by arbitrary
subsets of the basis therefore vanish eventually. The Baire theorem on
the Boolean cube makes this uniform outside a finite set of basis
elements, proving eventual vanishing of the vectors themselves.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Probe

/-- Observation by all probes at once. -/
def values : Z →+ (I → ℚ) where
  toFun x i := probe i x
  map_zero' := funext fun _ ↦ map_zero _
  map_add' x y := funext fun _ ↦ map_add _ x y

/-- Equip the center with the initial topology of the rational probes. -/
scoped instance : TopologicalSpace Z := .induced values inferInstance

theorem values_emb : IsEmbedding values := ⟨⟨rfl⟩, probes_injective⟩

scoped instance : T2Space Z := values_emb.t2Space
scoped instance : IsTopologicalAddGroup Z := values_emb.toIsInducing.isTopologicalAddGroup values

theorem probe_cont (i : I) : Continuous (probe i) := (continuous_apply i).comp values_emb.continuous

private def mark (b : Bool) : ℤ := if b then 1 else 0

private def readZ (x : Z) (b : I → Bool) : ℤ := x.sum fun i m ↦ m * mark (b i)

private theorem read_cont (x : Z) : Continuous (readZ x) := by
  have h : Continuous mark := continuous_of_discreteTopology
  exact continuous_finsetSum x.support fun i _ ↦ continuous_const.mul (h.comp (continuous_apply i))

private theorem read_cast (x : Z) (b : I → Bool) :
    (readZ x b : ℚ) = test (fun i ↦ (mark (b i) : ℚ)) x := by
  simp [readZ, Finsupp.sum, test]

private theorem read_eventually {u : ℕ → Z} (hu : Tendsto u atTop (𝓝 0)) (b : I → Bool) :
    ∀ᶠ n in atTop, readZ (u n) b = 0 := by
  let S := ⋃ n, ((u n).support : Set I)
  have hs : S.Countable := countable_iUnion fun n ↦ (u n).support.countable_toSet
  let v := fun i ↦ (mark (b i) : ℚ)
  obtain ⟨i, hi⟩ := interpolate hs v
  have he (n : ℕ) : probe i (u n) = (readZ (u n) b : ℚ) :=
    (probe_agrees (u n) (v := v) (fun j hj ↦ hi j (mem_iUnion.mpr ⟨n, hj⟩))).trans
      (read_cast _ _).symm
  have ht : Tendsto (fun n ↦ readZ (u n) b) atTop (𝓝 0) := by
    apply Int.isClosedEmbedding_coe_rat.isEmbedding.tendsto_nhds_iff.mpr
    rw [Int.cast_zero, ← map_zero (probe i)]
    exact (((probe_cont i).tendsto 0).comp hu).congr' (Eventually.of_forall he)
  exact ht.eventually ((isOpen_discrete {(0 : ℤ)}).mem_nhds rfl)

private theorem read_diff (x : Z) (b : I → Bool) (j : I) [DecidableEq I] :
    readZ x (update b j true) - readZ x (update b j false) = x j := by
  unfold readZ Finsupp.sum
  rw [← Finset.sum_sub_distrib, Finset.sum_eq_single j]
  · simp [mark]
  · intro k _ hk
    simp [update_of_ne hk]
  · intro h
    simp [Finsupp.notMem_support_iff.mp h]

/-- Convergent sequences in the center are eventually constant. -/
theorem eventually_zero_Z {u : ℕ → Z} (hu : Tendsto u atTop (𝓝 0)) :
    ∀ᶠ n in atTop, u n = 0 := by
  classical
  let F (N : ℕ) := {b : I → Bool | ∀ n ≥ N, readZ (u n) b = 0}
  have hc : ∀ N, IsClosed (F N) := by
    intro N
    simp only [F, ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_eq (read_cont _) continuous_const
  have hf : ⋃ N, F N = univ := eq_univ_of_forall fun b ↦
    mem_iUnion.mpr (eventually_atTop.mp (read_eventually hu b))
  obtain ⟨N, b, hb⟩ := nonempty_interior_of_iUnion_of_closed hc hf
  obtain ⟨J, V, hV, hs⟩ := isOpen_pi_iff.mp isOpen_interior b hb
  have he (j : I) : ∀ᶠ n in atTop, u n j = 0 := by
    filter_upwards [read_eventually hu (update (fun _ ↦ false) j true),
      read_eventually hu (update (fun _ ↦ false) j false)] with n ht hf
    rw [← read_diff _ (fun _ ↦ false), ht, hf, sub_self]
  filter_upwards [eventually_ge_atTop N, (eventually_all_finset J).mpr (fun j _ ↦ he j)]
    with n hn h
  ext j
  by_cases hj : j ∈ J
  · exact h j hj
  have hg (t : Bool) : readZ (u n) (update b j t) = 0 := by
    have hm : update b j t ∈ interior (F N) := by
      apply hs
      intro i hi
      rw [update_of_ne (show i ≠ j from fun e ↦ hj (e ▸ hi))]
      exact (hV i hi).2
    exact interior_subset hm n hn
  rw [← read_diff _ b, hg, hg, sub_self, Finsupp.zero_apply]

end TopologyByExample.OpenProblems.Resolved.Probe
