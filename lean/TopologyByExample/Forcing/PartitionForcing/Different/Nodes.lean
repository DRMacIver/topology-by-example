/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Nodes
public import TopologyByExample.Forcing.PartitionForcing.Width
import Mathlib.Data.Set.Finite.Lattice

/-!
# Bounded finite sequences

The nodes are the finite sequences `s` of natural numbers with `s(n) ≤ n` for all `n`. We record
the elementary facts on lengths, initial segments and immediate successors.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel

variable {s t v w x T : ZFSet.{u}} {m n : ℕ}

/-- The finite sequences of natural numbers. -/
abbrev Seqs : ZFSet.{u} := finSeqs ZFSet.omega.{u}

/-- The length of a finite sequence. -/
noncomputable def lh (s : ZFSet.{u}) : ℕ :=
  open Classical in if h : ∃ n : ℕ, dom s = zfNat n then h.choose else 0

/-- The domain of a finite sequence is its length. -/
theorem dom_eq (hs : s ∈ Seqs.{u}) : dom s = zfNat (lh s) := by
  have h : ∃ n : ℕ, dom s = zfNat n := mem_omega_iff.mp (finSeqs_dom_mem_omega hs)
  rw [lh, dite_eq_left h]
  exact h.choose_spec

/-- The length is determined by the domain. -/
theorem lh_eq (hs : s ∈ Seqs.{u}) (h : dom s = zfNat n) : lh s = n :=
  zfNat_injective ((dom_eq hs).symm.trans h)

/-- Comparison of a number with a length. -/
theorem le_lh (hs : s ∈ Seqs.{u}) : zfNat n ⊆ dom s ↔ n ≤ lh s := by
  rw [dom_eq hs, zfNat_subset_iff]

/-- Longer sequences have larger length. -/
theorem lh_mono (hs : s ∈ Seqs.{u}) (ht : t ∈ Seqs.{u}) (h : s ⊆ t) : lh s ≤ lh t := by
  have := finSeqs_subset_dom_of_subset h
  rwa [dom_eq hs, dom_eq ht, zfNat_subset_iff] at this

/-- An initial segment of the same length is the whole sequence. -/
theorem eq_of_lh (hs : s ∈ Seqs.{u}) (ht : t ∈ Seqs.{u}) (h : s ⊆ t) (hl : lh t ≤ lh s) :
    s = t :=
  finSeqs_eq_of_subset_dom_eq hs ht h
    (by rw [dom_eq hs, dom_eq ht, le_antisymm (lh_mono hs ht h) hl])

/-- Of two initial segments the shorter one is contained in the longer one. -/
theorem sub_of_lh (hs : s ∈ Seqs.{u}) (ht : t ∈ Seqs.{u}) (hx : x ∈ Seqs.{u}) (h : s ⊆ x)
    (h' : t ⊆ x) (hl : lh s ≤ lh t) : s ⊆ t := by
  rcases finSeqs_prefix_linear hs ht hx h h' with h | h
  · exact h
  · exact (eq_of_lh ht hs h hl) ▸ fun _ h ↦ h

/-- Of two comparable sequences the shorter one is contained in the longer one. -/
theorem sub_of_comparable (hs : s ∈ Seqs.{u}) (ht : t ∈ Seqs.{u}) (h : s ⊆ t ∨ t ⊆ s)
    (hl : lh s ≤ lh t) : s ⊆ t :=
  h.elim id fun h ↦ (eq_of_lh ht hs h hl) ▸ fun _ h ↦ h

/-- A sequence has initial segments of all smaller lengths. -/
theorem exists_cut (hs : s ∈ Seqs.{u}) (h : n ≤ lh s) : ∃ t ∈ Seqs.{u}, t ⊆ s ∧ lh t = n := by
  have hn := (le_lh hs).mpr h
  have ht := restrict_mem_finSeqs hs hn (zfNat_mem_omega n)
  exact ⟨_, ht, fun _ h ↦ (mem_restrict.mp h).1, lh_eq ht (dom_restrict_of_subset hn)⟩

/-- Between two sequences there is an immediate successor of the smaller one. -/
theorem exists_between (hs : s ∈ Seqs.{u}) (ht : t ∈ Seqs.{u}) (h : s ⊆ t) (hl : lh s < lh t) :
    ∃ v ∈ Seqs.{u}, s ⊆ v ∧ v ⊆ t ∧ lh v = lh s + 1 := by
  obtain ⟨v, hv, hvt, hl'⟩ := exists_cut ht hl
  exact ⟨v, hv, sub_of_lh hs hv ht h hvt (by omega), hvt, hl'⟩

/-- The sequences whose value at `n` is at most `n`. -/
noncomputable def full : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair n v ∈ s → v ⊆ n)
    Seqs.{u}

/-- The set of nodes belongs to every model. -/
theorem full_mem {V : Set ZFSet.{u}} [TransitiveModel V] : full.{u} ∈ V :=
  sep_mem_of_definable (by zfdef) (finSeqs_mem_of_mem omega_mem)

/-- Nodes are finite sequences. -/
theorem full_sub (h : s ∈ full.{u}) : s ∈ Seqs.{u} := (ZFSet.mem_sep.mp h).1

/-- Initial segments of nodes are nodes. -/
theorem full_down (ht : t ∈ full.{u}) (hs : s ∈ Seqs.{u}) (h : s ⊆ t) : s ∈ full.{u} :=
  ZFSet.mem_sep.mpr ⟨hs, fun n hn v hv hp ↦ (ZFSet.mem_sep.mp ht).2 n hn v hv (h hp)⟩

