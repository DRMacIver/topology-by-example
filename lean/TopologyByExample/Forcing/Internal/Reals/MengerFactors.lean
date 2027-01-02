/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.BlockFamily
public import TopologyByExample.Forcing.Internal.Reals.MengerRows
import TopologyByExample.Forcing.CantorSpace.Basic
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Menger factors from long constant intervals

Adjoin all the eventually constant reals of one fixed final value. For each row `n`,
cover the finitely many reals that have that value from `n` onwards. The bound obtained
also covers every point with the same value on the interval between `n` and the bound.
The long blocks property leaves a Menger set of exceptions. We then include the
choices for the exceptions to get the required selection inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

namespace Mp

/-- The binary sequence is constantly `b` from some point on. -/
@[expose] def EventuallyBit (x b : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, m ⊆ i → apply x i = b

/-- Adjoin to `A` the eventually constant sequences with final value `b`. -/
@[expose] noncomputable def side (M : Set ZFSet.{u}) [TransitiveModel M]
    (A b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ x ∈ A ∨ EventuallyBit x b) (cantorRealsIn M)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A b x : ZFSet.{u}}

/-- A factor consists of the family and the sequences with the given final bit. -/
theorem mem_side : x ∈ side M A b ↔ x ∈ cantorRealsIn M ∧ (x ∈ A ∨ EventuallyBit x b) :=
  ZFSet.mem_sep

/-- Both factors are sets of reals in the model. -/
theorem BlockFamily.side_mem (h : BlockFamily M A) (hb : b ∈ zfNat 2) :
    side M A b ∈ powersetIn M (cantorRealsIn M) := by
  refine (mem_powersetIn cantorRealsIn_mem).mpr ⟨?_, ZFSet.sep_subset⟩
  unfold side EventuallyBit cantorRealsIn
  in_model [h.mem]

open Cylinders

