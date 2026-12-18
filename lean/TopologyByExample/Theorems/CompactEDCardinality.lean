/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Cellularity and cardinality of compact extremally disconnected spaces

A disjoint family of nonempty open sets supports distinct limits for all
ultrafilters on the family, even without a separation hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [ExtremallyDisconnected X]

/-- A disjoint family of nonempty open sets in a compact extremally disconnected
space yields at least as many points as ultrafilters on the family. -/
theorem mk_ultrafilter_le_of_disjoint_open {S : Set (Set X)}
    (ho : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) :
    #(Ultrafilter S) ≤ #X := by
  classical
  choose f hf using fun i : S ↦ (ho i i.property).2
  let g (p : Ultrafilter S) := (p.map f).lim
  let U (A : Set S) := ⋃ i ∈ A, i.val
  have hopen (A : Set S) : IsOpen (U A) :=
    isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ (ho i i.property).1
  have hlim (p : Ultrafilter S) {A : Set S} (ha : A ∈ p) : g p ∈ closure (U A) := by
    rw [mem_closure_iff]
    intro V hv hx
    have hm : f ⁻¹' V ∈ p := (p.map f).le_nhds_lim (hv.mem_nhds hx)
    obtain ⟨i, hi, hi'⟩ := Ultrafilter.nonempty_of_mem (inter_mem hm ha)
    exact ⟨f i, hi, mem_iUnion₂.mpr ⟨i, hi', hf i⟩⟩
  have hsep (A : Set S) : Disjoint (closure (U A)) (closure (U Aᶜ)) := by
    refine ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen ?_ (hopen A) (hopen Aᶜ)
    apply Set.disjoint_left.mpr
    intro x h₁ h₂
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h₁
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h₂
    have hne : i.val ≠ j.val := fun h ↦ hj ((Subtype.ext h : i = j) ▸ hi)
    exact Set.disjoint_left.mp (hd i.property j.property hne) hxi hxj
  refine mk_le_of_injective (f := g) ?_
  intro p q he
  have aux (p q : Ultrafilter S) (he : g p = g q) (A : Set S) (hp : A ∈ p) : A ∈ q := by
    by_contra hn
    exact Set.disjoint_left.mp (hsep A) (he ▸ hlim p hp : g q ∈ closure (U A))
      (hlim q (Ultrafilter.compl_mem_iff_notMem.mpr hn))
  ext A
  exact ⟨aux p q he A, aux q p he.symm A⟩

/-- Under CH, every compact extremally disconnected space of size at most two
to the continuum satisfies the countable chain condition. -/
theorem ccc_of_ch_compact_extremallyDisconnected_cardinality
    (ch : continuum.{0} = aleph.{0} 1) (hX : #X ≤ 2 ^ 𝔠) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S ho hd
  by_contra hn
  have hS : ℵ₁ ≤ #S :=
    aleph_one_le_iff.mpr (by rwa [← not_le, mk_le_aleph0_iff, countable_coe_iff])
  have : Infinite S := aleph0_le_mk_iff.mp ((aleph0_le_aleph _).trans hS)
  have hch : 𝔠 ≤ #S := by
    have he : (𝔠 : Cardinal.{u}) = aleph 1 := by
      simpa using congrArg Cardinal.lift.{u, 0} ch
    exact he.trans_le hS
  have h := (mk_ultrafilter_le_of_disjoint_open ho hd).trans hX
  rw [mk_ultrafilter_of_infinite] at h
  exact (cantor (2 ^ (𝔠 : Cardinal.{u}))).not_ge
    ((power_le_power_left two_ne_zero (power_le_power_left two_ne_zero hch)).trans h)

end TopologyByExample
