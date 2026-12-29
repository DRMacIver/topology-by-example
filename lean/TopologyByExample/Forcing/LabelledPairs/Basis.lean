/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Statement
public import TopologyByExample.Forcing.OpenColouring.BadSlices
import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple

/-!
# The two open graphs on coded pairs

For finite cliques one can work on a set of points already having distinct labels, so that
only the crossing test matters. For the graph on the whole family we also test the labels.
In either case it suffices to inspect two coordinates of each word.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Two present coordinates witness crossing and (when requested) different labels. -/
def Witness (labels : Bool) (s t : ZFSet.{u}) : Prop :=
  ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, i ∈ dom s ∧ i ∈ dom t ∧ j ∈ dom s ∧ j ∈ dom t ∧
    ((Left s i ∧ Right t i) ∨ (Left t i ∧ Right s i)) ∧
    (labels = true → ¬ (Bit s j ↔ Bit t j))

/-- An open basis of pairs of finite words. -/
def basis (labels : Bool) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ s ∈ finSeqs ZFSet.omega, ∃ t ∈ finSeqs ZFSet.omega,
    p = ZFSet.pair s t ∧ Witness labels s t)
    (ZFSet.prod (finSeqs ZFSet.omega) (finSeqs ZFSet.omega))

theorem basis_subset (labels : Bool) :
    basis labels ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega) :=
  ZFSet.sep_subset

theorem basis_mem (labels : Bool) : basis labels ∈ M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hs := finSeqs_mem_of_mem hw
  have hd : Definable2 M (Witness labels) := by
    unfold Witness Left Right Bit
    cases labels <;> simp only [Bool.false_eq_true, false_implies, true_implies, and_true]
      <;> zfdef
  exact sep_mem_of_definable (by zfdef [hd]) (prod_mem hs hs)

theorem mem_basis {labels : Bool} {s t : ZFSet.{u}} :
    ZFSet.pair s t ∈ basis labels ↔
      s ∈ finSeqs ZFSet.omega ∧ t ∈ finSeqs ZFSet.omega ∧ Witness labels s t := by
  constructor
  · intro h
    obtain ⟨_, a, ha, b, hb, he, hw⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, hw⟩
  · rintro ⟨hs, ht, h⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, _, hs, _, ht, rfl, h⟩

theorem basis_symm (labels : Bool) : OCABasisSymm (basis.{u} labels) := by
  intro s t h
  obtain ⟨hs, ht, i, hi, j, hj, h1, h2, h3, h4, hc, hd⟩ := mem_basis.mp h
  exact mem_basis.mpr ⟨ht, hs, i, hi, j, hj, h2, h1, h4, h3, hc.symm,
    fun hl he ↦ hd hl he.symm⟩

private theorem apply_eq {x s : ZFSet.{u}} (hx : IsFunction x) (hs : IsFunction s)
    (hsx : s ⊆ x) {i : ZFSet.{u}} (hi : i ∈ dom s) : apply s i = apply x i :=
  (apply_eq_of_mem hx (hsx (pair_apply_mem hs hi))).symm

/-- A basis element extends to two reals precisely when the corresponding tests succeed. -/
theorem openPair_iff {labels : Bool} {x y : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega ZFSet.omega x) (hy : ZFSet.IsFunc ZFSet.omega ZFSet.omega y) :
    OCAOpenPair (basis labels) x y ↔ Cross x y ∧ (labels = true → Different x y) := by
  constructor
  · rintro ⟨s, hs, t, ht, hst, hsx, hty⟩
    obtain ⟨_, _, i, hi, j, hj, h1, h2, h3, h4, hc, hd⟩ := mem_basis.mp hst
    obtain ⟨_, _, hsf⟩ := mem_finSeqs.mp hs
    obtain ⟨_, _, htf⟩ := mem_finSeqs.mp ht
    have hX {i} := @apply_eq x s (isFunction_of_isFunc hx) (isFunction_of_isFunc hsf) hsx i
    have hY {i} := @apply_eq y t (isFunction_of_isFunc hy) (isFunction_of_isFunc htf) hty i
    refine ⟨⟨i, hi, ?_⟩, fun h ↦ ⟨j, hj, ?_⟩⟩
    · simpa only [Left, Right, hX h1, hY h2] using hc
    · simpa only [Bit, hX h3, hY h4] using hd h
  · rintro ⟨⟨i, hi, hc⟩, hd⟩
    obtain ⟨j, hj, hl⟩ : ∃ j ∈ ZFSet.omega, labels = true → ¬ (Bit x j ↔ Bit y j) := by
      by_cases h : labels = true
      · obtain ⟨j, hj, hjd⟩ := hd h
        exact ⟨j, hj, fun _ ↦ hjd⟩
      exact ⟨i, hi, fun h' ↦ (h h').elim⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
    have hn : zfNat n ∈ zfNat.{u} (max n m + 1) :=
      zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_left _ _))
    have hm : zfNat m ∈ zfNat.{u} (max n m + 1) :=
      zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_right _ _))
    obtain ⟨hs, hsf, hsx, -⟩ := oca_restrict_omega hx (zfNat_mem_omega (max n m + 1))
    obtain ⟨ht, htf, hty, -⟩ := oca_restrict_omega hy (zfNat_mem_omega (max n m + 1))
    refine ⟨_, hs, _, ht, mem_basis.mpr ⟨hs, ht, _, hi, _, hj, ?_, ?_, ?_, ?_, ?_, ?_⟩,
      hsx, hty⟩
    · exact (dom_eq_of_isFunc hsf).symm ▸ hn
    · exact (dom_eq_of_isFunc htf).symm ▸ hn
    · exact (dom_eq_of_isFunc hsf).symm ▸ hm
    · exact (dom_eq_of_isFunc htf).symm ▸ hm
    · simpa only [Left, Right,
        apply_restrict (isFunction_of_isFunc hx) ((dom_eq_of_isFunc hx).symm ▸ hi) hn,
        apply_restrict (isFunction_of_isFunc hy) ((dom_eq_of_isFunc hy).symm ▸ hi) hn] using hc
    · simpa only [Bit,
        apply_restrict (isFunction_of_isFunc hx) ((dom_eq_of_isFunc hx).symm ▸ hj) hm,
        apply_restrict (isFunction_of_isFunc hy) ((dom_eq_of_isFunc hy).symm ▸ hj) hm] using hl

theorem edge_iff_openPair {x y : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega ZFSet.omega x) (hy : ZFSet.IsFunc ZFSet.omega ZFSet.omega y) :
    Edge x y ↔ OCAOpenPair (basis true) x y := by
  simp only [openPair_iff hx hy, Edge, true_implies, and_comm]

end TopologyByExample.Forcing.LabelledPairs
