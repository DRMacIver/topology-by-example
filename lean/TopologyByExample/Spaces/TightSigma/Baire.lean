/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TightSigma.Base
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.Sets.Compacts

/-!
# The Baire property for a sigma product with at most one exceptional coordinate

Successively shrink on finitely many coordinates, avoiding longer initial
segments of a list of the cuts. On each coordinate that ever receives a
restriction, compactness gives a value common to all the restrictions.
Choose zero elsewhere. The resulting point has countable support and avoids
every cut in every coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.TightSigma

/-- Compact neighbourhoods on a finite set of coordinates. -/
private structure Box where
  active : Set ℝ
  finite : active.Finite
  side : ℝ → PositiveCompacts ℝ

private def Box.core (B : Box) : Set Space :=
  {x | ∀ i ∈ B.active, x.val i ∈ interior (B.side i : Set ℝ)}

private def Box.body (B : Box) : Set Space :=
  {x | ∀ i ∈ B.active, x.val i ∈ B.side i}

private theorem Box.open_core (B : Box) : IsOpen B.core :=
  (isOpen_set_pi (s := fun i ↦ interior (B.side i : Set ℝ))
    B.finite (fun _ _ ↦ isOpen_interior)).preimage continuous_subtypeVal

private theorem Box.core_nonempty (B : Box) : B.core.Nonempty := by
  classical
  choose g hg hmem using fun i ↦ (countable_cuts.dense_compl ℝ).exists_mem_open
    isOpen_interior (B.side i).interior_nonempty
  let f : ℝ → ℝ := fun i ↦ if i ∈ B.active then g i else 0
  have hs : (Function.support f).Countable :=
    B.finite.countable.mono (fun i hi ↦ by
      by_contra h
      exact hi (ite_eq_right h))
  have hf (i : ℝ) : f i ∉ cuts := by
    dsimp only [f]
    split
    · exact hg i
    · exact zero_notMem_cuts
  refine ⟨⟨f, hs, fun {i} hi ↦ (hf i hi).elim⟩, fun i hi ↦ ?_⟩
  change f i ∈ interior (B.side i : Set ℝ)
  exact (show f i = g i from ite_eq_left hi).symm ▸ hmem i

/-- A refinement shrinks every previously restricted coordinate and
also omits the prescribed finite set of cuts. -/
private structure Refines (B C : Box) (F : Set ℝ) : Prop where
  grow : B.active ⊆ C.active
  shrink : ∀ i ∈ B.active, (C.side i : Set ℝ) ⊆ B.side i
  avoid : ∀ i, (C.side i : Set ℝ) ⊆ Fᶜ

private theorem Box.refine (B : Box) {U : Set Space} (ho : IsOpen U)
    (hn : (B.core ∩ U).Nonempty) {F : Set ℝ} (hf : F.Finite) :
    ∃ C : Box, Refines B C F ∧ C.body ⊆ U := by
  classical
  obtain ⟨x, hx, hu⟩ := hn
  obtain ⟨G, hG, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp hG x.val hu
  let A (i : ℝ) :=
    (if i ∈ B.active then interior (B.side i : Set ℝ) else univ) ∩
    (if i ∈ I then V i else univ)
  have hop (i : ℝ) : IsOpen (A i) := by
    apply IsOpen.inter
    · split
      · exact isOpen_interior
      · exact isOpen_univ
    · split
      · exact (hv i ‹_›).1
      · exact isOpen_univ
  have hm (i : ℝ) : x.val i ∈ A i := by
    constructor
    · split
      · exact hx i ‹_›
      · trivial
    · split
      · exact (hv i ‹_›).2
      · trivial
  choose K hK using fun i ↦ exists_positiveCompacts_subset
    ((hop i).inter hf.isClosed.isOpen_compl)
    ((hf.countable.dense_compl ℝ).inter_open_nonempty _ (hop i) ⟨_, hm i⟩)
  refine ⟨⟨B.active ∪ I, B.finite.union I.finite_toSet, K⟩, ⟨subset_union_left,
    fun i hi y hy ↦ ?_, fun i y hy ↦ (hK i hy).2⟩, fun y hy ↦ hsub ?_⟩
  · have h := (hK i hy).1.1
    rw [ite_eq_left hi] at h
    exact interior_subset h
  · intro i hi
    have h := (hK i (hy i (.inr hi))).1.2
    rw [ite_eq_left (show i ∈ I from hi)] at h
    exact h

