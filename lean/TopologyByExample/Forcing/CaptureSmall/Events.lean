/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Bounding.Levels
public import TopologyByExample.Forcing.RandomSouslin.Points
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Definable events in a measure representation

An indexed family of events is definable if, up to null sets, membership is decided by a
definable family of downward closed sets of conditions. Such families are closed under Boolean
operations and unions indexed by the model. Their measures can be compared with rational numbers
in the model, including with variable numerators and denominators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel MeasureTheory Filter


variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {A B : ZFSet.{u} → Set m.X} {E Z : ZFSet.{u}}

/-- The event that the generic filter contains a condition paired with `z` in `E`. -/
@[expose] def read (m : MeasureRep.{u, v} M.carrier P) (E z : ZFSet.{u}) : Set m.X :=
  m.event fun p ↦ ZFSet.pair p z ∈ E

/-- Read a set in an extension from the events for its members. -/
theorem exists_read {x : m.X} (hG : IsGeneric P (m.pointFilter x))
    (hZ : Z ∈ M.carrier) {Y : ZFSet.{u}} (hY : Y ∈ (M.extend P hG).carrier) :
    ∃ E ∈ M.carrier, (∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) ∧
      ∀ z ∈ Z, z ∈ Y ↔ x ∈ read m E z := by
  obtain ⟨E, hE, hd, h⟩ := exists_decisions M P hG hY hZ
  refine ⟨E, hE, hd, fun z hz ↦ (h z hz).trans ?_⟩
  exact ⟨fun ⟨p, hp, h⟩ ↦ Set.mem_iUnion₂.mpr ⟨p, ⟨hp.1, h⟩, hp.2⟩, fun h ↦ by
    obtain ⟨p, ⟨hp, h⟩, hx⟩ := Set.mem_iUnion₂.mp h
    exact ⟨p, ⟨hp, hx⟩, h⟩⟩

/-- A family of events represented, up to null sets, by a definable family of downward
closed sets of conditions. -/
def IsEvent (m : MeasureRep.{u, v} M.carrier P) (A : ZFSet.{u} → Set m.X) : Prop :=
  ∃ F, Definable2 M.carrier F ∧ (∀ z ∈ M.carrier, ∀ p q, P.Le q p → F z p → F z q) ∧
    ∀ z ∈ M.carrier, m.event (F z) =ᵐ[m.μ] A z

/-- A relation of decisions gives a definable family of events. -/
theorem isEvent_read (m : MeasureRep.{u, v} M.carrier P) (hE : E ∈ M.carrier)
    (hd : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) :
    IsEvent m (read m E) :=
  ⟨fun z p ↦ ZFSet.pair p z ∈ E, by zfdef, fun z _ p q ↦ hd p q z, fun _ _ ↦ .rfl⟩

namespace IsEvent

/-- Replace the family by regular sets without changing its events modulo null sets. -/
theorem regular (h : IsEvent m A) :
    ∃ F, Definable2 M.carrier F ∧ ∀ z ∈ M.carrier,
      IsRegularSet P (F z) ∧ m.event (F z) =ᵐ[m.μ] A z := by
  obtain ⟨F, hF, hd, he⟩ := h
  let H (z p : ZFSet.{u}) := p ∈ P.P ∧ ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧ F z r
  have hP := P.P_mem
  have hl := definable_le P
  have hH : Definable2 M.carrier H := by unfold H; zfdef [hl, hF]
  refine ⟨H, hH, fun z hz ↦ ⟨⟨by zfdef [hH], ?_, ?_⟩, .trans ?_ (he z hz)⟩⟩
  · exact fun p q hqp h ↦ ⟨hqp.mem_left, fun r hr hrq ↦ h.2 r hr (hrq.trans hqp)⟩
  · intro p hp h
    refine ⟨hp, fun q hq hqp ↦ ?_⟩
    obtain ⟨r, hrq, hr⟩ := h q hqp
    obtain ⟨s, hs, hsr, h⟩ := hr.2 r hr.1 (.refl hr.1)
    exact ⟨s, hs, hsr.trans hrq, h⟩
  · have hFz : Definable1 M.carrier (F z) := by zfdef [hF]
    filter_upwards [m.ae_isGeneric] with x hG
    constructor
    · intro h
      obtain ⟨p, ⟨hp, h⟩, hpx⟩ := Set.mem_iUnion₂.mp h
      obtain ⟨q, hq, hqF, -⟩ := hG.meets_definable_denseBelow
        (p := p) ⟨hp, hpx⟩ hFz h.2
      exact Set.mem_iUnion₂.mpr ⟨q, ⟨hq.1, hqF⟩, hq.2⟩
    · intro h
      obtain ⟨p, ⟨hp, h⟩, hpx⟩ := Set.mem_iUnion₂.mp h
      exact Set.mem_iUnion₂.mpr ⟨p, ⟨hp, hp, fun q hq hqp ↦
        ⟨q, hq, .refl hq, hd z hz p q hqp h⟩⟩, hpx⟩