/-- The immediate successors of `s` in `T`. -/
noncomputable def succs (T s : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ s ⊆ t ∧ dom t = insert (dom s) (dom s)) T

/-- Immediate successors are longer by one. -/
theorem mem_succs (hT : T ⊆ full.{u}) (hs : s ∈ Seqs.{u}) :
    t ∈ succs T s ↔ t ∈ T ∧ s ⊆ t ∧ lh t = lh s + 1 := by
  rw [succs, ZFSet.mem_sep]
  refine and_congr_right fun ht ↦ and_congr_right fun _ ↦ ?_
  have ht' := full_sub (hT ht)
  rw [dom_eq hs]
  exact ⟨fun h ↦ lh_eq ht' h, fun h ↦ by rw [dom_eq ht', h]; rfl⟩

/-- The extension of a node by a number. -/
theorem snoc_full (hs : s ∈ full.{u}) (h : n ≤ lh s) :
    snoc s (zfNat n) ∈ succs full.{u} s := by
  have hs' := full_sub hs
  refine ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨snoc_mem_finSeqs hs' (zfNat_mem_omega n),
    fun a ha v hv hp ↦ ?_⟩, subset_snoc _ _, dom_snoc hs' (zfNat_mem_omega n)⟩
  rcases mem_snoc.mp hp with he | hp
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (le_lh hs').mpr h
  · exact (ZFSet.mem_sep.mp hs).2 a ha v hv hp

/-- An immediate successor extends the node by a number which is at most the length. -/
theorem exists_snoc (hs : s ∈ full.{u}) (h : t ∈ succs full.{u} s) :
    ∃ n ≤ lh s, t = snoc s (zfNat n) := by
  obtain ⟨ht, hst, hl⟩ := (mem_succs (fun _ h ↦ h) (full_sub hs)).mp h
  have hs' := full_sub hs
  have ht' := full_sub ht
  obtain ⟨hd, h⟩ := exists_snoc_subset_of_ssubset hs' ht' hst (by rintro rfl; omega)
  have hv := finSeqs_apply_mem_omega ht' hd
  obtain ⟨n, hn⟩ := mem_omega_iff.mp hv
  rw [hn] at h
  have hsn := snoc_mem_finSeqs hs' (zfNat_mem_omega.{u} n)
  have he := eq_of_lh hsn ht' h (by
    rw [lh_eq (n := lh s + 1) hsn (by rw [dom_snoc hs' (zfNat_mem_omega n), dom_eq hs']; rfl), hl])
  refine ⟨n, ?_, he.symm⟩
  have := (ZFSet.mem_sep.mp ht).2 _ (finSeqs_dom_mem_omega hs') _ (zfNat_mem_omega n)
    (h (mem_snoc.mpr (.inl rfl)))
  exact (le_lh hs').mp this

/-- A node has only finitely many immediate successors. -/
theorem finite_succs (hT : T ⊆ full.{u}) (hs : s ∈ full.{u}) : {t | t ∈ succs T s}.Finite := by
  refine ((Finset.range (lh s + 1)).finite_toSet.image
    fun n ↦ snoc s (zfNat.{u} n)).subset fun t ht ↦ ?_
  obtain ⟨ht, h⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨n, hn, rfl⟩ := exists_snoc hs (ZFSet.mem_sep.mpr ⟨hT ht, h⟩)
  exact ⟨n, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), rfl⟩

/-- There are only finitely many nodes of each length. -/
theorem finite_level (n : ℕ) : {s | s ∈ full.{u} ∧ lh s = n}.Finite := by
  induction n with
  | zero =>
    refine (Set.finite_singleton (∅ : ZFSet.{u})).subset fun s ⟨hs, h⟩ ↦ ?_
    have he : (∅ : ZFSet.{u}) ∈ Seqs.{u} := empty_mem_finSeqs_omega
    exact (eq_of_lh he (full_sub hs) (ZFSet.empty_subset _) (h ▸ Nat.zero_le _)).symm
  | succ n ih =>
    refine (ih.biUnion fun s hs ↦ finite_succs (fun _ h ↦ h) hs.1).subset fun t ⟨ht, hl⟩ ↦ ?_
    obtain ⟨s, hs, hst, h⟩ := exists_cut (n := n) (full_sub ht) (by omega)
    exact Set.mem_biUnion (x := s) ⟨full_down ht hs hst, h⟩
      ((mem_succs (fun _ h ↦ h) hs).mpr ⟨ht, hst, by omega⟩)

/-- A node of length `n` has more than `n` immediate successors among all nodes. -/
theorem le_succs_full (hs : s ∈ full.{u}) : ((lh s + 1 : ℕ) : ℕ∞) ≤ size (succs full.{u} s) := by
  have h : (Finset.range (lh s + 1) : Set ℕ).encard ≤ size (succs full.{u} s) :=
    Set.encard_le_encard_of_injOn (f := fun n ↦ snoc s (zfNat.{u} n))
      (fun n hn ↦ snoc_full hs (Nat.lt_succ_iff.mp (Finset.mem_range.mp hn)))
      fun a _ b _ h ↦ zfNat_injective (snoc_inj (full_sub hs) (zfNat_mem_omega a)
        (zfNat_mem_omega b) h)
  rwa [Set.encard_coe_eq_coe_finsetCard, Finset.card_range] at h

end TopologyByExample.Forcing.PartitionForcing.Different
