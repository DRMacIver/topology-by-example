/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Precaliber.Toolkit
public import TopologyByExample.Forcing.RandomSouslin.Points
import TopologyByExample.Forcing.FiniteNorm.Decide

/-!
# Conditions of large measure

Let the conditions of a poset be represented by sets of positive measure. A bound `2⁻ⁿ` for the
measure of the union of an open set of conditions is expressed in the ground model by one condition
of this measure below which the open set is dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.MeasureRep

open TransitiveModel MeasureTheory FilterMiller CccPrecaliber

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)

/-- The measure of the condition `r` is at least `2⁻ⁿ`. -/
@[expose] def Heavy (n : ℕ) (r : ZFSet.{u}) : Prop := (1 : ℝ) ≤ 2 ^ n * m.μ.real (m.c r)

private theorem measure_one : m.μ.real (m.c P.one) = 1 := by
  have h : ∀ᵐ x ∂m.μ, x ∈ m.c P.one := by
    filter_upwards [m.ae_isGeneric] with x hx using hx.one_mem.2
  have h' : m.c P.one =ᵐ[m.μ] Set.univ := by
    filter_upwards [h] with x hx using iff_true_intro hx
  rw [measureReal_congr h', probReal_univ]

theorem heavy_iff {n : ℕ} {r : ZFSet.{u}} : m.Heavy n r ↔ (2 ^ n : ℝ)⁻¹ ≤ m.μ.real (m.c r) := by
  rw [Heavy, inv_le_iff_one_le_mul₀ (by positivity)]
  exact iff_of_eq (by rw [mul_comm])

/-- Having at least a given measure is definable in the ground model. -/
theorem definable2_heavy :
    Definable2 M.carrier (fun r n ↦ r ∈ P.P ∧ m.Heavy (de ℕ n) r) := by
  have h1 : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  have h : DefinablePred M.carrier (fun ρ ↦ ρ 0 ∈ P.P ∧ ∃ b : ℕ, ρ 1 = zfNat b ∧
      (1 : ℝ) ≤ b * m.μ.real (m.c (ρ 0))) := by
    refine DefinablePred.of_iff ((((m.compare 1).reindex
      (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).spec P.one_mem).spec h1) fun ρ _ ↦ ?_
    change (P.one ∈ P.P ∧ ρ 0 ∈ P.P ∧ ∃ a b : ℕ, zfNat 1 = zfNat a ∧ ρ 1 = zfNat b ∧
      (a : ℝ) * m.μ.real (m.c P.one) ≤ (1 : ℕ) * b * m.μ.real (m.c (ρ 0))) ↔ _
    rw [m.measure_one, and_iff_right P.one_mem_P]
    refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro ⟨a, b, ha, hb, h⟩
      obtain rfl := zfNat_injective ha
      exact ⟨b, hb, by simpa using h⟩
    · rintro ⟨b, hb, h⟩
      exact ⟨1, b, rfl, hb, by simpa using h⟩
  have h2 : Definable2 M.carrier (fun r y ↦ r ∈ P.P ∧ ∃ b : ℕ, y = zfNat b ∧
      (1 : ℝ) ≤ b * m.μ.real (m.c r)) := h
  have h3 : DefTerm M.carrier (fun ρ ↦ en (2 ^ de ℕ (ρ 1))) :=
    .en (.pow (.const 2) (.ofDef (.var 1)))
  have he (n : ℕ) : en.{u} n = zfNat n := rfl
  refine (Definable2.app h2 (.var 0) h3).of_iff fun ρ _ ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨b, hb, h⟩
    obtain rfl := zfNat_injective ((he _).symm.trans hb)
    simpa [Heavy] using h
  · exact ⟨2 ^ de ℕ (ρ 1), he _, by simpa [Heavy] using h⟩

/-- The conditions below which the set `D` is dense. -/
@[expose] def DenseIn (P : ForcingPoset M.carrier) (D : ZFSet.{u} → Prop) (r : ZFSet.{u}) : Prop :=
  r ∈ P.P ∧ ∀ s ∈ P.P, P.Le s r → ∃ t ∈ P.P, P.Le t s ∧ D t

variable {D : ZFSet.{u} → Prop}

theorem definable_denseIn (hD : Definable1 M.carrier D) : Definable1 M.carrier (DenseIn P D) := by
  have hP := P.P_mem
  unfold DenseIn
  zfdef [hD, definable_le P]

theorem isRegularSet_denseIn (hD : Definable1 M.carrier D) :
    IsRegularSet P (DenseIn P D) where
  definable := definable_denseIn hD
  down p q hq h := ⟨hq.mem_left, fun s hs hsq ↦ h.2 s hs (hsq.trans hq)⟩
  up p hp h := ⟨hp, fun s hs hsp ↦ by
    obtain ⟨r, hrs, hr⟩ := h s hsp
    obtain ⟨t, ht, htr, hDt⟩ := hr.2 r hrs.mem_left (.refl hrs.mem_left)
    exact ⟨t, ht, htr.trans hrs, hDt⟩⟩

theorem mem_event {x : m.X} : x ∈ m.event D ↔ ∃ q ∈ P.P, D q ∧ x ∈ m.c q := by
  simp only [event, Set.mem_iUnion, Set.mem_ofPred, exists_prop, and_assoc]

/-- The closure of an open set of conditions represents the same event almost everywhere. -/
theorem ae_event_denseIn (hD : Definable1 M.carrier D) (hd : ∀ p q, P.Le q p → D p → D q) :
    ∀ᵐ x ∂m.μ, x ∈ m.event (DenseIn P D) ↔ x ∈ m.event D := by
  have hP := P.P_mem
  filter_upwards [m.ae_isGeneric] with x hx
  rw [mem_event, mem_event]
  constructor
  · rintro ⟨r, hr, h, hxr⟩
    have hrM := trans hP hr
    let A := ZFSet.sep (fun q ↦ D q ∨ ∀ s ∈ P.P, P.Le s q → ¬ P.Le s r) P.P
    have hA : A ∈ M.carrier := sep_mem_of_definable (by zfdef [hD, definable_le P]) hP
    obtain ⟨q, hqx, hq⟩ := hx.meets_dense A hA fun p hp ↦ by
      by_cases h' : ∃ s ∈ P.P, P.Le s p ∧ P.Le s r
      · obtain ⟨s, hs, hsp, hsr⟩ := h'
        obtain ⟨t, ht, hts, hDt⟩ := h.2 s hs hsr
        exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, .inl hDt⟩, hts.trans hsp⟩
      · push Not at h'
        exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr h'⟩, .refl hp⟩
    obtain ⟨hqP, hq | hq⟩ := ZFSet.mem_sep.mp hq
    · exact ⟨q, hqP, hq, hqx.2⟩
    · obtain ⟨s, hs, hsq, hsr⟩ := hx.directed (p := q) (q := r) hqx ⟨hr, hxr⟩
      exact (hq s hs.1 hsq hsr).elim
  · rintro ⟨r, hr, h, hxr⟩
    exact ⟨r, hr, ⟨hr, fun s hs hsr ↦ ⟨s, hs, .refl hs, hd _ _ hsr h⟩⟩, hxr⟩

/-- An event of large measure below `p` is dense below a condition of this measure. -/
theorem exists_heavy (hD : Definable1 M.carrier D) (hd : ∀ p q, P.Le q p → D p → D q)
    {p : ZFSet.{u}} (hp : p ∈ P.P) {n : ℕ}
    (h : (2 ^ n : ℝ)⁻¹ < m.μ.real (m.c p ∩ m.event D)) :
    ∃ r, P.Le r p ∧ DenseIn P D r ∧ m.Heavy n r := by
  have he : m.μ.real (m.c p ∩ m.event (DenseIn P D)) = m.μ.real (m.c p ∩ m.event D) := by
    refine measureReal_congr ?_
    filter_upwards [m.ae_event_denseIn hD hd] with x hx
    exact and_congr_right fun _ ↦ hx
  obtain ⟨r, hrp, hr, h'⟩ := m.exists_approx (isRegularSet_denseIn hD) hp
    (he ▸ (by positivity : (0 : ℝ) < (2 ^ n)⁻¹).trans h) (sub_pos.mpr h)
  refine ⟨r, hrp, hr, m.heavy_iff.mpr ?_⟩
  have h1 : m.μ.real (m.c p ∩ m.event (DenseIn P D)) ≤
      m.μ.real ((m.c p ∩ m.event (DenseIn P D)) \ m.c r) + m.μ.real (m.c r) :=
    (measureReal_mono fun x hx ↦ by
      by_cases h : x ∈ m.c r
      exacts [.inr h, .inl ⟨hx, h⟩]).trans (measureReal_union_le _ _)
  rw [he] at h1
  linarith

/-- An event which is dense below a condition has at least its measure. -/
theorem heavy_le (hD : Definable1 M.carrier D) (hd : ∀ p q, P.Le q p → D p → D q)
    {p r : ZFSet.{u}} (hr : P.Le r p) (h : DenseIn P D r) {n : ℕ} (hn : m.Heavy n r) :
    (2 ^ n : ℝ)⁻¹ ≤ m.μ.real (m.c p ∩ m.event D) := by
  refine (m.heavy_iff.mp hn).trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_))
  filter_upwards [m.ae_event_denseIn hD hd] with x hx hxr
  exact ⟨m.mono _ _ hr hxr, hx.mp (m.mem_event.mpr ⟨r, hr.mem_left, h, hxr⟩)⟩

