/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Spectral.Prespectral
import Mathlib.Analysis.Real.Cardinality

/-!
# A compact fence with uncountable vertex blocks

Two adjacent isolated edges specialize to every vertex of a common
indiscrete block. The tip has the tails of the fence as a neighbourhood
base. The edges are dense, and continuous real maps agree on successive
edges, giving strong connectedness.

Every countable closed set is contained in the tip singleton. At the tip
we can shrink open neighbourhoods with control of their closures. All
points have countable bases of compact open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ThickFence

/-- A sequence of isolated edges, uncountable vertex blocks and a final point. -/
inductive Space
  | edge (n : ℕ)
  | vertex (n : ℕ) (r : ℝ)
  | endpoint

open Space

/-- The first isolated edge. -/
def base : Space := edge 0

/-- The endpoint approached by the tails. -/
def tip : Space := endpoint

theorem tip_ne_base : tip ≠ base := by
  intro h
  cases h

instance : Nontrivial Space := ⟨tip, base, tip_ne_base⟩

/-- A whole vertex block together with its two incident edges. -/
def block (n : ℕ) : Set Space :=
  {x | match x with
    | edge i => i = n ∨ i = n + 1
    | vertex i _ => i = n
    | endpoint => False}

/-- The tip and all points at levels at least k. -/
def tail (k : ℕ) : Set Space :=
  {x | match x with
    | edge i => k ≤ i
    | vertex i _ => k ≤ i
    | endpoint => True}

theorem block_subset_tail {k n : ℕ} (h : k ≤ n) : block n ⊆ tail k := by
  intro x hx
  cases x with
  | edge i =>
    rcases show i = n ∨ i = n + 1 from hx with rfl | rfl
    · exact h
    exact Nat.le_succ_of_le h
  | vertex i r =>
    obtain rfl : i = n := hx
    exact h
  | endpoint => exact trivial

theorem tail_antitone : Antitone tail := by
  intro k m h x hx
  cases x with
  | edge i | vertex i _ => exact h.trans hx
  | endpoint => exact trivial

instance : TopologicalSpace Space where
  IsOpen U := (∀ n r, vertex n r ∈ U → block n ⊆ U) ∧ (tip ∈ U → ∃ k, tail k ⊆ U)
  isOpen_univ := ⟨fun _ _ _ ↦ subset_univ _, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun n r hx ↦ subset_inter (hu.1 n r hx.1) (hv.1 n r hx.2), fun ht ↦ ?_⟩
    obtain ⟨m, hm⟩ := hu.2 ht.1
    obtain ⟨n, hn⟩ := hv.2 ht.2
    exact ⟨max m n, subset_inter ((tail_antitone (le_max_left _ _)).trans hm)
      ((tail_antitone (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion _ h := by
    constructor
    · intro n r hx
      obtain ⟨U, hu, hv⟩ := mem_sUnion.mp hx
      exact ((h U hu).1 n r hv).trans (subset_sUnion_of_mem hu)
    intro ht
    obtain ⟨U, hu, hv⟩ := mem_sUnion.mp ht
    obtain ⟨k, hk⟩ := (h U hu).2 hv
    exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_edge (n : ℕ) : IsOpen ({edge n} : Set Space) := by
  constructor
  · intro i r h
    cases h
  intro h
  cases h

theorem isOpen_base : IsOpen ({base} : Set Space) := isOpen_edge 0

theorem isOpen_block (n : ℕ) : IsOpen (block n) := by
  refine ⟨fun i _ hi ↦ ?_, fun h ↦ False.elim h⟩
  obtain rfl : i = n := hi
  exact subset_rfl

theorem isOpen_tail (k : ℕ) : IsOpen (tail k) :=
  ⟨fun _ _ h ↦ block_subset_tail h, fun _ ↦ ⟨k, subset_rfl⟩⟩

theorem isCompact_block (n : ℕ) : IsCompact (block n) := by
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show vertex n 0 ∈ block n from rfl))
  exact ⟨{i}, fun _ hx ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _, (ho i).1 n 0 hi hx⟩⟩

/-- Once the tip is covered, only finitely many blocks remain to cover. -/
theorem isCompact_tail (k : ℕ) : IsCompact (tail k) := by
  classical
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show tip ∈ tail k from trivial))
  obtain ⟨m, hm⟩ := (ho i).2 hi
  have hs : ⋃ n ∈ Ico k m, block n ⊆ tail k :=
    iUnion₂_subset fun _ hn ↦ block_subset_tail hn.1
  have hcomp := (finite_Ico k m).isCompact_biUnion fun n _ ↦ isCompact_block n
  obtain ⟨F, hF⟩ := hcomp.elim_finite_subcover U ho (hs.trans hc)
  refine ⟨insert i F, fun x hx ↦ ?_⟩
  by_cases h : x ∈ tail m
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hm h⟩
  have hb : x ∈ ⋃ n ∈ Ico k m, block n := by
    cases x with
    | edge n => exact mem_iUnion₂.mpr ⟨n, ⟨hx, lt_of_not_ge h⟩, Or.inl rfl⟩
    | vertex n r => exact mem_iUnion₂.mpr ⟨n, ⟨hx, lt_of_not_ge h⟩, rfl⟩
    | endpoint => exact (h trivial).elim
  obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp (hF hb)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjx⟩

