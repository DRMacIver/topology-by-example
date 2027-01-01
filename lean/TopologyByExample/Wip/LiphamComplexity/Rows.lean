/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Reduction

/-!
# Two families suffice for the covering condition

Scan rows for true entries and columns for false entries. Both scans give the
paths required on compact sets. A missing true entry throughout any one row
guarantees a false entry in every column.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open Paths

namespace Rows

local instance : PolishSpace Colouring := {}

/-- Transpose for false, use the original matrix for true. -/
def index : Bool → (ℕ × ℕ ≃ ℕ)
  | true => Nat.pairEquiv
  | false => (Equiv.prodComm ℕ ℕ).trans Nat.pairEquiv

variable (b : Bool)

/-- The scan succeeds in every row of the oriented matrix. -/
def succeeds : Set Colouring := {c | ∀ m : ℕ, ∃ n, c (index b (m, n)) = b}

theorem measurable : MeasurableSet (succeeds b) := by
  unfold succeeds
  simp only [ofPred_forall, ofPred_exists]
  exact MeasurableSet.iInter fun m ↦ MeasurableSet.iUnion fun n ↦
    ((isClopen_discrete {b}).preimage (continuous_apply (index b (m, n)))).isOpen.measurableSet

theorem covers (c : Colouring) : ∃ b, c ∈ succeeds b := by
  by_cases h : c ∈ succeeds true
  · exact ⟨true, h⟩
  change ¬∀ m : ℕ, ∃ n, c (Nat.pair m n) = true at h
  push Not at h
  obtain ⟨m, hm⟩ := h
  exact ⟨false, fun n ↦ ⟨m, Bool.eq_false_iff.mpr (hm n)⟩⟩

variable {Z : Type*} (p : Z → Colouring)

private def seen (m n : ℕ) : Set Z := ⋃ k ∈ Iio n, {z | p z (index b (m, k)) = b}

private def slot (m n : ℕ) : Record Z :=
  let C := {z | p z (index b (m, n)) ≠ b}
  ⟨C ∩ (seen b p m n)ᶜ, C ∩ seen b p m n⟩

private def v (i : ℕ) := slot b p ((index b).symm i).1 ((index b).symm i).2

private theorem read (m n : ℕ) : v b p (index b (m, n)) = slot b p m n := by
  simp [v]

private theorem scan (m n : ℕ) (K : Set Z) :
    Agree K (slot b p m n) (slot b p m (n + 1)) := by
  intro z _
  constructor
  · rintro ⟨hn, h'⟩ ⟨-, he⟩
    obtain ⟨k, hk, hk'⟩ := mem_iUnion₂.mp he
    rcases (Nat.le_of_lt_succ hk).eq_or_lt with hkn | hkn
    · subst k
      exact hn hk'
    · exact h' (mem_iUnion₂.mpr ⟨k, hkn, hk'⟩)
  · rintro ⟨-, he⟩ ⟨-, h'⟩
    obtain ⟨k, hk, hk'⟩ := mem_iUnion₂.mp he
    exact h' (mem_iUnion₂.mpr ⟨k, Nat.lt_succ_of_lt hk, hk'⟩)

private theorem walk (m : ℕ) (K : Set Z) (F : Set ℕ) (hf : ∀ n, index b (m, n) ∉ F)
    (n : ℕ) : Walk (v b p) Fᶜ K ⟨univ, ∅⟩ (slot b p m n) := by
  induction n with
  | zero =>
    apply Walk.edge
    intro z _
    refine ⟨fun _ h ↦ ?_, fun h ↦ h.elim⟩
    obtain ⟨k, hk, -⟩ := mem_iUnion₂.mp h.2
    exact Nat.not_lt_zero k hk
  | succ n ih =>
    refine Walk.step (index b (m, n)) (hf n) ?_ ?_
    · rwa [read]
    · rw [read]
      exact scan b p m n K

variable [TopologicalSpace Z]

private theorem clopen_seen (hp : Continuous p) (m n : ℕ) : IsClopen (seen b p m n) :=
  (finite_Iio n).isClopen_biUnion fun _ _ ↦
    (isClopen_discrete {b}).preimage ((continuous_apply _).comp hp)

private theorem uniform (hp : Continuous p) (hs : range p ⊆ succeeds b)
    {K : Set Z} (hk : IsCompact K) (m : ℕ) : ∃ n, K ⊆ seen b p m n := by
  have he : K ⊆ ⋃ n, seen b p m n := by
    intro z _
    obtain ⟨k, h⟩ := hs (mem_range_self z) m
    exact mem_iUnion.mpr ⟨k + 1, mem_iUnion₂.mpr ⟨k, Nat.lt_succ_self _, h⟩⟩
  obtain ⟨s, h⟩ := hk.elim_finite_subcover _ (fun n ↦ (clopen_seen b p hp m n).isOpen) he
  refine ⟨s.sup id, fun z hz ↦ ?_⟩
  obtain ⟨n, hn, hw⟩ := mem_iUnion₂.mp (h hz)
  obtain ⟨k, hk', hk''⟩ := mem_iUnion₂.mp hw
  have hn' : n ≤ s.sup id := Finset.le_sup (f := id) hn
  exact mem_iUnion₂.mpr ⟨k, lt_of_lt_of_le hk' hn', hk''⟩

theorem diagram (hp : Continuous p) (hs : range p ⊆ succeeds b) : Nonempty (Diagram p b) := by
  have ho (i) : IsOpen {z | p z i ≠ b} :=
    isOpen_ne_fun ((continuous_apply i).comp hp) continuous_const
  refine ⟨⟨v b p, ?_, ?_, ?_, ?_, fun K hk F hf ↦ ?_⟩⟩
  · intro i
    exact (ho _).inter (clopen_seen b p hp _ _).compl.isOpen
  · intro i
    exact (ho _).inter (clopen_seen b p hp _ _).isOpen
  · exact fun _ ↦ disjoint_left.mpr fun _ h h' ↦ h.2 h'.2
  · intro i
    simp only [v, slot, Prod.mk.eta, Equiv.apply_symm_apply, ← inter_union_distrib_left,
      compl_union_self, inter_univ]
  · obtain ⟨m, hm⟩ := (hf.image (fun i ↦ ((index b).symm i).1)).exists_notMem
    have hf' (n) : index b (m, n) ∉ F := fun h ↦
      hm ⟨_, h, by simp⟩
    obtain ⟨n, hn⟩ := uniform b p hp hs hk m
    refine Walk.step (index b (m, n)) (hf' n) ?_ ?_
    · rw [read]
      exact walk b p m K F hf' n
    · rw [read]
      exact fun _ hz ↦ ⟨fun h ↦ (h.2 (hn hz)).elim, fun _ h ↦ h.elim⟩

/-- Two Gδ ranges already suffice in ZFC, independently of the topology question. -/
theorem cover : DiagramCover := by
  refine ⟨fun _ _ b ↦ succeeds b, fun _ _ b ↦ .inr ?_, fun c ↦ ?_⟩
  · obtain ⟨p, hp, he⟩ := parametrise (measurable b).analyticSet
      ⟨fun _ ↦ b, fun _ ↦ ⟨0, rfl⟩⟩
    exact ⟨p, hp, he.symm, diagram b p hp he.subset⟩
  · obtain ⟨b, hb⟩ := covers c
    exact ⟨⊥, 0, b, hb⟩

end Rows
end TopologyByExample.LiphamComplexity
