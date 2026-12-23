/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmall.Balanced
public import TopologyByExample.Forcing.CaptureSmall.Random
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.ProperPreservation.Decided
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A small splitting family after adding one random real

Use one row of the family of columns for each countable ordinal. Take the set of positions
where the selected coin shows heads, and discard the finite sets. Every infinite subset of
the naturals in the extension is split by some row, for almost every generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel MeasureTheory Filter


open ProperPreservation CreatureQSet

private theorem splitting_of_rows {V : Set ZFSet.{u}} [TransitiveModel V]
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (h : ∀ A ∈ V, IsInfiniteSubOmega A → ∃ l ∈ aleph1In V,
      (∀ N : ℕ, ∃ n ≥ N, zfNat n ∈ A ∧ R l (zfNat n)) ∧
      (∀ N : ℕ, ∃ n ≥ N, zfNat n ∈ A ∧ ¬ R l (zfNat n))) :
    SplittingNumberEqAleph1In V := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hi := definable1_infiniteSubOmega (M := V)
  let B (Y l : ZFSet.{u}) := ∀ n ∈ ZFSet.omega.{u}, n ∈ Y ↔ R l n
  have hB : Definable2 V B := by unfold B; zfdef [hR]
  let S := ZFSet.sep (fun Y ↦ IsInfiniteSubOmega Y ∧ ∃ l ∈ aleph1In V, B Y l)
    (powersetIn V ZFSet.omega)
  have hS : S ∈ V := sep_mem_of_definable (by zfdef [hi, hB]) (powersetIn_mem hω)
  refine ⟨S, hS, fun _ h ↦ (ZFSet.mem_sep.mp h).2.1, ?_, fun A hA hi ↦ ?_⟩
  · refine hasInjectionIn_of_determined hS h1 hB (fun _ h ↦ (ZFSet.mem_sep.mp h).2.2)
      fun Y hY Z hZ l _ hy hz ↦ ?_
    have hy' := (ZFSet.mem_sep.mp hY).2.1.1
    have hz' := (ZFSet.mem_sep.mp hZ).2.1.1
    exact ZFSet.ext fun n ↦ ⟨fun h ↦ (hz n (hy' h)).mpr ((hy n (hy' h)).mp h),
      fun h ↦ (hy n (hz' h)).mpr ((hz n (hz' h)).mp h)⟩
  · obtain ⟨l, hl, hy, hn⟩ := h A ((mem_powersetIn hω).mp hA).1 hi
    have hlV := trans h1 hl
    let Y := ZFSet.sep (R l) ZFSet.omega
    have hY : Y ∈ V := sep_mem_of_definable (by zfdef [hR]) hω
    have ha : IsInfiniteSubOmega (A ∩ Y) := by
      refine ⟨fun _ h ↦ hi.1 (ZFSet.mem_inter.mp h).1, fun N hN ↦ ?_⟩
      obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
      obtain ⟨n, hn, ha, hr⟩ := hy (N + 1)
      exact ⟨_, ZFSet.mem_inter.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨hi.1 ha, hr⟩⟩, zfNat_mem_iff.mpr hn⟩
    have hy' : IsInfiniteSubOmega Y := by
      refine ⟨ZFSet.sep_subset, fun N hN ↦ ?_⟩
      obtain ⟨n, hn, h⟩ := ha.2 N hN
      exact ⟨n, (ZFSet.mem_inter.mp hn).2, h⟩
    refine ⟨Y, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hω).mpr ⟨hY, ZFSet.sep_subset⟩,
      hy', l, hl, fun n h ↦ ZFSet.mem_sep.trans (and_iff_right h)⟩, ha,
      fun _ h ↦ hi.1 (ZFSet.mem_sdiff.mp h).1, fun N hN ↦ ?_⟩
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨n, hn, ha, hr⟩ := hn (N + 1)
    exact ⟨_, ZFSet.mem_sdiff.mpr ⟨ha, fun h ↦ hr (ZFSet.mem_sep.mp h).2⟩, zfNat_mem_iff.mpr hn⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}

/-- The selected bits form a definable relation in almost every generic extension. -/
private theorem ae_along_def (C : Coins m) (d : Pairing M.carrier)
    {x : ZFSet.{u}} (hx : RandomColumns M.carrier x) :
    ∀ᵐ r ∂m.μ, ∀ hG : IsGeneric P (m.pointFilter r),
      Definable2 (M.extend P hG).carrier (fun l n ↦ r ∈ along C d x l n) := by
  filter_upwards [C.event.trace omega_mem] with r hr hG
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hx' := hsub hx.mem
  have hd := hsub d.mem
  let Y := ZFSet.sep (fun i ↦ r ∈ C.heads i) ZFSet.omega
  have hY : Y ∈ (M.extend P hG).carrier := hr hG
  have hR : Definable2 (M.extend P hG).carrier (fun l n ↦ ∃ i ∈ Y, ∃ a ∈ ZFSet.omega.{u},
      ZFSet.pair l (ZFSet.pair n a) ∈ x ∧ ZFSet.pair (ZFSet.pair n a) i ∈ d.graph) := by zfdef
  refine hR.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨i, hi, a, ha, hxa, hdi⟩
    obtain ⟨hi, hri⟩ := ZFSet.mem_sep.mp hi
    exact ⟨i, trans omega_mem hi, ⟨a, ha, hxa, hi, hdi⟩, hri⟩
  · rintro ⟨i, -, ⟨a, ha, hxa, hi, hdi⟩, hri⟩
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hri⟩, a, ha, hxa, hdi⟩

/-- An extension with a countable dense family of events and pairwise independent coins
has a small splitting family when the ground model has `cov(ℳ) = ℵ₁ < 𝔟`. -/
theorem ae_splitting (D : DenseEvents m) (C : Coins m) (hp : HasCCC M.carrier P)
    (hc : MeagreCoveringEqAleph1In M.carrier) (hb : ¬ BoundingNumberEqAleph1In M.carrier) :
    ∀ᵐ r ∂m.μ, ∀ hG : IsGeneric P (m.pointFilter r),
      SplittingNumberEqAleph1In (M.extend P hG).carrier := by
  obtain ⟨d⟩ := exists_pairing M.carrier
  obtain ⟨σ, hw⟩ := exists_listWidth M.carrier
  obtain ⟨x, hx, h⟩ := columns_of_meagreCovering hc hb hw
  filter_upwards [ae_split_row D C d hx h, ae_along_def C d hx] with r hr hd hG
  refine splitting_of_rows (hd hG) fun A hA hi ↦ ?_
  rw [ccc_aleph1In_eq M P hp hG]
  exact hr hG A hA hi

end TopologyByExample.Forcing.CaptureSmall
