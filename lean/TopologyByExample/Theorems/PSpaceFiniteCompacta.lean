/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Compact subsets of P-spaces without injective convergent sequences

In a P-space with no injective convergent sequence every compact set is finite; no separation
axiom is needed. Given distinct points `a i` of a compact set, the sets
`U n = ⋂ i ≥ n, (closure {a i})ᶜ` are open and increase with `n`. A point lying in the closure of
infinitely many `{a i}` would be a limit of those `a i`, so the `U n` cover the space, and
compactness puts the whole compact set inside one `U n`, which misses `a n`.

## Main results

* `TopologyByExample.PSpace.finite_of_isCompact_of_not_hasNontrivialConvergentSequence`

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a P-space with no injective convergent sequence, every compact subset is finite. -/
theorem PSpace.finite_of_isCompact_of_not_hasNontrivialConvergentSequence [PSpace X]
    (hseq : ¬HasNontrivialConvergentSequence X) {K : Set X} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  let e := Set.Infinite.natEmbedding K hinf
  let a : ℕ → X := fun i ↦ (e i : X)
  have ha : Function.Injective a := fun i j h ↦ e.injective (Subtype.ext h)
  let U : ℕ → Set X := fun n ↦ ⋂ i : {i : ℕ // n ≤ i}, (closure {a i})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    PSpace.isOpen_iInter _ fun _ ↦ isClosed_closure.isOpen_compl
  have hUm : Monotone U := fun m n hmn ↦
    iInter_mono' fun i ↦ ⟨⟨i, hmn.trans i.property⟩, le_rfl⟩
  have hcover : K ⊆ ⋃ n, U n := by
    intro x _
    by_contra hx
    simp only [mem_iUnion, not_exists, U, mem_iInter, mem_compl_iff, not_forall,
      not_not] at hx
    have hI : {i : ℕ | x ∈ closure {a i}}.Infinite :=
      Set.infinite_of_forall_exists_gt fun n ↦ by
        obtain ⟨⟨i, hi⟩, hx⟩ := hx (n + 1)
        exact ⟨i, hx, hi⟩
    let f := hI.natEmbedding
    refine hseq ⟨fun n ↦ a (f n), x, fun i j h ↦ f.injective (Subtype.ext (ha h)), ?_⟩
    refine tendsto_nhds.2 fun V hV hxV ↦ Eventually.of_forall fun n ↦ ?_
    exact specializes_iff_mem_closure.2 (f n).property |>.mem_open hV hxV
  obtain ⟨n, hn⟩ := hK.elim_directed_cover U hUo hcover hUm.directed_le
  exact mem_iInter.1 (hn (e n).property) ⟨n, le_rfl⟩ (subset_closure rfl)

end TopologyByExample
