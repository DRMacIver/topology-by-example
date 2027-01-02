/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomValues
public import TopologyByExample.Forcing.OldReals.Reading
import TopologyByExample.Forcing.Cardinals.CountableFunctions
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PartitionTight.Strings

/-!
# Level codes on lists of binary digits

An internal level code can be read as a relation on natural numbers and
finite lists. Its arithmetic code belongs to the model, since both the
pairing function and the coding of finite binary sequences do.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OldReals

open PartitionTight TransitiveModel RandomColumns Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c : ZFSet.{u}}

/-- On prefixes the list representation agrees with the word used by the
continuous reading theorem. -/
private theorem toSet_seg (y : Stream) (n : ℕ) : toSet.{u} (seg y n) = word y n := by
  refine eq_of_subset_of_dom_eq (isFunc_toSet _) (word_isFunc _ _) ?_ ?_
  · intro p hp
    obtain ⟨i, b, hi, rfl⟩ := exists_of_mem_toSet hp
    have hlt : i < n := by
      simpa only [length_seg] using (List.getElem?_eq_some_iff.mp hi).1
    simp only [seg, List.getElem?_map, List.getElem?_range hlt, Option.map_some] at hi
    obtain rfl := Option.some.inj hi
    refine pair_mem_word.mpr ⟨i, hlt, rfl, ?_⟩
    cases y i <;> rfl
  · rw [dom_eq_of_isFunc (isFunc_toSet _), length_seg, dom_word]

/-- Code the pairs of numbers and lists by ordinary natural numbers inside
the model. -/
private theorem ar_level (hc : c ∈ V) : Ar (reals V) fun p : ℕ × Str ↦
    ZFSet.pair (zfNat p.1) (toSet p.2) ∈ c := by
  obtain ⟨K, hK, hcode⟩ := exists_coding (W := V)
  obtain ⟨π, hπ, hpair⟩ := CreatureQSet.exists_pairing (V := V)
  have hω := omega_mem (M := V)
  have hB := rndBinSeqs_mem (M := V)
  let P (n : ZFSet.{u}) := ∃ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∃ t ∈ rndBinSeqs,
    ZFSet.pair (ZFSet.pair i k) n ∈ π ∧ ZFSet.pair t k ∈ K ∧ ZFSet.pair i t ∈ c
  have hm : {n | P (zfNat n)} ∈ reals V :=
    mem_reals (P := P) (by unfold P; zfdef) fun _ ↦ Iff.rfl
  have ha := (RandomGuess.ar_mem hm).comp arithClosed_reals
    (f := fun p : ℕ × Str ↦ Nat.pair p.1 (encode p.2))
    (Primrec₂.natPair.comp .fst (Primrec.encode.comp .snd))
  refine ha.of_iff fun ⟨i, s⟩ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨i', hi, k, hk, t, ht, hp, htk, h⟩
    obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨t, rfl⟩ := exists_toSet ht
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp ((hpair i' k _).mp hp)
    obtain rfl := encode_injective ((hcode t _).mp htk)
    exact h
  · exact ⟨_, zfNat_mem_omega i, _, zfNat_mem_omega (encode s), _, toSet_mem s,
      (hpair _ _ _).mpr rfl, (hcode _ _).mpr rfl, h⟩

/-- Translate a ground-model level code to an arithmetic scheme for reading
a real from prefixes. -/
theorem read_level_code (hc : c ∈ V) (hl : IsLevelCode c) (y : Stream) :
    ∃ H : ℕ → Set Str, (Ar (reals V) fun p : ℕ × Str ↦ p.2 ∈ H p.1) ∧
      (∀ i, ∃ l, ∀ s ∈ H i, s.length = l) ∧
      ∀ i, i ∈ value c y ↔ ∃ l, seg y l ∈ H i := by
  refine ⟨fun i ↦ {s | ZFSet.pair (zfNat i) (toSet s) ∈ c}, ar_level hc, fun i ↦ ?_, fun i ↦ ?_⟩
  · obtain ⟨d, hd, h⟩ := hl.2 _ (zfNat_mem_omega i)
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hd
    refine ⟨l, fun s hs ↦ zfNat_injective ?_⟩
    exact (dom_eq_of_isFunc (isFunc_toSet s)).symm.trans (h _ (toSet_mem s) hs)
  · exact exists_congr fun l ↦ by rw [Set.mem_ofPred_eq, toSet_seg]

/-- The bits on a support give a real in any model containing the support
and the graph of the point. -/
theorem along_mem_reals {κ d : ZFSet.{u}} {x : ZFSet.{u} → Bool} (hd : d ∈ V)
    (hi : IsInjection ZFSet.omega κ d) (hx : graph x κ ∈ V) :
    {n | along x d n = true} ∈ reals V := by
  have h1 : RandomColumns.bit.{u} true ∈ V := trans omega_mem (zfNat_mem_omega 1)
  refine mem_reals (P := fun i ↦ ZFSet.pair (apply d i) (RandomColumns.bit true) ∈ graph x κ)
    (by zfdef) fun n ↦ ?_
  rw [pair_mem_graph, and_iff_right (apply_mem_codomain hi.1 (zfNat_mem_omega n)),
    RandomColumns.bit_injective.eq_iff]
  exact eq_comm

end TopologyByExample.Forcing.OldReals
