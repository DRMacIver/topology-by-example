/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerDetection
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Tests of approximations for a product cover

Combine a test from each factor. If the approximation is a point of the product,
choose a rectangle covering it and bound the positions in the code needed to check
membership of the rectangle. If it is outside the product, bound the positions
needed by the two tests for the factors. In either case agreement up to this
bound ensures coverage by a rectangle of bounded lengths.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

open TransitiveModel Cylinders

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {X Y U e a b n k x w s f g : ZFSet.{u}}

/-- Agreement on positions below `k` of a code for a pair. -/
@[expose] def Matches (e a b n x k : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, apply e (ZFSet.pair b i) ∈ k → AgreesAt e a b n x i

/-- An available rectangle in row `n` with both lengths bounded by `k` covers `(x, y)`. -/
@[expose] def RectHit (U x y n k : ZFSet.{u}) : Prop :=
  ∃ s ∈ rndBinSeqs, ∃ t ∈ rndBinSeqs, ZFSet.pair n (ZFSet.pair s t) ∈ U ∧
    (s ⊆ x ∧ t ⊆ y) ∧ dom s ⊆ k ∧ dom t ⊆ k

/-- Agreement of the pair with an approximation up to the test bound gives a
rectangle covering the pair with lengths at most that bound. -/
@[expose] def Tests (U e a x y h : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, Matches e a ∅ n x (apply h n) →
    Matches e a (zfNat 1) n y (apply h n) → RectHit U x y n (apply h n)

private theorem positions {l r : ZFSet.{u}}
    (he : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega e)
    (hl : l ∈ ZFSet.omega) (hr : r ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, l ⊆ k ∧ r ⊆ k ∧
      (∀ i ∈ l, apply e (ZFSet.pair ∅ i) ∈ k) ∧
      (∀ i ∈ r, apply e (ZFSet.pair (zfNat 1) i) ∈ k) := by
  let L := {i | i ∈ l}
  let R := {i | i ∈ r}
  have hL : L.Finite := by
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hl
    exact finite_zfNat j
  have hR : R.Finite := by
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hr
    exact finite_zfNat j
  have hT := (hL.union hR).union
    ((hL.image fun i ↦ apply e (ZFSet.pair ∅ i)).union
      (hR.image fun i ↦ apply e (ZFSet.pair (zfNat 1) i)))
  obtain ⟨k, hk, h⟩ := exists_omega_bound_finite hT (by
    rintro j ((hj | hj) | (⟨i, hi, rfl⟩ | ⟨i, hi, rfl⟩))
    · exact isOrdinal_omega.isTransitive _ hl hj
    · exact isOrdinal_omega.isTransitive _ hr hj
    · exact apply_mem_codomain he.1 (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.omega_zero, isOrdinal_omega.isTransitive _ hl hi⟩)
    · exact apply_mem_codomain he.1 (ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_omega 1, isOrdinal_omega.isTransitive _ hr hi⟩))
  exact ⟨k, hk, fun _ hi ↦ h _ (.inl (.inl hi)), fun _ hi ↦ h _ (.inl (.inr hi)),
    fun i hi ↦ h _ (.inr (.inl ⟨i, hi, rfl⟩)), fun i hi ↦ h _ (.inr (.inr ⟨i, hi, rfl⟩))⟩

private theorem subset_of_matches (hw : w ∈ cantorRealsIn M) (hx : x ∈ cantorRealsIn M)
    (hsw : s ⊆ w) (hr : Realizes e a b n w) (hm : Matches e a b n x k)
    (hp : ∀ i ∈ dom s, apply e (ZFSet.pair b i) ∈ k) : s ⊆ x := by
  have hwf := (mem_cantorRealsIn.mp hw).2
  have hxf := (mem_cantorRealsIn.mp hx).2
  intro z hz
  obtain ⟨i, hi, v, -, rfl⟩ := ZFSet.mem_prod.mp (hwf.1 (hsw hz))
  have hh := (hm i hi (hp i (mem_dom.mpr ⟨v, hz⟩))).trans (hr i hi).symm
  have heq : apply x i = apply w i := by
    by_cases h : apply x i = zfNat 1
    · exact h.trans (hh.mp h).symm
    exact ((mem_zfNat_two_iff.mp (apply_mem_codomain hxf hi)).resolve_right h).trans
      ((mem_zfNat_two_iff.mp (apply_mem_codomain hwf hi)).resolve_right (h ∘ hh.mpr)).symm
  exact (pair_mem_iff_apply_eq hxf hi).mpr
    (heq.trans (apply_eq_of_mem (isFunction_of_isFunc hwf) (hsw hz)))

private theorem row_test (hX : X ⊆ cantorRealsIn M) (hY : Y ⊆ cantorRealsIn M)
    (he : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega e)
    (hc : CoversProduct X Y U) (a : ZFSet.{u}) (hf : f ∈ omegaFunsIn M)
    (hg : g ∈ omegaFunsIn M) (hn : n ∈ ZFSet.omega) :
    ∃ k ∈ ZFSet.omega, ∀ x ∈ X, ∀ y ∈ Y, Detects X e a ∅ x f →
      Detects Y e a (zfNat 1) y g → Matches e a ∅ n x k → Matches e a (zfNat 1) n y k →
        RectHit U x y n k := by
  by_cases h : (∃ w ∈ X, Realizes e a ∅ n w) ∧ ∃ z ∈ Y, Realizes e a (zfNat 1) n z
  · obtain ⟨⟨w, hw, hw'⟩, z, hz, hz'⟩ := h
    obtain ⟨s, hs, t, ht, hu, hsw, htz⟩ := hc n hn w hw z hz
    obtain ⟨k, hk, hsk, htk, hsp, htp⟩ := positions he
      (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs))
      (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs ht))
    exact ⟨k, hk, fun x hx y hy _ _ hx' hy' ↦
      ⟨s, hs, t, ht, hu, ⟨subset_of_matches (hX hw) (hX hx) hsw hw' hx' hsp,
        subset_of_matches (hY hz) (hY hy) htz hz' hy' htp⟩, hsk, htk⟩⟩
  have hfn := apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hn
  have hgn := apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hn
  obtain ⟨k, hk, -, -, hfp, hgp⟩ := positions he hfn hgn
  refine ⟨k, hk, fun x _ y _ hx hy hx' hy' ↦ (h ⟨hx n hn ?_, hy n hn ?_⟩).elim⟩
  · exact fun i hi ↦ hx' i (isOrdinal_omega.isTransitive _ hfn hi) (hfp i hi)
  · exact fun i hi ↦ hy' i (isOrdinal_omega.isTransitive _ hgn hi) (hgp i hi)

/-- One test of product coverage suffices for each pair of detection tests. -/
theorem exists_test (hX : X ∈ powersetIn M (cantorRealsIn M))
    (hY : Y ∈ powersetIn M (cantorRealsIn M)) (heM : e ∈ M)
    (he : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega e)
    (hU : U ∈ M) (hc : CoversProduct X Y U) (ha : a ∈ M) (hf : f ∈ omegaFunsIn M)
    (hg : g ∈ omegaFunsIn M) :
    ∃ h ∈ omegaFunsIn M, ∀ x ∈ X, ∀ y ∈ Y, Detects X e a ∅ x f →
      Detects Y e a (zfNat 1) y g → Tests U e a x y h := by
  obtain ⟨hXM, hX'⟩ := (mem_powersetIn cantorRealsIn_mem).mp hX
  obtain ⟨hYM, hY'⟩ := (mem_powersetIn cantorRealsIn_mem).mp hY
  have hfM := (mem_omegaFunsIn.mp hf).1
  have hgM := (mem_omegaFunsIn.mp hg).1
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hs : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨h, hh, hhf, hsel⟩ := exists_selector_of_definable hw hw
    (P := fun n k ↦ ∀ x ∈ X, ∀ y ∈ Y, Detects X e a ∅ x f →
      Detects Y e a (zfNat 1) y g → Matches e a ∅ n x k → Matches e a (zfNat 1) n y k →
        RectHit U x y n k)
    (by unfold Detects Realizes Matches AgreesAt RectHit; zfdef)
    fun n hn ↦ row_test hX' hY' he hc a hf hg hn
  exact ⟨h, mem_omegaFunsIn.mpr ⟨hh, hhf⟩, fun x hx y hy hx' hy' n hn ↦
    hsel n hn x hx y hy hx' hy'⟩

end TopologyByExample.Forcing.Internal.Mp
