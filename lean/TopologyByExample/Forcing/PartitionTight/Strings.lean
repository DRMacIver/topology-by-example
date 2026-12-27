/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.PartitionTight.Pieces
public import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Finite binary sequences in transitive models

We compare finite binary sequences and points of the Cantor space in a transitive model of set
theory with lists and functions, and show that the coding of the finite binary sequences by natural
numbers belongs to the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PartitionForcing CreatureQSet Encodable

variable {W : Set ZFSet.{u}} [TransitiveModel W]

/-- The bit `b` as a set. -/
def bit (b : Bool) : ZFSet.{u} := zfNat (encode b)

private theorem bit_injective : Function.Injective bit.{u} :=
  fun _ _ h ↦ encode_injective (zfNat_injective h)

theorem bit_mem (b : Bool) : bit.{u} b ∈ zfNat 2 :=
  zfNat_mem_iff.mpr (by cases b <;> decide)

theorem exists_bit {c : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) : ∃ b, c = bit b := by
  obtain ⟨c, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hc)
  have h := zfNat_mem_iff.mp hc
  match c, h with
  | 0, _ => exact ⟨false, rfl⟩
  | 1, _ => exact ⟨true, rfl⟩

/-- The list `s` as a set. -/
def toSet (s : Str) : ZFSet.{u} := ZFSet.sep (fun z ↦ ∃ (i : ℕ) (b : Bool), s[i]? = some b ∧
  z = ZFSet.pair (zfNat i) (bit b)) (ZFSet.prod ZFSet.omega (zfNat 2))

/-- The pairs in the set of a list. -/
theorem pair_mem_toSet {s : Str} {i : ℕ} {b : Bool} :
    ZFSet.pair (zfNat i) (bit b) ∈ toSet.{u} s ↔ s[i]? = some b := by
  rw [toSet, ZFSet.mem_sep, and_iff_right
    (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, bit_mem b⟩)]
  constructor
  · rintro ⟨i', b', h, he⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    rwa [zfNat_injective h₁, bit_injective h₂]
  · exact fun h ↦ ⟨i, b, h, rfl⟩

theorem exists_of_mem_toSet {s : Str} {z : ZFSet.{u}} (h : z ∈ toSet s) :
    ∃ (i : ℕ) (b : Bool), s[i]? = some b ∧ z = ZFSet.pair (zfNat i) (bit b) :=
  (ZFSet.mem_sep.mp h).2

theorem isFunc_toSet (s : Str) : ZFSet.IsFunc (zfNat.{u} s.length) (zfNat 2) (toSet s) := by
  refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨i, b, h, rfl⟩ := exists_of_mem_toSet hz
    exact ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_iff.mpr (List.getElem?_eq_some_iff.mp h).1, bit_mem b⟩
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hi)
    have hi := zfNat_mem_iff.mp hi
    refine ⟨bit s[i], pair_mem_toSet.mpr (List.getElem?_eq_getElem hi), fun c hc ↦ ?_⟩
    obtain ⟨b, rfl⟩ := exists_bit (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hc).1).2
    have h := pair_mem_toSet.mp hc
    rw [List.getElem?_eq_getElem hi] at h
    rw [Option.some.inj h]

/-- The set of a list is a finite binary sequence. -/
theorem toSet_mem (s : Str) : toSet.{u} s ∈ rndBinSeqs :=
  mem_finSeqs.mpr ⟨_, zfNat_mem_omega _, isFunc_toSet s⟩

/-- Inclusion of sequences. -/
theorem toSet_subset {s t : Str} : toSet.{u} s ⊆ toSet t ↔ s <+: t := by
  constructor
  · intro h
    rw [List.prefix_iff_getElem?]
    exact fun i hi ↦ pair_mem_toSet.mp (h (pair_mem_toSet.mpr (List.getElem?_eq_getElem hi)))
  · rintro ⟨r, rfl⟩ z hz
    obtain ⟨i, b, h, rfl⟩ := exists_of_mem_toSet hz
    refine pair_mem_toSet.mpr ?_
    rw [List.getElem?_append_left (List.getElem?_eq_some_iff.mp h).1, h]

/-- Different lists give different sets. -/
theorem toSet_injective : Function.Injective toSet.{u} := fun _ _ h ↦
  (toSet_subset.mp h.subset).eq_of_length
    (le_antisymm (toSet_subset.mp h.subset).length_le (toSet_subset.mp h.symm.subset).length_le)

/-- A binary sequence with natural numbers as arguments is determined by a function. -/
private theorem exists_bits {f a : ZFSet.{u}} (hf : ZFSet.IsFunc a (zfNat 2) f) :
    ∃ x : ℕ → Bool, ∀ i : ℕ, zfNat i ∈ a →
      ∀ b, ZFSet.pair (zfNat i) (bit b) ∈ f ↔ b = x i := by
  classical
  refine ⟨fun i ↦ decide (ZFSet.pair (zfNat i) (bit true) ∈ f), fun i hi b ↦ ?_⟩
  obtain ⟨c, hc, hu⟩ := hf.2 _ hi
  obtain ⟨c, rfl⟩ := exists_bit (ZFSet.pair_mem_prod.mp (hf.1 hc)).2
  have h (b) : ZFSet.pair (zfNat i) (bit b) ∈ f ↔ b = c :=
    ⟨fun h ↦ bit_injective (hu _ h), fun h ↦ h ▸ hc⟩
  simp only [h]
  cases b <;> cases c <;> simp

