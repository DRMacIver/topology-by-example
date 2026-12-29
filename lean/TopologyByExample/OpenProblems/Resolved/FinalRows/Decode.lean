/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.DecodeTests

/-!
# Reading the matrix in the full universe

The graph of the matrix decodes as a family of binary rows. A graph on
the product of a countable set of rows with the integers records prescribed
vertical values. Its realization in a fresh column gives the column
property of the matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.FinalRows

open Set Function Filter TransitiveModel FarRelationRows CantorTree UniverseCode

namespace Decode

variable {I : Type} {X : ZFSet.{0}} (c : UniverseCode I X)

private theorem dense {x : OmegaOne → I → ℕ → Bool}
    (h : ∀ s ∈ cubes X, ∃ r ∈ aleph1In V, Contains (matrix c x) r s) : DenseRange x := by
  intro y
  refine mem_closure_iff.mpr fun U ho hy ↦ ?_
  obtain ⟨s, hs, -, hsub⟩ := box_basis c ho hy
  obtain ⟨r, hr, ht⟩ := h s hs
  obtain ⟨i, rfl⟩ := (rows.mem_iff r).mp hr
  exact ⟨x i, hsub (contains c hs ht), mem_range_self _⟩

private theorem domain_eq (J : Set OmegaOne) :
    (rows.pairs nat).subsetCode (J ×ˢ univ) = ZFSet.prod (rows.subsetCode J) ZFSet.omega := by
  ext a
  rw [mem_subsetCode, ZFSet.mem_prod]
  constructor
  · rintro ⟨⟨i, n⟩, ⟨hi, -⟩, rfl⟩
    exact ⟨_, rows.enc_mem.mpr hi, _, nat.mem n, rfl⟩
  · rintro ⟨i, hi, n, hn, rfl⟩
    obtain ⟨j, hj, rfl⟩ := rows.mem_subsetCode.mp hi
    obtain ⟨m, rfl⟩ := (nat.mem_iff n).mp hn
    exact ⟨(j, m), ⟨hj, mem_univ _⟩, rfl⟩

private theorem columns {x : OmegaOne → I → ℕ → Bool}
    (h : ∀ J ∈ cntSubsetsIn V (aleph1In V),
      ∀ w ∈ funsIn V (ZFSet.prod J ZFSet.omega) (zfNat 2),
        ∀ B ∈ cntSubsetsIn V X, ∃ i ∈ X, i ∉ B ∧ Records (matrix c x) i w)
    (J : Set OmegaOne) (hJ : J.Countable) (w : OmegaOne → ℕ → Bool)
    (B : Set I) (hB : B.Countable) :
    ∃ i ∉ B, ∀ α ∈ J, x α i = w α := by
  let f (p : OmegaOne × ℕ) := alphabet.enc (w p.1 p.2)
  let u := part (rows.pairs nat) (J ×ˢ univ) f
  have hu : u ∈ funsIn V (ZFSet.prod (rows.subsetCode J) ZFSet.omega) (zfNat 2) := by
    rw [← domain_eq]
    exact (mem_funsIn (mem_univ _) (mem_univ _)).mpr
      ⟨mem_univ _, part_func _ fun _ ↦ alphabet.mem _⟩
  obtain ⟨r, hr, hn, hrec⟩ := h _ (countable_mem rows hJ) u hu _ (countable_mem c hB)
  obtain ⟨i, rfl⟩ := (c.mem_iff r).mp hr
  refine ⟨i, fun hi ↦ hn (c.enc_mem.mpr hi), ?_⟩
  intro α hα
  funext n
  have hm : ZFSet.pair (ZFSet.pair (rows.enc α) (nat.enc n)) (alphabet.enc (w α n)) ∈ u :=
    (mem_part _).mpr ⟨(α, n), ⟨hα, mem_univ _⟩, rfl⟩
  apply (entry c (p := (i, n))).mp
  simpa only [fst_pair, snd_pair] using! hrec _ hm

end Decode

open Cardinal Decode
open TopologyByExample.OpenProblems.Resolved.FinalRows (Matrix)

/-- Under CH the number of columns supplied by the internal matrix
principle is at least two to the power of the continuum. -/
theorem matrix_of_univ (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) (h : MatrixIn (Set.univ : Set ZFSet.{0})) :
    ∃ I : Type, 2 ^ 𝔠 ≤ #I ∧ Nonempty (Matrix I) := by
  obtain ⟨X, -, hi, F, -, hf, hd, hv, ht⟩ := h
  obtain ⟨I, ⟨c⟩⟩ := UniverseCode.exists_type X
  have hI : 2 ^ 𝔠 ≤ #I := by
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, card_aleph1In_univ,
      c.card_eq, ← hc] at hi
    exact hi
  have : Nonempty I := Cardinal.mk_ne_zero_iff.mp
    ((Cardinal.continuum_pos.trans (Cardinal.cantor _)).trans_le hI).ne'
  obtain ⟨f, rfl⟩ := (((rows.pairs (c.pairs nat)).maps alphabet).mem_iff F).mp
    ((mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨mem_univ _, hf⟩)
  let x (i : OmegaOne) (j : I) (n : ℕ) := f (i, j, n)
  exact ⟨I, hI, ⟨⟨x, dense c hd, columns c hv, simultaneous c ht⟩⟩⟩

end TopologyByExample.Forcing.FinalRows