private theorem extends_const {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs) (hb : b ∈ zfNat 2) :
    ∃ y ∈ side M A b, (∀ i ∈ dom s, apply y i = apply s i) ∧
      ∀ i ∈ ZFSet.omega, dom s ⊆ i → apply y i = b := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h2 : zfNat 2 ∈ M := trans hw (zfNat_mem_omega 2)
  have hbM := trans h2 hb
  have hsM : s ∈ M := trans rndBinSeqs_mem hs
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
  have hd := dom_eq_of_isFunc hsf
  obtain ⟨y, hy, hyf, hy'⟩ := exists_selector_of_definable hw h2
    (P := fun i v ↦ (i ∈ dom s → v = apply s i) ∧ (i ∉ dom s → v = b))
    (by zfdef) fun i _ ↦ by
      by_cases hi : i ∈ dom s
      · exact ⟨_, apply_mem_codomain hsf (hd ▸ hi), fun _ ↦ rfl, fun h ↦ (h hi).elim⟩
      · exact ⟨b, hb, fun h ↦ (hi h).elim, fun _ ↦ rfl⟩
  have htail (i) (hi : i ∈ ZFSet.omega) (hsi : dom s ⊆ i) : apply y i = b :=
    (hy' i hi).2 fun h ↦ ZFSet.mem_irrefl _ (hsi h)
  exact ⟨y, mem_side.mpr ⟨mem_cantorRealsIn.mpr ⟨hy, hyf⟩,
    .inr ⟨dom s, hd.symm ▸ hn, htail⟩⟩,
    fun i hi ↦ (hy' i (isOrdinal_omega.isTransitive _ hn (hd ▸ hi))).1 hi, htail⟩

private theorem row_bound {U n : ZFSet.{u}} (hb : b ∈ zfNat 2)
    (hc : Cylinders.Covers (side M A b) U) (hn : n ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, ∀ x ∈ side M A b, (∀ i ∈ k, n ⊆ i → apply x i = b) → Hits U x n k := by
  let S := {s : ZFSet.{u} | s ∈ rndBinSeqs ∧ dom s = n}
  have hS : S.Finite := by
    obtain ⟨m, hm⟩ := mem_omega_iff.mp hn
    exact (BinarySequence.finite_level m).subset fun s hs ↦
      ⟨hs.1, fun _ hi ↦ (hs.2.trans hm : dom s = zfNat m) ▸ hi⟩
  have hbound (s) (hs : s ∈ S) : ∃ l : ℕ, ∀ k ≥ l, ∀ x ∈ side M A b,
      restrict x n = s → (∀ i ∈ zfNat k, n ⊆ i → apply x i = b) → Hits U x n (zfNat k) := by
    obtain ⟨y, hy, hbeg, hend⟩ := extends_const (M := M) (A := A) hs.1 hb
    have hyf := (mem_cantorRealsIn.mp (mem_side.mp hy).1).2
    obtain ⟨t, ht, htu, hty⟩ := hc n hn y hy
    obtain ⟨l, hl⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs ht))
    refine ⟨l, fun k hk x hx he hxb ↦ ?_⟩
    have hxf := (mem_cantorRealsIn.mp (mem_side.mp hx).1).2
    have htk : dom t ⊆ zfNat k := hl.symm ▸ zfNat_subset_iff.mpr hk
    refine ⟨t, ht, htu, ?_, htk⟩
    intro z hz
    obtain ⟨i, hi, v, -, rfl⟩ := ZFSet.mem_prod.mp (hyf.1 (hty hz))
    have hxy : apply y i = apply x i := by
      rcases (isOrdinal_omega.mem hi).mem_or_subset (isOrdinal_omega.mem hn) with hin | hni
      · rw [hbeg i (hs.2.symm ▸ hin), ← he]
        exact apply_restrict (isFunction_of_isFunc hxf) ((dom_eq_of_isFunc hxf).symm ▸ hi) hin
      · exact (hend i hi (hs.2.symm ▸ hni)).trans
          (hxb i (htk (mem_dom.mpr ⟨v, hz⟩)) hni).symm
    exact (pair_mem_iff_apply_eq hxf hi).mpr (hxy.symm.trans
      (apply_eq_of_mem (isFunction_of_isFunc hyf) (hty hz)))
  choose! L hL using hbound
  obtain ⟨k, hk⟩ := (hS.image L).bddAbove
  refine ⟨_, zfNat_mem_omega k, fun x hx hxb ↦ ?_⟩
  have hxf := (mem_cantorRealsIn.mp (mem_side.mp hx).1).2
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hs : restrict x (zfNat n) ∈ S := ⟨restrict_mem_rndBinSeqs_of_cantor hxf n,
    dom_eq_of_isFunc (isFunc_restrict_of_subset hxf (isOrdinal_omega.isTransitive _ hn))⟩
  exact hL _ hs k (hk (Set.mem_image_of_mem L hs)) x hx rfl hxb

/-- Adjoining all the sequences eventually equal to a fixed bit gives a Menger space. -/
theorem BlockFamily.menger_side (h : BlockFamily M A) (hb : b ∈ zfNat 2) :
    Menger M (side M A b) := by
  intro U hu hc
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hs : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hU := ((mem_powersetIn (prod_mem hw hs)).mp hu).1
  have hbM := trans (trans hw (zfNat_mem_omega 2)) hb
  have hX := ((mem_powersetIn cantorRealsIn_mem).mp (h.side_mem hb)).1
  obtain ⟨f, hf, hff, hf'⟩ := exists_selector_of_definable hw hw
    (P := fun n k ↦ ∀ x ∈ side M A b, (∀ i ∈ k, n ⊆ i → apply x i = b) → Hits U x n k)
    (by unfold Hits; zfdef) fun _ hn ↦ row_bound hb hc hn
  have hfm := mem_omegaFunsIn.mpr ⟨hf, hff⟩
  obtain ⟨E, -, he, hm, hl⟩ := h.long f hfm
  refine select_of_menger_exceptions hu hc
    (fun _ hx ↦ mem_side.mpr ⟨h.binary (he hx), .inl (he hx)⟩) hm hfm fun x hx hn ↦ ?_
  rcases (mem_side.mp hx).2 with hxA | ⟨m, hm, hmb⟩
  · obtain ⟨n, hn, -, -, hxb⟩ := hl x hxA hn b hb _ ZFSet.omega_zero
    exact ⟨n, hn, hf' n hn x hx hxb⟩
  · exact ⟨m, hm, hf' m hm x hx fun i hi ↦
      hmb i (isOrdinal_omega.isTransitive _ (apply_mem_codomain hff hm) hi)⟩

end Mp

end TopologyByExample.Forcing.Internal