instance : CompactSpace Space where
  isCompact_univ := by
    have h : tail 0 = univ := eq_univ_of_forall fun x ↦ by
      cases x with
      | edge n | vertex n _ => exact Nat.zero_le n
      | endpoint => exact trivial
    exact h ▸ isCompact_tail 0

/-- Basic neighbourhoods at finite levels are independent of the index. -/
def basic : Space → ℕ → Set Space
  | edge n, _ => {edge n}
  | vertex n _, _ => block n
  | endpoint, k => tail k

theorem isCompact_basic (x : Space) (k : ℕ) : IsCompact (basic x k) := by
  cases x with
  | edge n => exact isCompact_singleton
  | vertex n r => exact isCompact_block n
  | endpoint => exact isCompact_tail k

theorem basic_mem_nhds (x : Space) (k : ℕ) : basic x k ∈ 𝓝 x := by
  cases x with
  | edge n => exact (isOpen_edge n).mem_nhds rfl
  | vertex n r => exact (isOpen_block n).mem_nhds rfl
  | endpoint => exact (isOpen_tail k).mem_nhds trivial

theorem hasBasis_nhds (x : Space) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨k, _, h⟩ ↦ mem_of_superset (basic_mem_nhds x k) h⟩⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  cases x with
  | edge n => exact ⟨0, trivial, singleton_subset_iff.mpr (hv hx)⟩
  | vertex n r => exact ⟨0, trivial, (ho.1 n r hx).trans hv⟩
  | endpoint =>
    obtain ⟨k, hk⟩ := ho.2 hx
    exact ⟨k, trivial, hk.trans hv⟩

instance : PrespectralSpace Space where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
    intro x U hx hu
    obtain ⟨k, _, hk⟩ := (hasBasis_nhds x).mem_iff.mp (hu.mem_nhds hx)
    refine ⟨basic x k, ⟨?_, isCompact_basic x k⟩, mem_of_mem_nhds (basic_mem_nhds x k), hk⟩
    cases x with
    | edge n => exact isOpen_edge n
    | vertex n r => exact isOpen_block n
    | endpoint => exact isOpen_tail k

instance : FirstCountableTopology Space :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

instance : LocallyCompactSpace Space where
  local_compact_nhds x _ hu := by
    obtain ⟨k, _, hk⟩ := (hasBasis_nhds x).mem_iff.mp hu
    exact ⟨_, basic_mem_nhds x k, hk, isCompact_basic x k⟩

theorem dense_edges : Dense (range edge) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  cases x with
  | edge n => exact ⟨_, hx, mem_range_self n⟩
  | vertex n r => exact ⟨edge n, ho.1 n r hx (Or.inl rfl), mem_range_self n⟩
  | endpoint =>
    obtain ⟨k, hk⟩ := ho.2 hx
    exact ⟨edge k, hk (Nat.le_refl k), mem_range_self k⟩

