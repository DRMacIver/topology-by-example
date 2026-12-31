/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCarrierSteps
public import TopologyByExample.Theorems.CompactCarrierTree
import TopologyByExample.Theorems.PseudoIntersection

/-!
# Sequential compactness below two to the tower number

Closed carriers suffice in place of disjoint closures of subsequences.
At each stage take a pseudo-intersection of the earlier index sets and
thin it before splitting. Compactness makes the intersection of earlier
carriers a carrier for the thinned set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal Topology

namespace TopologyByExample.CompactSplitting

universe u

variable {X : Type u} [TopologicalSpace X] [CompactSpace X]

open scoped TopologyByExample

namespace Carrier

variable {x : ℕ → X}


/-- Thinning a pseudo-intersection at a stage below the tower number. -/
theorem lowerBound (a : towerLength.ToType) (t : Iio a → Carrier x)
    (ht : ∀ i j, i < j → Below (t j) (t i)) :
    ∃ s : Carrier x, ∀ i, Below s (t i) := by
  classical
  have anti (i j : Iio a) (h : i ≤ j) : (t j).A ⊆* (t i).A := by
    rcases h.eq_or_lt with rfl | h
    · exact AlmostSubset.rfl
    · exact (ht i j h).2.1
  obtain ⟨P, hp, hs⟩ := exists_pseudoIntersection_Iio a (T := fun i ↦ (t i).A)
    (fun i ↦ (t i).inf) anti (fun i j h ↦ (ht i j h).2.2)
  obtain ⟨Q, hq, hi, hd⟩ := exists_infinite_subset_infinite_sdiff hp
  refine ⟨⟨⋂ i, (t i).F, Q, isClosed_iInter (fun i ↦ (t i).closed), hi, ?_⟩, ?_⟩
  · intro U ho hu
    cases isEmpty_or_nonempty (Iio a) with
    | inl he =>
      have he' : (⋂ i, (t i).F) = Set.univ := iInter_of_empty _
      rw [he'] at hu
      exact finite_empty.subset fun _ hn ↦ (hn.2 (hu (mem_univ _))).elim
    | inr he =>
      have hdir : Directed (· ⊇ ·) (fun i ↦ (t i).F) := by
        intro i j
        rcases lt_trichotomy i j with h | rfl | h
        · exact ⟨j, (ht i j h).1, subset_rfl⟩
        · exact ⟨i, subset_rfl, subset_rfl⟩
        · exact ⟨i, subset_rfl, (ht j i h).1⟩
      obtain ⟨i, hf⟩ := ho.isClosed_compl.isCompact.elim_directed_family_closed
        (fun i ↦ (t i).F) (fun i ↦ (t i).closed)
        (disjoint_left.mpr fun _ hv hw ↦ hv (hu hw)) hdir
      have hfu : (t i).F ⊆ U := fun _ hw ↦ by_contra fun hn ↦ disjoint_left.mp hf hn hw
      have hfin : (P \ (t i).A).Finite := hs i
      refine (hfin.union ((t i).carry U ho hfu)).subset ?_
      intro n hn
      exact (em (n ∈ (t i).A)).elim (fun h ↦ Or.inr ⟨h, hn.2⟩)
        (fun h ↦ Or.inl ⟨hq hn.1, h⟩)
  · intro i
    refine ⟨iInter_subset _ i, AlmostSubset.subset_trans hq (hs i), ?_⟩
    refine (hd.sdiff (hs i)).mono ?_
    rintro n ⟨hn, h⟩
    exact ⟨by_contra fun h' ↦ h ⟨hn.1, h'⟩, hn.2⟩

/-- At every proper initial segment one can split below the earlier carriers. -/
theorem extend (h : ∀ y, ∀ φ : ℕ → ℕ, StrictMono φ → ¬ Tendsto (x ∘ φ) atTop (𝓝 y))
    (a : towerLength.ToType) (t : Iio a → Carrier x) (ht : ∀ i j, i < j → Below (t j) (t i)) :
    ∃ b : Bool → Carrier x, (∀ e i, Below (b e) (t i)) ∧ Disjoint (b false).F (b true).F := by
  obtain ⟨s, hs⟩ := lowerBound a t ht
  obtain ⟨b, hb, hd⟩ := fork h s
  refine ⟨b, fun e i ↦ ?_, hd⟩
  exact ⟨(hb e).1.trans (hs i).1, AlmostSubset.subset_trans (hb e).2 (hs i).2.1,
    (hs i).2.2.mono (sdiff_subset_sdiff_right (hb e).2)⟩

end Carrier

/-- No separation is needed for the cardinal bound on compact spaces
with a sequence admitting no convergent subsequence. -/
theorem tower_sequential (h : #X < 2 ^ lift.{u, 0} towerNumber) : SeqCompactSpace X := by
  refine ⟨fun x _ ↦ ?_⟩
  by_contra! hn
  obtain ⟨y, hy⟩ := branches Carrier.Below Carrier.F
    (Carrier.extend (x := x) (fun y ↦ hn y (mem_univ _))) Carrier.intersection
  have hl := lift_mk_le_lift_mk_of_injective hy
  rw [mk_arrow, lift_id, lift_id, mk_bool, mk_toType_towerLength,
    lift_uzero, lift_power, lift_ofNat] at hl
  exact h.not_ge hl

end TopologyByExample.CompactSplitting
