/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Reduction

/-!
# A limit of the compact path test

A colouring with arbitrarily late all-true columns can be detected by
scanning from any row. These scans give a diagram on a comeagre domain,
although one can easily avoid every such colouring. Thus a reduction to
a single nonmeagre family loses information.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open Paths PiNat
namespace Columns

local instance : PolishSpace Colouring := {}

/-- The first n+1 entries of column n are true. -/
def hit (n : ℕ) : Set Colouring := ⋂ i ∈ Iic n, {c | c (Nat.pair i n) = true}

theorem clopen_hit (n : ℕ) : IsClopen (hit n) :=
  (finite_Iic n).isClopen_biInter fun _ _ ↦
    (isClopen_discrete {true}).preimage (continuous_apply _)

/-- The family with arbitrarily late successful columns. -/
def runs : Set Colouring := ⋂ m : ℕ, ⋃ n ≥ m, hit n

theorem residual_runs : runs ∈ residual Colouring := by
  apply countable_iInter_mem.mpr
  intro m
  apply residual_of_dense_open (isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ (clopen_hit n).isOpen)
  apply dense_iff_inter_open.mpr
  rintro W hw ⟨c, hc⟩
  obtain ⟨_, ⟨t, k, rfl⟩, ht, hs⟩ :=
    (isTopologicalBasis_cylinders fun _ ↦ Bool).exists_subset_of_mem_open hc hw
  let p (i : ℕ) := if i < k then c i else true
  refine ⟨p, hs (mem_cylinder_iff.mpr fun i hi ↦ ?_),
    mem_iUnion₂.mpr ⟨max m k, le_max_left _ _, mem_iInter₂.mpr fun i _ ↦ ?_⟩⟩
  · simpa [p, hi] using mem_cylinder_iff.mp ht i hi
  · have h : k ≤ Nat.pair i (max m k) := (le_max_right _ _).trans (Nat.right_le_pair _ _)
    exact ite_eq_right h.not_gt

theorem avoids : (fun _ ↦ false) ∉ runs := by
  intro h
  obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp (mem_iInter.mp h 0)
  exact Bool.false_ne_true (mem_iInter₂.mp hn 0 (Nat.zero_le n))

variable {Z : Type*} (p : Z → Colouring)

private def seen (m n : ℕ) := p ⁻¹' (⋃ k ∈ Ico m n, hit k)

private def slot (m n : ℕ) : Record Z :=
  let C := {z | p z (Nat.pair m n) ≠ true}
  ⟨C ∩ (seen p m n)ᶜ, C ∩ seen p m n⟩

private def v (i : ℕ) := slot p i.unpair.1 i.unpair.2

private theorem read (m n : ℕ) : v p (Nat.pair m n) = slot p m n := by
  simp [v]

private theorem scan (m n : ℕ) (h : m ≤ n) (K : Set Z) :
    Agree K (slot p m n) (slot p m (n + 1)) := by
  intro z _
  constructor
  · rintro ⟨hn, h'⟩ ⟨-, he⟩
    obtain ⟨k, hk, hk'⟩ := mem_iUnion₂.mp he
    rcases (Nat.le_of_lt_succ hk.2).eq_or_lt with hkn | hkn
    · subst k
      exact hn (mem_iInter₂.mp hk' m h)
    · exact h' (mem_iUnion₂.mpr ⟨k, ⟨hk.1, hkn⟩, hk'⟩)
  · rintro ⟨-, he⟩ ⟨-, h'⟩
    obtain ⟨k, hk, hk'⟩ := mem_iUnion₂.mp he
    exact h' (mem_iUnion₂.mpr ⟨k, ⟨hk.1, hk.2.trans (Nat.lt_succ_self _)⟩, hk'⟩)

private theorem walk (m : ℕ) (K : Set Z) (F : Set ℕ) (hf : ∀ n, Nat.pair m n ∉ F)
    (n : ℕ) (hn : m ≤ n) : Walk (v p) Fᶜ K ⟨univ, ∅⟩ (slot p m n) := by
  induction n, hn using Nat.le_induction with
  | base =>
    apply Walk.edge
    intro z _
    refine ⟨fun _ h ↦ ?_, fun h ↦ h.elim⟩
    obtain ⟨k, hk, -⟩ := mem_iUnion₂.mp h.2
    exact hk.2.not_ge hk.1
  | succ n h ih =>
    refine Walk.step (Nat.pair m n) (hf n) ?_ ?_
    · rwa [read]
    · rw [read]
      exact scan p m n h K

