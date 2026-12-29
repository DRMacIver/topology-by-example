/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Data.List.Infix
import Mathlib.Analysis.Real.Cardinality

/-!
# A fence with branching vertex sets

Between successive isolated edges put a tree of finite words on the real
numbers. Each vertex has a finite least neighbourhood containing its ancestors
and both incident edges. A closed set containing the vertex must contain
all its children. Thus the only countable nonempty closed set consists
of the tip at the end of the fence.

The word lengths give discrete layers. A compact set has only finitely
many points outside each tail, so every compact set is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BranchingFence

/-- The isolated edges, the vertices labelled by finite words and a final point. -/
inductive Space
  | edge (n : ℕ)
  | vertex (n : ℕ) (w : List ℝ)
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

/-- The ancestors of a vertex, including itself, and its two adjacent edges.
The parent operation removes the first letter of a nonempty word. -/
def block (n : ℕ) (w : List ℝ) : Set Space :=
  {x | match x with
    | edge i => i = n ∨ i = n + 1
    | vertex i v => i = n ∧ v <:+ w
    | endpoint => False}

/-- The tip and all points at levels at least k. -/
def tail (k : ℕ) : Set Space :=
  {x | match x with
    | edge i => k ≤ i
    | vertex i _ => k ≤ i
    | endpoint => True}

theorem mem_block (n : ℕ) (w : List ℝ) : vertex n w ∈ block n w :=
  ⟨rfl, List.suffix_rfl⟩

theorem finite_block (n : ℕ) (w : List ℝ) : (block n w).Finite := by
  have h := (w.tails.finite_toSet.image (vertex n)).insert (edge n)
  refine (h.insert (edge (n + 1))).subset ?_
  rintro (i | ⟨i, v⟩ | _) hx
  · rcases show i = n ∨ i = n + 1 from hx with rfl | rfl
    · exact Or.inr (Or.inl rfl)
    exact Or.inl rfl
  · obtain ⟨rfl, hv⟩ : i = n ∧ v <:+ w := hx
    exact Or.inr (Or.inr ⟨v, (List.mem_tails _ _).mpr hv, rfl⟩)
  exact False.elim hx

theorem block_subset_tail {k n : ℕ} (h : k ≤ n) (w : List ℝ) : block n w ⊆ tail k := by
  intro x hx
  cases x with
  | edge i =>
    rcases show i = n ∨ i = n + 1 from hx with rfl | rfl
    · exact h
    exact Nat.le_succ_of_le h
  | vertex i v =>
    obtain ⟨rfl, -⟩ : i = n ∧ v <:+ w := hx
    exact h
  | endpoint => exact trivial

theorem tail_antitone : Antitone tail := by
  intro k m h x hx
  cases x with
  | edge i | vertex i _ => exact h.trans hx
  | endpoint => exact trivial

