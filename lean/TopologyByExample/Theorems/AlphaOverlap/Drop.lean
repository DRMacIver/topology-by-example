/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Cover
public import TopologyByExample.Theorems.AlphaOverlap.Split

/-!
# Removing a finite last block of ranks

When membership in every infinite subunion can be forced, a piece
with uniformly bounded multiplicity can be discarded altogether.
Run the strategies in parallel on more disjoint sets of indices
than the multiplicity bound. On cells covered by a finite subunion
this decreases the number of blocks of length ω.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix

variable {s t u : ℕ → Set D} {α β : Ordinal.{0}} {C : Set D} {I : Set ℕ}

private theorem many_parts (hi : I.Infinite) :
    ∃ M : ℕ → Set ℕ, (∀ i, M i ⊆ I) ∧ (∀ i, (M i).Infinite) ∧ Pairwise (Disjoint on M) := by
  let e := hi.natEmbedding _
  let f i j := (e (Nat.pair i j)).val
  have he {i j k l} (h : f i j = f k l) : i = k ∧ j = l :=
    Nat.pair_eq_pair.mp (e.injective (Subtype.ext h))
  refine ⟨fun i ↦ range (f i), fun i ↦ range_subset_iff.mpr fun j ↦ (e _).property,
    fun i ↦ infinite_range_of_injective fun _ _ h ↦ (he h).2, ?_⟩
  intro i k hne
  apply disjoint_left.mpr
  rintro _ ⟨j, rfl⟩ ⟨l, hl⟩
  exact hne (he hl.symm).1

/-- A uniformly bounded part contributes nothing to this forcing
property. -/
theorem discard_uniform {m : ℕ} (hu : RowBound (fun _ ↦ m) u)
    (h : ∀ J ⊆ I, J.Infinite → Spoil s (· ⊆ portion (fun n ↦ t n ∪ u n) J) α C) :
    ∀ J ⊆ I, J.Infinite → Spoil s (· ⊆ portion t J) α C := by
  intro J hj hJ
  obtain ⟨M, hm, hi, hd⟩ := many_parts hJ
  have hs (i) := h (M i) ((hm i).trans hj) (hi i)
  have he := Spoil.parallel (fun i ↦ (· ⊆ portion (fun n ↦ t n ∪ u n) (M i)))
    (fun _ _ _ h₁ h₂ ↦ h₁.trans h₂) hs m
  refine he.weaken fun A _ hh z hz ↦ ?_
  by_contra hn
  have hit (i : Fin (m + 1)) : ∃ j ∈ M i.val, z ∈ u j := by
    obtain ⟨j, hj, hm'⟩ := mem_iUnion₂.mp (hh i.val (Nat.le_of_lt_succ i.isLt) hz)
    exact ⟨j, hj, hm'.resolve_left fun h ↦ hn (mem_iUnion₂.mpr ⟨j, hm _ hj, h⟩)⟩
  choose f hf hmf using hit
  have hfi : Injective f := by
    intro i j he
    apply Fin.ext
    exact by_contra fun hne ↦ disjoint_left.mp (hd hne) (hf i) (he.symm ▸ hf j)
  have hle := hu _ z (hmf 0) (Finset.univ.image f) fun i hi ↦ by
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hi
    exact hmf j
  rw [Finset.card_image_of_injective _ hfi, Finset.card_univ, Fintype.card_fin] at hle
  exact Nat.not_succ_le_self m hle

/-- On cells covered by a finite subunion, forcing remains possible
with an array of strictly fewer rank blocks, on a tail of the reservoir. -/
theorem drop_block (ht : Ranked (ω * β) t) (hi : I.Infinite)
    {E : Set ℕ} (he : E.Finite) (hc : C ⊆ portion t E) (hn : C.Nonempty)
    (h : ∀ J ⊆ I, J.Infinite → Spoil s (· ⊆ portion t J) α C) :
    ∃ b < β, ∃ u, Ranked (ω * b) u ∧ ∃ L : Set ℕ, L.Infinite ∧
      ∀ J ⊆ L, J.Infinite → Spoil s (· ⊆ portion u J) α C := by
  obtain ⟨r, hf, hb, hd⟩ := ht
  let R := ⋃ n ∈ E, (fun z ↦ r z n) '' (C ∩ t n)
  have hr : R.Finite := he.biUnion fun n _ ↦ (hf n).subset (image_mono inter_subset_right)
  have hr' : R.Nonempty := by
    obtain ⟨x, hx⟩ := hn
    obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.mp (hc hx)
    exact ⟨r x n, mem_iUnion₂.mpr ⟨n, hn, x, ⟨hx, hxn⟩, rfl⟩⟩
  obtain ⟨γ, hg, hm⟩ := Set.exists_max_image R id hr hr'
  have hlt : γ < ω * β := by
    obtain ⟨n, -, y, hy, rfl⟩ := mem_iUnion₂.mp hg
    exact hb n y hy.2
  obtain ⟨k, hk⟩ := he.bddAbove
  let v n := {z ∈ C ∩ t n | k < n}
  have hv : Ranked γ v := by
    refine ⟨r, fun i ↦ (hf i).subset (image_mono fun _ hz ↦ hz.1.2), ?_,
      fun z i j hi hj ↦ hd z i j hi.1.2 hj.1.2⟩
    intro j z hz
    obtain ⟨n, hn, hzn⟩ := mem_iUnion₂.mp (hc hz.1.1)
    exact (hd z n j hzn hz.1.2 ((hk hn).trans_lt hz.2)).trans_le
      (hm _ (mem_iUnion₂.mpr ⟨n, hn, z, ⟨hz.1.1, hzn⟩, rfl⟩))
  obtain ⟨b, hb', ρ, hρ, hg'⟩ := Ordinal.lt_mul_iff.mp hlt
  obtain ⟨m, rfl⟩ := Ordinal.lt_omega0.mp hρ
  rw [hg'] at hv
  obtain ⟨u, w, hu, hw, hv'⟩ := hv.split
  refine ⟨b, hb', u, hu, _, hi.sdiff (finite_Iic k),
    discard_uniform ((ranked_nat_iff m).mp hw) ?_⟩
  rw [← hv']
  intro J hj hJ
  refine (h J (hj.trans sdiff_subset) hJ).weaken fun A ha hh z hz ↦ ?_
  obtain ⟨n, hn, hzn⟩ := mem_iUnion₂.mp (hh hz)
  exact mem_iUnion₂.mpr ⟨n, hn, ⟨ha hz, hzn⟩, lt_of_not_ge (hj hn).2⟩

end TopologyByExample.Alpha.Overlap
