/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenPairs.Pairs
public import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
public import TopologyByExample.Forcing.CohenSymmetry.Names
import all TopologyByExample.Forcing.Cohen.Covering
import Mathlib.Data.Set.Finite.Lattice

/-!
# Extending a finite prescription at a Cohen coordinate

A single finite string can record all the bits assigned to one coordinate
by a given condition. Any extension of this string can be imposed on that
coordinate while keeping the rest of the condition unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPairs

open CohenSymmetry TransitiveModel

variable {κ p i s : ZFSet.{u}}

/-- A finite string records the assignments already made at one coordinate. -/
def Covers (p i s : ZFSet.{u}) : Prop :=
  ∀ n b, Bit p i n b → ZFSet.pair n b ∈ s

/-- Extract a sufficiently long string from a Cohen real. -/
theorem exists_covering_string (N : CTM.{u}) (hk : κ ∈ N.carrier) (hi : i ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset N.carrier κ hk) G) (hp : p ∈ G) :
    ∃ s ∈ rndBinSeqs, Covers p i s := by
  have hfin := IsFiniteIn.finite ((mem_cohenPoset_P hk).mp (hG.subset hp)).2.2.2
  have h : Set.Finite {n : ℕ | ZFSet.pair i (zfNat n) ∈ dom p} :=
    hfin.preimage (f := fun n ↦ ZFSet.pair i (zfNat n))
      (fun _ _ _ _ he ↦ zfNat_injective (ZFSet.pair_inj.mp he).2)
  obtain ⟨k, hb⟩ := h.bddAbove
  obtain ⟨hx, hr⟩ := cohenReal_mem_cantorRealsIn N hk hi hG
  refine ⟨_, restrict_mem_rndBinSeqs_of_cantor (mem_cantorRealsIn.mp hx).2 (k + 1), ?_⟩
  intro n b hnb
  obtain ⟨⟨-, hn⟩, hv⟩ := bit_bounds hk (hG.subset hp) hnb
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hm : m ≤ k := hb (show ZFSet.pair i (zfNat m) ∈ dom p from mem_dom.mpr ⟨b, hnb⟩)
  exact pair_mem_restrict.mpr ⟨hr p hp _ hn b hv hnb, zfNat_mem_iff.mpr (Nat.lt_succ_of_le hm)⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M] (hk : κ ∈ M)

private theorem string_condition (hi : i ∈ κ) (hs : s ∈ rndBinSeqs) :
    ∃ q ∈ (cohenPoset M κ hk).P, Writes ZFSet.omega q i s ∧
      ∀ j n b, Bit q j n b → j = i ∧ ZFSet.pair n b ∈ s := by
  let q := ZFSet.sep (fun z ↦ ∃ m ∈ dom s, ∃ b ∈ zfNat 2,
    z = ZFSet.pair (ZFSet.pair i m) b ∧ ZFSet.pair m b ∈ s)
    (ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat 2))
  obtain ⟨hq, hd⟩ := cohenPoset_lift_fin hk hi hs
  obtain ⟨k, -, hf⟩ := mem_finSeqs.mp hs
  have hb (j n b) (h : Bit q j n b) : j = i ∧ ZFSet.pair n b ∈ s := by
    obtain ⟨-, m, -, c, -, he, hmc⟩ := ZFSet.mem_sep.mp h
    obtain ⟨hu, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu
    exact ⟨rfl, hmc⟩
  refine ⟨q, (mem_cohenPoset_P hk).mpr ⟨hq, ZFSet.sep_subset, ⟨?_, ?_⟩, hd⟩, ?_, hb⟩
  · intro z hz
    obtain ⟨-, n, -, b, -, he, -⟩ := ZFSet.mem_sep.mp hz
    exact ⟨_, _, he⟩
  · intro x b c h₁ h₂
    obtain ⟨-, m, -, d, -, he, -⟩ := ZFSet.mem_sep.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (isFunction_of_isFunc hf).2 _ _ _ (hb _ _ _ h₁).2 (hb _ _ _ h₂).2
  intro n hn b _ h
  have h2 := (ZFSet.pair_mem_prod.mp (hf.1 h)).2
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩, h2⟩,
    n, mem_dom.mpr ⟨b, h⟩, b, h2, rfl, h⟩

/-- Extend a condition at one coordinate to realise any string covering
its previous assignments. No other coordinate changes. -/
theorem extend_with_string (hp : p ∈ (cohenPoset M κ hk).P) (hi : i ∈ κ)
    (hs : s ∈ rndBinSeqs) (hc : Covers p i s) :
    ∃ q ∈ (cohenPoset M κ hk).P, p ⊆ q ∧ Writes ZFSet.omega q i s ∧
      ∀ j, j ≠ i → ∀ n b, Bit q j n b → Bit p j n b := by
  obtain ⟨r, hr, hw, hb⟩ := string_condition hk hi hs
  obtain ⟨k, -, hf⟩ := mem_finSeqs.mp hs
  have h : (cohenPoset M κ hk).Compat p r := by
    refine compatible_of_bits hk hp hr fun j n b c h₁ h₂ ↦ ?_
    obtain ⟨rfl, hnc⟩ := hb j n c h₂
    exact (isFunction_of_isFunc hf).2 n b c (hc n b h₁) hnc
  exact ⟨_, compatible_union hk h, fun _ hz ↦ ZFSet.mem_union.mpr (Or.inl hz),
    fun n hn b h' hz ↦ ZFSet.mem_union.mpr (Or.inr (hw n hn b h' hz)),
    fun j hji n b hz ↦ (ZFSet.mem_union.mp hz).resolve_right fun h' ↦ hji (hb j n b h').1⟩

end TopologyByExample.Forcing.CohenPairs
