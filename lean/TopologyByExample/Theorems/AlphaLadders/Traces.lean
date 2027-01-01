/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLadders.Small
public import TopologyByExample.Spaces.LadderSystemSmall
public import TopologyByExample.Spaces.LadderSystemCompact

/-!
# Disjoint tails and the number of infinite traces

The closure of a set of nodes adds exactly the tips of the ladders
which meet it infinitely often. At any infinite cardinal, this provides
the second of two tests for W on all small subspaces of the compactum.
The first asks for disjoint tails within small subfamilies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace OnePoint Cardinal

namespace TopologyByExample.LadderSystems.Data

open Space

variable {I N : Type} (A : Data I N) {κ : Cardinal}

/-- The labels whose ladders meet D infinitely often. -/
def active (D : Set N) : Set I := {i | (A.s i ⁻¹' D).Infinite}

/-- Only new tips can enter a closure. -/
theorem closure_eq (P : Set A.Space) :
    closure P = P ∪ tip '' A.active (node ⁻¹' P) := by
  refine Subset.antisymm ?_ (union_subset subset_closure ?_)
  · intro x hx
    cases x with
    | node u =>
      obtain ⟨_, rfl, h⟩ := mem_closure_iff.mp hx _ (A.isOpen_node u) rfl
      exact .inl h
    | tip i =>
      by_cases hi : tip i ∈ P
      · exact .inl hi
      refine .inr ⟨i, ?_, rfl⟩
      intro hf
      obtain ⟨n, hn⟩ := hf.bddAbove
      obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hx _ (A.isOpen_basic i (n + 1)) rfl
      cases z with
      | tip j => exact hi ((tip_mem_basic.mp hz) ▸ hz')
      | node u =>
        obtain ⟨m, hm, rfl⟩ := node_mem_basic.mp hz
        exact (not_lt_of_ge (hn hz')) hm
  rintro _ ⟨i, hi, rfl⟩
  refine mem_closure_iff.mpr fun U ho hx ↦ ?_
  obtain ⟨n, hn⟩ := basic_of_open ho hx
  obtain ⟨m, hm, hle⟩ := (show (A.s i ⁻¹' (node ⁻¹' P)).Infinite from hi).exists_gt n
  exact ⟨_, hn (node_mem_basic.mpr ⟨m, hle.le, rfl⟩), hm⟩

/-- Number of new tips as the exact cardinal condition. -/
theorem small_closures (hk : ℵ₀ ≤ κ) :
    (∀ P : Set A.Space, #P ≤ κ → #(closure P) ≤ κ) ↔
      ∀ D : Set N, #D ≤ κ → #(A.active D) ≤ κ := by
  constructor
  · intro h D hd
    let P : Set A.Space := node '' D
    have hp : node ⁻¹' P = D := preimage_image_eq _ (fun _ _ e ↦ node.inj e)
    refine (mk_le_mk_of_subset (show A.active D ⊆ labels (closure P) from ?_)).trans
      ((mk_labels_le _).trans (h P (mk_image_le.trans hd)))
    intro i hi
    rw [A.closure_eq]
    exact .inr ⟨i, hp.symm ▸ hi, rfl⟩
  intro h P hp
  rw [A.closure_eq]
  exact (mk_union_le _ _).trans (add_le_of_le hk hp (mk_image_le.trans
    (h _ ((mk_preimage_of_injective _ _ (fun _ _ e ↦ node.inj e)).trans hp))))

/-- A winning neighbourhood strategy on every subspace of size at most
κ is governed by two conditions on the ladder family. -/
theorem small_w_iff (hk : ℵ₀ ≤ κ) :
    (∀ P : Set (OnePoint A.Space), #P ≤ κ → WSpace P) ↔
      A.SmallCuts κ ∧ ∀ D : Set N, #D ≤ κ → #(A.active D) ≤ κ := by
  have : T2Space A.Space := A.t2
  rw [WSpace.small_iff_metric hk, A.smallCuts_iff hk, A.small_closures hk]

/-- The countable case involves only infinite traces. -/
theorem countable_w_iff :
    (∀ P : Set (OnePoint A.Space), P.Countable → WSpace P) ↔
      ∀ D : Set N, D.Countable → (A.active D).Countable := by
  simpa only [le_aleph0_iff_set_countable, A.smallCuts_aleph0, true_and]
    using A.small_w_iff (κ := ℵ₀) le_rfl

/-- At the full size the trace bound disappears, leaving exactly
the existence of pairwise disjoint tails. -/
theorem onePoint_w_iff : WSpace (OnePoint A.Space) ↔ A.Separated Set.univ := by
  have : T2Space A.Space := A.t2
  exact WSpace.onePoint_metric.trans A.metrizable_iff

end TopologyByExample.LadderSystems.Data
