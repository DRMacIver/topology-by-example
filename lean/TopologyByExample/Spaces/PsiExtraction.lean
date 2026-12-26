/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiCodes

/-!
# Closed discrete subspaces and λ-sets

In a separable Fréchet–Urysohn Hausdorff space, sequences from a countable
dense subset give an almost disjoint family indexed by the points of any
subspace. Open separation of two parts of the subspace furnishes a
partitioner. For closed discrete subspaces this gives a cardinal test for
pseudonormality and normality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal Function

namespace TopologyByExample.PsiPartitions

variable {X : Type} [TopologicalSpace X] [T2Space X] [FrechetUrysohnSpace X] [SeparableSpace X]

/-- Coding sequences from a countable dense set transfers all open separations
to a single indexed almost disjoint family. -/
theorem exists_traces (E : Set X) :
    ∃ A : Data E, ∀ S : Set E,
      SeparatedNhds (Subtype.val '' S) (Subtype.val '' Sᶜ) → ∃ Z, A.Partitions S Z := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  choose u hu ht using fun i : E ↦ mem_closure_iff_seq_limit.mp (hd i.val)
  let v (i : E) (n : ℕ) := Nat.pair n (e ⟨u i n, hu i n⟩)
  have hi (i : E) : Injective (v i) := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).1
  have hf {i j : E} (h : i ≠ j) : (range (v i) ∩ range (v j)).Finite := by
    obtain ⟨U, V, ho, hp, hx, hy, huv⟩ := t2_separation (Subtype.val_injective.ne h)
    obtain ⟨k, hk⟩ := eventually_atTop.1
      (((ht i).eventually (ho.mem_nhds hx)).and ((ht j).eventually (hp.mem_nhds hy)))
    apply ((finite_Iio k).image (v i)).subset
    rintro _ ⟨⟨n, rfl⟩, m, hmn⟩
    obtain ⟨rfl, he'⟩ := Nat.pair_eq_pair.mp hmn
    refine ⟨m, mem_Iio.mpr (lt_of_not_ge fun hm ↦ ?_), rfl⟩
    have h' : u j m = u i m := congrArg Subtype.val (he he')
    exact disjoint_left.mp huv (hk m hm).1 (h' ▸ (hk m hm).2)
  let A : Data E := ⟨fun i ↦ range (v i), fun i ↦ infinite_range_of_injective (hi i), @hf⟩
  refine ⟨A, ?_⟩
  rintro S ⟨U, V, ho, hp, hs, hr, huv⟩
  let Z := {m | (Nat.unpair m).2 ∈ e '' ((Subtype.val : D → X) ⁻¹' U)}
  refine ⟨Z, A.partitions_of_eventually (u := v) (fun _ ↦ rfl) ?_⟩
  intro i
  have hz (n : ℕ) : v i n ∈ Z ↔ u i n ∈ U := by
    simp only [Z, v, mem_ofPred_eq, Nat.unpair_pair, he.mem_set_image, mem_preimage]
  by_cases h : i ∈ S
  · filter_upwards [(ht i).eventually (ho.mem_nhds (hs (mem_image_of_mem _ h)))] with n hn
    exact iff_of_true ((hz n).mpr hn) h
  filter_upwards [(ht i).eventually (hp.mem_nhds (hr (mem_image_of_mem _ h)))] with n hn
  exact iff_of_false (fun h' ↦ disjoint_left.mp huv ((hz n).mp h') hn) h

/-- A closed discrete subset of a separable pseudonormal Fréchet–Urysohn
Hausdorff space has the cardinality of a λ-set of the Cantor space. -/
theorem exists_lambdaSet [PseudonormalSpace X] {E : Set X} (he : IsClosed E) (hd : IsDiscrete E) :
    ∃ T : Set Bits, LambdaSet T ∧ #T = #E := by
  have := isDiscrete_iff_discreteTopology.mp hd
  obtain ⟨A, ha⟩ := exists_traces E
  refine ⟨A.codes, A.lambdaSet ?_, A.cardinality_codes⟩
  intro S hs
  exact ha S (PseudonormalSpace.out (hs.image Subtype.val)
    (he.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_discrete _))
    (he.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_discrete _))
    (disjoint_image_of_injective Subtype.val_injective disjoint_compl_right))

/-- A closed discrete subset of a separable normal Fréchet–Urysohn
Hausdorff space has the cardinality of a Q-set of the Cantor space. -/
theorem exists_qSet [NormalSpace X] {E : Set X} (he : IsClosed E) (hd : IsDiscrete E) :
    ∃ T : Set Bits, QSet T ∧ #T = #E := by
  have := isDiscrete_iff_discreteTopology.mp hd
  obtain ⟨A, ha⟩ := exists_traces E
  refine ⟨A.codes, A.qSet (A.normalSpace_iff.mpr ?_), A.cardinality_codes⟩
  intro S
  exact ha S (NormalSpace.normal _ _
    (he.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_discrete _))
    (he.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_discrete _))
    (disjoint_image_of_injective Subtype.val_injective disjoint_compl_right))

end TopologyByExample.PsiPartitions
