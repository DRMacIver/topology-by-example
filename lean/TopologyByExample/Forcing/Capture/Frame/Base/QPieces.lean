/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Recursion
public import TopologyByExample.Forcing.Capture.Frame.Base.Thick
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Coding the large pieces in the model

The level and the finite set of labels are both countable data.
For each fixed finite set of indices the requirements on the labels
can therefore be read by a test. Quantifying over all finite sets of
indices still gives a definition in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

open Trace CreatureQSet CreatureQSet.Params PartitionForcing
open Filter (atTop)

namespace Coding

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S Y a q j l d O : ZFSet.{u}} {D : Params M}
  {R : ZFSet.{u} → Prop}

/-- Internal finite subsets are exactly the finite subsets. -/
theorem fin_iff (ha : a ∈ V) : O ∈ finSubsetsIn V a ↔ Small a O :=
  (mem_finSubsetsIn_iff ha).trans and_comm

/-- The finite subsets of a countable set are countable. -/
theorem fin_countable (ha : a ∈ V) (hc : IsCountableIn V a) :
    IsCountableIn V (finSubsetsIn V a) :=
  hasInjectionIn_finSubsetsIn ha omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h ↦ h) hc

/-- The set of all possible pairs of levels and finite label sets. -/
def pool (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega (finSubsetsIn V ZFSet.omega)

/-- The pool belongs to the model. -/
theorem pool_mem : pool V ∈ V := prod_mem omega_mem (finSubsetsIn_mem omega_mem)

/-- The pool is countable. -/
theorem pool_countable : IsCountableIn V (pool V) :=
  isCountableIn_prod omega_mem (finSubsetsIn_mem omega_mem)
    isCountableIn_omega (fin_countable omega_mem isCountableIn_omega)

/-- Finite sets of numbers are configurations. -/
theorem fin_sub (V : Set ZFSet.{u}) [TransitiveModel V] (h : Domain S) :
    finSubsetsIn V ZFSet.omega ⊆ S := by
  intro t ht
  obtain ⟨hf, hs⟩ := (fin_iff omega_mem).mp ht
  exact h.finite hf fun _ he ↦ h.nat (hs he)

/-- The pool consists of configurations. -/
theorem pool_sub (V : Set ZFSet.{u}) [TransitiveModel V] (h : Domain S) : pool V ⊆ S := by
  intro w hw
  obtain ⟨j, hj, O, ho, rfl⟩ := ZFSet.mem_prod.mp hw
  exact h.pair (h.nat hj) (fin_sub V h ho)

/-- The coded label set is big and all its labels meet the prescribed bits. -/
def Piece (D : Params M) (Y a q j O : ZFSet.{u}) : Prop :=
  q ⊆ j ∧ ZFSet.pair j (ZFSet.pair q O) ∈ D.β ∧
    ∀ d ∈ O, ∀ α ∈ a, (ZFSet.pair (ZFSet.pair α j) d ∈ D.E ↔ α ∈ Y)

/-- Reading a piece at a natural level and norm. -/
theorem piece_iff {n k : ℕ} :
    Piece D Y a (zfNat n) (zfNat k) O ↔
      n ≤ k ∧ O ⊆ zfNat (D.N k) ∧ D.BigAt k n (nums O) ∧
        ∀ d ∈ nums O, ∀ α ∈ a, D.Right Y α k d := by
  rw [Piece, zfNat_subset_iff, D.mem_β]
  refine ⟨fun ⟨hn, ⟨ho, hg⟩, hr⟩ ↦ ⟨hn, ho, hg, fun _ hd ↦ hr _ hd⟩, ?_⟩
  rintro ⟨hn, ho, hg, hr⟩
  refine ⟨hn, ⟨ho, hg⟩, fun d hd ↦ ?_⟩
  obtain ⟨d, -, rfl⟩ := mem_zfNat_nat_iff.mp (ho hd)
  exact hr d hd

/-- A big set of labels has an internal code. -/
theorem encode (V : Set ZFSet.{u}) [TransitiveModel V] {k n : ℕ} {A : Set ℕ}
    (hg : D.BigAt k n A) :
    ∃ O ∈ finSubsetsIn V ZFSet.omega, O ⊆ zfNat (D.N k) ∧ nums O = A := by
  have hf : A.Finite := (Set.finite_lt_nat (D.N k)).subset fun d hd ↦ D.sys.lt hg d hd
  obtain ⟨O, -, ho⟩ := finite_mem (V := V) (hf.image zfNat.{u}) (Set.image_subset_iff.mpr
    fun n _ ↦ trans omega_mem (zfNat_mem_omega n))
  have hs : O ⊆ zfNat (D.N k) := by
    intro d hd
    obtain ⟨x, hx, rfl⟩ := (ho d).mp hd
    exact zfNat_mem_iff.mpr (D.sys.lt hg x hx)
  refine ⟨O, (fin_iff omega_mem).mpr ⟨(hf.image zfNat.{u}).subset fun x h ↦ (ho x).mp h,
    fun _ hx ↦ isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) (hs hx)⟩, hs, ?_⟩
  exact Set.ext fun d ↦ (ho _).trans zfNat_injective.mem_set_image