instance : TopologicalSpace Space where
  IsOpen U := (∀ n w, vertex n w ∈ U → block n w ⊆ U) ∧ (tip ∈ U → ∃ k, tail k ⊆ U)
  isOpen_univ := ⟨fun _ _ _ ↦ subset_univ _, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun n w hx ↦ subset_inter (hu.1 n w hx.1) (hv.1 n w hx.2), fun ht ↦ ?_⟩
    obtain ⟨m, hm⟩ := hu.2 ht.1
    obtain ⟨n, hn⟩ := hv.2 ht.2
    exact ⟨max m n, subset_inter ((tail_antitone (le_max_left _ _)).trans hm)
      ((tail_antitone (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion _ h := by
    constructor
    · intro n w hx
      obtain ⟨U, hu, hv⟩ := mem_sUnion.mp hx
      exact ((h U hu).1 n w hv).trans (subset_sUnion_of_mem hu)
    intro ht
    obtain ⟨U, hu, hv⟩ := mem_sUnion.mp ht
    obtain ⟨k, hk⟩ := (h U hu).2 hv
    exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_edge (n : ℕ) : IsOpen ({edge n} : Set Space) := by
  constructor
  · intro i w h
    cases h
  intro h
  cases h

theorem isOpen_base : IsOpen ({base} : Set Space) := isOpen_edge 0

theorem isOpen_block (n : ℕ) (w : List ℝ) : IsOpen (block n w) := by
  refine ⟨fun i v hi ↦ ?_, fun h ↦ False.elim h⟩
  obtain ⟨rfl, hv⟩ : i = n ∧ v <:+ w := hi
  rintro (j | ⟨j, u⟩ | _) hx
  · exact hx
  · obtain ⟨hj, hu⟩ : j = i ∧ u <:+ v := hx
    exact ⟨hj, hu.trans hv⟩
  exact False.elim hx

theorem isOpen_tail (k : ℕ) : IsOpen (tail k) :=
  ⟨fun _ w h ↦ block_subset_tail h w, fun _ ↦ ⟨k, subset_rfl⟩⟩

/-- The least open neighbourhood at a finite level, or a tail at the tip. -/
def basic : Space → ℕ → Set Space
  | edge n, _ => {edge n}
  | vertex n w, _ => block n w
  | endpoint, k => tail k

theorem isOpen_basic (x : Space) (k : ℕ) : IsOpen (basic x k) := by
  cases x with
  | edge n => exact isOpen_edge n
  | vertex n w => exact isOpen_block n w
  | endpoint => exact isOpen_tail k

theorem mem_basic (x : Space) (k : ℕ) : x ∈ basic x k := by
  cases x with
  | edge n => exact rfl
  | vertex n w => exact mem_block n w
  | endpoint => exact trivial

theorem basic_mem_nhds (x : Space) (k : ℕ) : basic x k ∈ 𝓝 x :=
  (isOpen_basic x k).mem_nhds (mem_basic x k)

theorem hasBasis_nhds (x : Space) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨k, _, h⟩ ↦ mem_of_superset (basic_mem_nhds x k) h⟩⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  cases x with
  | edge n => exact ⟨0, trivial, singleton_subset_iff.mpr (hv hx)⟩
  | vertex n w => exact ⟨0, trivial, (ho.1 n w hx).trans hv⟩
  | endpoint =>
    obtain ⟨k, hk⟩ := ho.2 hx
    exact ⟨k, trivial, hk.trans hv⟩

instance : FirstCountableTopology Space :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

theorem dense_edges : Dense (range edge) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  cases x with
  | edge n => exact ⟨_, hx, mem_range_self n⟩
  | vertex n w => exact ⟨edge n, ho.1 n w hx (Or.inl rfl), mem_range_self n⟩
  | endpoint =>
    obtain ⟨k, hk⟩ := ho.2 hx
    exact ⟨edge k, hk (Nat.le_refl k), mem_range_self k⟩

instance : SeparableSpace Space := ⟨_, countable_range edge, dense_edges⟩

/-- Every ancestor and each adjacent edge specializes to the vertex. -/
theorem specializes_vertex {n : ℕ} {w : List ℝ} {x : Space} (hx : x ∈ block n w) :
    x ⤳ vertex n w :=
  specializes_iff_forall_open.mpr fun _ ho hv ↦ ho.1 n w hv hx

instance : StronglyConnectedSpace Space where
  apply_eq_apply f x y := by
    have he (n : ℕ) : f (edge n) = f base := by
      induction n with
      | zero => rfl
      | succ n ih =>
        have h₀ := specializes_vertex (show edge n ∈ block n [] from Or.inl rfl)
        have h₁ := specializes_vertex (show edge (n + 1) ∈ block n [] from Or.inr rfl)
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

/-- Each finite-level point forces uncountably many vertices into its closure. -/
theorem only_tip {C : Set Space} (hc : C.Countable) (hd : IsClosed C) : C ⊆ {tip} := by
  have hmiss (n : ℕ) (w : List ℝ) : ∃ r, vertex n (r :: w) ∉ C := by
    by_contra! h
    have hi : Function.Injective (fun r ↦ vertex n (r :: w)) := by
      intro r s he
      exact (List.cons.inj (vertex.inj he).2).1
    exact not_countable_univ ((hc.preimage hi).mono fun r _ ↦ h r)
  rintro (n | ⟨n, w⟩ | _) hx
  · obtain ⟨r, hr⟩ := hmiss n []
    exact (hd.isOpen_compl.1 n [r] hr (show edge n ∈ block n [r] from Or.inl rfl) hx).elim
  · obtain ⟨r, hr⟩ := hmiss n w
    exact (hd.isOpen_compl.1 n (r :: w) hr
      (show vertex n w ∈ block n (r :: w) from ⟨rfl, List.suffix_cons _ _⟩) hx).elim
  exact rfl

/-- Taking the closure of a tail can only add vertices of the preceding tree. -/
theorem closure_tail_succ (k : ℕ) : closure (tail (k + 1)) ⊆ tail k := by
  intro x hx
  cases x with
  | edge n =>
    obtain ⟨y, hy, ht⟩ := mem_closure_iff.mp hx _ (isOpen_edge n) rfl
    obtain rfl : y = edge n := hy
    exact (Nat.le_succ k).trans ht
  | vertex n w =>
    obtain ⟨y, hy, ht⟩ := mem_closure_iff.mp hx _ (isOpen_block n w) (mem_block n w)
    cases y with
    | edge i =>
      rcases show i = n ∨ i = n + 1 from hy with rfl | rfl
      · exact (Nat.le_succ k).trans ht
      exact Nat.le_of_succ_le_succ ht
    | vertex i v =>
      obtain ⟨rfl, -⟩ : i = n ∧ v <:+ w := hy
      exact (Nat.le_succ k).trans ht
    | endpoint => exact False.elim hy
  | endpoint => exact trivial

theorem shrink {U : Set Space} (hu : IsOpen U) (ht : tip ∈ U) :
    ∃ W : Set Space, IsOpen W ∧ tip ∈ W ∧ closure W ⊆ U := by
  obtain ⟨k, hk⟩ := hu.2 ht
  exact ⟨_, isOpen_tail (k + 1), trivial, (closure_tail_succ k).trans hk⟩

/-- The vertices at depth m, taken over all trees at once. -/
def layer (m : ℕ) : Set Space :=
  {x | ∃ (n : ℕ) (w : List ℝ), w.length = m ∧ x = vertex n w}

/-- An ancestor of the same depth as the vertex is that vertex itself. -/
theorem isDiscrete_layer (m : ℕ) : IsDiscrete (layer m) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, w, hw, rfl⟩
  refine ⟨_, isOpen_block n w, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_block n w, n, w, hw, rfl⟩)⟩
  rintro _ ⟨hx, i, v, hv, rfl⟩
  obtain ⟨rfl, hs⟩ : i = n ∧ v <:+ w := hx
  exact congrArg (vertex i) (hs.eq_of_length (hv.trans hw.symm))

/-- The tip and all the edges give two additional discrete layers. -/
instance sigmaDiscrete : SigmaDiscreteSpace Space := by
  let D : ℕ → Set Space
    | 0 => {tip}
    | 1 => range edge
    | m + 2 => layer m
  refine ⟨D, eq_univ_of_forall ?_, ?_⟩
  · rintro (n | ⟨n, w⟩ | _)
    · exact mem_iUnion.mpr ⟨1, mem_range_self n⟩
    · exact mem_iUnion.mpr ⟨w.length + 2, n, w, rfl, rfl⟩
    exact mem_iUnion.mpr ⟨0, rfl⟩
  rintro (_ | _ | m)
  · exact subsingleton_singleton.isDiscrete
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨n, rfl⟩
    exact ⟨_, isOpen_edge n, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self n))⟩
  exact isDiscrete_layer m

