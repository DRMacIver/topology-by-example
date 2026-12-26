/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Events
public import TopologyByExample.Forcing.Capture.Signs.Small.Cover
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Approximating names by countably many events

For a separable measure representation, fix a definable family dense in measure. A sequence
of successively finer approximations to each event in a name can be chosen in the ground
model. At almost every point of the probability space, these approximations give the right
answer eventually for every index in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel MeasureTheory Filter


open scoped symmDiff

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {A B : ZFSet.{u} → Set m.X} {Z : ZFSet.{u}}

/-- A countable definable family dense in measure among represented conditions. -/
structure DenseEvents (m : MeasureRep.{u, v} M.carrier P) where
  /-- The set of codes in the ground model. -/
  codes : ZFSet.{u}
  /-- The set of codes belongs to the model. -/
  mem : codes ∈ M.carrier
  /-- There are only countably many codes in the model. -/
  count : IsCountableIn M.carrier codes
  /-- The event attached to each code. -/
  sets : ZFSet.{u} → Set m.X
  /-- The events are measurable. -/
  meas : ∀ z, MeasurableSet (sets z)
  /-- The events are definable. -/
  event : IsEvent m sets
  /-- One code represents the empty event. -/
  empty : ∃ z ∈ codes, sets z = ∅
  /-- Conditions can be approximated to arbitrary precision. -/
  approx : ∀ p ∈ P.P, ∀ ε : ℝ, 0 < ε → ∃ z ∈ codes, m.μ.real (m.c p ∆ sets z) < ε

/-- Symmetric differences preserve definability. -/
theorem IsEvent.symmDiff (hA : IsEvent m A) (hB : IsEvent m B) :
    IsEvent m fun z ↦ A z ∆ B z := by
  refine ((hA.inter hB.compl).compl.inter (hB.inter hA.compl).compl).compl.congr fun z _ ↦
    .of_eq ?_
  ext r
  simp [Set.mem_symmDiff]

/-- A family dense among conditions is dense among definable events. -/
theorem DenseEvents.exists_approx (D : DenseEvents m) (h : IsEvent m A) {z : ZFSet.{u}}
    (hz : z ∈ M.carrier) {ε : ℝ} (hε : 0 < ε) :
    ∃ i ∈ D.codes, m.μ.real (A z ∆ D.sets i) < ε := by
  obtain ⟨F, -, hr⟩ := h.regular
  obtain ⟨hf, he⟩ := hr z hz
  by_cases h0 : 0 < m.μ.real (m.event (F z))
  · have h1 := Set.inter_eq_right.mpr (m.event_subset_one (F z))
    obtain ⟨p, hp, hpf, hεp⟩ := m.exists_approx hf P.one_mem_P (by rwa [h1]) (half_pos hε)
    obtain ⟨i, hi, hεi⟩ := D.approx p hp.mem_left _ (half_pos hε)
    refine ⟨i, hi, ?_⟩
    have hcon : m.event (F z) ∆ D.sets i =ᵐ[m.μ] A z ∆ D.sets i := by
      filter_upwards [he] with r hr
      simp only [Set.mem_symmDiff, hr]
    rw [← measureReal_congr hcon]
    refine (measureReal_symmDiff_le (t := m.c p) _).trans_lt ?_
    rw [symmDiff_of_ge (m.subset_event hp.mem_left hpf)]
    rw [h1] at hεp
    linarith
  · obtain ⟨i, hi, h⟩ := D.empty
    refine ⟨i, hi, ?_⟩
    rw [h, show A z ∆ ∅ = A z from symmDiff_bot _, ← measureReal_congr he]
    exact (not_lt.mp h0).trans_lt hε

