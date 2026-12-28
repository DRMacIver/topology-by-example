/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN

/-!
# Separating intervals in a tower space

Complete normality separates two disjoint unions of ordinal intervals open on the left and closed
on the right. The trace of a separating neighbourhood on the integers gives the prescribed
colour on each corresponding difference of tower members, up to a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.GammaNSpace

open OrdinalCombinatorics

variable {A : OmegaOne → Set ℕ}

private theorem intervals_disjoint_closure {ι : Type} (hA : IsIncreasingOmega1Tower A)
    (a b : ι → OmegaOne) {V : Set OmegaOne} (hd : Disjoint (⋃ i, Ioc (a i) (b i)) V) :
    Disjoint (idx '' (⋃ i, Ioc (a i) (b i)) : Set (GammaN A)) (closure (idx '' V)) := by
  refine disjoint_left.mpr ?_
  rintro _ ⟨c, hc, rfl⟩ hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hc
  have hb : idx c ∈ basic A (a i) (b i) ∅ :=
    idx_mem_basic.mpr ⟨WithBot.coe_lt_coe.mpr hi.1, hi.2⟩
  obtain ⟨_, hb', d, hdV, rfl⟩ := mem_closure_iff_nhds.mp hx _
    ((isOpen_basic hA _ _ _).mem_nhds hb)
  rw [idx_mem_basic, WithBot.coe_lt_coe] at hb'
  exact disjoint_left.mp hd (mem_iUnion.mpr ⟨i, hb'⟩) hdV

private theorem finite_interval_exceptions (hA : IsIncreasingOmega1Tower A)
    (a b : OmegaOne) {U : Set (GammaN A)} (hu : IsOpen U) (hs : idx '' Ioc a b ⊆ U) :
    ((A b \ A a) \ (nat ⁻¹' U)).Finite := by
  have he : basic A a b ∅ \ U ⊆ range nat := by
    rintro (n | c) ⟨hc, hn⟩
    · exact ⟨n, rfl⟩
    change idx c ∈ basic A a b ∅ at hc
    rw [idx_mem_basic, WithBot.coe_lt_coe] at hc
    exact (hn (hs ⟨c, hc, rfl⟩)).elim
  exact (finite_nat_diff_open hA _ _ _ hu he).subset fun n hn ↦
    ⟨nat_mem_basic.mpr ⟨hn.1.1, hn.1.2, Finset.notMem_empty n⟩, hn.2⟩

/-- In a completely normal tower space two disjoint unions of ordinal intervals admit a set of
integers almost disjoint from each difference on the left and almost covering each on the right. -/
theorem separates_intervals {ι κ : Type} (hA : IsIncreasingOmega1Tower A)
    [CompletelyNormalSpace (GammaN A)] (a b : ι → OmegaOne) (c d : κ → OmegaOne)
    (hd : ∀ i j, Disjoint (Ioc (a i) (b i)) (Ioc (c j) (d j))) :
    ∃ x : Set ℕ, (∀ i, ((A (b i) \ A (a i)) ∩ x).Finite) ∧
      ∀ j, ((A (d j) \ A (c j)) \ x).Finite := by
  have h : Disjoint (⋃ i, Ioc (a i) (b i)) (⋃ j, Ioc (c j) (d j)) := by
    simp only [disjoint_iUnion_left, disjoint_iUnion_right]
    exact fun j i ↦ hd i j
  obtain ⟨U, V, ho, ho', hu, hv, huv⟩ := separatedNhds_iff_disjoint.mpr
    (CompletelyNormalSpace.completely_normal (intervals_disjoint_closure hA c d h.symm).symm
      (intervals_disjoint_closure hA a b h))
  refine ⟨nat ⁻¹' V, fun i ↦ ?_, fun j ↦ ?_⟩
  · have he := finite_interval_exceptions hA (a i) (b i) ho
      ((image_mono (subset_iUnion (fun i ↦ Ioc (a i) (b i)) i)).trans hu)
    exact he.subset fun n hn ↦ ⟨hn.1, fun hm ↦ disjoint_left.mp huv hm hn.2⟩
  · exact finite_interval_exceptions hA (c j) (d j) ho'
      ((image_mono (subset_iUnion (fun i ↦ Ioc (c i) (d i)) j)).trans hv)

end TopologyByExample.GammaNSpace
