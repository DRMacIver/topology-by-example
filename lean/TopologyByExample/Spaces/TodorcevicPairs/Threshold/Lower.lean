/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Threshold.Properties

/-!
# Density and subcovers in the lower power

A left-separated or right-separated sequence of length 𝔟 would contradict
the existence of mutual pairs. When 𝔟 = ℵ₁ the lower power is hereditarily
separable and hereditarily Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Order Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.TodorcevicPairs.Threshold

local notation "Γ" => BoundingIndex
variable {n : ℕ}

private def Mutual (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (x : Γ → X) (U : Γ → Set X), (∀ a, U a ∈ 𝓝 (x a)) →
    ∃ a b, a ≠ b ∧ x a ∈ U b ∧ x b ∈ U a

private theorem Mutual.subtype {X : Type} [TopologicalSpace X] (h : Mutual X) (S : Set X) :
    Mutual S := by
  intro x U hu
  have hp (a : Γ) : ∃ V ∈ 𝓝 (x a).val, Subtype.val ⁻¹' V ⊆ U a := by
    have h' := hu a
    rw [IsEmbedding.subtypeVal.nhds_eq_comap] at h'
    exact Filter.mem_comap.mp h'
  choose V hv hs using hp
  obtain ⟨a, b, hne, ha, hb⟩ := h (fun a ↦ (x a).val) V hv
  exact ⟨a, b, hne, hs b ha, hs a hb⟩

private theorem Mutual.small_density {X : Type} [TopologicalSpace X] (h : Mutual X) :
    Cardinals.density X < boundingNumber := by
  by_contra! hd
  have hstep (a : Γ) (old : Iio a → X) : ∃ x, x ∉ closure (range old) := by
    by_contra! hdense
    exact hd.not_gt ((Cardinals.density_le_of_dense (show Dense (range old) from hdense)).trans_lt
      (max_lt aleph0_lt_boundingNumber (mk_range_le.trans_lt (cardinal_initial_boundingIndex a))))
  let x : Γ → X := wellFounded_lt.fix fun a old ↦
    (hstep a (fun b ↦ old b.val b.property)).choose
  let U (a : Γ) := (closure (range fun b : Iio a ↦ x b.val))ᶜ
  have hm (a : Γ) : U a ∈ 𝓝 (x a) := by
    have he : x a = (hstep a (fun b ↦ x b.val)).choose := wellFounded_lt.fix_eq _ _
    rw [he]
    exact isClosed_closure.isOpen_compl.mem_nhds (hstep a (fun b ↦ x b.val)).choose_spec
  have hn {a b : Γ} (hab : a < b) : x a ∉ U b :=
    fun ha ↦ ha (subset_closure ⟨⟨a, hab⟩, rfl⟩)
  obtain ⟨a, b, hne, ha, hb⟩ := h x U hm
  exact (lt_or_gt_of_ne hne).elim (fun l ↦ hn l ha) (fun l ↦ hn l hb)

/-- Each subspace of the lower power has density below the bounding number. -/
theorem density_subspace (S : Set (Fin n → Space n)) :
    Cardinals.density S < boundingNumber :=
  ((show Mutual (Fin n → Space n) from mutual_pair).subtype S).small_density

/-- An open cover of any subset of the lower power admits a subcover smaller
than the bounding number. -/
theorem small_subcover {I : Type} (S : Set (Fin n → Space n))
    (U : I → Set (Fin n → Space n)) (ho : ∀ i, IsOpen (U i)) (hc : S ⊆ ⋃ i, U i) :
    ∃ t : Set I, #t < boundingNumber ∧ S ⊆ ⋃ i ∈ t, U i := by
  by_contra! hn
  let P := {p : (Fin n → Space n) × I // p.1 ∈ S ∧ p.1 ∈ U p.2}
  have hstep (a : Γ) (old : Iio a → P) :
      ∃ p : P, ∀ b, p.val.1 ∉ U (old b).val.2 := by
    let f (b : Iio a) := (old b).val.2
    obtain ⟨x, hx, h⟩ := not_subset.mp (hn (range f)
      (mk_range_le.trans_lt (cardinal_initial_boundingIndex a)))
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
    exact ⟨⟨(x, i), hx, hi⟩, fun b hxb ↦ h (mem_iUnion₂.mpr ⟨_, mem_range_self b, hxb⟩)⟩
  let p : Γ → P := wellFounded_lt.fix fun a old ↦
    (hstep a (fun b ↦ old b.val b.property)).choose
  have hbad {a b : Γ} (hab : a < b) : (p b).val.1 ∉ U (p a).val.2 := by
    have he : p b = (hstep b (fun c ↦ p c.val)).choose := wellFounded_lt.fix_eq _ _
    rw [he]
    exact (hstep b (fun c ↦ p c.val)).choose_spec ⟨a, hab⟩
  obtain ⟨a, b, hne, ha, hb⟩ :=
    mutual_pair (fun a ↦ (p a).val.1) (fun a ↦ U (p a).val.2)
      (fun a ↦ (ho _).mem_nhds (p a).property.2)
  exact (lt_or_gt_of_ne hne).elim (fun l ↦ hbad l hb) (fun l ↦ hbad l ha)

/-- Under 𝔟 = ℵ₁ the lower power is hereditarily separable. -/
theorem hereditarilySeparable_power (n : ℕ) (hb : boundingNumber = ℵ₁) :
    HereditarilySeparableSpace (Fin n → Space n) := by
  refine ⟨fun S ↦ Cardinals.density_eq_aleph0_iff.mp (le_antisymm ?_
    (Cardinals.aleph0_le_density S))⟩
  exact lt_aleph_one_iff.mp ((density_subspace S).trans_eq hb)

/-- Under 𝔟 = ℵ₁ the lower power is hereditarily Lindelöf. -/
theorem hereditarilyLindelof_power (n : ℕ) (hb : boundingNumber = ℵ₁) :
    HereditarilyLindelofSpace (Fin n → Space n) := by
  refine ⟨fun S _ ↦ isLindelof_iff_countable_subcover.mpr fun U ho hc ↦ ?_⟩
  obtain ⟨t, ht, h⟩ := small_subcover S U ho hc
  exact ⟨t, le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp (ht.trans_eq hb)), h⟩

/-- In positive dimension the space itself already has small density. -/
theorem density (hn : 0 < n) : Cardinals.density (Space n) < boundingNumber := by
  apply Mutual.small_density
  intro x U hU
  let i : Fin n := ⟨0, hn⟩
  exact mutual_pair (fun a _ ↦ x a) (fun a ↦ (fun y ↦ y i) ⁻¹' U a)
    (fun a ↦ (continuous_apply i).continuousAt (hU a))

private theorem metric_weight {X : Type} [MetricSpace X] :
    Cardinals.weight X ≤ Cardinals.density X := by
  obtain ⟨D, hd, hc⟩ := Cardinals.exists_dense_mk_le_density X
  let W (p : D × ℕ) := Metric.ball p.1.val (1 / (p.2 + 1 : ℝ))
  have hb : IsTopologicalBasis (range W) := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨p, rfl⟩
      exact Metric.isOpen_ball
    · intro x U hx hu
      obtain ⟨ε, he, hs⟩ := Metric.isOpen_iff.mp hu x hx
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt (half_pos he)
      have hpos : 0 < 1 / (m + 1 : ℝ) := by positivity
      obtain ⟨y, hy, hd'⟩ := hd.exists_dist_lt x hpos
      refine ⟨W (⟨y, hy⟩, m), mem_range_self _, hd', fun z hz ↦ hs ?_⟩
      change dist z y < 1 / (m + 1 : ℝ) at hz
      rw [Metric.mem_ball, dist_comm]
      exact (dist_triangle x y z).trans_lt ((add_lt_add (hd'.trans hm)
        ((dist_comm y z).trans_lt (hz.trans hm))).trans_eq (add_halves ε))
  apply (Cardinals.weight_le_iff (Cardinals.aleph0_le_density _)).mpr
  refine ⟨_, hb, mk_range_le.trans ?_⟩
  rw [mk_prod, lift_uzero, lift_uzero, mk_nat]
  exact (mul_le_mul' hc (Cardinals.aleph0_le_density X)).trans_eq
    (mul_eq_self (Cardinals.aleph0_le_density X))

/-- For every positive parameter the weight exceeds the density, ruling out
metrizability. -/
theorem not_metrizable (hn : 0 < n) : ¬MetrizableSpace (Space n) := by
  intro h
  let := metrizableSpaceMetric (Space n)
  exact (density hn).not_ge ((weight n).symm.trans_le metric_weight)

end TopologyByExample.TodorcevicPairs.Threshold
