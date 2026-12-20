/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerRings
import Mathlib.Topology.Compactness.Lindelof

/-!
# A sharp upper bound for the hierarchy on each tree space

Work first with actual tests on the leaves, without meagre changes. Recovering the root
mark and the index of an unmarked child takes only a bounded number of operations. Once
these are fixed, the tree depends continuously on the children's tapes. Thus a uniform
finite bound for open sets on the children gives one on the parent, by taking basic
neighbourhoods and passing to a countable subcover. Finally allow meagre changes.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Extended by Codex (GPT-6, OpenAI's AI model) under the direction of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.Miller

variable {D : Set (Set Tree)} {k : ℕ}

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

private theorem from_local (h : Algebra D) {s : Set Tree}
    (hl : ∀ x : s, ∃ W, IsOpen W ∧ x.val ∈ W ∧ W ⊆ s ∧ W ∈ Lev D (k + 1)) :
    s ∈ Lev D (k + 1) := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · exact lev_mono h (Nat.zero_le _) h.empty
  let _ := hs.to_subtype
  choose W ho hx hw hm using hl
  have hc : s ⊆ ⋃ i, W i := fun x hxs ↦ mem_iUnion.mpr ⟨⟨x, hxs⟩, hx _⟩
  obtain ⟨f, hf⟩ := (HereditarilyLindelofSpace.isLindelof s).indexed_countable_subcover W ho hc
  have he : s = ⋃ n, W (f n) := Subset.antisymm hf (iUnion_subset fun n ↦ hw _)
  exact he.symm ▸ lev_iUnion (fun n ↦ W (f n)) (fun n ↦ hm _)

private theorem open_base {s : Set Tree} (hs : IsOpen s) : s ∈ Lev (C 0) 1 := by
  apply from_local (k := 0) (algebra_C 0)
  rintro ⟨⟨b, t⟩, hx⟩
  have ho := hs.preimage (show Continuous (fun y : Tape ↦ (b, y)) from
    continuous_const.prodMk continuous_id)
  obtain ⟨I, V, hV, hsub⟩ := isOpen_pi_iff.mp ho t hx
  let W (i : ℕ) : Set Tree := {x | x.2 i ∈ V i}
  have hw (i : ℕ) : IsClopen (W i) :=
    (isClopen_discrete (V i)).preimage ((continuous_apply i).comp continuous_snd)
  have hc := (clopen_root b).inter (isClopen_biInter_finset (s := I) fun i _ ↦ hw i)
  refine ⟨_, hc.isOpen, ⟨rfl, mem_iInter₂.mpr fun i hi ↦ (hV i hi).2⟩, ?_,
    lev_mono (algebra_C 0) (Nat.zero_le 1) hc⟩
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

/-- The marked slice is a countable union of tests for an unmarked child. -/
public theorem marked (n : ℕ) : root true ∈ Lev (C n) n := by
  induction n with
  | zero => exact clopen_root true
  | succ n ih =>
    refine ⟨fun i ↦ child i ⁻¹' root true, fun i ↦
      pull_lev (child i) (fun _ h ↦ child_mem i h) ih, ?_⟩
    ext ⟨_ | _, t⟩ <;> simp [root, child]

private theorem unmarked (n : ℕ) : root false ∈ Lev (C n) (n + 1) := by
  have he : root false = (root true)ᶜ := by
    ext ⟨_ | _, t⟩ <;> simp [root]
  rw [he]
  exact lev_compl (algebra_C n) (marked n)

private theorem branch_lev (n : ℕ) (x : Tree) :
    branch x ∈ Lev (C (n + 1)) (n + 2) := by
  unfold branch
  split
  · apply lev_mono (algebra_C (n + 1)) (Nat.le_succ (n + 1))
    exact pull_lev (child _) (fun _ h ↦ child_mem _ h) (unmarked n)
  · exact unmarked (n + 1)

private theorem open_step {n : ℕ} (ih : ∀ s, IsOpen s → s ∈ Lev (C n) (n + 1))
    {s : Set Tree} (hs : IsOpen s) : s ∈ Lev (C (n + 1)) (n + 2) := by
  have ha := algebra_C (n + 1)
  have pull (i : ℕ) {u : Set Tree} (ho : IsOpen u) :
      child i ⁻¹' u ∈ Lev (C (n + 1)) (n + 1) :=
    pull_lev (child i) (fun _ h ↦ child_mem i h) (ih _ ho)
  apply from_local (k := n + 1) ha
  rintro ⟨x, hx⟩
  have hx' : (fun i ↦ (child i x).2) ∈ restore x ⁻¹' s := by
    rwa [mem_preimage, restore_eq (mem_branch x)]
  obtain ⟨I, V, hV, hsub⟩ :=
    isOpen_pi_iff.mp (hs.preimage (restore_continuous x)) _ hx'
  let W (i : ℕ) := child i ⁻¹' Prod.snd ⁻¹' V i
  have ho (i : ℕ) (hi : i ∈ I) : IsOpen (W i) :=
    ((hV i hi).1.preimage continuous_snd).preimage (continuous_child i)
  have hw (i : ℕ) (hi : i ∈ I) : W i ∈ Lev (C (n + 1)) (n + 1) :=
    pull i ((hV i hi).1.preimage continuous_snd)
  refine ⟨_, (branch_open x).inter (isOpen_biInter_finset ho),
    ⟨mem_branch x, mem_iInter₂.mpr fun i hi ↦ (hV i hi).2⟩, ?_,
    lev_inter ha (branch_lev n x)
      (lev_mono ha (Nat.le_succ (n + 1)) (finite_inter ha I W hw))⟩
  rintro y ⟨hy, h⟩
  have hp : (fun i ↦ (child i y).2) ∈ (I : Set ℕ).pi V :=
    fun i hi ↦ mem_iInter₂.mp h i hi
  simpa only [mem_preimage, restore_eq hy] using hsub hp

/-- Every open set is obtained from exact leaf tests one stage above the depth. -/
public theorem open_bound (n : ℕ) (s : Set Tree) (hs : IsOpen s) : s ∈ Lev (C n) (n + 1) := by
  induction n generalizing s with
  | zero => exact open_base hs
  | succ n ih => exact open_step ih hs

/-- At one stage above depth the modified tests generate every set with the Baire property. -/
public theorem upper (n : ℕ) : Lev (R n) (n + 1) = {s | BaireMeasurableSet s} := by
  refine Set.ext fun s ↦ ⟨baire_lev, ?_⟩
  intro h
  obtain ⟨u, hu, he⟩ := BaireMeasurableSet.residualEq_isOpen h
  have ha := algebra_R n
  have hu' : u ∈ Lev (R n) (n + 1) :=
    pull_lev (E := R n) id (fun t ht ↦ ⟨t, ht, .rfl⟩) (open_bound n u hu)
  have small {t v : Set Tree} (ht : t =ᵇ v) : t \ v ∈ R n := by
    refine ⟨∅, (algebra_C n).empty, ?_⟩
    filter_upwards [ht] with x hx
    simp [hx]
  have add : s \ u ∈ Lev (R n) (n + 1) := lev_mono ha (Nat.zero_le (n + 1)) (small he)
  have keep : (u \ s)ᶜ ∈ Lev (R n) (n + 1) :=
    lev_mono ha (Nat.zero_le (n + 1)) (ha.compl (small he.symm))
  have eq : (s \ u) ∪ (u ∩ (u \ s)ᶜ) = s := by ext x; simp; tauto
  rw [← eq]
  exact lev_union ha add (lev_inter ha hu' keep)

end TopologyByExample.Miller