variable [TopologicalSpace Z]

private theorem uniform (hp : Continuous p) (hs : range p ⊆ runs)
    {K : Set Z} (hk : IsCompact K) (m : ℕ) : ∃ n ≥ m, K ⊆ seen p m n := by
  have ho (n : ℕ) : IsOpen (seen p m n) := IsOpen.preimage hp
    (isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ (clopen_hit k).isOpen)
  have he : K ⊆ ⋃ n, seen p m n := by
    intro z _
    obtain ⟨k, h, h'⟩ := mem_iUnion₂.mp (mem_iInter.mp (hs (mem_range_self z)) m)
    exact mem_iUnion.mpr ⟨k + 1, mem_iUnion₂.mpr ⟨k, ⟨h, Nat.lt_succ_self _⟩, h'⟩⟩
  obtain ⟨s, h⟩ := hk.elim_finite_subcover _ ho he
  refine ⟨max m (s.sup id), le_max_left _ _, fun z hz ↦ ?_⟩
  obtain ⟨n, hn, hw⟩ := mem_iUnion₂.mp (h hz)
  obtain ⟨k, hk', hk''⟩ := mem_iUnion₂.mp hw
  have hn' : n ≤ s.sup id := Finset.le_sup (f := id) hn
  exact mem_iUnion₂.mpr ⟨k, ⟨hk'.1, hk'.2.trans_le (hn'.trans (le_max_right _ _))⟩, hk''⟩

theorem diagram (hp : Continuous p) (hs : range p ⊆ runs) : Nonempty (Diagram p true) := by
  have hc (m n) : IsClopen (seen p m n) :=
    ((finite_Ico m n).isClopen_biUnion fun k _ ↦ clopen_hit k).preimage hp
  have ho (i) : IsOpen {z | p z i ≠ true} :=
    isOpen_ne_fun ((continuous_apply i).comp hp) continuous_const
  refine ⟨⟨v p, ?_, ?_, ?_, ?_, fun K hk F hf ↦ ?_⟩⟩
  · intro i
    exact (ho _).inter (hc _ _).compl.isOpen
  · intro i
    exact (ho _).inter (hc _ _).isOpen
  · exact fun _ ↦ disjoint_left.mpr fun _ h h' ↦ h.2 h'.2
  · intro i
    simp only [v, slot, Nat.pair_unpair, ← inter_union_distrib_left, compl_union_self,
      inter_univ]
  · obtain ⟨k, hk'⟩ := hf.bddAbove
    let m := k + 1
    have hf' (n) : Nat.pair m n ∉ F := fun h ↦
      Nat.not_succ_le_self k ((Nat.left_le_pair m n).trans (hk' h))
    obtain ⟨n, hn, hn'⟩ := uniform p hp hs hk m
    refine Walk.step (Nat.pair m n) (hf' n) ?_ ?_
    · rw [read]
      exact walk p m K F hf' n hn
    · rw [read]
      exact fun _ hz ↦ ⟨fun h ↦ (h.2 (hn' hz)).elim, fun _ h ↦ h.elim⟩

/-- The nonmeagre diagram condition alone cannot yield a contradiction. -/
theorem large : LargeDiagram := by
  obtain ⟨G, hg, hg', hd⟩ := mem_residual.mp residual_runs
  obtain ⟨p, hp, he⟩ := parametrise hg'.measurableSet.analyticSet hd.nonempty
  refine ⟨p, true, hp, ?_, diagram p hp (he.subset.trans hg)⟩
  rw [he]
  intro hm
  have hh : IsMeagre Gᶜ := by
    rw [IsMeagre, compl_compl]
    exact residual_of_dense_Gδ hg' hd
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty
    (by simpa using hm.union hh)

end Columns
end TopologyByExample.LiphamComplexity
