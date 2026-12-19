/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerRings
import Mathlib.Topology.Compactness.Lindelof

/-!
# A finite upper bound for the hierarchy on each tree space

Work first with actual tests on the leaves, without meagre changes. Recovering the root
mark and the index of an unmarked child takes only a bounded number of operations. Once
these are fixed, the tree depends continuously on the children's tapes. Thus a uniform
finite bound for open sets on the children gives one on the parent, by taking basic
neighbourhoods and passing to a countable subcover. Finally allow meagre changes.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Miller

variable {D E : Set (Set Tree)} {k : ℕ}

private theorem pull_lev (f : Tree → Tree) (hf : ∀ s ∈ D, f ⁻¹' s ∈ E)
    {s : Set Tree} (hs : s ∈ Lev D k) : f ⁻¹' s ∈ Lev E k := by
  induction k generalizing s with
  | zero => exact hf s hs
  | succ k ih =>
    obtain ⟨g, hg, rfl⟩ := hs
    exact ⟨fun i ↦ f ⁻¹' g i, fun i ↦ ih (hg i), by simp⟩

private theorem finite_inter (h : Algebra D) (I : Finset ℕ) (f : ℕ → Set Tree)
    (hf : ∀ i ∈ I, f i ∈ Lev D k) : (⋂ i ∈ I, f i) ∈ Lev D k := by
  induction I using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iInter_of_empty, iInter_univ]
    exact lev_mono h (Nat.zero_le k) h.univ
  | @insert a I _ ih =>
    rw [Finset.set_biInter_insert]
    exact lev_inter h (hf a (Finset.mem_insert_self _ _))
      (ih fun i hi ↦ hf i (Finset.mem_insert_of_mem hi))

private theorem nat_union (h : Algebra D) (f : ℕ → Set Tree)
    (hf : ∀ i, f i ∈ Lev D k) : (⋃ i, f i) ∈ Lev D (k + 2) :=
  ⟨fun i ↦ (f i)ᶜ, fun i ↦ lev_compl h (hf i), by simp⟩

private theorem from_local (h : Algebra D) {s : Set Tree}
    (hl : ∀ x : s, ∃ W, IsOpen W ∧ x.val ∈ W ∧ W ⊆ s ∧ W ∈ Lev D k) :
    s ∈ Lev D (k + 2) := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · exact lev_mono h (Nat.zero_le _) h.empty
  let _ := hs.to_subtype
  choose W ho hx hw hm using hl
  have hc : s ⊆ ⋃ i, W i := fun x hxs ↦ mem_iUnion.mpr ⟨⟨x, hxs⟩, hx _⟩
  obtain ⟨f, hf⟩ := (HereditarilyLindelofSpace.isLindelof s).indexed_countable_subcover W ho hc
  have he : s = ⋃ n, W (f n) := Subset.antisymm hf (iUnion_subset fun n ↦ hw _)
  exact he.symm ▸ nat_union h (fun n ↦ W (f n)) (fun n ↦ hm _)

private theorem open_base {s : Set Tree} (hs : IsOpen s) : s ∈ Lev (C 0) 2 := by
  apply from_local (k := 0) (algebra_C 0)
  rintro ⟨⟨b, t⟩, hx⟩
  have ho := hs.preimage (show Continuous (fun y : Tape ↦ (b, y)) from
    continuous_const.prodMk continuous_id)
  obtain ⟨I, V, hV, hsub⟩ := isOpen_pi_iff.mp ho t hx
  let W (i : ℕ) : Set Tree := {x | x.2 i ∈ V i}
  have hw (i : ℕ) : IsClopen (W i) :=
    (isClopen_discrete (V i)).preimage ((continuous_apply i).comp continuous_snd)
  have hc := (clopen_root b).inter (isClopen_biInter_finset (s := I) fun i _ ↦ hw i)
  refine ⟨_, hc.isOpen, ⟨rfl, mem_iInter₂.mpr fun i hi ↦ (hV i hi).2⟩, ?_, hc⟩
  rintro ⟨c, u⟩ ⟨hc', hu⟩
  change c = b at hc'
  subst c
  exact hsub (show u ∈ (I : Set ℕ).pi V from fun i hi ↦ mem_iInter₂.mp hu i hi)

private def branch (x : Tree) : Set Tree :=
  if x.1 then child (single x.2).1 ⁻¹' root false else root false

private theorem branch_open (x : Tree) : IsOpen (branch x) := by
  unfold branch
  split
  · exact (clopen_root false).isOpen.preimage (continuous_child _)
  · exact (clopen_root false).isOpen

private theorem mem_branch (x : Tree) : x ∈ branch x := by
  rcases x with ⟨_ | _, _⟩ <;> simp [branch, child, root]

private def restore (x : Tree) (v : ℕ → Tape) : Tree :=
  if x.1 then (true, single.symm ((single x.2).1, split.symm v)) else (false, split.symm v)

