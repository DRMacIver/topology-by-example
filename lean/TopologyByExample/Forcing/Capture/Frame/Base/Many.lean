/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Pieces

/-!
# Covering finite sets given by a test

Use a list of lists. Discard the entries that are too large before taking
their union. This only needs an eventual size bound at each parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

open PartitionForcing CreatureQSet
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X H U L I W Y J Z : ZFSet.{u}} {b c r : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Bound the number of values attained over a finite set of inputs. -/
theorem collect_bound {ι α : Type*} {K : Set ι} {n m : ℕ} {R : ι → α → Prop}
    (hk : K.encard ≤ n) (hr : ∀ i ∈ K, {x | R i x}.encard ≤ m) :
    {x | ∃ i ∈ K, R i x}.encard ≤ ((n * m : ℕ) : ℕ∞) := by
  have hf := Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) hk)
  have he : {x | ∃ i ∈ K, R i x} = ⋃ i ∈ hf.toFinset, {x | R i x} := by
    ext x
    simp
  rw [he, Nat.cast_mul]
  refine (encard_biUnion_le hf.toFinset _ (d := m)
    (fun i hi ↦ hr i (hf.mem_toFinset.mp hi))).trans ?_
  rw [← Set.encard_coe_eq_coe_finsetCard, hf.coe_toFinset]
  exact mul_le_mul_left hk _

/-- Flatten a slalom whose entries are themselves lists of permitted size. -/
theorem flatten (hY : Y ∈ V) (hW : W ∈ V) (hL : Slim V W r L) {ρ : ZFSet.{u}}
    (hr : Width V r ρ) :
    ∃ T, Slim V Y (fun n ↦ r n * r n) T ∧ ∀ n, ∀ t ∈ slice L n, size t ≤ r n →
      ∀ x ∈ t, x ∈ Y → x ∈ slice T n := by
  have hω := omega_mem (M := V)
  have hρ := hr.mem
  have hLm := hL.mem
  let R (j x : ZFSet.{u}) := ∃ t ∈ W, row L j t ∧ x ∈ t ∧
    ∃ a ∈ ZFSet.omega, row ρ j a ∧ HasInjectionIn V t a
  have hd : Definable2 V R := by
    unfold R row
    zfdef [definable_hasInjectionIn (V := V)]
  let T := ZFSet.pairSep R ZFSet.omega Y
  have key {t : ZFSet.{u}} (ht : t ∈ W) (n : ℕ) :
      HasInjectionIn V t (zfNat (r n)) ↔ size t ≤ r n := by
    rw [hasInjectionIn_iff_size (trans hW ht) (trans hω (zfNat_mem_omega _))
      (size_zfNat _ ▸ ENat.natCast_ne_top _), size_zfNat]
  refine ⟨T, ⟨pairSep_mem hd hω hY, Filling.pairSep_subset, fun n ↦ ?_⟩, ?_⟩
  · let K := {t | t ∈ slice L n ∧ size t ≤ r n}
    have hk : K.encard ≤ r n :=
      (Set.encard_le_encard (show K ⊆ slice L n from fun _ h ↦ h.1)).trans (hL.bound n)
    refine (Set.encard_le_encard ?_).trans (collect_bound (R := fun t x ↦ x ∈ t)
      (m := r n) hk (fun _ h ↦ h.2))
    intro x hx
    obtain ⟨-, -, t, ht, he, hx, a, -, ha, hi⟩ := Filling.pair_mem_pairSep.mp hx
    obtain rfl := hr.eq ha
    exact ⟨t, ⟨he, (key ht n).mp hi⟩, hx⟩
  · intro n t ht hsz x hx hxy
    have htW := (ZFSet.pair_mem_prod.mp (hL.sub ht)).2
    exact Filling.pair_mem_pairSep.mpr ⟨zfNat_mem_omega n, hxy, t, htW, ht, hx, _,
      zfNat_mem_omega _, hr.val n, (key htW n).mpr hsz⟩

/-- Small sets of entries are eventually caught by a single slalom at every parameter. -/
theorem Localizes.many (h : Algebra S B) (hmv : M ⊆ V) (hl : Localizes M V S B)
    (ha : Alphabet M Y H) (ht : Table S B H G) (hc : Budget M c)
    (hsmall : ∀ r, Budget M r → ∀ z ∈ S, ∀ᶠ n in atTop, (entries S G z n).encard ≤ r n) :
    ∃ L, Slim V Y c L ∧ Catches S G L := by
  obtain ⟨r, hr, hr'⟩ := hc.root
  obtain ⟨h₁, h₂⟩ := ht.pieces h ha
  obtain ⟨L, hL, hcatch⟩ := hl r hr _ _ ha.pieces _ h₁ h₂
  obtain ⟨ρ, hρ⟩ := hr.code
  obtain ⟨T, hT, hmem⟩ := flatten (hmv ha.values) (hmv ha.pieces.values) hL (hρ.mono hmv)
  refine ⟨T, hT.mono fun n ↦ ?_, ?_⟩
  · rw [← sq]
    exact (Nat.pow_le_pow_right (hr.one n) (by decide : 2 ≤ 4)).trans (hr' n)
  intro z hz
  filter_upwards [hsmall r hr z hz, hcatch z hz] with n hn hcover
  have hs := (ht.small ha hz (zfNat_mem_omega n)).mem h.toDomain
  have hpart := hcover (show part S G z (zfNat n) ∈ entries S (records S G) z n from
    ⟨hs, (records_iff h.toDomain hs).mpr rfl⟩)
  have hsz : size (part S G z (zfNat n)) ≤ r n := by rw [size, Table.part_set]; exact hn
  intro x hx
  exact hmem n _ hpart hsz _ (ZFSet.mem_sep.mpr hx)
    (ZFSet.pair_mem_prod.mp (ha.sub (ht.subset hz n hx))).2

end Trace

end TopologyByExample.Forcing.Capture
