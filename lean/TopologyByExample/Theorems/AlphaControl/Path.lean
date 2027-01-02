/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Network
import all TopologyByExample.Theorems.AlphaTests
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The remainders detect convergence

If a set passes all recorded tests but misses a neighbourhood infinitely
often, retain infinitely many exceptions at every step. Force a fresh
exception into the codes at each refinement. The common parameter of
the resulting cylinders gives a converging set with infinitely many
exceptions, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Control

private theorem distinct_path {X Y : Type*} (a : Y) (R : ℕ → Y → X → Y → Prop)
    (step : ∀ n y, ∀ F : Finset X, ∃ z ∉ F, ∃ t, R n y z t) :
    ∃ (s : ℕ → Y) (d : ℕ → X), Injective d ∧ ∀ n, R n (s n) (d n) (s (n + 1)) := by
  classical
  choose z hz t ht using step
  let f : ℕ → Y × Finset X := Nat.rec (a, ∅)
    (fun n u ↦ (t n u.1 u.2, insert (z n u.1 u.2) u.2))
  let d n := z n (f n).1 (f n).2
  have hadd (n : ℕ) : d n ∈ (f (n + 1)).2 := Finset.mem_insert_self _ _
  have hmono : Monotone (fun n ↦ (f n).2) :=
    monotone_nat_of_le_succ (fun _ ↦ Finset.subset_insert _ _)
  have hne (i j : ℕ) (h : i < j) : d i ≠ d j := by
    intro he
    have hm : d i ∈ (f j).2 := hmono (Nat.succ_le_of_lt h) (hadd i)
    exact hz j (f j).1 _ (he ▸ hm)
  refine ⟨fun n ↦ (f n).1, d, ?_, fun n ↦ ht n (f n).1 (f n).2⟩
  intro i j he
  exact le_antisymm (le_of_not_gt fun h ↦ hne _ _ h he.symm)
    (le_of_not_gt fun h ↦ hne _ _ h he)

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X} {B : Param → Set X}
    {R : Set (Region X)} {E : Set (Set X)}

omit [TopologicalSpace X] in
private theorem keep {s : Region X} {F : Set (Region X)} {A : Set X}
    (hi : (A ∩ s.1).Infinite) (hfin : F.Finite) (he : (A ∩ gap s F).Finite) :
    ∃ t ∈ F, (A ∩ t.1).Infinite := by
  by_contra! hn
  refine hi ((he.union (hfin.biUnion (t := fun t ↦ A ∩ t.1) hn)).subset ?_)
  rintro z ⟨hz, hs⟩
  by_cases h : z ∈ ⋃ t ∈ F, t.1
  · obtain ⟨t, ht, hm⟩ := mem_iUnion₂.mp h
    exact .inr (mem_iUnion₂.mpr ⟨t, ht, hz, hm⟩)
  exact .inl ⟨hz, hs, h⟩

/-- A set passing the recorded tests converges to the prescribed point. -/
theorem RefinesWith.converges (h : RefinesWith x D B R E) (hroot : (D, univ) ∈ R)
    (hc : Codes x B D univ) (hf : ∀ p, Converges x (B p)) {A : Set X} (ha : A ⊆ D)
    (he : ∀ W ∈ E, (A ∩ W).Finite) : Converges x A := by
  intro U hu
  by_contra hi
  let W := A \ U
  let Y := {s ∈ R | Valid x D B s ∧ (W ∩ s.1).Infinite}
  have hY : (D, univ) ∈ Y := ⟨hroot, ⟨Subset.rfl, univ_mem_patches, hc⟩,
    (show W.Infinite from hi).mono fun _ hw ↦ ⟨hw, ha hw.1⟩⟩
  let L (n : ℕ) (s : Y) (z : X) (t : Y) := z ∈ W ∧ Refines B s.val n z t.val.2
  have step (n : ℕ) (s : Y) (G : Finset X) : ∃ z ∉ G, ∃ t, L n s z t := by
    obtain ⟨hsr, hv, hs⟩ := s.property
    obtain ⟨z, ⟨hz, hzs⟩, hzg⟩ := (hs.sdiff G.finite_toSet).nonempty
    obtain ⟨F, hfin, hg, hnext⟩ := h _ hsr hv n z hzs
    obtain ⟨t, ht, ht'⟩ := keep hs hfin ((he _ hg).subset
      (inter_subset_inter sdiff_subset Subset.rfl))
    obtain ⟨htr, htv, href⟩ := hnext t ht
    exact ⟨z, hzg, ⟨t, htr, htv, ht'⟩, hz, href⟩
  obtain ⟨s, d, hd, hs⟩ := distinct_path ⟨_, hY⟩ L step
  obtain ⟨p, hp⟩ := branch (V := fun n ↦ (s n).val.2)
    (fun n ↦ (s n).property.2.1.2.1) (fun n ↦ (hs n).2.1) (fun n ↦ (hs n).2.2.1)
  apply infinite_range_of_injective hd
  refine (hf p U hu).subset ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨(hs n).2.2.2 p (hp _), (hs n).1.2⟩

/-- Countably many tests suffice given positive codes in Baire space
and the diagonal union property of the ultrafilters. -/
theorem Diagonals.countablyTested (h : Diagonals x D)
    (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p}) (hf : ∀ p, Converges x (B p))
    (hc : Codes x B D univ) : CountablyTested x D := by
  obtain ⟨R, E, -, hE, ht, hr, href⟩ := network h ho
  obtain ⟨v, hv⟩ := (hE.insert ∅).exists_eq_range (insert_nonempty _ _)
  refine ⟨v, fun A ha ↦ ⟨fun hl n ↦ ?_, fun he ↦ href.converges hr hc hf ha ?_⟩⟩
  · have hm : v n ∈ insert ∅ E := hv.symm ▸ mem_range_self n
    rcases mem_insert_iff.mp hm with hn | hn
    · rw [hn]
      exact finite_empty.subset inter_subset_right
    exact ht hn A ha hl
  intro W hw
  obtain ⟨n, rfl⟩ := hv.subset (mem_insert_of_mem _ hw)
  exact he n

end TopologyByExample.Alpha.Control
