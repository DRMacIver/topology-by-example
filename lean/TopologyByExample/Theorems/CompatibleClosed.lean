/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompatibleIndices
import Mathlib.Topology.UrysohnsLemma

/-!
# Compatible indices via closed sets

On a normal space it suffices to find closed sets with compatible
intersections reaching every point arbitrarily late. To enlarge them
to open sets, the forbidden intersections with later indices impose
only finitely many conditions near each point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.HasCompatibleIndices

variable {X : Type*} [TopologicalSpace X]

/-- Every compact space admits compatible indices, with the functions
chosen constant. No separation hypothesis is required. -/
theorem of_compact [CompactSpace X] : HasCompatibleIndices X := by
  intro E ho hc hm
  choose k hk using fun i ↦ isCompact_univ.elim_directed_cover (E i) (ho i)
    (fun x _ ↦ mem_iUnion.mpr (hc i x)) (hm i).directed_le
  let s : ℕ → ℕ := Nat.rec (motive := fun _ ↦ ℕ) 0 (fun _ i ↦ max (i + 1) (k i))
  have hs : StrictMono s :=
    strictMono_nat_of_lt_succ fun n ↦ Nat.lt_of_succ_le (le_max_left (s n + 1) (k (s n)))
  let v : ℕ → I := (range s).indicator (fun _ ↦ 1)
  have mem {i} (hu : v i ≠ 0) : i ∈ range s :=
    by_contra fun h ↦ hu (indicator_of_notMem h _)
  refine ⟨fun i _ ↦ v i, fun _ ↦ continuous_const, ?_, ?_⟩
  · exact fun _ m ↦ ⟨s m, hs.id_le _, indicator_of_mem (mem_range_self _) _⟩
  intro x i j hij hi hj
  obtain ⟨m, rfl⟩ := mem hi
  obtain ⟨n, rfl⟩ := mem hj
  have hle : s (m + 1) ≤ s n := hs.monotone (hs.lt_iff_lt.mp hij)
  exact hm (s m) ((le_max_right (s m + 1) _).trans hle) (hk _ (mem_univ x))

/-- Open tests at finitely many indices remain valid near a given point
whenever the sets triggering the tests are closed. -/
private theorem finite_tests {A U : ℕ → Set X} {S : Set ℕ} (hs : S.Finite)
    (ha : ∀ i, IsClosed (A i)) (hu : ∀ i, IsOpen (U i)) {x : X}
    (hx : ∀ i ∈ S, x ∈ A i → x ∈ U i) :
    ∀ᶠ y in 𝓝 x, ∀ i ∈ S, y ∈ A i → y ∈ U i := by
  refine (eventually_all_finite hs).mpr fun i hi ↦ ?_
  by_cases h : x ∈ A i
  · filter_upwards [(hu i).mem_nhds (hx i hi h)] with _ hy _ using hy
  filter_upwards [(ha i).compl_mem_nhds h] with _ hy h' using (hy h').elim

