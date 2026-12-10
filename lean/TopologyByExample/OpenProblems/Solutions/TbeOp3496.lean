/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# TBE-OP-3496: a σ-compact-finite weak base of a separable space is countable

We prove `SpmAndArxivSurveys.LinZhangSeparableRegularSigmaCompactFiniteWeakBaseCountable`, in
the stronger form that the given weak base is itself countable (regularity is not used). Each
local family is countable, and for each point `x` and compact-finite family `F` some member of
the local family at `x` meets only finitely many members of `F` (otherwise a sequence converging
to `x` would meet infinitely many members). Closing the local families at a countable dense set
under "add the finitely many members of `F n` meeting a chosen set" gives a countable family `A`;
the set of points whose whole local family lies in `A` is closed by the weak-base test and
contains the dense set.

The argument was proposed by OpenAI's Codex; no published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Filter Topology
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3496

variable {X : Type*} [TopologicalSpace X]

private def hits (F : Set (Set X)) (s : Set X) := {B ∈ F | (B ∩ s).Nonempty}

private lemma finite_hits {ℬ : X → Set (Set X)} (hb : IsWeakBase ℬ) {x : X}
    (hc : (ℬ x).Countable) {F : Set (Set X)} (hf : IsCompactFinite F) :
    ∃ B ∈ ℬ x, (hits F B).Finite := by
  classical
  let b : FilterBasis X := ⟨ℬ x, (hb.1 x).1, fun hA hB => (hb.1 x).2.2 _ hA _ hB⟩
  have : b.filter.IsCountablyGenerated :=
    (show b.filter.HasCountableBasis (· ∈ ℬ x) id from ⟨b.hasBasis, hc⟩).isCountablyGenerated
  obtain ⟨s, hs⟩ := b.filter.exists_antitone_basis
  by_contra! hbad
  let P (w : ℕ × Set X × X) := w.2.1 ∈ F ∧ w.2.2 ∈ w.2.1 ∧ w.2.2 ∈ s w.1
  let r (u v : ℕ × Set X × X) := u.1 < v.1 ∧ u.2.1 ≠ v.2.1
  have hchoice (t : Finset (ℕ × Set X × X)) (_ : ∀ w ∈ t, P w) :
      ∃ v, P v ∧ ∀ u ∈ t, r u v := by
    let k := t.sup Prod.fst + 1
    obtain ⟨B, hB, hBs⟩ := b.mem_filter_iff.mp (hs.mem k)
    obtain ⟨A, ⟨ha, y, hy, hyB⟩, hnew⟩ :=
      (hbad B hB).exists_notMem_finset (t.image fun w => w.2.1)
    refine ⟨(k, A, y), ⟨ha, hy, hBs hyB⟩, fun u hu => ⟨?_, ?_⟩⟩
    · exact Nat.lt_succ_of_le (Finset.le_sup hu)
    · exact fun heq => hnew (Finset.mem_image.mpr ⟨u, hu, heq⟩)
  obtain ⟨f, hp, hrel⟩ := exists_seq_of_forall_finset_exists P r hchoice
  have hinc : StrictMono fun n => (f n).1 := fun m n h => (hrel m n h).1
  let y (n : ℕ) := (f n).2.2
  have ht : Tendsto y atTop (𝓝 x) := by
    apply tendsto_nhds.mpr
    intro U hU hx
    obtain ⟨B, hB, hBU⟩ := (hb.2 U).mp hU x hx
    obtain ⟨k, hk⟩ := hs.mem_iff.mp (b.mem_filter_iff.mpr ⟨B, hB, hBU⟩)
    filter_upwards [eventually_ge_atTop k] with n hn
    exact hk (hs.antitone (hn.trans (hinc.id_le n)) (hp n).2.2)
  have hfin := hf _ ht.isCompact_insert_range
  have hi : Function.Injective (fun n => (f n).2.1) := by
    intro i j heq
    rcases lt_trichotomy i j with h | h | h
    · exact ((hrel i j h).2 heq).elim
    · exact h
    · exact ((hrel j i h).2 heq.symm).elim
  apply (infinite_range_of_injective hi)
  apply hfin.subset
  rintro _ ⟨n, rfl⟩
  exact ⟨(hp n).1, y n, (hp n).2.1, mem_insert_of_mem x (mem_range_self n)⟩

/-- In a separable regular space a σ-compact-finite weak base is countable. -/
theorem proved : LinZhangSeparableRegularSigmaCompactFiniteWeakBaseCountable := by
  classical
  intro X _ _ _ h
  obtain ⟨ℬ, hb, F, hF, hf⟩ := h
  have localCount (x : X) : (ℬ x).Countable := by
    apply (countable_iUnion fun n => (hf n {x} isCompact_singleton).countable).mono
    intro B hB
    have hmem : B ∈ ⋃ n, F n := hF ▸ mem_iUnion_of_mem x hB
    obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
    exact mem_iUnion_of_mem n ⟨hn, x, (hb.1 x).2.1 B hB, mem_singleton x⟩
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  let grow (B : Set X) (n : ℕ) :=
    if (hits (F n) B).Finite then hits (F n) B else ∅
  have hg (B n) : (grow B n).Finite := by
    dsimp only [grow]
    split <;> simp_all
  let stage : ℕ → Set (Set X) :=
    Nat.rec (⋃ x ∈ D, ℬ x) fun _ E => ⋃ B ∈ E, ⋃ n, grow B n
  have hstage (k : ℕ) : (stage k).Countable := by
    induction k with
    | zero => exact hDc.biUnion fun x _ => localCount x
    | succ k ih => exact ih.biUnion fun B _ => countable_iUnion fun n => (hg B n).countable
  let A := ⋃ k, stage k
  have hA : A.Countable := countable_iUnion hstage
  have hclosed {B} (hB : B ∈ A) {n} (hfin : (hits (F n) B).Finite) :
      hits (F n) B ⊆ A := by
    obtain ⟨k, hk⟩ := mem_iUnion.mp hB
    intro V hV
    apply mem_iUnion_of_mem (k + 1)
    apply mem_iUnion₂_of_mem hk
    exact mem_iUnion_of_mem n (show V ∈ grow B n by simpa [grow, hfin] using hV)
  let Y := {y | ℬ y ⊆ A}
  have hDY : D ⊆ Y := by
    intro y hy B hB
    exact mem_iUnion_of_mem 0 (mem_iUnion₂_of_mem hy hB)
  have hare {y : X} (hy : y ∈ Y) {B : Set X} (hB : B ∈ ⋃ x, ℬ x) (hyB : y ∈ B) : B ∈ A := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hF ▸ hB)
    obtain ⟨C, hC, hfC⟩ := finite_hits hb (localCount y) (hf n)
    exact hclosed (hy hC) hfC ⟨hn, y, hyB, (hb.1 y).2.1 _ hC⟩
  have hclY : IsClosed Y := by
    apply isOpen_compl_iff.mp
    apply (hb.2 Yᶜ).mpr
    intro x hx
    obtain ⟨B, hBx, hBA⟩ := not_subset.mp hx
    exact ⟨B, hBx, fun y hyB hy => hBA (hare hy (mem_iUnion_of_mem x hBx) hyB)⟩
  have hevery : ∀ x, x ∈ Y := fun x => hclY.closure_eq ▸ closure_mono hDY (hDd x)
  refine ⟨ℬ, hb, hA.mono ?_⟩
  exact iUnion_subset fun x => hevery x

end TopologyByExample.OpenProblems.Solutions.TbeOp3496
