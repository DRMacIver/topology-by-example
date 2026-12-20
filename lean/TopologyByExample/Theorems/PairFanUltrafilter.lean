/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Theorems.DeltaPytkeev
public import TopologyByExample.Theorems.ReznichenkoBasic

/-!
# Closure witnesses in the single ultrafilter space

Two disjoint sets of isolated points cannot both accumulate at the added
point. This obstructs both the Pytkeev and the Reznichenko properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SingleUltrafilter

variable {F : Ultrafilter ℕ}

private theorem accumulates : point F ∈ closure (range (nat F)) := by
  apply mem_closure_iff.mpr
  intro U ho hx
  obtain ⟨k, hk⟩ := Filter.nonempty_of_mem (isOpen_iff.mp ho hx)
  exact ⟨nat F k, hk, mem_range_self _⟩

private theorem absent : point F ∉ range (nat F) := by
  rintro ⟨k, hk⟩
  exact nat_ne_point _ hk

private theorem incompatible {S T : Set (SingleUltrafilter F)} (hs : S ⊆ range (nat F))
    (ht : T ⊆ range (nat F)) (hd : Disjoint S T)
    (hx : point F ∈ closure S) (hy : point F ∈ closure T) : False := by
  have large (A : Set (SingleUltrafilter F)) (ha : A ⊆ range (nat F))
      (h : point F ∈ closure A) : nat F ⁻¹' A ∈ F := by
    by_contra hm
    exact absent (ha ((isClosed_of_preimage_notMem hm).closure_eq ▸ h))
  obtain ⟨k, hk, hk'⟩ := Filter.nonempty_of_mem (inter_mem (large S hs hx) (large T ht hy))
  exact disjoint_left.mp hd hk hk'

/-- A countable family of infinite sets can be split by choosing two disjoint
sequences of representatives. -/
theorem not_pytkeev (F : Ultrafilter ℕ) : ¬ PytkeevSpace (SingleUltrafilter F) := by
  intro h
  obtain ⟨B, hb, hu⟩ := h.out _ _ accumulates absent
  have hi (n) : (nat F ⁻¹' B n).Infinite := fun hf ↦
    (hb n).2 (by rw [← image_preimage_eq_of_subset (hb n).1]; exact hf.image _)
  have pick (n k : ℕ) : ∃ i > k, nat F i ∈ B (n / 2) := by
    obtain ⟨i, hi, hgt⟩ := (hi (n / 2)).exists_notMem_finite (finite_Iic k)
    exact ⟨i, lt_of_not_ge hgt, hi⟩
  choose u hgt hu' using pick
  let g : ℕ → ℕ := Nat.rec 0 u
  let f (n) := nat F (g (n+1))
  have hg : StrictMono g := strictMono_nat_of_lt_succ fun n ↦ hgt n _
  have hinj : Function.Injective f := fun i j he ↦
    Nat.succ.inj (hg.injective (nat_injective he))
  let S (k : ℕ) := range (fun i ↦ f (2*i+k))
  have hs (k) : S k ⊆ range (nat F) := range_subset_iff.mpr fun _ ↦ mem_range_self _
  have hx (k : ℕ) (hk : k < 2) : point F ∈ closure (S k) := by
    apply mem_closure_iff.mpr
    intro U ho hu0
    obtain ⟨n, hn⟩ := hu U ho hu0
    have hm : f (2*n+k) ∈ B ((2*n+k)/2) := hu' (2*n+k) (g (2*n+k))
    rw [show (2*n+k)/2 = n by omega] at hm
    exact ⟨_, hn hm, mem_range_self n⟩
  refine incompatible (hs 0) (hs 1) ?_ (hx 0 (by decide)) (hx 1 (by decide))
  rw [disjoint_left]
  rintro _ ⟨i, rfl⟩ ⟨j, he⟩
  have := hinj he
  omega

/-- Even and odd blocks of a Reznichenko witness would yield disjoint sets
both accumulating at the extra point. -/
theorem not_reznichenko (F : Ultrafilter ℕ) : ¬ ReznichenkoSpace (SingleUltrafilter F) := by
  intro h
  obtain ⟨B, hb, hd, he⟩ := ReznichenkoSpace.iff_sets.mp h _ _ accumulates absent
  let S (k : ℕ) := ⋃ i, B (2*i+k)
  have hs (k) : S k ⊆ range (nat F) := iUnion_subset fun i ↦ (hb _).2
  have hx (k) : point F ∈ closure (S k) := by
    apply mem_closure_iff.mpr
    intro U ho hu
    obtain ⟨n, hn⟩ := eventually_atTop.mp (he U ho hu)
    obtain ⟨x, hxb, hxu⟩ := hn (2*n+k) (by omega)
    exact ⟨x, hxu, mem_iUnion.mpr ⟨n, hxb⟩⟩
  refine incompatible (hs 0) (hs 1) ?_ (hx 0) (hx 1)
  exact disjoint_iUnion_left.mpr fun i ↦ disjoint_iUnion_right.mpr fun j ↦ hd (by omega)

/-- The single ultrafilter space fails the Pytkeev property. -/
theorem not_pytkeev_hyperfilter :
    ¬ PytkeevSpace (SingleUltrafilter (hyperfilter ℕ)) := not_pytkeev _

/-- The single ultrafilter space fails the Reznichenko property. -/
theorem not_reznichenko_hyperfilter :
    ¬ ReznichenkoSpace (SingleUltrafilter (hyperfilter ℕ)) := not_reznichenko _

end TopologyByExample.SingleUltrafilter
