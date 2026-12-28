/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteRowExamples
public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.OmegaResolvable
import all TopologyByExample.Spaces.CofiniteRowLimits
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.TypeStar

/-!
# Cofinite rows, the diagonal and closure intersections

Row height gives open covers separating distinct points and disjoint dense
sets of each colour. A tip common to a family of rows receives all their tails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RowLimits

open Space

variable {I J : Type*} {S : J → Set I}

private def rows : Space S → Set I
  | row i _ => {i}
  | tip j => S j

private def basic (x : Space S) (n : ℕ) : Set (Space S) :=
  {y | y = x ∨ ∃ i ∈ rows x, ∃ k ≥ n, row i k = y}

private theorem self_basic (x : Space S) (n : ℕ) : x ∈ basic x n := Or.inl rfl

private theorem open_basic (x : Space S) (n : ℕ) : IsOpen (basic x n) := by
  constructor
  · rintro i k (h | ⟨j, hj, k', _, he⟩)
    · subst x
      exact ⟨n, fun l hl ↦ Or.inr ⟨i, rfl, l, hl, rfl⟩⟩
    obtain rfl := (row.inj he).1
    exact ⟨n, fun l hl ↦ Or.inr ⟨_, hj, l, hl, rfl⟩⟩
  rintro j (h | ⟨_, _, _, _, he⟩)
  · subst x
    exact ⟨n, fun i hi l hl ↦ Or.inr ⟨i, hi, l, hl, rfl⟩⟩
  contradiction

private theorem nhds_basis (x : Space S) :
    (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun U ↦ ⟨fun h ↦ ?_, fun ⟨n, _, hs⟩ ↦
    mem_of_superset ((open_basic x n).mem_nhds (self_basic x n)) hs⟩⟩
  obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp h
  cases x with
  | row i k =>
    obtain ⟨n, hn⟩ := hv.1 _ _ hx
    refine ⟨n, trivial, ?_⟩
    rintro y (rfl | ⟨j, hj, k, hk, rfl⟩)
    · exact hs hx
    obtain rfl : j = i := hj
    exact hs (hn k hk)
  | tip j =>
    obtain ⟨n, hn⟩ := hv.2 _ hx
    refine ⟨n, trivial, ?_⟩
    rintro y (rfl | ⟨i, hi, k, hk, rfl⟩)
    · exact hs hx
    exact hs (hn i hi k hk)

/-- The uniform tail cutoffs give countable neighbourhood bases. -/
theorem firstCountable : FirstCountableTopology (Space S) :=
  ⟨fun x ↦ (nhds_basis x).isCountablyGenerated⟩

private def rank : Space S → ℕ
  | row _ k => k + 1
  | tip _ => 0

private theorem basic_eq {x y : Space S} {n : ℕ} (hy : y ∈ basic x n) (h : rank y ≤ n) :
    y = x := by
  rcases hy with rfl | ⟨_, _, k, hk, rfl⟩
  · rfl
  exact (Nat.not_succ_le_self k (h.trans hk)).elim

/-- A point of bounded rank can only occur as a centre for high cutoffs. -/
theorem gdeltaDiagonal : IsGδ (diagonal (Space S)) := by
  have he : diagonal (Space S) = ⋂ n, ⋃ z, basic z n ×ˢ basic z n := by
    ext ⟨x, y⟩
    simp only [mem_diagonal_iff, mem_iInter, mem_iUnion, mem_prod]
    refine ⟨fun h n ↦ ⟨x, self_basic _ _, h ▸ self_basic x n⟩, fun h ↦ ?_⟩
    obtain ⟨z, hx, hy⟩ := h (max (rank x) (rank y))
    exact (basic_eq hx (le_max_left _ _)).trans (basic_eq hy (le_max_right _ _)).symm
  rw [he]
  exact IsGδ.iInter_of_isOpen fun _ ↦ isOpen_iUnion fun _ ↦
    (open_basic _ _).prod (open_basic _ _)

/-- Every colour appears arbitrarily far up each row. -/
theorem omegaResolvable (hs : ∀ j, (S j).Nonempty) : OmegaResolvableSpace (Space S) := by
  let D (n : ℕ) := {x : Space S | ∃ i k, row i (Nat.pair n k) = x}
  refine ⟨D, fun i ↦ dense_iff_inter_open.mpr fun U ho hn ↦ ?_,
    fun i j hij ↦ disjoint_left.mpr ?_⟩
  · obtain ⟨r, n, h⟩ := tail_in_open hs ho hn
    exact ⟨_, h _ (Nat.right_le_pair i n), r, n, rfl⟩
  rintro _ ⟨r, k, rfl⟩ ⟨s, l, he⟩
  exact hij (Nat.pair_eq_pair.mp (row.inj he).2).1.symm

/-- A tip shared by the selected rows is a common closure point. -/
theorem superconnected (hs : ∀ j, (S j).Nonempty)
    (hc : ∀ f : ℕ → I, ∃ j, range f ⊆ S j) : SuperconnectedSpace (Space S) := by
  constructor
  intro C hf hn ho
  have := hf.to_subtype
  have := hn.to_subtype
  obtain ⟨f, hsur⟩ := exists_surjective_nat C
  choose r n hr using fun U : C ↦ tail_in_open hs (ho U U.property).1 (ho U U.property).2
  obtain ⟨j, hj⟩ := hc (r ∘ f)
  refine ⟨tip j, fun U hu ↦ mem_closure_iff.mpr fun V hv hm ↦ ?_⟩
  obtain ⟨m, hsub⟩ := hv.2 _ hm
  let i : C := ⟨U, hu⟩
  obtain ⟨k, hk⟩ := hsur i
  exact ⟨_, hsub (r i) (hj ⟨k, congrArg r hk⟩) _ (le_max_left m (n i)),
    hr i _ (le_max_right _ _)⟩

/-- Sequences supply a limit for every countable family of rows. -/
theorem sparse_superconnected : SuperconnectedSpace Sparse :=
  superconnected (fun _ ↦ range_nonempty _) (fun f ↦ ⟨f, subset_rfl⟩)

/-- In the shared space any one tip suffices. -/
theorem shared_superconnected : SuperconnectedSpace Shared :=
  superconnected (fun _ ↦ univ_nonempty) (fun _ ↦ ⟨∅, subset_univ _⟩)

/-- Every tip of the sequence space sees at least one row. -/
theorem sparse_omegaResolvable : OmegaResolvableSpace Sparse :=
  omegaResolvable fun _ ↦ range_nonempty _

/-- A nonempty set of rows supplies dense colours for the shared tips. -/
theorem shared_omegaResolvable [Nonempty I] :
    OmegaResolvableSpace (Space (fun _ : Index ↦ (univ : Set I))) :=
  omegaResolvable fun _ ↦ univ_nonempty

private def label : Shared → Index
  | row i _ => i
  | tip i => i

/-- A full star for the cutoff-one cover needs a point on every row. -/
theorem shared_not_stronglyStarLindelof : ¬ StarCover.StronglyStarLindelof Shared := by
  intro h
  let B (x : Shared) := basic x 1
  obtain ⟨A, ha, hs⟩ := StarCover.PointStar.elim (b := .countable) h B
    (fun x ↦ open_basic _ _) (fun x ↦ ⟨x, self_basic _ _⟩)
  have hc := (show A.Countable from ha).image label
  have all : (univ : Set Index).Countable := by
    refine hc.mono fun i _ ↦ ?_
    obtain ⟨x, hx, y, hy, hy'⟩ := hs (row i 0)
    obtain rfl := basic_eq hx (show 1 ≤ 1 from le_rfl)
    refine ⟨_, hy, ?_⟩
    rcases hy' with rfl | ⟨j, hj, k, _, rfl⟩
    · rfl
    exact hj
  have hi : Function.Injective (fun r : ℝ ↦ ({{r}} : Index)) :=
    fun _ _ he ↦ by simpa only [singleton_eq_singleton_iff] using he
  exact Cardinal.not_countable_real (by simpa using all.preimage hi)

end TopologyByExample.RowLimits
