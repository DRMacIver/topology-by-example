/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Letters
public import TopologyByExample.Forcing.Capture.Frame.Base.Samples
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Localizing sets with a specified size bound

Localize the set at each place as a single symbol in the power set alphabet,
then flatten the resulting lists. With width the eighth root this gives lists
of columns small enough to be avoided by almost all column sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

open Filter CreatureQSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {L x Y H : ZFSet.{u}} {r : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

theorem budget (M : Set ZFSet.{u}) [TransitiveModel M] (d : ℕ) : Budget M (w d) where
  code := exists_width_of_primrec (Primrec.nat_iff.mp (w_primrec.comp (.const d) .id))
  grows k := eventually_atTop.mp ((w_tendsto d).eventually (eventually_ge_atTop k))
  one := w_pos d
  wide := ⟨2 ^ d, (eventually_ge_atTop d).mono fun _ hj ↦ (w_root hj).ge⟩

theorem root_below (hr : Budget M r) : ∃ d, ∀ᶠ j in atTop, w d j ≤ r j := by
  obtain ⟨d, hd⟩ := hr.wide
  refine ⟨d, ?_⟩
  filter_upwards [hd, eventually_ge_atTop d] with j hj he
  by_contra! h
  have hh := Nat.pow_lt_pow_left h (Nat.two_pow_pos d).ne'
  rw [w_root he] at hh
  exact hh.not_ge (hj.trans (Nat.pow_le_pow_right (hr.one j) Nat.lt_two_pow_self.le))

/-- Localize one table using the same budget for its sizes and for the localizing lists. -/
theorem collect (h : Algebra S B) (hmv : M ⊆ V) (hl : Localizes M V S B)
    (ha : Alphabet M Y H) (ht : Capture.Trace.Table S B H G) (hr : Budget M r)
    (hsmall : ∀ z ∈ S, ∀ᶠ j in atTop, (entries S G z j).encard ≤ r j) :
    ∃ K, Slim V Y (fun j ↦ r j * r j) K ∧ Catches S G K := by
  obtain ⟨h₁, h₂⟩ := ht.pieces h ha
  obtain ⟨K, hK, hcatch⟩ := hl r hr _ _ ha.pieces _ h₁ h₂
  obtain ⟨ρ, hρ⟩ := hr.code
  obtain ⟨T, hT, hmem⟩ := flatten (hmv ha.values) (hmv ha.pieces.values) hK (hρ.mono hmv)
  refine ⟨T, hT, fun z hz ↦ ?_⟩
  filter_upwards [hsmall z hz, hcatch z hz] with j hj hc
  have hs := (ht.small ha hz (zfNat_mem_omega j)).mem h.toDomain
  have hp := hc (show part S G z (zfNat j) ∈ entries S (records S G) z j from
    ⟨hs, (records_iff h.toDomain hs).mpr rfl⟩)
  have hsz : size (part S G z (zfNat j)) ≤ r j := by
    rw [size, Capture.Trace.Table.part_set]
    exact hj
  exact fun _ hx ↦ hmem j _ hp hsz _ (ZFSet.mem_sep.mpr hx)
    (ZFSet.pair_mem_prod.mp (ha.sub (ht.subset hz j hx))).2

/-- Almost all column sequences avoid a measurable family of small exceptional sets,
with a single ordinal bound for all parameters. -/
theorem Data.avoid (h : Data V L x Y) (hmv : M ⊆ V) (ha : Algebra S B)
    (hl : Localizes M V S B) (hg : Ternary S B G)
    (hbound : ∀ z ∈ S, ∀ j : ℕ, ∀ p ∈ S, G z (zfNat j) p → p ∈ zfNat (Num.P j))
    (hsmall : ∀ z ∈ S, ∀ᶠ j in atTop, (entries S G z j).encard ≤ w 3 j) :
    ∃ ξ ∈ aleph1In V, ∀ α ∈ aleph1In V, ξ ⊆ α → ∀ z ∈ S,
      ∀ᶠ j in atTop, ∀ p ∈ S, ZFSet.pair α (ZFSet.pair (zfNat j) p) ∈ x → ¬ G z (zfNat j) p := by
  obtain ⟨H, hb, he⟩ := box (bound_P (M := M))
  have ht : Capture.Trace.Table S B H G := by
    refine ⟨hg, fun z hz i hi p hp hh ↦ ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hi
    exact (he _ _).mpr (hbound z hz j p hp hh)
  obtain ⟨K, hK, hc⟩ := collect ha hmv hl hb ht (budget M 3) hsmall
  have hv : ∀ᶠ j in atTop, (slice K j).encard ≤ Num.s' j := by
    filter_upwards [eventually_ge_atTop 3] with j hj
    exact (hK.bound j).trans (Nat.cast_le.mpr ((w_sq (d := 2) hj).trans (w_two j)).le)
  obtain ⟨ξ, hξ, hmiss⟩ := h.avoiding.of_eventually hK.mem hK.sub hv
  refine ⟨ξ, hξ, fun α hα hξα z hz ↦ ?_⟩
  filter_upwards [hmiss α hα hξα, hc z hz] with j hj hc p hp he hg
  exact hj _ he (hc ⟨hp, hg⟩)

end TopologyByExample.Forcing.CaptureSmall