/-- Enlarge compatible closed sets to open neighbourhoods whose
intersections still satisfy the same bounds. -/
theorem open_enlargement [NormalSpace X] {E : ℕ → ℕ → Set X}
    (ho : ∀ i j, IsOpen (E i j)) (hc : ∀ i x, ∃ j, x ∈ E i j)
    (hm : ∀ i, Monotone (E i)) {K : ℕ → Set X} (hk : ∀ i, IsClosed (K i))
    (hpair : ∀ i j, i < j → K i ∩ K j ⊆ E i j) :
    ∃ V : ℕ → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, K i ⊆ V i) ∧
      ∀ i j, i < j → V i ∩ V j ⊆ E i j := by
  let U (i : ℕ) := {x | ∀ j > i, x ∈ K j → x ∈ E i j}
  have hu (i) : IsOpen (U i) := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨N, hN⟩ := hc i x
    have he := finite_tests (finite_Ioo i N) hk (ho i)
      (x := x) (fun j hj ↦ hx j hj.1)
    filter_upwards [he, (ho i N).mem_nhds hN] with y hy hm' j hj hjk
    rcases lt_or_ge j N with h | h
    · exact hy j ⟨hj, h⟩ hjk
    exact hm i h hm'
  have hku (i) : K i ⊆ U i := fun _ hx j hj hy ↦ hpair i j hj ⟨hx, hy⟩
  choose W hw hs hw' using fun i ↦ normal_exists_closure_subset (hk i) (hu i) (hku i)
  let V (j : ℕ) := W j ∩ {x | ∀ i < j, x ∈ closure (W i) → x ∈ E i j}
  refine ⟨V, ?_, ?_, fun i j hij x hx ↦ hx.2.2 i hij (subset_closure hx.1.1)⟩
  · intro j
    refine (hw j).inter (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
    exact finite_tests (finite_Iio j) (fun _ ↦ isClosed_closure) (fun i ↦ ho i j) hx
  · exact fun j x hx ↦ ⟨hs j hx, fun i hij hi ↦ hw' i hi j hij hx⟩

/-- In a normal space one can test compatibility on closed sets in place
of continuous functions. -/
theorem iff_closed [NormalSpace X] :
    HasCompatibleIndices X ↔
      ∀ E : ℕ → ℕ → Set X, (∀ i j, IsOpen (E i j)) → (∀ i x, ∃ j, x ∈ E i j) →
        (∀ i, Monotone (E i)) →
        ∃ K : ℕ → Set X, (∀ i, IsClosed (K i)) ∧ (∀ x m, ∃ i ≥ m, x ∈ K i) ∧
          ∀ i j, i < j → K i ∩ K j ⊆ E i j := by
  constructor
  · intro h E ho hc hm
    obtain ⟨u, hu, he, hs⟩ := h E ho hc hm
    refine ⟨fun i ↦ {x | u i x = 1}, fun i ↦ isClosed_eq (hu i) continuous_const, he, ?_⟩
    exact fun i j hij x hx ↦ hs x i j hij (hx.1 ▸ one_ne_zero) (hx.2 ▸ one_ne_zero)
  · intro h E ho hc hm
    obtain ⟨K, hk, he, hs⟩ := h E ho hc hm
    obtain ⟨V, hv, hs', hV⟩ := open_enlargement ho hc hm hk hs
    choose f hz hone hb using fun i ↦ exists_continuous_zero_one_of_isClosed
      (hv i).isClosed_compl (hk i) (disjoint_left.mpr fun _ hx hy ↦ hx (hs' i hy))
    refine ⟨fun i x ↦ ⟨f i x, hb i x⟩, fun i ↦ (f i).continuous.subtype_mk _, ?_, ?_⟩
    · intro x m
      obtain ⟨i, hi, hx⟩ := he x m
      exact ⟨i, hi, Subtype.ext (hone i hx)⟩
    · intro x i j hij hi hj
      exact hV i j hij ⟨by_contra fun hx ↦ hi (Subtype.ext (hz i hx)),
        by_contra fun hx ↦ hj (Subtype.ext (hz j hx))⟩

/-- In a normal paracompact space compatible open sets covering each
point arbitrarily late suffice to produce continuous choices. -/
theorem iff_open [NormalSpace X] [ParacompactSpace X] :
    HasCompatibleIndices X ↔
      ∀ E : ℕ → ℕ → Set X, (∀ i j, IsOpen (E i j)) → (∀ i x, ∃ j, x ∈ E i j) →
        (∀ i, Monotone (E i)) →
        ∃ V : ℕ → Set X, (∀ i, IsOpen (V i)) ∧ (∀ x m, ∃ i ≥ m, x ∈ V i) ∧
          ∀ i j, i < j → V i ∩ V j ⊆ E i j := by
  rw [iff_closed]
  constructor
  · intro h E ho hc hm
    obtain ⟨K, hk, he, hs⟩ := h E ho hc hm
    obtain ⟨V, hv, hs', hV⟩ := open_enlargement ho hc hm hk hs
    refine ⟨V, hv, fun x m ↦ ?_, hV⟩
    obtain ⟨i, hi, hx⟩ := he x m
    exact ⟨i, hi, hs' i hx⟩
  · intro h E ho hc hm
    obtain ⟨V, hv, he, hs⟩ := h E ho hc hm
    obtain ⟨K, hk, hs', hK⟩ := HasPropertyC.shrink_often hv he
    exact ⟨K, hk, hK, fun i j hij ↦ (inter_subset_inter (hs' i) (hs' j)).trans (hs i j hij)⟩

end TopologyByExample.HasCompatibleIndices
