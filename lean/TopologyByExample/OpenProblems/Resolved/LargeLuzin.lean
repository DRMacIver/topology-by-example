/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.Resolved.LargeLuzinModel
import all TopologyByExample.Forcing.CohenPairs.Bridge
import all TopologyByExample.Forcing.Bridge.CantorTreeCoding
import TopologyByExample.Forcing.Layer011
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216
import TopologyByExample.OpenProblems.Resolved.EberleinLuzin
import TopologyByExample.OpenProblems.Resolved.BinaryExpansion

/-!
# An Eberlein compactum of weight above ℵ₁ with only metrizable zero-dimensional subspaces

After adding ℵ₂ Cohen reals there is a set of more than ℵ₁ points of the unit interval meeting
every nowhere dense set in a countable set. The interval with an isolated point attached over
every point of that set is an Eberlein compactum of weight above `ℵ₁` all of whose closed
zero-dimensional subspaces are metrizable.

The question and the example are from W. Marciszewski, *On two problems concerning Eberlein
compacta*, arXiv:2103.03153.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.EberleinSubspaces

open Forcing Forcing.CohenPairs Forcing.CantorTree Forcing.CohenSymmetry

/-- The sequence written in a row of an array. -/
noncomputable def rowOf (E i : ZFSet.{0}) (n : ℕ) : Bool := by
  classical
  exact decide (Bit E i (zfNat n) (zfNat 1))

private theorem rowOf_mem_basic {I E s i : ZFSet.{0}} (hv : Valid ZFSet.omega I E)
    (hi : i ∈ I) (hs : s ∈ rndBinSeqs) (hw : Writes ZFSet.omega E i s) :
    rowOf E i ∈ basic s := by
  obtain ⟨k, hk, hf⟩ := mem_finSeqs.mp hs
  intro p hp
  obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hk hn)
  obtain ⟨b, rfl⟩ := (alphabet.mem_iff _).mp hb
  have h := hw _ (zfNat_mem_omega m) _ (zfNat_mem_omega b.toNat) hp
  apply pair_mem_iff.mpr
  apply congrArg alphabet.enc
  cases b
  · have h0 : ¬ Bit E i (zfNat m) (zfNat 1) := fun h' ↦ by
      have he := hv _ hi _ (zfNat_mem_omega m) _ (zfNat_mem_omega 0)
        _ (zfNat_mem_omega 1) h h'
      exact Nat.zero_ne_one (zfNat_injective he)
    simp [rowOf, h0]
  · change Bit E i (zfNat m) (zfNat 1) at h
    simp [rowOf, h]

