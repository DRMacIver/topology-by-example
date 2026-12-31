/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sequences
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Finset.Range

/-!
# Convergent sets avoiding countably many nowhere dense sets

Following Hrušák and Shibakov, *Invariant Ideal Axiom*, Lemma 6, take
an initial sequence approaching a point and approximate each of its terms
by a sequence avoiding longer and longer initial segments of the family.
A sequence from their union converging to the original point meets each
set of the family only finitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

open Set Filter Topology TopologicalSpace Function

namespace Nowhere

variable {G : Type} [TopologicalSpace G] {x y : G} {X Y E : Set G}

/-- Every neighbourhood of `x` contains all but finitely many points of `E`. -/
def Converges (x : G) (E : Set G) := ∀ U ∈ 𝓝 x, (E \ U).Finite

theorem converges_range {u : ℕ → G} (hu : Tendsto u atTop (𝓝 x)) :
    Converges x (range u) := by
  intro U hU
  obtain ⟨n, hn⟩ := eventually_atTop.1 (hu.eventually (eventually_mem_set.mpr hU))
  refine ((finite_lt_nat n).image u).subset ?_
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, lt_of_not_ge fun h ↦ hm (hn m h), rfl⟩

theorem Converges.finite_inter [T2Space G] (he : Converges x E) (hy : Converges y Y)
    (h : y ≠ x) : (E ∩ Y).Finite := by
  obtain ⟨U, V, hu, hv, hd⟩ := t2_separation_nhds h.symm
  refine ((he U hu).union (hy V hv)).subset fun z hz ↦ ?_
  by_cases hm : z ∈ U
  · exact .inr ⟨hz.2, disjoint_left.mp hd hm⟩
  · exact .inl ⟨hz.1, hm⟩

theorem interior_closure_subset (hs : X ⊆ Y ∪ E) (he : IsNowhereDense E) :
    interior (closure X) ⊆ closure Y := by
  have h := interior_mono (closure_mono hs)
  rw [closure_union] at h
  simpa [show interior (closure E) = ∅ from he] using
    h.trans (isClosed_closure.interior_union_left (t := closure E))

theorem interior_closure_sdiff (he : IsNowhereDense E) :
    interior (closure X) ⊆ closure (X \ E) :=
  interior_closure_subset (by grind) he

variable [T2Space G] [FrechetUrysohnSpace G]

theorem infinite_converges (hx : x ∈ closure X) (hn : x ∉ X) :
    ∃ E : Set G, E.Infinite ∧ E ⊆ X ∧ Converges x E := by
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
  have hs := range_subset_iff.mpr hu
  refine ⟨range u, fun hf ↦ ?_, hs, converges_range ht⟩
  exact hn (hs (hf.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)))

/-- The convergence takes place in the ambient space. The terms can be
taken in any subset dense in a neighbourhood of the point. -/
theorem avoid (hs : ∀ a : G, IsNowhereDense {a}) (hx : x ∈ interior (closure X))
    (F : ℕ → Set G) (hf : ∀ j, IsNowhereDense (F j)) :
    ∃ E : Set G, E.Infinite ∧ E ⊆ X ∧ Converges x E ∧ ∀ j, (E ∩ F j).Finite := by
  let U := interior (closure X)
  have hU : x ∈ interior (closure U) := (interior_maximal subset_closure isOpen_interior) hx
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (interior_closure_sdiff (hs x) hU)
  let B (n : ℕ) := {x} ∪ ⋃ j ∈ Finset.range (n + 1), F j
  have hb (n : ℕ) : IsNowhereDense (B n) :=
    (hs x).union (IsNowhereDense.biUnion fun j _ ↦ hf j)
  choose v hv hvt using fun n ↦ mem_closure_iff_seq_limit.mp
    (interior_closure_sdiff (hb n) (show u n ∈ interior (closure X) from (hu n).1))
  let A := ⋃ n, range (v n)
  have ha : A ⊆ X \ {x} := by
    intro z hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    obtain ⟨j, rfl⟩ := hn
    exact ⟨(hv n j).1, fun h ↦ (hv n j).2 (.inl h)⟩
  have hcl : x ∈ closure A := by
    refine isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun n ↦ ?_)
    exact mem_closure_iff_seq_limit.mpr
      ⟨v n, fun j ↦ mem_iUnion.mpr ⟨n, mem_range_self j⟩, hvt n⟩
  obtain ⟨E, hi, he, hc⟩ := infinite_converges hcl fun h ↦ (ha h).2 rfl
  refine ⟨E, hi, fun _ h ↦ (ha (he h)).1, hc, fun j ↦ ?_⟩
  have hfin (n : ℕ) : (E ∩ range (v n)).Finite :=
    hc.finite_inter (converges_range (hvt n)) (hu n).2
  refine ((finite_lt_nat j).biUnion (fun n _ ↦ hfin n)).subset fun z hz ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he hz.1)
  obtain ⟨m, rfl⟩ := hn
  have hnj : n < j := lt_of_not_ge fun h ↦ (hv n m).2
    (.inr (mem_biUnion (Finset.mem_range.mpr (Nat.lt_succ_of_le h)) hz.2))
  exact mem_biUnion hnj ⟨hz.1, mem_range_self m⟩

end Nowhere

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
