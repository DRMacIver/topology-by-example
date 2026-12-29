/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedSubcover
public import TopologyByExample.OpenProblems.Resolved.CohenSelections
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Resolved.LambdaChains
import TopologyByExample.Theorems.SparseTwin010

/-!
# A γ-subsequence of a linearly refinable cover in the Cohen model

Use a finer Polish topology to make the open sets closed. In a small
coinitial subfamily of the refinement, the sets of points covered on each
tail form a closed cover of size below the covering number of the meagre
ideal. A countable subcover now suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ClopenTails

open TopologicalSpace

open CardinalCharacteristics CohenSelections

private theorem common_tail {J : Type} [Countable J] (a : J → Set ℕ)
    (hi : ∀ j, (a j).Infinite)
    (hc : ∀ j k, (a j \ a k).Finite ∨ (a k \ a j).Finite) :
    ∃ S : Set ℕ, S.Infinite ∧ ∀ j, S ⊆* a j := by
  let : Preorder J :=
    { le := fun j k ↦ a k ⊆* a j
      le_refl := fun _ ↦ AlmostSubset.rfl
      le_trans := fun _ _ _ h h' ↦ AlmostSubset.trans h' h }
  have : IsDirectedOrder J := by
    refine ⟨fun j k ↦ ?_⟩
    rcases hc j k with h | h
    · exact ⟨j, le_rfl, h⟩
    exact ⟨k, h, le_rfl⟩
  exact exists_infinite_forall_almostSubset hi fun _ _ h ↦ h

private theorem closed_rows {X : Type} [TopologicalSpace X] [PolishSpace X]
    (U : ℕ → Set X) (hu : ∀ n, IsClosed (U n)) (r : X → Set ℕ)
    (hr : ∀ x, (r x).Infinite ∧ r x ⊆ {n | x ∈ U n})
    (hc : ∀ x y, (r x \ r y).Finite ∨ (r y \ r x).Finite)
    (h : SmallLambdaLargeCovering) :
    ∃ S : Set ℕ, S.Infinite ∧ ∀ x, {n ∈ S | x ∉ U n}.Finite := by
  obtain ⟨A, ha, hcoin⟩ := LambdaChains.exists_coinitial h.1 hc
  let C (p : A × ℕ) := ⋂ n ∈ r p.1.val ∩ Ici p.2, U n
  have hclosed (p) : IsClosed (C p) := isClosed_biInter fun _ _ ↦ hu _
  have hcov (x : X) : ∃ p, x ∈ C p := by
    obtain ⟨y, hy, hf⟩ := hcoin x
    obtain ⟨m, hm⟩ := hf.bddAbove
    refine ⟨(⟨y, hy⟩, m + 1), mem_iInter₂.mpr fun n hn ↦ (hr x).2 ?_⟩
    exact by_contra fun hx ↦ (not_lt_of_ge (hm ⟨hn.1, hx⟩)) hn.2
  have hcard : #(A × ℕ) < meagreCoveringNumber := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_of_le aleph0_lt_aleph_one.le ha aleph0_lt_aleph_one.le).trans_lt h.2
  obtain ⟨J, hj, hsub⟩ := countable_closed_subcover hcard C hclosed hcov
  have := hj.to_subtype
  obtain ⟨S, hs, he⟩ := common_tail (fun j : J ↦ r j.val.1.val)
    (fun _ ↦ (hr _).1) (fun _ _ ↦ hc _ _)
  refine ⟨S, hs, fun x ↦ ?_⟩
  obtain ⟨p, hp, hx⟩ := hsub x
  refine ((almostSubset_iff.mp (he ⟨p, hp⟩)).union (finite_Iio p.2)).subset ?_
  rintro n ⟨hn, hn'⟩
  by_cases hnp : n < p.2
  · exact Or.inr hnp
  exact Or.inl ⟨hn, fun h ↦ hn' (mem_iInter₂.mp hx n ⟨h, le_of_not_gt hnp⟩)⟩

/-- TBE-OP-1755 holds when λ-sets have size at most ℵ₁ and the
covering number of the meagre ideal exceeds ℵ₁. -/
theorem star_to_gamma (h : SmallLambdaLargeCovering) :
    Opit2Ch01To17.TsabanCantorSetTauStarToGamma := by
  have : PolishSpace (ℕ → Bool) := {}
  rintro U hu _ ⟨r, hr, hc⟩
  choose t ht hp hclosed _ using fun n ↦ (hu n).1.isClopenable
  obtain ⟨t', ht', -, hp'⟩ := PolishSpace.exists_polishSpace_forall_le t ht hp
  exact @closed_rows _ t' hp' U (fun n ↦ (hclosed n).mono (ht' n)) r hr hc h

end TopologyByExample.OpenProblems.Resolved.ClopenTails