/-- The array decodes to a family of binary sequences indexed by a set of size above `ℵ₁`. -/
theorem exists_family (h : LargeIn (Set.univ : Set ZFSet.{0})) :
    ∃ (J : Type) (x : J → ℕ → Bool), ℵ₁ < #J ∧
      ∀ F : Set ((ℕ → Bool) × (ℕ → Bool)), IsClosed F → IsNowhereDense F →
        ∃ D : Set J, D.Countable ∧ ∀ i ∉ D, ∀ j ∉ D, i ≠ j → (x i, x j) ∉ F := by
  obtain ⟨I, -, hI, E, -, hv, hh⟩ := h
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ, not_le] at hI
  obtain ⟨e⟩ : Nonempty (I.card.out ≃ I) := by
    refine lift_mk_eq'.1 ?_
    rw [mk_out, ZFSet.cardinalMk_coe_sort, lift_id'.{0, 1}]
  refine ⟨I.card.out, fun j ↦ rowOf E (e j), by rwa [mk_out], fun F hc hf ↦ ?_⟩
  obtain ⟨C, -, hC, h⟩ := hh _ (mem_univ _) (rectangles_dense hc hf)
  refine ⟨{j | (e j : ZFSet) ∈ C}, ?_, fun i hi j hj hij ↦ ?_⟩
  · have : Countable C := by
      rw [hasInjectionIn_univ_iff, card_omega] at hC
      rw [← mk_le_aleph0_iff, ZFSet.cardinalMk_coe_sort]
      simpa using hC
    have hs : {x | x ∈ C}.Countable := countable_coe_iff.mp this
    exact hs.preimage (Subtype.val_injective.comp e.injective)
  · obtain ⟨s, hs, t, ht, hst, hw, hw'⟩ := h _ (e i).property _ (e j).property hi hj
      fun h ↦ hij (e.injective (Subtype.ext h))
    obtain ⟨a, b, he, hsub⟩ := (ZFSet.mem_sep.mp hst).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hsub ⟨rowOf_mem_basic hv (e i).property hs hw, rowOf_mem_basic hv (e j).property ht hw'⟩

/-- In the Cohen model there is a set of more than `ℵ₁` numbers in the unit interval which meets
every nowhere dense set in a countable set. -/
theorem exists_large_luzin (h : LargeIn (Set.univ : Set ZFSet.{0})) :
    ∃ X : Set unitInterval, ℵ₁ < #X ∧ ∀ M, IsNowhereDense M → (X ∩ M).Countable := by
  obtain ⟨J, x, hJ, hx⟩ := exists_family h
  have hun : ¬ (univ : Set J).Countable := fun hc ↦ by
    rw [← le_aleph0_iff_set_countable, mk_univ] at hc
    exact absurd (hc.trans aleph0_lt_aleph_one.le) (not_le.2 hJ)
  have key {F : Set unitInterval} (hF : IsClosed F) (hn : IsNowhereDense F) :
      {j | expand (x j) ∈ F}.Countable := by
    have hc : IsClosed ((expand ⁻¹' F) ×ˢ (univ : Set (ℕ → Bool))) :=
      (hF.preimage continuous_expand).prod isClosed_univ
    obtain ⟨D, hD, h⟩ := hx _ hc (hc.isNowhereDense_iff.2 (by
      rw [interior_prod_eq, (hF.preimage continuous_expand).isNowhereDense_iff.1
        (isNowhereDense_preimage hF hn), empty_prod]))
    refine hD.mono fun j hj ↦ by_contra fun hjD ↦ ?_
    obtain ⟨k, -, hk⟩ : ∃ k ∈ (univ : Set J), k ∉ insert j D := by
      by_contra! hall
      exact hun ((hD.insert j).mono hall)
    exact h j hjD k (fun h ↦ hk (mem_insert_of_mem _ h)) (fun h ↦ hk (h ▸ mem_insert _ _))
      ⟨hj, mem_univ _⟩
  refine ⟨range fun j ↦ expand (x j), ?_, fun M hM ↦ ?_⟩
  · by_contra! hle
    refine absurd ?_ (not_le.2 hJ)
    have hfib (y : range fun j ↦ expand (x j)) :
        #{j // rangeFactorization (fun j ↦ expand (x j)) j = y} ≤ ℵ₀ := by
      have hc := key (F := {y.val}) isClosed_singleton
        (isClosed_singleton.isNowhereDense_iff.2 (interior_singleton _))
      have := hc.to_subtype
      refine (mk_le_of_injective (f := fun j ↦ (⟨j.val, congrArg Subtype.val j.property⟩ :
        {j | expand (x j) ∈ ({y.val} : Set unitInterval)})) fun i j hij ↦ ?_).trans mk_le_aleph0
      exact Subtype.ext (Subtype.mk.inj hij)
    rw [← mk_congr (Equiv.sigmaFiberEquiv (rangeFactorization fun j ↦ expand (x j))), mk_sigma]
    refine (sum_le_sum _ _ hfib).trans ?_
    rw [sum_const', mul_comm]
    exact (mul_le_mul' aleph0_lt_aleph_one.le hle).trans (mul_eq_self aleph0_lt_aleph_one.le).le
  · refine ((key isClosed_closure (isClosed_closure.isNowhereDense_iff.2 hM)).image
      fun j ↦ expand (x j)).mono ?_
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact ⟨j, subset_closure hj, rfl⟩

/-- A family of more than `ℵ₁` Cohen reals refutes the statement of TBE-OP-3446. -/
theorem op3446_of_large (h : LargeIn (Set.univ : Set ZFSet.{0})) :
    ¬ CompactaAndHomogeneity.MarciszewskiEberleinWeightGtAleph1ZdClosed := by
  intro hP
  obtain ⟨X, hX, hM⟩ := exists_large_luzin h
  obtain ⟨L, hL, hz, hn⟩ := hP (EberleinLuzin.Dup X) EberleinLuzin.eberlein
    (hX.trans_le EberleinLuzin.mk_le_topWeight)
  exact hn (EberleinLuzin.metrizable_of_zeroDimensional hM hL hz)

end TopologyByExample.OpenProblems.Resolved.EberleinSubspaces