/-- A compact set has only finitely many points outside any prescribed tail. -/
theorem finite_sdiff_tail {K : Set Space} (hk : IsCompact K) (k : ℕ) :
    (K \ tail k).Finite := by
  have hfin (x : Space) : (basic x k \ tail k).Finite := by
    cases x with
    | edge n => exact (finite_singleton _).subset sdiff_subset
    | vertex n w => exact (finite_block n w).subset sdiff_subset
    | endpoint => simp [basic]
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover (fun x ↦ basic x k) (fun x ↦ isOpen_basic x k)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_basic x k⟩)
  refine (F.finite_toSet.biUnion (fun x _ ↦ hfin x)).subset ?_
  rintro x ⟨hx, ht⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hF hx)
  exact mem_iUnion₂.mpr ⟨y, hy, hxy, ht⟩

/-- Apart from the tip, every point lies outside some tail. -/
theorem compactSetsCountable : CompactSetsCountable Space := by
  intro K hk
  refine ((countable_iUnion fun k ↦ (finite_sdiff_tail hk k).countable).insert tip).mono ?_
  rintro (n | ⟨n, w⟩ | _) hx
  · exact Or.inr (mem_iUnion.mpr ⟨n + 1, hx, Nat.not_succ_le_self n⟩)
  · exact Or.inr (mem_iUnion.mpr ⟨n + 1, hx, Nat.not_succ_le_self n⟩)
  exact Or.inl rfl

end TopologyByExample.BranchingFence
