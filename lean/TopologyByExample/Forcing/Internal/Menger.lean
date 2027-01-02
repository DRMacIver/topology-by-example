/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Product
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Definability.RealChoice
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Model.SubsetRecursion
import TopologyByExample.Forcing.Cardinals.CountableGeneration
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Menger selection for open covers

Use arbitrary sequences of open covers from the model and a single internal
sequence of finite subfamilies. For an indexed basis, a finite exhaustion of
its codes lets us replace finite selections by a sequence of numerical bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- For every sequence of open covers, select finite subfamilies which together cover. -/
def MengerOpen (M : Set ZFSet.{u}) [TransitiveZF M] (X τ : ZFSet.{u}) : Prop :=
  ∀ C ∈ funsIn M ZFSet.omega (powersetIn M τ), (∀ n ∈ ZFSet.omega, Covers X (apply C n)) →
    ∃ D ∈ funsIn M ZFSet.omega (powersetIn M τ),
      (∀ n ∈ ZFSet.omega, apply D n ∈ finSubsetsIn M (apply C n)) ∧
        ∀ x ∈ X, ∃ n ∈ ZFSet.omega, ∃ U ∈ apply D n, x ∈ U

derive_zf MengerOpen

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- A countable set of codes with increasing finite levels covering it.
Keep countability explicit since a countable union of finite sets may fail
to be countable in ZF. -/
structure Levels (M : Set ZFSet.{u}) (I : ZFSet.{u}) where
  count : IsCountableIn M I
  /-- The index belongs to the specified finite level. -/
  fits : ZFSet.{u} → ZFSet.{u} → Prop
  definable : Definable2 M fits
  finite : ∀ k ∈ ZFSet.omega, {i | i ∈ I ∧ fits i k}.Finite
  mono : ∀ i ∈ I, ∀ k ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega, k ⊆ l → fits i k → fits i l
  exhaust : ∀ i ∈ I, ∃ k ∈ ZFSet.omega, fits i k

namespace IndexedBasis

variable (B : IndexedBasis M) (L : Levels M B.index)
  {R C D n k : ZFSet.{u}}

/-- A cover test with codes and one integer bound in each row. -/
def MengerTest : Prop :=
  ∀ R ∈ powersetIn M (ZFSet.prod ZFSet.omega B.index),
    (∀ n ∈ ZFSet.omega, ∀ x ∈ B.carrier, ∃ i ∈ B.index, ZFSet.pair n i ∈ R ∧ B.holds i x) →
    ∃ f ∈ omegaFunsIn M, ∀ x ∈ B.carrier, ∃ n ∈ ZFSet.omega, ∃ i ∈ B.index,
      ZFSet.pair n i ∈ R ∧ B.holds i x ∧ L.fits i (apply f n)

/-- The family of all basic opens named in row `n`. -/
def row (R n : ZFSet.{u}) : ZFSet.{u} :=
  imageOf (ZFSet.sep (fun i ↦ ZFSet.pair n i ∈ R) B.index) B.basic

omit [TransitiveZF M] in
theorem mem_row {U : ZFSet.{u}} :
    U ∈ B.row R n ↔ ∃ i ∈ B.index, ZFSet.pair n i ∈ R ∧ U = B.basic i := by
  simp only [row, mem_imageOf, ZFSet.mem_sep, and_assoc]

theorem row_subset : B.row R n ⊆ B.space.opens := by
  intro U hu
  obtain ⟨i, hi, _, rfl⟩ := B.mem_row.mp hu
  exact B.basic_open hi

theorem row_mem (hR : R ∈ M) (hn : n ∈ ZFSet.omega) : B.row R n ∈ M := by
  have hx := B.carrier_mem
  have hi := B.index_mem
  have hm := trans (omega_mem (M := M)) hn
  unfold row basic
  apply DefTerm.const_mem
  zfdef [B.definable]