/-- Replace a family by one agreeing almost everywhere at each index. -/
theorem congr (h : IsEvent m A) (he : ∀ z ∈ M.carrier, A z =ᵐ[m.μ] B z) : IsEvent m B := by
  obtain ⟨F, hF, hd, h⟩ := h
  exact ⟨F, hF, hd, fun z hz ↦ (h z hz).trans (he z hz)⟩

/-- Complementation preserves definability. -/
theorem compl (h : IsEvent m A) : IsEvent m (fun z ↦ (A z)ᶜ) := by
  obtain ⟨F, hF, hr⟩ := h.regular
  have hP := P.P_mem
  have hl := definable_le P
  exact ⟨fun z ↦ Perp P (F z), by unfold Perp; zfdef [hl, hF],
    fun z hz ↦ (hr z hz).1.perp.down, fun z hz ↦
      (m.event_perp (hr z hz).1).trans (hr z hz).2.compl⟩

/-- Intersections preserve definability. -/
theorem inter (h : IsEvent m A) (h' : IsEvent m B) : IsEvent m (fun z ↦ A z ∩ B z) := by
  obtain ⟨F, hF, hr⟩ := h.regular
  obtain ⟨G, hG, hs⟩ := h'.regular
  exact ⟨fun z p ↦ F z p ∧ G z p, by zfdef [hF, hG],
    fun z hz ↦ ((hr z hz).1.and (hs z hz).1).down, fun z hz ↦
      (m.event_and (hr z hz).1 (hs z hz).1).trans ((hr z hz).2.inter (hs z hz).2)⟩

/-- Take unions over all indices in the model satisfying a definable relation. -/
theorem unionOf (h : IsEvent m A) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M.carrier R)
    (he : ∀ z ∈ M.carrier, ∀ x, x ∈ B z ↔ ∃ i ∈ M.carrier, R z i ∧ x ∈ A i) :
    IsEvent m B := by
  obtain ⟨F, hF, hd, h⟩ := h
  refine ⟨fun z p ↦ ∃ i ∈ M.carrier, R z i ∧ F i p, by zfdef [hR, hF], ?_, ?_⟩
  · exact fun _ _ p q hqp ⟨i, hi, hr, h⟩ ↦ ⟨i, hi, hr, hd i hi p q hqp h⟩
  · intro z hz
    filter_upwards [(ae_ball_iff M.countable).mpr h] with x hx
    refine Iff.trans ?_ (he z hz x).symm
    constructor
    · intro h
      obtain ⟨p, ⟨hp, i, hi, hr, h⟩, hpx⟩ := Set.mem_iUnion₂.mp h
      exact ⟨i, hi, hr, (hx i hi).mp (Set.mem_iUnion₂.mpr ⟨p, ⟨hp, h⟩, hpx⟩)⟩
    · rintro ⟨i, hi, hr, h⟩
      obtain ⟨p, ⟨hp, h⟩, hpx⟩ := Set.mem_iUnion₂.mp ((hx i hi).mpr h)
      exact Set.mem_iUnion₂.mpr ⟨p, ⟨hp, i, hi, hr, h⟩, hpx⟩


/-- For almost every point, the trace of a definable family of events on a set of indices
belongs to the generic extension. -/
theorem trace (h : IsEvent m A) (hZ : Z ∈ M.carrier) :
    ∀ᵐ x ∂m.μ, ∀ hG : IsGeneric P (m.pointFilter x),
      ZFSet.sep (fun z ↦ x ∈ A z) Z ∈ (M.extend P hG).carrier := by
  obtain ⟨F, hF, -, h⟩ := h
  let R := ZFSet.pairSep F Z P.P
  have hR : R ∈ M.carrier := pairSep_mem hF hZ P.P_mem
  filter_upwards [(ae_ball_iff M.countable).mpr h] with x hx hG
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hG' : genericSet P (m.pointFilter x) ∈ (M.extend P hG).carrier :=
    genericSet_mem_genericExtension P hG.toIsFilter
  have hR' := hsub hR
  have he : ZFSet.sep (fun z ↦ x ∈ A z) Z =
      ZFSet.sep (fun z ↦ ∃ p ∈ genericSet P (m.pointFilter x), ZFSet.pair z p ∈ R) Z := by
    ext z
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ ?_
    rw [← hx z (trans hZ hz)]
    constructor
    · intro h
      obtain ⟨p, ⟨hp, h⟩, hpx⟩ := Set.mem_iUnion₂.mp h
      exact ⟨p, (mem_genericSet hG.subset).mpr ⟨hp, hpx⟩,
        Filling.pair_mem_pairSep.mpr ⟨hz, hp, h⟩⟩
    · rintro ⟨p, hp, h⟩
      obtain ⟨hp, hpx⟩ := (mem_genericSet hG.subset).mp hp
      exact Set.mem_iUnion₂.mpr ⟨p, ⟨hp, (Filling.pair_mem_pairSep.mp h).2.2⟩, hpx⟩
  rw [he]
  exact sep_mem_of_definable (by zfdef) (hsub hZ)

