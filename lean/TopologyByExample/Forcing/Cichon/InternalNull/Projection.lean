/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.Cichon.Families.RealRead
public import TopologyByExample.Forcing.Cichon.Localization.Relations
public import TopologyByExample.Forcing.Definability.Choice

/-!
# Projecting Baire functions onto Cantor space inside a model

Replace every nonzero value by one. The graph of this map belongs to
the model, and every binary sequence is fixed by it. Its fibres are
precisely what is needed to read the null codes on actual Cantor points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter

open ZFSet TransitiveModel Preparation.Random Cichon

/-- The actual sequence of bits of an internal binary function. -/
def sequence (a : ZFSet.{u}) : Bits := by
  classical
  exact fun n => decide (pair (zfNat n) (zfNat 0) ∉ a)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {a b f g p : ZFSet.{u}}

theorem sequence_bit (n : ℕ) : sequence a n = true ↔ pair (zfNat n) (zfNat 0) ∉ a := by
  simp [sequence]

theorem ReadsReal.bits_eq {x : ℕ → ℕ} (h : ReadsReal f x) : bits x = sequence f := by
  funext n
  rw [Bool.eq_iff_iff, sequence_bit, bits, decide_eq_true_eq, h]

theorem cantor_to_baire (ha : a ∈ cantorRealsIn N) : a ∈ omegaFunsIn N := by
  obtain ⟨ha, hf, hg⟩ := mem_cantorRealsIn.mp ha
  refine mem_omegaFunsIn.mpr ⟨ha, ?_, hg⟩
  intro z hz
  obtain ⟨x, hx, y, hy, rfl⟩ := mem_prod.mp (hf hz)
  exact pair_mem_prod.mpr ⟨hx, isOrdinal_omega.isTransitive.mem_trans hy (zfNat_mem_omega _)⟩

/-- Matching zero sets specifies the projection to a binary function. -/
def SameZeros (a b : ZFSet.{u}) : Prop :=
  ∀ i ∈ omega, pair i (zfNat 0) ∈ a ↔ pair i (zfNat 0) ∈ b

theorem SameZeros.symm (h : SameZeros f g) : SameZeros g f := fun i hi => (h i hi).symm

theorem SameZeros.eq (h : SameZeros f g) : sequence f = sequence g := by
  funext n
  rw [Bool.eq_iff_iff, sequence_bit, sequence_bit, h _ (zfNat_mem_omega _)]

private theorem binary_subset (ha : a ∈ cantorRealsIn N) (hb : b ∈ cantorRealsIn N)
    (h : SameZeros a b) : a ⊆ b := by
  have fa := (mem_cantorRealsIn.mp ha).2
  have fb := (mem_cantorRealsIn.mp hb).2
  intro z hz
  obtain ⟨i, hi, j, hj, rfl⟩ := mem_prod.mp (fa.1 hz)
  rcases mem_zfNat_two.mp hj with rfl | rfl
  · exact (h i hi).mp hz
  obtain ⟨j, hbj, -⟩ := fb.2 i hi
  rcases mem_zfNat_two.mp (pair_mem_prod.mp (fb.1 hbj)).2 with rfl | rfl
  · exact (Nat.zero_ne_one (zfNat_injective
      ((fa.2 i hi).unique ((h i hi).mpr hbj) hz))).elim
  · exact hbj

theorem SameZeros.of_cantor (h : SameZeros a b) (ha : a ∈ cantorRealsIn N)
    (hb : b ∈ cantorRealsIn N) : a = b :=
  ZFSet.ext fun _ => ⟨fun he => binary_subset ha hb h he, fun he => binary_subset hb ha h.symm he⟩