instance : SeparableSpace Space := ⟨_, countable_range edge, dense_edges⟩

/-- Each vertex is a specialization of both incident edges. -/
theorem specializes_vertex {n : ℕ} {x : Space} (hx : x ∈ block n) (r : ℝ) :
    x ⤳ vertex n r :=
  specializes_iff_forall_open.mpr fun _ ho hv ↦ ho.1 n r hv hx

instance : StronglyConnectedSpace Space where
  apply_eq_apply f x y := by
    have he (n : ℕ) : f (edge n) = f base := by
      induction n with
      | zero => rfl
      | succ n ih =>
        have h₀ := specializes_vertex (show edge n ∈ block n from Or.inl rfl) 0
        have h₁ := specializes_vertex (show edge (n + 1) ∈ block n from Or.inr rfl) 0
        exact (h₁.map f.continuous).eq.trans ((h₀.map f.continuous).eq.symm.trans ih)
    have hc : IsClosed {z | f z = f base} := isClosed_eq f.continuous continuous_const
    have hs : range edge ⊆ {z | f z = f base} := range_subset_iff.mpr he
    have hall := closure_minimal hs hc
    exact (show f x = f base from hall (dense_edges x)).trans
      (show f y = f base from hall (dense_edges y)).symm

theorem isClosed_tip : IsClosed ({tip} : Set Space) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun n _ _ x hx ↦ ?_, fun ht ↦ (ht rfl).elim⟩
  rintro rfl
  exact hx

/-- Meeting a finite level forces the whole uncountable vertex block
of that level into a closed set. -/
theorem only_tip {C : Set Space} (hc : C.Countable) (hd : IsClosed C) : C ⊆ {tip} := by
  have hmiss (n : ℕ) : ∃ r, vertex n r ∉ C := by
    by_contra! h
    have hi : Function.Injective (vertex n) := fun _ _ he ↦ (vertex.inj he).2
    exact not_countable_univ ((hc.preimage hi).mono fun r _ ↦ h r)
  have hdis (n : ℕ) : block n ⊆ Cᶜ := by
    obtain ⟨r, hr⟩ := hmiss n
    exact hd.isOpen_compl.1 n r hr
  intro x hx
  cases x with
  | edge n => exact (hdis n (show edge n ∈ block n from Or.inl rfl) hx).elim
  | vertex n r => exact (hdis n (show vertex n r ∈ block n from rfl) hx).elim
  | endpoint => exact rfl

/-- Only the preceding vertex block can be added by taking a tail's closure. -/
theorem closure_tail_succ (k : ℕ) : closure (tail (k + 1)) ⊆ tail k := by
  intro x hx
  cases x with
  | edge n =>
    obtain ⟨y, hy, ht⟩ := mem_closure_iff.mp hx _ (isOpen_edge n) rfl
    obtain rfl : y = edge n := hy
    exact (Nat.le_succ k).trans ht
  | vertex n r =>
    obtain ⟨y, hy, ht⟩ := mem_closure_iff.mp hx _ (isOpen_block n) rfl
    cases y with
    | edge i =>
      rcases show i = n ∨ i = n + 1 from hy with rfl | rfl
      · exact (Nat.le_succ k).trans ht
      exact Nat.le_of_succ_le_succ ht
    | vertex i _ =>
      obtain rfl : i = n := hy
      exact (Nat.le_succ k).trans ht
    | endpoint => exact False.elim hy
  | endpoint => exact trivial

theorem shrink {U : Set Space} (hu : IsOpen U) (ht : tip ∈ U) :
    ∃ W : Set Space, IsOpen W ∧ tip ∈ W ∧ closure W ⊆ U := by
  obtain ⟨k, hk⟩ := hu.2 ht
  exact ⟨_, isOpen_tail (k + 1), trivial, (closure_tail_succ k).trans hk⟩

end TopologyByExample.ThickFence
