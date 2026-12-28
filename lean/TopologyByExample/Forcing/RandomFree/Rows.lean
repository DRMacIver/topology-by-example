/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Labels
import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Coding the good finite sets by a relation

Enumerate all good finite sets as rows of a relation. Give the first row
the empty set so that this request is never mistaken for an order. An
earlier model with the same countable ordinals can use this enumeration
without having to reconstruct it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T : ZFSet.{u}}

/-- The good finite sets in a transitive model form a set of the model. -/
theorem good_mem (ht : T ∈ V) :
    ZFSet.sep (Good V T) (finSubsetsIn V W) ∈ V := by
  have hw := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hf := finSubsetsIn_mem (prod_mem hw hω)
  let P (s : ZFSet.{u}) := ∀ β ∈ s, ∃ G ∈ finSubsetsIn V (ZFSet.prod W ZFSet.omega),
    ∀ x ∈ s, ∃ n ∈ ZFSet.omega, ZFSet.pair β (ZFSet.pair x n) ∉ T ∧
      ZFSet.pair x n ∈ G ∧ ∀ y ∈ s, ZFSet.pair y n ∈ G → x = y
  have hP : Definable1 V P := by
    unfold P
    zfdef
  suffices ZFSet.sep (Good V T) (finSubsetsIn V W) = ZFSet.sep P (finSubsetsIn V W) from
    this ▸ sep_mem_of_definable hP (finSubsetsIn_mem hw)
  ext s
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hs ↦ forall₂_congr fun β _ ↦ ?_
  rw [fits_iff hw hs]
  refine exists_congr fun G ↦ and_congr_right fun _ ↦ forall₂_congr fun x hx ↦ ?_
  simp only [ZFSet.notMem_empty, not_false_eq_true, true_implies, ZFSet.empty_subset, true_and]
  refine exists_congr fun n ↦ and_congr_right fun hn ↦ ?_
  have hz := ZFSet.pair_mem_prod.mpr ⟨subset_of_mem_finSubsetsIn hw hs hx, hn⟩
  rw [column, mem_sectionIn, and_iff_right hz, and_iff_right hn]

/-- A code covers the good finite sets, has only good rows, and fails reflexivity at zero. -/
theorem exists_rows (ht : T ∈ V) :
    ∃ S ∈ V, S ⊆ ZFSet.prod W W ∧ ZFSet.pair ∅ ∅ ∉ S ∧ Covers V T S ∧
      ∀ β ∈ W, ∀ s : ZFSet.{u}, s ⊆ W → (∀ x ∈ s, ZFSet.pair β x ∈ S) → Good V T s := by
  have hw := aleph1In_mem (M := V)
  have hg := good_mem ht
  have h0 : ∅ ∈ W := omega_subset_aleph1In ZFSet.omega_zero
  have he : ∅ ∈ ZFSet.sep (Good V T) (finSubsetsIn V W) :=
    ZFSet.mem_sep.mpr ⟨empty_mem_finSubsetsIn hw, by simp [Good]⟩
  obtain ⟨f, hf, hfun, hzero⟩ := exists_surjection_apply_empty hw h0 hg he
    (hasInjectionIn_trans hg (finSubsetsIn_mem hw) hw
      (hasInjectionIn_of_subset hg ZFSet.sep_subset)
      (hasInjectionIn_finSubsetsIn hw hw isCardinalIn_aleph1In omega_subset_aleph1In
        (hasInjectionIn_refl hw)))
  have hd : Definable2 V (fun β x ↦ x ∈ apply f β) :=
    DefinablePred.mem' (.var 1) (.apply (.const hf) (.var 0))
  refine ⟨_, pairSep_mem hd hw hw, ?_, ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨β, hb, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hb, hx⟩
  · intro hz
    exact ZFSet.notMem_empty _ (hzero ▸ (pair_mem_pairSep.mp hz).2.2)
  · intro s hs hg
    obtain ⟨β, hb, he⟩ := hfun.2 _ (ZFSet.mem_sep.mpr ⟨hs, hg⟩)
    refine ⟨β, hb, fun x hx ↦ pair_mem_pairSep.mpr
      ⟨hb, subset_of_mem_finSubsetsIn hw hs hx, ?_⟩⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hfun.1) he]
  · intro β hb s _ hs
    have h : Good V T (apply f β) := (ZFSet.mem_sep.mp (apply_mem_codomain hfun.1 hb)).2
    exact h.mono fun x hx ↦ (pair_mem_pairSep.mp (hs x hx)).2.2

end TopologyByExample.Forcing.RandomFree