end IsEvent

/-- The measure of event `z` exceeds `b * j / k`, in a form with set-valued parameters. -/
@[expose] def MeasureAbove (m : MeasureRep.{u, v} M.carrier P) (A : ZFSet.{u} → Set m.X) (b : ℕ)
    (z k j : ZFSet.{u}) : Prop :=
  ∃ K J : ℕ, k = zfNat K ∧ j = zfNat J ∧ (b : ℝ) * J < K * m.μ.real (A z)

/-- Interpret a comparison at natural number arguments. -/
theorem above_iff {b k j : ℕ} {z : ZFSet.{u}} :
    MeasureAbove m A b z (zfNat k) (zfNat j) ↔ (b : ℝ) * j < k * m.μ.real (A z) := by
  refine ⟨fun ⟨K, J, hk, hj, h⟩ ↦ ?_, fun h ↦ ⟨k, j, rfl, rfl, h⟩⟩
  rwa [zfNat_injective hk, zfNat_injective hj]

private theorem condition_le (m : MeasureRep.{u, v} M.carrier P) (b : ℕ) :
    Definable3 M.carrier (fun p k j ↦ p ∈ P.P ∧ ∃ K J : ℕ,
      k = zfNat K ∧ j = zfNat J ∧ (K : ℝ) * m.μ.real (m.c p) ≤ b * J) := by
  have h := ((m.compare b).reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | _ => 3)).spec P.one_mem
  refine h.of_iff fun ρ _ ↦ ?_
  change (ρ 0 ∈ P.P ∧ P.one ∈ P.P ∧ ∃ K J : ℕ, ρ 1 = zfNat K ∧ ρ 2 = zfNat J ∧
    (K : ℝ) * m.μ.real (m.c (ρ 0)) ≤ b * J * m.μ.real (m.c P.one)) ↔ _
  simp only [P.one_mem_P, m.measure_one, mul_one, true_and]

/-- Rational lower cuts of measures of definable events are definable. -/
theorem IsEvent.above (h : IsEvent m A) (b : ℕ) : Definable3 M.carrier (MeasureAbove m A b) := by
  obtain ⟨F, hF, hr⟩ := h.regular
  have hc := condition_le m b
  have hP := P.P_mem
  let D (p k j : ZFSet.{u}) := p ∈ P.P ∧ ∃ K J : ℕ, k = zfNat K ∧ j = zfNat J ∧
    (K : ℝ) * m.μ.real (m.c p) ≤ b * J
  have hd : Definable3 M.carrier D := hc
  have hdef : Definable3 M.carrier (fun z k j ↦ k ∈ ZFSet.omega.{u} ∧ j ∈ ZFSet.omega.{u} ∧
      ∃ p ∈ P.P, F z p ∧ ¬ D p k j) := by zfdef [hF, hd]
  refine hdef.of_iff fun ρ hρ ↦ ?_
  change (ρ 1 ∈ ZFSet.omega ∧ ρ 2 ∈ ZFSet.omega ∧ ∃ p ∈ P.P, F (ρ 0) p ∧ ¬ D p (ρ 1) (ρ 2)) ↔
    MeasureAbove m A b (ρ 0) (ρ 1) (ρ 2)
  have key (k j : ℕ) : MeasureAbove m A b (ρ 0) (zfNat k) (zfNat j) ↔
      ∃ p ∈ P.P, F (ρ 0) p ∧ ¬ D p (zfNat k) (zfNat j) := by
    rw [above_iff, ← measureReal_congr (hr _ (hρ 0)).2, ← Nat.cast_mul,
      ← MeasureRep.prob, m.lt_prob_iff (hr _ (hρ 0)).1, Nat.cast_mul]
    refine exists_congr fun p ↦ and_congr_right fun hp ↦ and_congr_right fun _ ↦ ?_
    rw [lt_iff_not_ge]
    refine not_congr ⟨fun h ↦ ⟨hp, k, j, rfl, rfl, h⟩, ?_⟩
    rintro ⟨-, K, J, hk, hj, h⟩
    rwa [zfNat_injective hk, zfNat_injective hj]
  constructor
  · rintro ⟨hk, hj, h⟩
    obtain ⟨k, hk⟩ := mem_omega_iff.mp hk
    obtain ⟨j, hj⟩ := mem_omega_iff.mp hj
    rw [hk, hj, key]
    rwa [hk, hj] at h
  · intro h
    have h' := h
    obtain ⟨k, j, hk, hj, -⟩ := h'
    rw [hk, hj] at h ⊢
    exact ⟨zfNat_mem_omega _, zfNat_mem_omega _, (key k j).mp h⟩

