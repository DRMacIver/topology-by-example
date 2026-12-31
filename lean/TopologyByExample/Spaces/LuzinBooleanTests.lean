/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanSums
public import TopologyByExample.Spaces.BooleanCharacterGroup

/-!
# Countable closures and convergent sequences

For a countable set of rows, one column detects any specified extra row without
detecting those already chosen. This keeps countable sets inside closed countable
subgroups. On a sequence of finite sums every character of the abstract Boolean
group is realised by one column, so the character topology rules out nontrivial
convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

variable {r : OmegaOne → Cube}

/-- Within the subgroup of all sums, the sums on countably many rows form a closed set. -/
theorem AllTests.isClosed_sums (hr : AllTests r) {S : Set OmegaOne} (hs : S.Countable) :
    IsClosed ((Subtype.val : Group r → Cube) ⁻¹' sums r S) := by
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨s, he⟩ : x.val ∈ range (total r) := x.property
  by_contra hn
  have hsub : ¬(s : Set OmegaOne) ⊆ S := fun h ↦ hn ⟨s, h, he⟩
  obtain ⟨a, ha, has⟩ := not_subset.mp hsub
  obtain ⟨i, hi⟩ := hr.singleton (hs.union s.countable_toSet) a
  let B := {y : Group r | y.val i = 0}
  have hb : IsClosed B :=
    isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  have hd : (Subtype.val : Group r → Cube) ⁻¹' sums r S ⊆ B := by
    rintro y ⟨t, ht, hy⟩
    change (t : Set OmegaOne) ⊆ S at ht
    have hat : a ∉ t := fun h ↦ has (ht h)
    change y.val i = 0
    rw [← hy, hi t (ht.trans subset_union_left), ite_eq_right hat]
  have hzero : x.val i = 0 := closure_minimal hd hb hx
  rw [← he, hi s subset_union_right, ite_eq_left (Finset.mem_coe.mp ha)] at hzero
  exact one_ne_zero hzero

/-- The closure of every countable subset is countable. -/
theorem AllTests.countable_closure (hr : AllTests r) {A : Set (Group r)} (ha : A.Countable) :
    (closure A).Countable := by
  have : Countable A := ha.to_subtype
  choose s hs using fun a : A ↦ (show a.val.val ∈ range (total r) from a.val.property)
  let S := ⋃ a, (s a : Set OmegaOne)
  have hc : S.Countable := countable_iUnion fun a ↦ (s a).countable_toSet
  refine ((countable_sums r hc).preimage Subtype.val_injective).mono
    (closure_minimal (fun a h ↦ ?_) (hr.isClosed_sums hc))
  exact ⟨s ⟨a, h⟩, (fun _ hi ↦ mem_iUnion.mpr ⟨⟨a, h⟩, hi⟩), hs ⟨a, h⟩⟩

private def character (s : Finset OmegaOne) (z : Cube) : ZMod 2 := ∑ i ∈ s, z i

private theorem character_discrete : SequentiallyDiscreteSpace (range character) := by
  refine sequentiallyDiscrete_of_compact_homomorphisms (f := Subtype.val)
    IsEmbedding.subtypeVal ?_ ?_
  · rintro ⟨_, s, rfl⟩
    exact continuous_finsetSum _ fun i _ ↦ continuous_apply i
  · rintro ⟨_, s, rfl⟩ a b
    exact Finset.sum_add_distrib

/-- No nontrivial convergent sequence survives all the tests on countable sets of rows. -/
theorem AllTests.sequentiallyDiscrete (hr : AllTests r) : SequentiallyDiscreteSpace (Group r) := by
  constructor
  intro u x hu
  choose s hs using fun n ↦ (show (u n).val ∈ range (total r) from (u n).property)
  obtain ⟨t, ht⟩ : x.val ∈ range (total r) := x.property
  let S := (t : Set OmegaOne) ∪ ⋃ n, (s n : Set OmegaOne)
  have hc : S.Countable := t.countable_toSet.union (countable_iUnion fun n ↦ (s n).countable_toSet)
  let f := rangeFactorization character
  have hconv : Tendsto (f ∘ s) atTop (𝓝 (f t)) := by
    apply tendsto_subtype_rng.mpr
    refine tendsto_pi_nhds.mpr fun z ↦ ?_
    obtain ⟨i, hi⟩ := hr S hc z
    have he (w : Finset OmegaOne) (hw : (w : Set OmegaOne) ⊆ S) :
        character w z = total r w i := by
      rw [total, Finset.sum_apply]
      exact Finset.sum_congr rfl fun j hj ↦ (hi j (hw hj)).symm
    have he' : (fun n ↦ character (s n) z) = fun n ↦ (u n).val i := by
      funext n
      have hn : (s n : Set OmegaOne) ⊆ S := fun _ hj ↦ Or.inr (mem_iUnion.mpr ⟨n, hj⟩)
      rw [he (s n) hn, hs]
    change Tendsto (fun n ↦ character (s n) z) atTop (𝓝 (character t z))
    rw [he', he t subset_union_left, ht]
    exact ((continuous_apply i).comp continuous_subtypeVal).continuousAt.tendsto.comp hu
  filter_upwards [character_discrete.eventually_eq_of_tendsto _ _ hconv] with n hn
  apply Subtype.ext
  rw [← hs, ← ht]
  funext i
  rw [total, total, Finset.sum_apply, Finset.sum_apply]
  exact congrFun (congrArg Subtype.val hn) (fun j ↦ r j i)

end TopologyByExample.LuzinBoolean
