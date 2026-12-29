/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Centred
public import TopologyByExample.Forcing.SouslinFree.Countable.PairRows
import TopologyByExample.Forcing.ProperPreservation.Tests

/-!
# Finite rows and σ-centred forcing

Suppose a name for a subset of the natural numbers must meet every row of a
relation and the rows are finite. For each centred piece of the forcing, use
the test consisting of those numbers which every condition of the piece can
force into the set. If this test missed a whole row, finitely many conditions
of the piece would together exclude that row. Hence the test meets every row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel RowHitting ProperPreservation

/-- The natural numbers related to any given natural number form a finite set. -/
@[expose] def FiniteRows (e : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, {i | i ∈ ZFSet.omega ∧ ZFSet.pair m i ∈ e}.Finite

/-- The rows encoding the two possible values of each bit are finite. -/
theorem FarQSetRows.IsCoding.finiteRows {p : ZFSet.{u}} (h : FarQSetRows.IsCoding p) :
    FiniteRows (FarQSetRows.pairRows p) := by
  intro m _
  refine ((finite_of_mem_omega (zfNat_mem_omega 2)).image
    (fun c ↦ apply p (ZFSet.pair m c))).subset ?_
  rintro i ⟨-, hi⟩
  obtain ⟨-, -, c, hc, hci⟩ := pair_mem_pairSep.mp hi
  exact ⟨c, hc, apply_eq_of_mem (isFunction_of_isFunc h.1) hci⟩

/-- A σ-centred forcing preserves sets that meet all tests on finite rows. -/
theorem IsSigmaCentredIn.rowPreservingFor {V : Set ZFSet.{u}} [TransitiveModel V]
    {Q : ForcingPoset V} {e : ZFSet.{u}} (hQ : IsSigmaCentredIn V Q) (he : FiniteRows e) :
    RowPreservingFor V Q e := by
  refine (HasTests.rowPreservingOn (isSigmaCentredIn_implies_hasCCC Q hQ)
    fun D hD hDt ↦ ?_).rowPreservingFor
  obtain ⟨𝒞, h𝒞, hc, hcen, hcov⟩ := hQ
  have hP := Q.P_mem
  have hl := Q.le_mem
  let U := ZFSet.pairSep (fun C i ↦ ∀ z ∈ C, ∃ a ∈ Q.P,
    ZFSet.pair a z ∈ Q.le ∧ ZFSet.pair a i ∈ D) 𝒞 ZFSet.omega
  have hU : U ∈ V := pairSep_mem (by zfdef) h𝒞 omega_mem
  refine ⟨𝒞, h𝒞, hc, U, hU, fun H _ _ hit ξ hξ ↦ ?_⟩
  obtain ⟨C, hC, hξC⟩ := hcov ξ hξ
  have hUi {i : ZFSet.{u}} : i ∈ natSection U C ↔ i ∈ ZFSet.omega ∧ ∀ z ∈ C,
      ∃ a ∈ Q.P, Q.Le a z ∧ ZFSet.pair a i ∈ D := by
    rw [mem_natSection, pair_mem_pairSep]
    exact and_congr_right fun hi ↦ and_iff_right hC |>.trans (and_iff_right hi)
  obtain ⟨i, hi, hiH⟩ := hit C hC ⟨ZFSet.sep_subset, fun m hm ↦ by
    by_contra! hno
    have hex (i : ZFSet.{u}) (hi : i ∈ ZFSet.omega ∧ ZFSet.pair m i ∈ e) :
        ∃ z ∈ C, ∀ a ∈ Q.P, Q.Le a z → ZFSet.pair a i ∉ D := by
      by_contra! h'
      exact hno i (hUi.mpr ⟨hi.1, h'⟩) hi.2
    choose! z hz hexcl using hex
    obtain ⟨F, hF, hf, hFe⟩ := exists_isFiniteIn_of_finite (M := V) ((he m hm).image z) (by
      rintro _ ⟨i, hi, rfl⟩
      exact trans (trans h𝒞 hC) (hz i hi))
    have hFC : F ⊆ C := by
      intro p hp
      obtain ⟨i, hi, rfl⟩ := (hFe p).mp hp
      exact hz i hi
    obtain ⟨r, hr, hrF⟩ := (hcen C hC).2 F hF hFC hf
    obtain ⟨i, hi, hmi, a, ha, har, haD⟩ := hDt r hr m hm
    exact hexcl i ⟨hi, hmi⟩ a ha (har.trans (hrF _ ((hFe _).mpr ⟨i, ⟨hi, hmi⟩, rfl⟩))) haD⟩
  obtain ⟨a, ha, haξ, haD⟩ := (hUi.mp hi).2 ξ hξC
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, i, hiH, haD⟩, a, ha, haξ, .refl ha⟩

end TopologyByExample.Forcing