/-- If every condition of large measure below `p` has an extension in the open set, then the part
of `p` outside its event is small. -/
theorem compl_le (hD : Definable1 M.carrier D) (hd : ∀ p q, P.Le q p → D p → D q)
    {p : ZFSet.{u}} (hp : p ∈ P.P) {n : ℕ}
    (h : ∀ r, P.Le r p → m.Heavy n r → ∃ q ∈ P.P, P.Le q r ∧ D q) :
    m.μ.real (m.c p \ m.event D) ≤ (2 ^ n : ℝ)⁻¹ := by
  by_contra! hlt
  have he : m.μ.real (m.c p \ m.event (DenseIn P D)) = m.μ.real (m.c p \ m.event D) := by
    refine measureReal_congr ?_
    filter_upwards [m.ae_event_denseIn hD hd] with x hx
    exact and_congr_right fun _ ↦ not_congr hx
  obtain ⟨r, hrp, hr, h'⟩ := m.exists_approx_perp (isRegularSet_denseIn hD) hp
    (he ▸ (by positivity : (0 : ℝ) < (2 ^ n)⁻¹).trans hlt) (sub_pos.mpr hlt)
  have h1 : m.μ.real (m.c p \ m.event (DenseIn P D)) ≤
      m.μ.real ((m.c p \ m.event (DenseIn P D)) \ m.c r) + m.μ.real (m.c r) :=
    (measureReal_mono fun x hx ↦ by
      by_cases h : x ∈ m.c r
      exacts [.inr h, .inl ⟨hx, h⟩]).trans (measureReal_union_le _ _)
  rw [he] at h1
  obtain ⟨q, hq, hqr, hDq⟩ := h r hrp (m.heavy_iff.mpr (by linarith))
  exact hr.2 q hq hqr ⟨hq, fun s hs hsq ↦ ⟨s, hs, .refl hs, hd _ _ hsq hDq⟩⟩