private theorem pair_symmDiff (h : IsEvent m A) (h' : IsEvent m B) :
    ∃ C, IsEvent m C ∧ ∀ a ∈ M.carrier, ∀ b ∈ M.carrier, C (ZFSet.pair a b) = A a ∆ B b := by
  let L (z a : ZFSet.{u}) := ∃ b ∈ M.carrier, z = ZFSet.pair a b
  let R (z b : ZFSet.{u}) := ∃ a ∈ M.carrier, z = ZFSet.pair a b
  have hl : Definable2 M.carrier L := by unfold L; zfdef
  have hr : Definable2 M.carrier R := by unfold R; zfdef
  refine ⟨_, (h.pull hl).symmDiff (h'.pull hr), fun a ha b hb ↦ ?_⟩
  have he : pull M A L (ZFSet.pair a b) = A a := by
    ext r
    refine ⟨fun ⟨c, _, ⟨_, _, h⟩, hr⟩ ↦ ?_, fun h ↦ ⟨a, ha, ⟨b, hb, rfl⟩, h⟩⟩
    rwa [(ZFSet.pair_inj.mp h).1]
  have he' : pull M B R (ZFSet.pair a b) = B b := by
    ext r
    refine ⟨fun ⟨c, _, ⟨_, _, h⟩, hr⟩ ↦ ?_, fun h ↦ ⟨b, hb, ⟨a, ha, rfl⟩, h⟩⟩
    rwa [(ZFSet.pair_inj.mp h).2]
  rw [he, he']

/-- Choose a sequence of approximations to every event simultaneously in the model. -/
theorem DenseEvents.exists_codes (D : DenseEvents m) (h : IsEvent m A) (hZ : Z ∈ M.carrier) :
    ∃ F ∈ M.carrier, ZFSet.IsFunc (ZFSet.prod Z ZFSet.omega) D.codes F ∧
      ∀ᵐ r ∂m.μ, ∀ z ∈ Z, ∀ᶠ n : ℕ in atTop, ∀ c,
        ZFSet.pair (ZFSet.pair z (zfNat n)) c ∈ F → (r ∈ A z ↔ r ∈ D.sets c) := by
  obtain ⟨C, hC, he⟩ := pair_symmDiff h D.event
  obtain ⟨σ, hw⟩ := exists_two_pow M.carrier
  have hσ := hw.mem
  have hc := hC.above 1
  have h1 : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  let R (y c : ZFSet.{u}) := ∃ z ∈ Z, ∃ n ∈ ZFSet.omega.{u}, y = ZFSet.pair z n ∧
    ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair n k ∈ σ ∧ ¬ MeasureAbove m C 1 (ZFSet.pair z c) k (zfNat 1)
  have hr : Definable2 M.carrier R := by unfold R; zfdef [hc]
  have key (z) (hz : z ∈ Z) (n : ℕ) (c) (hc : c ∈ D.codes) :
      R (ZFSet.pair z (zfNat n)) c ↔ m.μ.real (A z ∆ D.sets c) ≤ (2⁻¹ : ℝ) ^ n := by
    have hq : R (ZFSet.pair z (zfNat n)) c ↔
        ¬ MeasureAbove m C 1 (ZFSet.pair z c) (zfNat (2 ^ n)) (zfNat 1) := by
      refine ⟨?_, fun h ↦ ⟨z, hz, _, zfNat_mem_omega n, rfl, _, zfNat_mem_omega _, hw.val n, h⟩⟩
      rintro ⟨z', _, n', _, hp, k, _, hk, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rwa [hw.eq hk] at h
    rw [hq, above_iff, he z (trans hZ hz) c (trans D.mem hc), inv_pow, ← one_div,
      le_div_iff₀' (by positivity)]
    simp
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable (prod_mem hZ omega_mem) D.mem hr
    fun y hy ↦ by
      obtain ⟨z, hz, n, hn, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨i, hi, hε⟩ := D.exists_approx h (trans hZ hz) (ε := (2⁻¹ : ℝ) ^ n) (by positivity)
      exact ⟨i, hi, (key z hz n i hi).mpr hε.le⟩
  have hcount : {z | z ∈ Z}.Countable := M.countable.mono fun _ h ↦ trans hZ h
  refine ⟨F, hF, hf, (ae_ball_iff hcount).mpr fun z hz ↦ ?_⟩
  have hz' (n : ℕ) := ZFSet.pair_mem_prod.mpr ⟨hz, zfNat_mem_omega.{u} n⟩
  let c (n : ℕ) := apply F (ZFSet.pair z (zfNat n))
  have hε (n : ℕ) : m.μ.real (A z ∆ D.sets (c n)) ≤ (2⁻¹ : ℝ) ^ n :=
    (key _ hz n _ (apply_mem_codomain hf (hz' n))).mp (hs _ (hz' n))
  filter_upwards [ae_misses (Eventually.of_forall hε)] with r hr
  filter_upwards [hr] with n hn i hi
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hf) hi
  exact ⟨fun h ↦ by_contra fun h' ↦ hn (.inl ⟨h, h'⟩), fun h ↦
    by_contra fun h' ↦ hn (.inr ⟨h, h'⟩)⟩

end TopologyByExample.Forcing.CaptureSmall