theorem rows (hR : R ∈ M) :
    ∃ C ∈ funsIn M ZFSet.omega (powersetIn M B.space.opens),
      ∀ n ∈ ZFSet.omega, apply C n = B.row R n := by
  have hx := B.carrier_mem
  have hi := B.index_mem
  have hw := omega_mem (M := M)
  have ht := B.space.opens_mem
  obtain ⟨C, hc, hf, h⟩ := exists_graph_of_definable hw (powersetIn_mem ht)
    (P := fun n U ↦ U = B.row R n) (by unfold row basic; zfdef [B.definable])
    (fun n hn ↦ ⟨_, (mem_powersetIn ht).mpr ⟨B.row_mem hR hn, B.row_subset⟩, rfl⟩)
    (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
  exact ⟨C, (mem_funsIn hw (powersetIn_mem ht)).mpr ⟨hc, hf⟩, h⟩

/-- Each member of the selected finite subfamily occurs at a bounded level of this row. -/
def BoundedRow (R n D k : ZFSet.{u}) : Prop :=
  ∀ U ∈ D, ∃ i ∈ B.index, ZFSet.pair n i ∈ R ∧ U = B.basic i ∧ L.fits i k

theorem boundedRow (hR : R ∈ M) (hn : n ∈ ZFSet.omega)
    (hd : D ∈ finSubsetsIn M (B.row R n)) : ∃ k ∈ ZFSet.omega, B.BoundedRow L R n D k := by
  have hm := B.row_mem hR hn
  refine finSubsetsIn_induction hm (fun D ↦ ∃ k ∈ ZFSet.omega, B.BoundedRow L R n D k)
    ⟨_, ZFSet.omega_zero, fun U h ↦ (ZFSet.notMem_empty U h).elim⟩ ?_ D hd
  rintro E _ U hu ⟨k, hk, h⟩
  obtain ⟨i, hi, hr, rfl⟩ := B.mem_row.mp hu
  obtain ⟨l, hl, hfit⟩ := L.exhaust i hi
  have hkl := union_mem_omega hk hl
  refine ⟨_, hkl, fun V hv ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hv with rfl | hv
  · exact ⟨i, hi, hr, rfl, L.mono _ hi _ hl _ hkl (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hfit⟩
  · obtain ⟨j, hj, hr', heq, hfit'⟩ := h _ hv
    exact ⟨j, hj, hr', heq, L.mono _ hj _ hk _ hkl
      (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hfit'⟩

/-- The ordinary open-cover property passes to the coded tests in ZF. -/
theorem mengerTest_of_open (h : MengerOpen M B.carrier B.space.opens) : B.MengerTest L := by
  intro R hr hcov
  have hw := omega_mem (M := M)
  have hi := B.index_mem
  have hx := B.carrier_mem
  have ht := B.space.opens_mem
  have hR := ((mem_powersetIn (prod_mem hw hi)).mp hr).1
  obtain ⟨C, hc, he⟩ := B.rows hR
  obtain ⟨D, hd, hfin, hsel⟩ := h _ hc fun n hn x hxx ↦ by
    obtain ⟨i, hii, hr, hix⟩ := hcov n hn x hxx
    rw [he _ hn]
    exact ⟨_, B.mem_row.mpr ⟨i, hii, hr, rfl⟩, B.mem_basic.mpr ⟨hxx, hix⟩⟩
  have hm := ((mem_funsIn hw (powersetIn_mem ht)).mp hd).1
  obtain ⟨f, hf, hu, hs⟩ := (WellOrderableIn.ordinal hw isOrdinal_omega).select hw hw
    (P := fun n k ↦ B.BoundedRow L R n (apply D n) k)
    (by unfold BoundedRow basic; zfdef [B.definable, L.definable]) fun n hn ↦
      B.boundedRow L hR hn ((he n hn) ▸ hfin n hn)
  refine ⟨_, mem_omegaFunsIn.mpr ⟨hf, hu⟩, fun x hxx ↦ ?_⟩
  obtain ⟨n, hn, U, hu, hxu⟩ := hsel _ hxx
  obtain ⟨i, hii, hr, rfl, hfit⟩ := hs _ hn U hu
  exact ⟨n, hn, i, hii, hr, (B.mem_basic.mp hxu).2, hfit⟩

end IndexedBasis

end TopologyByExample.Forcing.Internal