/-- If the part of `p` outside the event of an open set is small, then every condition of large
measure below `p` has an extension in the open set. -/
theorem exists_of_compl_lt (hD : Definable1 M.carrier D) (hd : ∀ p q, P.Le q p → D p → D q)
    {p r : ZFSet.{u}} {n : ℕ} (h : m.μ.real (m.c p \ m.event D) < (2 ^ n : ℝ)⁻¹) (hr : P.Le r p)
    (hn : m.Heavy n r) : ∃ q ∈ P.P, P.Le q r ∧ D q := by
  by_contra! hno
  have hperp : Perp P (DenseIn P D) r := ⟨hr.mem_left, fun q hq hqr hq' ↦ by
    obtain ⟨t, ht, htq, hDt⟩ := hq'.2 q hq (.refl hq)
    exact hno t ht (htq.trans hqr) hDt⟩
  have h0 := m.null_inter_event (isRegularSet_denseIn hD) hperp
  have h0 : ∀ᵐ x ∂m.μ, x ∉ m.c r ∩ m.event (DenseIn P D) :=
    measure_eq_zero_iff_ae_notMem.mp ((measureReal_eq_zero_iff (measure_ne_top _ _)).mp h0)
  refine h.not_ge ((m.heavy_iff.mp hn).trans
    (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)))
  filter_upwards [m.ae_event_denseIn hD hd, h0] with x hx h0 hxr
  exact ⟨m.mono _ _ hr hxr, fun h ↦ h0 ⟨hxr, hx.mpr h⟩⟩

end TopologyByExample.Forcing.MeasureRep