private theorem nonempty_boxes (a : ℕ → ℝ) (ha : cuts = range a)
    (B : ℕ → Box) (h : ∀ n, Refines (B n) (B (n + 1)) (a '' Iic n)) :
    (⋂ n, (B n).body).Nonempty := by
  have hg : Monotone (fun n ↦ (B n).active) :=
    monotone_nat_of_le_succ (fun n ↦ (h n).grow)
  have hs {i : ℝ} {n m : ℕ} (hn : i ∈ (B n).active) (hle : n ≤ m) :
      ((B m).side i : Set ℝ) ⊆ (B n).side i := by
    induction m, hle using Nat.le_induction with
    | base => exact Subset.rfl
    | succ m hle ih => exact ((h m).shrink i (hg hle hn)).trans ih
  have pick (i : ℝ) : ∃ r : ℝ, (r ≠ 0 → i ∈ ⋃ n, (B n).active) ∧ r ∉ cuts ∧
      ∀ n, i ∈ (B n).active → r ∈ (B n).side i := by
    by_cases hi : i ∈ ⋃ n, (B n).active
    · obtain ⟨k, hk⟩ := mem_iUnion.mp hi
      obtain ⟨r, hr⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
        (fun n ↦ ((B (k + n)).side i : Set ℝ))
        (fun n ↦ (h (k + n)).shrink i (hg (Nat.le_add_right k n) hk))
        (fun n ↦ ((B (k + n)).side i).nonempty)
        ((B (k + 0)).side i).isCompact
        (fun n ↦ ((B (k + n)).side i).isCompact.isClosed)
      refine ⟨r, fun _ ↦ hi, ?_, fun n hn ↦ hs hn (Nat.le_add_left n k) (mem_iInter.mp hr n)⟩
      rw [ha]
      rintro ⟨n, rfl⟩
      exact (h (k + n)).avoid i (mem_iInter.mp hr (n + 1))
        (mem_image_of_mem a (show n ∈ Iic (k + n) from Nat.le_add_left n k))
    · exact ⟨0, fun h ↦ (h rfl).elim, zero_notMem_cuts,
        fun n hn ↦ (hi (mem_iUnion.mpr ⟨n, hn⟩)).elim⟩
  choose f hf hcuts hmem using pick
  have hc : (Function.support f).Countable :=
    (countable_iUnion fun n ↦ (B n).finite.countable).mono fun i hi ↦ hf i hi
  exact ⟨⟨f, hc, fun {i} hi ↦ (hcuts i hi).elim⟩,
    mem_iInter.mpr fun n i hi ↦ hmem i n hi⟩

/-- The subspace with at most one exceptional coordinate is Baire. -/
theorem baire : BaireSpace Space := by
  constructor
  intro D ho hd
  rw [dense_iff_inter_open]
  intro U hu hne
  have hc : cuts.Nonempty := by
    refine ⟨1, Or.inl ⟨1, Rat.cast_one⟩, one_ne_zero⟩
  obtain ⟨a, ha⟩ := countable_cuts.exists_eq_range hc
  let B₀ : Box := ⟨∅, finite_empty, fun _ ↦ Classical.arbitrary _⟩
  obtain ⟨x, hx⟩ := hne
  obtain ⟨C, _, hC⟩ := B₀.refine hu ⟨x, fun i hi ↦ (notMem_empty i hi).elim, hx⟩ finite_empty
  choose step hstep hsub using fun n (B : Box) ↦ B.refine (ho n)
    ((hd n).inter_open_nonempty _ B.open_core B.core_nonempty)
    ((finite_Iic n).image a)
  let K : ℕ → Box := Nat.rec C step
  obtain ⟨y, hy⟩ := nonempty_boxes a ha K (fun n ↦ hstep n (K n))
  exact ⟨y, hC (mem_iInter.mp hy 0), mem_iInter.mpr fun n ↦
    hsub n (K n) (mem_iInter.mp hy (n + 1))⟩

end TopologyByExample.TightSigma