private theorem restore_continuous (x : Tree) : Continuous (restore x) := by
  rcases x with ⟨_ | _, t⟩
  · exact continuous_const.prodMk split.symm.continuous
  · exact continuous_const.prodMk (single.symm.continuous.comp
      (continuous_const.prodMk split.symm.continuous))

private theorem restore_eq {x y : Tree} (h : y ∈ branch x) :
    restore x (fun i ↦ (child i y).2) = y := by
  rcases x with ⟨_ | _, t⟩ <;> rcases y with ⟨_ | _, u⟩ <;>
    simp [branch, child, root, restore] at h ⊢
  simp [← h]

private theorem branch_lev {n : ℕ} (x : Tree)
    (h : ∀ i, child i ⁻¹' root false ∈ Lev (C (n + 1)) k) :
    branch x ∈ Lev (C (n + 1)) (k + 3) := by
  have ha := algebra_C (n + 1)
  unfold branch
  split
  · exact lev_mono ha (Nat.le_add_right k 3) (h _)
  · have he : root false = (⋃ i, child i ⁻¹' root false)ᶜ := by
      ext ⟨_ | _, t⟩ <;> simp [root, child]
    rw [he]
    exact lev_compl ha (nat_union ha _ h)

private theorem open_step {n : ℕ} (ih : ∀ s, IsOpen s → s ∈ Lev (C n) k)
    {s : Set Tree} (hs : IsOpen s) : s ∈ Lev (C (n + 1)) (k + 5) := by
  have ha := algebra_C (n + 1)
  have pull (i : ℕ) {u : Set Tree} (ho : IsOpen u) :
      child i ⁻¹' u ∈ Lev (C (n + 1)) k :=
    pull_lev (child i) (fun _ h ↦ child_mem i h) (ih _ ho)
  apply from_local (k := k + 3) ha
  rintro ⟨x, hx⟩
  have hx' : (fun i ↦ (child i x).2) ∈ restore x ⁻¹' s := by
    rwa [mem_preimage, restore_eq (mem_branch x)]
  obtain ⟨I, V, hV, hsub⟩ :=
    isOpen_pi_iff.mp (hs.preimage (restore_continuous x)) _ hx'
  let W (i : ℕ) := child i ⁻¹' Prod.snd ⁻¹' V i
  have ho (i : ℕ) (hi : i ∈ I) : IsOpen (W i) :=
    ((hV i hi).1.preimage continuous_snd).preimage (continuous_child i)
  have hw (i : ℕ) (hi : i ∈ I) : W i ∈ Lev (C (n + 1)) k :=
    pull i ((hV i hi).1.preimage continuous_snd)
  refine ⟨_, (branch_open x).inter (isOpen_biInter_finset ho),
    ⟨mem_branch x, mem_iInter₂.mpr fun i hi ↦ (hV i hi).2⟩, ?_,
    lev_inter ha (branch_lev x fun i ↦ pull i (clopen_root false).isOpen)
      (lev_mono ha (Nat.le_add_right k 3) (finite_inter ha I W hw))⟩
  rintro y ⟨hy, h⟩
  have hp : (fun i ↦ (child i y).2) ∈ (I : Set ℕ).pi V :=
    fun i hi ↦ mem_iInter₂.mp h i hi
  simpa only [mem_preimage, restore_eq hy] using hsub hp

private theorem open_bound (n : ℕ) : ∃ k, ∀ s, IsOpen s → s ∈ Lev (C n) k := by
  induction n with
  | zero => exact ⟨2, fun _ ↦ open_base⟩
  | succ n ih =>
    obtain ⟨k, hk⟩ := ih
    exact ⟨k + 5, fun _ ↦ open_step hk⟩

/-- On a tree of fixed finite height the hierarchy reaches all sets with the Baire
property in a uniformly bounded finite number of steps. -/
public theorem upper (n : ℕ) : ∃ m, Lev (R n) m = {s | BaireMeasurableSet s} := by
  obtain ⟨k, hk⟩ := open_bound n
  refine ⟨k, Set.ext fun s ↦ ⟨baire_lev, ?_⟩⟩
  intro h
  obtain ⟨u, hu, he⟩ := BaireMeasurableSet.residualEq_isOpen h
  have ha := algebra_R n
  have hu' : u ∈ Lev (R n) k :=
    pull_lev (E := R n) id (fun t ht ↦ ⟨t, ht, .rfl⟩) (hk u hu)
  have small {t v : Set Tree} (ht : t =ᵇ v) : t \ v ∈ R n := by
    refine ⟨∅, (algebra_C n).empty, ?_⟩
    filter_upwards [ht] with x hx
    simp [hx]
  have add : s \ u ∈ Lev (R n) k := lev_mono ha (Nat.zero_le k) (small he)
  have keep : (u \ s)ᶜ ∈ Lev (R n) k :=
    lev_mono ha (Nat.zero_le k) (ha.compl (small he.symm))
  have eq : (s \ u) ∪ (u ∩ (u \ s)ᶜ) = s := by ext x; simp; tauto
  rw [← eq]
  exact lev_union ha add (lev_inter ha hu' keep)

end TopologyByExample.OpenProblems.Resolved.Miller
