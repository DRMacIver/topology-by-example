/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.KTranslateMoscow

/-!
# Products of K-separable paratopological groups are Moscow

For TBE-OP-4416 take increasing compact pieces in each factor, adjoining
the identity to every piece. Products at the same level form a countable
family of compact sets with dense union. The preceding translation
argument now applies to the whole product.

A. V. Arhangel'skii, *Moscow spaces and topological groups*, Topology
Proceedings 25, Theorem 3.19, pp. 410–411, already states this conclusion,
since a groupy space there is a dense subspace of a paratopological group.
The printed proof cites a cellularity theorem for topological groups only.
Here the translation argument works directly for paratopological groups, as
asked in Arhangel'skii and Tkachenko, *Topological Groups and Related
Structures*, Problem 6.4.7.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.KTranslate

/-- Products of K-separable paratopological groups have a dense countable
union of compact sets. Only the choice of basepoints uses the groups. -/
public theorem product_pieces {ι : Type} (X : ι → Type)
    [∀ i, Group (X i)] [∀ i, TopologicalSpace (X i)] (hs : ∀ i, IsKSeparableSpace (X i)) :
    ∃ K : ℕ → Set (∀ i, X i), (∀ n, IsCompact (K n)) ∧ Dense (⋃ n, K n) := by
  classical
  choose S hd hc using hs
  let L (i : ι) (n : ℕ) : Set (X i) :=
    insert 1 (Subtype.val '' compactCovering (S i) n)
  let K (n : ℕ) := Set.pi univ fun i ↦ L i n
  refine ⟨K, fun n ↦ isCompact_univ_pi fun i ↦ ?_, ?_⟩
  · exact ((isCompact_compactCovering (S i) n).image continuous_subtypeVal).insert 1
  have hsub : Set.pi univ S ⊆ closure (⋃ n, K n) := by
    intro x hx
    choose m hm using fun i ↦ exists_mem_compactCovering (⟨x i, hx i (mem_univ i)⟩ : S i)
    refine mem_closure_iff_nhds.mpr ?_
    intro W hw
    rw [nhds_pi] at hw
    obtain ⟨F, V, hv, hV⟩ := Filter.mem_pi'.mp hw
    let y : ∀ i, X i := fun i ↦ if i ∈ F then x i else 1
    refine ⟨y, hV ?_, mem_iUnion.mpr ⟨F.sup m, ?_⟩⟩
    · intro i hi
      rw [show y i = x i from ite_eq_left hi]
      exact mem_of_mem_nhds (hv i)
    intro i _
    change y i ∈ insert 1 (Subtype.val '' compactCovering (S i) (F.sup m))
    by_cases hi : i ∈ F
    · rw [show y i = x i from ite_eq_left hi]
      exact mem_insert_of_mem _ ⟨_, compactCovering_subset (S i)
        (Finset.le_sup (f := m) hi) (hm i), rfl⟩
    · rw [show y i = 1 from ite_eq_right hi]
      exact mem_insert _ _
  have hd' : Dense (Set.pi univ S) := dense_pi _ fun i _ ↦ hd i
  exact fun x ↦ closure_minimal hsub isClosed_closure (hd' x)

/-- TBE-OP-4416, affirmative in ZFC. -/
public theorem op4416 : ProductKSeparableParatopologicalGroupsMoscow := by
  intro ι X _ _ h
  have (i : ι) : T35Space (X i) := (h i).2.1
  have (i : ι) : ContinuousMul (X i) := ⟨(h i).1⟩
  obtain ⟨K, hc, hd⟩ := product_pieces X fun i ↦ (h i).2.2
  exact moscow K hc hd

end TopologyByExample.OpenProblems.Resolved.KTranslate