private theorem exists_binary (hf : f ∈ omegaFunsIn N) :
    ∃ a ∈ cantorRealsIn N, SameZeros f a := by
  have hw := omega_mem (M := N)
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have h0 := ht hw (zfNat_mem_omega 0)
  have hfN := (mem_omegaFunsIn.mp hf).1
  let R (i j : ZFSet.{u}) := pair i (zfNat 0) ∈ f ↔ j = zfNat 0
  have hr : Definable2 N R :=
    (((Delta0Pred.pair_mem_const ht hn hfN 1 0).iff (Delta0Pred.eq hn 2 0)).spec h0).toDefinable
  let g := pairSep R omega (zfNat 2)
  have hg : g ∈ N := pairSep_mem hr hw (ht hw (zfNat_mem_omega 2))
  have he (i j : ZFSet.{u}) : pair i j ∈ g ↔ i ∈ omega ∧ j ∈ zfNat 2 ∧ R i j := by
    unfold g
    rw [mem_pairSep]
    refine ⟨?_, fun h => ⟨_, h.1, _, h.2.1, rfl, h.2.2⟩⟩
    rintro ⟨a, ha, b, hb, he, hr⟩
    obtain ⟨rfl, rfl⟩ := pair_inj.mp he
    exact ⟨ha, hb, hr⟩
  have hz : zfNat.{u} 1 ≠ zfNat 0 := fun h => Nat.one_ne_zero (zfNat_injective h)
  refine ⟨g, mem_cantorRealsIn.mpr ⟨hg, ?_, ?_⟩, fun i hi => ?_⟩
  · intro z hz
    obtain ⟨i, hi, j, hj, rfl, -⟩ := mem_pairSep.mp hz
    exact pair_mem_prod.mpr ⟨hi, hj⟩
  · intro i hi
    by_cases h : pair i (zfNat 0) ∈ f
    · exact ⟨_, (he i _).mpr ⟨hi, mem_zfNat_two.mpr (.inl rfl), iff_of_true h rfl⟩,
        fun j hj => ((he i j).mp hj).2.2.mp h⟩
    refine ⟨_, (he i _).mpr ⟨hi, mem_zfNat_two.mpr (.inr rfl), iff_of_false h hz⟩, ?_⟩
    intro j hj
    obtain ⟨_, hj, hR⟩ := (he i j).mp hj
    exact (mem_zfNat_two.mp hj).resolve_left (mt hR.mpr h)
  · exact ⟨fun h => (he i _).mpr ⟨hi, mem_zfNat_two.mpr (.inl rfl), iff_of_true h rfl⟩,
      fun h => ((he i _).mp h).2.2.mpr rfl⟩

/-- An internal surjection preserving zero sets. -/
structure CantorMap (N : Set ZFSet.{u}) [TransitiveModel N] (p : ZFSet.{u}) : Prop where
  /-- The graph lies in the model. -/
  mem : p ∈ N
  /-- Every Cantor point is in its range. -/
  surj : IsSurjection (omegaFunsIn N) (cantorRealsIn N) p
  /-- Zero coordinates are exactly preserved. -/
  zeros : ∀ f ∈ omegaFunsIn N, SameZeros f (apply p f)

theorem exists_cantorMap : ∃ p, CantorMap N p := by
  have ht := TransitiveModel.trans (M := N)
  have hw := omega_mem (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hd : Definable2 N SameZeros :=
    ((Delta0Pred.ball_const ht hw ((Delta0Pred.pair_mem ht hn 0 1 2).iff
      (Delta0Pred.pair_mem ht hn 0 1 3))).spec (ht hw (zfNat_mem_omega 0))).toDefinable
  obtain ⟨p, hp, hf, hz⟩ :=
    exists_selector_of_definable omegaFunsIn_mem cantorRealsIn_mem hd (fun _ => exists_binary)
  refine ⟨p, hp, ⟨hf, ?_⟩, hz⟩
  intro a ha
  have hb := cantor_to_baire ha
  have he := (hz a hb).of_cantor ha (apply_mem_codomain hf hb)
  have h := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hb)
  rw [← he] at h
  exact ⟨a, hb, h⟩

end TopologyByExample.Forcing.Reflection