private theorem mul_lt_iff_exists {a c : ℝ} (hc : 0 ≤ c) (b : ℕ) :
    (b : ℝ) * c < a ↔ ∃ k j : ℕ, (b : ℝ) * j < k * a ∧ ¬ (1 : ℝ) * j < k * c := by
  have hb := Nat.cast_nonneg (α := ℝ) b
  constructor
  · intro h
    obtain ⟨k, hk⟩ := exists_nat_gt (b / (a - b * c))
    have hk' := (div_lt_iff₀ (sub_pos.mpr h)).mp hk
    refine ⟨k, ⌈k * c⌉₊, ?_, ?_⟩
    · have hceil := Nat.ceil_lt_add_one (mul_nonneg (Nat.cast_nonneg k) hc)
      nlinarith [mul_le_mul_of_nonneg_left hceil.le hb]
    · rw [one_mul, not_lt]
      exact Nat.le_ceil _
  · rintro ⟨k, j, h, h'⟩
    rw [one_mul, not_lt] at h'
    by_contra! hle
    have hk := Nat.cast_nonneg (α := ℝ) k
    nlinarith [mul_le_mul_of_nonneg_left h' hb, mul_le_mul_of_nonneg_left hle hk]

/-- Compare the measures of two definable families of events. -/
theorem IsEvent.greater (h : IsEvent m A) (h' : IsEvent m B) (b : ℕ) :
    Definable1 M.carrier (fun z ↦ (b : ℝ) * m.μ.real (B z) < m.μ.real (A z)) := by
  have hA := h.above b
  have hB := h'.above 1
  have hd : Definable1 M.carrier (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
      MeasureAbove m A b z k j ∧ ¬ MeasureAbove m B 1 z k j) := by zfdef [hA, hB]
  refine hd.of_iff fun ρ _ ↦ ?_
  beta_reduce
  rw [mul_lt_iff_exists measureReal_nonneg]
  constructor
  · rintro ⟨k, hk, j, hj, h, h'⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨k, j, above_iff.mp h, by simpa only [above_iff, Nat.cast_one] using h'⟩
  · rintro ⟨k, j, h, h'⟩
    exact ⟨_, zfNat_mem_omega k, _, zfNat_mem_omega j, above_iff.mpr h,
      by simpa only [above_iff, Nat.cast_one] using h'⟩

/-- Union of the events at the indices related to a parameter in the model. -/
@[expose] def pull {α : Type v} (M : CTM.{u}) (A : ZFSet.{u} → Set α)
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (z : ZFSet.{u}) : Set α :=
  {x | ∃ i ∈ M.carrier, R z i ∧ x ∈ A i}

/-- A definable relation pulls a definable family of events back to a definable family. -/
theorem IsEvent.pull (h : IsEvent m A) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M.carrier R) : IsEvent m (pull M A R) :=
  h.unionOf hR fun _ _ _ ↦ Iff.rfl

/-- Pullbacks of measurable events remain measurable because the ground model is countable. -/
theorem measurableSet_pull {α : Type v} [MeasurableSpace α] {A : ZFSet.{u} → Set α}
    (h : ∀ z, MeasurableSet (A z)) {R : ZFSet.{u} → ZFSet.{u} → Prop} (z : ZFSet.{u}) :
    MeasurableSet (pull M A R z) := by
  have he : pull M A R z = ⋃ i ∈ {i | i ∈ M.carrier ∧ R z i}, A i := by
    ext x
    exact ⟨fun ⟨i, hi, hr, hx⟩ ↦ Set.mem_iUnion₂.mpr ⟨i, ⟨hi, hr⟩, hx⟩, fun h ↦ by
      obtain ⟨i, ⟨hi, hr⟩, hx⟩ := Set.mem_iUnion₂.mp h
      exact ⟨i, hi, hr, hx⟩⟩
  rw [he]
  exact MeasurableSet.biUnion (M.countable.mono fun _ h ↦ h.1) fun i _ ↦ h i

end TopologyByExample.Forcing.CaptureSmall
