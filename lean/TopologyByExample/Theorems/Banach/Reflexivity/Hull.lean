/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Closing a set under countably many finitary choices

For each finite set of arguments, allow countably many new elements.
Iterating this operation gives a hull which preserves increasing unions
and does not increase infinite cardinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Banach

universe u

variable {X : Type u}

/-- Closure of a set under a choice rule on finite subsets. -/
def StableUnder (A : Finset X → Set X) (s : Set X) : Prop :=
  ∀ t : Finset X, (t : Set X) ⊆ s → A t ⊆ s

/-- The smallest set containing `s` and closed under the choice rule `A`. -/
def finitaryHull (A : Finset X → Set X) (s : Set X) : Set X :=
  ⋂ t : {t : Set X // s ⊆ t ∧ StableUnder A t}, t.val

variable {A : Finset X → Set X} {s t : Set X}

/-- The finitary hull contains its generators. -/
theorem subset_finitaryHull (A : Finset X → Set X) (s : Set X) :
    s ⊆ finitaryHull A s :=
  subset_iInter fun t ↦ t.property.1

/-- The finitary hull is closed under the given rule. -/
theorem stableUnder_finitaryHull (A : Finset X → Set X) (s : Set X) :
    StableUnder A (finitaryHull A s) :=
  fun t ht ↦ subset_iInter fun u ↦ u.property.2 t (ht.trans (iInter_subset _ u))

/-- The finitary hull lies in any stable superset. -/
theorem StableUnder.finitaryHull_subset (ht : StableUnder A t) (hs : s ⊆ t) :
    finitaryHull A s ⊆ t :=
  iInter_subset (fun u : {u : Set X // s ⊆ u ∧ StableUnder A u} ↦ u.val) ⟨t, hs, ht⟩

/-- Enlarging the generators enlarges their finitary hull. -/
theorem monotone_finitaryHull (A : Finset X → Set X) : Monotone (finitaryHull A) :=
  fun _ _ h ↦ (stableUnder_finitaryHull _ _).finitaryHull_subset
    (h.trans (subset_finitaryHull _ _))

/-- Finitary hulls preserve unions of chains, including the empty chain
if the empty set is stable. -/
theorem finitaryHull_iUnion {ι : Type*} [LinearOrder ι]
    (ha : A ∅ = ∅) {v : ι → Set X} (hv : Monotone v) :
    finitaryHull A (⋃ i, v i) = ⋃ i, finitaryHull A (v i) := by
  refine Subset.antisymm ?_ (iUnion_subset fun i ↦ monotone_finitaryHull A
    (subset_iUnion _ i))
  refine StableUnder.finitaryHull_subset ?_
    (iUnion_mono fun i ↦ subset_finitaryHull A (v i))
  intro t ht
  rcases isEmpty_or_nonempty ι with he | he
  · have hz : t = ∅ := by simpa using ht
    simp [hz, ha]
  obtain ⟨i, hi⟩ := ((monotone_finitaryHull A).comp hv).directed_le
    |>.exists_mem_subset_of_finset_subset_biUnion ht
  exact (stableUnder_finitaryHull A (v i) t hi).trans
    (subset_iUnion (fun i ↦ finitaryHull A (v i)) i)

private theorem mk_finset_bound {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (hs : #s ≤ κ) :
    #(Finset s) ≤ κ := by
  rcases finite_or_infinite s with h | h
  · let := Fintype.ofFinite s
    exact (lt_aleph0_of_finite _).le.trans hk
  · rwa [mk_finset_of_infinite]

/-- If the rule assigns countable sets, hulls preserve every infinite cardinal bound. -/
theorem mk_finitaryHull_le (ha : ∀ t, (A t).Countable)
    {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (hs : #s ≤ κ) :
    #(finitaryHull A s) ≤ κ := by
  classical
  let step (v : Set X) := v ∪ ⋃ t : Finset v, A (t.map (Function.Embedding.subtype _))
  have hb (v : Set X) (hv : #v ≤ κ) : #(step v) ≤ κ := by
    refine ((mk_union_le _ _).trans ?_).trans_eq (add_eq_self hk)
    refine add_le_add hv (((mk_iUnion_le _).trans ?_).trans_eq (mul_eq_self hk))
    exact mul_le_mul' (mk_finset_bound hk hv) (ciSup_le' fun _ ↦
      (le_aleph0_iff_set_countable.mpr (ha _)).trans hk)
  let v (n : ℕ) := step^[n] s
  have hm : Monotone v := monotone_nat_of_le_succ fun n ↦ by
    simpa only [v, Function.iterate_succ_apply'] using (subset_union_left (s := v n)
      (t := ⋃ t : Finset (v n), A (t.map (Function.Embedding.subtype _))))
  have hd : StableUnder A (⋃ n, v n) := by
    intro t ht
    obtain ⟨n, hn⟩ := hm.directed_le.exists_mem_subset_of_finset_subset_biUnion ht
    refine Subset.trans ?_ (subset_iUnion v (n + 1))
    change A t ⊆ step^[n + 1] s
    rw [Function.iterate_succ_apply']
    refine Subset.trans ?_ (subset_union_right (s := v n))
    refine Subset.trans ?_ (subset_iUnion _ (t.subtype (· ∈ v n)))
    rw [Finset.subtype_map_of_mem (fun _ h ↦ hn h)]
  have hv (n : ℕ) : #(v n) ≤ κ := by
    induction n with
    | zero => exact hs
    | succ n ih => simpa only [v, Function.iterate_succ_apply'] using hb (v n) ih
  refine (mk_le_mk_of_subset (hd.finitaryHull_subset (subset_iUnion v 0))).trans ?_
  rw [← lift_le.{0}]
  refine ((mk_iUnion_le_lift _).trans ?_).trans_eq (mul_eq_self (aleph0_le_lift.mpr hk))
  exact mul_le_mul' (by simpa) (ciSup_le' fun n ↦ lift_le.mpr (hv n))

end TopologyByExample.Banach
