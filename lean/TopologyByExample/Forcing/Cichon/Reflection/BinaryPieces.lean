/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Budget
public import TopologyByExample.Forcing.Cichon.Reflection.Sequences
public import TopologyByExample.Forcing.Model.Elements

/-!
# A chart for small clopens of Cantor space

A binary word of length m is a subset of m. A clopen is given by a
length and a set of words of that length. The measure bound is imposed
on the latter set using a finite cardinal comparison.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet PartitionForcing Preparation

/-- The internal code z describes a clopen of measure at most two to the power minus n. -/
def smallClopen (N : Set ZFSet.{u}) (n z : ZFSet.{u}) : Prop :=
  ∃ m ∈ omega, ∃ W ∈ N, z = pair m W ∧ (∀ w ∈ W, w ⊆ m) ∧ budget N n m W

theorem smallClopen_syntax (n z : ℕ) :
    Expresses.{u} (fun N ρ => smallClopen N (ρ n) (ρ z)) :=
  ((Expresses.of_delta (PureDelta0.isPair 1 0 (z + 2))).and
    ((Expresses.forall_mem 0 (Expresses.of_delta (PureDelta0.subset 0 2))).and
      (budget_syntax (n + 2) 1 0))).exists_set.exists_nat

namespace Clopen

variable {m : ℕ}

/-- Code the ones of a word by a subset of its length. -/
def word (w : Fin m → Bool) : ZFSet.{u} :=
  finiteCodes (fun i : Fin m => zfNat i.val) (Finset.univ.filter fun i => w i)

theorem word_mem_iff (w : Fin m → Bool) (i : Fin m) :
    zfNat.{u} i.val ∈ word w ↔ w i := by
  have hinj : Function.Injective (fun i : Fin m => zfNat.{u} i.val) :=
    fun _ _ h => Fin.ext (zfNat_injective h)
  exact (mem_finiteCodes_iff hinj i).trans (by simp)

theorem word_injective : Function.Injective (word.{u} (m := m)) := by
  intro v w h
  funext i
  have he := word_mem_iff.{u} v i
  rw [h, word_mem_iff] at he
  exact Bool.eq_iff_iff.mpr he.symm

theorem word_subset (w : Fin m → Bool) : word.{u} w ⊆ zfNat m := by
  intro z hz
  obtain ⟨i, _, rfl⟩ := mem_finiteCodes.mp hz
  exact zfNat_mem_iff.mpr i.isLt

theorem word_onto {z : ZFSet.{u}} (h : z ⊆ zfNat m) :
    ∃ w : Fin m → Bool, word w = z := by
  classical
  let w : Fin m → Bool := fun i => decide (zfNat i.val ∈ z)
  have hw (i : Fin m) : zfNat i.val ∈ word.{u} w ↔ zfNat i.val ∈ z := by
    rw [word_mem_iff]
    simp [w]
  refine ⟨w, ZFSet.ext fun a => ⟨?_, ?_⟩⟩
  · intro ha
    obtain ⟨k, hk, rfl⟩ := mem_zfNat_nat_iff.mp (word_subset w ha)
    exact (hw ⟨k, hk⟩).mp ha
  · intro ha
    obtain ⟨k, hk, rfl⟩ := mem_zfNat_nat_iff.mp (h ha)
    exact (hw ⟨k, hk⟩).mpr ha

/-- The finite clopen chosen by the k-th entry at position n. -/
def value (n k : ℕ) : ZFSet.{u} :=
  let c := (piece n k).val
  pair (zfNat c.1) (finiteCodes word c.2)

theorem table_fixed : Fixed (Sequence.table value.{u}) :=
  Sequence.table_fixed fun _ _ => (Fixed.nat _).pair (finiteCodes_fixed
    (fun _ => finiteCodes_fixed (fun _ => Fixed.nat _) _) _)

variable {N : Set ZFSet.{u}} [TransitiveModel N]

theorem word_mem (w : Fin m → Bool) : word w ∈ N :=
  finiteCodes_mem (fun _ => TransitiveModel.zfNat_mem _) _

theorem value_mem (n k : ℕ) : value n k ∈ N :=
  TransitiveModel.pair_mem (TransitiveModel.zfNat_mem _) (finiteCodes_mem word_mem _)

theorem small (n k : ℕ) : smallClopen N (zfNat n) (value n k) := by
  let c := (piece n k).val
  have hm : finiteCodes word c.2 ∈ N := finiteCodes_mem word_mem _
  refine ⟨_, zfNat_mem_omega c.1, _, hm, rfl, ?_, (budget_iff hm n c.1).mpr ?_⟩
  · intro w hw
    obtain ⟨v, _, rfl⟩ := mem_finiteCodes.mp hw
    exact word_subset v
  · rw [size_finiteCodes word_injective]
    exact_mod_cast (piece n k).property

open TransitiveModel in
theorem onto (n : ℕ) (z : ZFSet.{u}) (_ : z ∈ N) (h : smallClopen N (zfNat n) z) :
    ∃ k, value n k = z := by
  obtain ⟨m, hm, W, hW, rfl, hs, hb⟩ := h
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hw : W ⊆ powersetIn N (zfNat m) :=
    fun _ hz => (mem_powersetIn (zfNat_mem _)).mpr ⟨trans hW hz, hs _ hz⟩
  have hf : size W ≠ ⊤ := ne_top_of_le_ne_top (by
    rw [size_powersetIn]
    exact_mod_cast ENat.natCast_ne_top (2 ^ m)) (size_mono hw)
  obtain ⟨s, rfl⟩ := finiteCodes_onto (word_injective (m := m)) hf fun a ha => word_onto (hs a ha)
  rw [budget_iff hW, size_finiteCodes word_injective] at hb
  obtain ⟨k, hk⟩ := piece_onto n ⟨⟨m, s⟩, by exact_mod_cast hb⟩
  refine ⟨k, ?_⟩
  unfold value
  rw [hk]

end Clopen

end TopologyByExample.Forcing.Reflection
