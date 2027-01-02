/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Sliced.Escape
public import TopologyByExample.Theorems.PairAlternativeAlpha
public import TopologyByExample.Theorems.SparseTwin002
import TopologyByExample.Theorems.SparseTwin010
import TopologyByExample.Theorems.TinyBundle004
import all TopologyByExample.Theorems.PairAlternativeAlpha
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Thinning a family of size below the dominating number

Each finite union meets the assigned generators in finite sets except
at finitely many indices. Exceed the corresponding bounds infinitely
often for each finite union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Sliced

open CardinalCharacteristics
open Cardinal hiding univ

/-- Every infinite almost disjoint family of cardinality below the dominating
number admits the required thinnings, even by deleting finite initial segments. -/
theorem of_small {M : Set (Set ℕ)} (hm : TopologyByExample.IsAlmostDisjointFamily M)
    (hi : M.Infinite) (hd : #M < dominatingNumber) : Escapes M := by
  intro b hb hm' s hs
  have := hi.to_subtype
  let K := {C : Finset (Set ℕ) // (C : Set (Set ℕ)) ⊆ M}
  have hk : #K < dominatingNumber :=
    (Morita.Balogh.mk_finset_subset_le (aleph0_le_mk M) (M := M) le_rfl).trans_lt hd
  let f (C : K) (n : ℕ) := sSup (b n ∩ ⋃₀ (C.val : Set (Set ℕ)))
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt
    (F := range f) (mk_range_le.trans_lt hk)
  refine ⟨fun n ↦ s n \ Iic (g n),
    fun n ↦ ⟨sdiff_subset, (hs n).2.sdiff (finite_Iic _)⟩, ?_⟩
  intro C hc hC
  let c : K := ⟨hc.toFinset, by rw [hc.coe_toFinset]; exact hC⟩
  obtain ⟨N, hN⟩ := (hc.preimage hb.injOn).bddAbove
  by_contra! hn
  apply hg _ (mem_range_self c)
  filter_upwards [eventually_gt_atTop N] with n hn'
  have he : b n ∉ C := fun h ↦ hn'.not_ge (hN h)
  have hf := MADSlicing.finite_inter_sUnion hm hc hC (hm' n) he
  obtain ⟨z, hz, hz'⟩ := not_disjoint_iff.mp (hn n)
  change g n ≤ sSup (b n ∩ ⋃₀ (hc.toFinset : Set (Set ℕ)))
  rw [hc.coe_toFinset]
  exact (lt_of_not_ge hz.2).le.trans (le_csSup hf.bddAbove ⟨(hs n).1 hz.1, hz'⟩)

/-- The family hypothesis follows if a maximal almost disjoint family can
have size below the dominating number. -/
theorem of_almostDisjoint_lt (h : almostDisjointNumber < dominatingNumber) :
    ∃ M : Set (Set ℕ), IsMaximalAlmostDisjointFamily M ∧ M.Infinite ∧ Escapes M := by
  obtain ⟨M, hm, he⟩ := almostDisjointNumber_exists_witness
  have ha : TopologyByExample.IsAlmostDisjointFamily M :=
    ⟨hm.2.1.1, fun a ha b hb ↦ hm.2.1.2 a ha b hb⟩
  refine ⟨M, ⟨ha, ?_⟩, hm.1, of_small ha hm.1 (he.trans_lt h)⟩
  intro S hs
  by_contra h'
  apply Orthogonal.unextendible hm hs
  intro B hb
  rw [inter_comm]
  exact not_infinite.mp fun hi ↦ h' ⟨B, hb, hi⟩

end TopologyByExample.Alpha.Transversal.Sliced