/-- All finite binary sequences are given by lists. -/
theorem exists_toSet {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs) : ∃ t : Str, toSet t = s := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨L, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨x, hx⟩ := exists_bits hf
  have hg {i : ℕ} (hi : i < L) : (seg x L)[i]? = some (x i) := by simp [seg, hi]
  refine ⟨seg x L, subset_antisymm (fun z hz ↦ ?_) fun z hz ↦ ?_⟩
  · obtain ⟨i, b, h, rfl⟩ := exists_of_mem_toSet hz
    have hi : i < L := by simpa using (List.getElem?_eq_some_iff.mp h).1
    rw [hg hi] at h
    exact (hx i (zfNat_mem_iff.mpr hi) b).mpr (Option.some.inj h).symm
  · obtain ⟨i, hi, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hm hi)
    obtain ⟨b, rfl⟩ := exists_bit hc
    rw [pair_mem_toSet, hg (zfNat_mem_iff.mp hi), (hx i hi b).mp hz]

/-- **Points of the Cantor space in the model.** They are given by functions whose set of ones is a
set of natural numbers in the model. -/
theorem exists_real {x : ZFSet.{u}} (hx : x ∈ cantorRealsIn W) : ∃ y : ℕ → Bool,
    {i | y i = true} ∈ reals W ∧ ∀ s : Str, toSet s ⊆ x ↔ s = seg y s.length := by
  obtain ⟨hxW, hxf⟩ := mem_cantorRealsIn.mp hx
  obtain ⟨y, hy⟩ := exists_bits hxf
  have hb : bit.{u} true ∈ W := trans omega_mem (zfNat_mem_omega _)
  refine ⟨y, mem_reals (P := fun i ↦ ZFSet.pair i (bit true) ∈ x) (by zfdef) fun i ↦
    (hy i (zfNat_mem_omega i) true).trans eq_comm, fun s ↦ ⟨fun h ↦ ?_, fun h z hz ↦ ?_⟩⟩
  · refine List.ext_getElem? fun i ↦ ?_
    by_cases hi : i < s.length
    · have h' := h (pair_mem_toSet.mpr (List.getElem?_eq_getElem hi))
      rw [List.getElem?_eq_getElem hi, (hy i (zfNat_mem_omega i) _).mp h']
      simp [seg, hi]
    · rw [List.getElem?_eq_none (by omega), List.getElem?_eq_none (by simpa using hi)]
  · obtain ⟨i, b, h', rfl⟩ := exists_of_mem_toSet hz
    have hi := (List.getElem?_eq_some_iff.mp h').1
    rw [h] at h'
    simp only [seg, List.getElem?_map, List.getElem?_range hi, Option.map_some] at h'
    exact (hy i (zfNat_mem_omega i) b).mpr (Option.some.inj h').symm

/-- **The coding of the finite binary sequences belongs to the model.** -/
theorem exists_coding : ∃ K ∈ W, ∀ (s : Str) (n : ℕ),
    ZFSet.pair (toSet s) (zfNat.{u} n) ∈ K ↔ encode s = n := by
  have hω := omega_mem (M := W)
  have hB := rndBinSeqs_mem (M := W)
  have h2 : zfNat.{u} 2 ∈ W := trans hω (zfNat_mem_omega 2)
  obtain ⟨γ, hγ, hg⟩ := exists_graph_of_primrec (V := W)
    (f := fun n i ↦ encode (((decode n : Option Str).getD [])[i]?))
    (Primrec.encode.comp (Primrec.list_getElem?.comp
      (Primrec.option_getD.comp (Primrec.decode.comp .fst) (.const [])) .snd))
  have hA := arithClosed_reals (V := W)
  obtain ⟨S, hS, hSc⟩ : ∃ S ∈ reals W, ∀ n, n ∈ S ↔ ∃ s : Str, encode s = n := by
    have : Ar (reals W) fun n : ℕ ↦ ∃ s : Str, encode s = n := by arith hA
    unfold Ar at this
    exact ⟨_, this, fun n ↦ by simp⟩
  have hS' : natSet.{u} S ∈ W := hS
  let K := ZFSet.pairSep (fun t n ↦ n ∈ natSet S ∧ ∀ i ∈ ZFSet.omega.{u}, ∀ c ∈ zfNat.{u} 2,
    (ZFSet.pair i c ∈ t ↔ ZFSet.pair (ZFSet.pair n i) (insert c c) ∈ γ)) rndBinSeqs ZFSet.omega
  refine ⟨K, pairSep_mem (by zfdef) hB hω, fun s n ↦ ?_⟩
  have key (s' : Str) (i : ℕ) (b : Bool) : ZFSet.pair (ZFSet.pair (zfNat (encode s')) (zfNat i))
      (insert (bit.{u} b) (bit b)) ∈ γ ↔ s'[i]? = some b := by
    refine (hg _ i (encode b + 1)).trans ?_
    rw [encodek, Option.getD_some, show encode b + 1 = encode (some b) from rfl, encode_inj,
      eq_comm]
  constructor
  · intro h
    obtain ⟨_, -, _, -, he, hn, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨s', rfl⟩ := (hSc n).mp (zfNat_mem_natSet.mp hn)
    refine congrArg encode (List.ext_getElem? fun i ↦ Option.ext fun b ↦ ?_)
    rw [← key s' i b, ← h _ (zfNat_mem_omega i) _ (bit_mem b), pair_mem_toSet]
  · rintro rfl
    refine ZFSet.mem_pairSep.mpr ⟨_, toSet_mem s, _, zfNat_mem_omega _, rfl,
      zfNat_mem_natSet.mpr ((hSc _).mpr ⟨s, rfl⟩), fun i hi c hc ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨b, rfl⟩ := exists_bit hc
    rw [key, pair_mem_toSet]

end TopologyByExample.Forcing.PartitionTight