/-- A piece all of whose letters lie in the given set. -/
def Inside (A j O : ZFSet.{u}) : Prop :=
  ∀ d ∈ O, ∃ l ∈ ZFSet.omega, l = pairNat j d ∧ l ∈ A

/-- Decoding the letter restriction. -/
theorem inside_iff {n : ℕ} (ho : O ⊆ ZFSet.omega) :
    Inside (ZFSet.sep R ZFSet.omega) (zfNat n) O ↔ ∀ d ∈ nums O, R (letter n d) := by
  constructor
  · intro h d hd
    obtain ⟨l, -, rfl, hl⟩ := h _ hd
    exact (ZFSet.mem_sep.mp hl).2
  · intro h d hd
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ho hd)
    exact ⟨_, letter_mem n d, rfl, ZFSet.mem_sep.mpr ⟨letter_mem _ _, h d hd⟩⟩

/-- An internal presentation of the large sets. -/
theorem presents (hmv : M ⊆ V) (D : Params M) (hy : Y ∈ V) :
    ∃ I, Presents V (Large D Y) I := by
  have hω := omega_mem (M := V)
  have h1 := hmv (aleph1In_mem (M := M))
  have hf := finSubsetsIn_mem h1
  have ho := finSubsetsIn_mem hω
  have hβ := hmv D.β_mem
  have he := hmv D.E_mem
  let P (A : ZFSet.{u}) := ∀ a ∈ finSubsetsIn V (aleph1In M), ∀ q ∈ ZFSet.omega,
    ∃ j ∈ ZFSet.omega, ∃ O ∈ finSubsetsIn V ZFSet.omega, Piece D Y a q j O ∧ Inside A j O
  have hp : Definable1 V P := by unfold P Piece Inside; zfdef [definable3_pairNat]
  refine ⟨ZFSet.sep P (powersetIn V ZFSet.omega), sep_mem_of_definable hp (powersetIn_mem hω),
    fun R hr ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right ((mem_powersetIn hω).mpr ⟨hr, ZFSet.sep_subset⟩)]
  constructor
  · intro h a ha q hq
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hq
    obtain ⟨j, hj, A, hg, ha⟩ := h a ((fin_iff h1).mp ha) n n
    obtain ⟨O, hO, hs, rfl⟩ := encode V hg
    exact ⟨_, zfNat_mem_omega j, O, hO, piece_iff.mpr ⟨hj, hs, hg, fun d hd ↦ (ha d hd).2⟩,
      (inside_iff ((fin_iff hω).mp hO).2).mpr fun d hd ↦ (ha d hd).1⟩
  · intro h a ha n k
    obtain ⟨j, hj, O, hO, hp, hi⟩ := h a ((fin_iff h1).mpr ha) _ (zfNat_mem_omega (max n k))
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨hj, -, hg, hr⟩ := piece_iff.mp hp
    exact ⟨j, by omega, _, hg.mono (le_max_left _ _),
      fun d hd ↦ ⟨(inside_iff ((fin_iff hω).mp hO).2).mp hi d hd, hr d hd⟩⟩

end Coding

end TopologyByExample.Forcing.Capture
