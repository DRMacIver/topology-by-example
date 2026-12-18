/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableExceptionHedgehog
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Radial convergence in a hedgehog with countable exceptions

If uncountably many arms are occupied, take a point on each of
ω₁ different arms. Otherwise a set approaching the hub must approach
it on one arm, since the lower bounds can be chosen independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter Cardinal

namespace TopologyByExample.IndependentProjection

/-- Distinct indices selected from an uncountable set eventually escape
each countable exception set. -/
theorem escape {ι : Type} {A : Set ι} (ha : ¬A.Countable) :
    ∃ e : OmegaOne → ι, (∀ a, e a ∈ A) ∧
      ∀ D : Set ι, D.Countable → ∀ᶠ a in atTop, e a ∉ D := by
  have hc : #OmegaOne ≤ #A := by
    change #(Ordinal.omega 1).ToType ≤ _
    rw [mk_toType, Ordinal.card_omega, aleph_one_le_iff]
    exact lt_of_not_ge fun h ↦ ha (le_aleph0_iff_set_countable.mp h)
  obtain ⟨e⟩ := hc
  let f := Subtype.val ∘ e
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  refine ⟨f, fun a ↦ (e a).prop, fun D hd ↦ ?_⟩
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hd.preimage hi)
  exact (eventually_gt_atTop b).mono fun _ h hm ↦ h.not_ge (hb hm)

end TopologyByExample.IndependentProjection

namespace TopologyByExample.CountableExceptionHedgehog

private theorem arm_open (i : ℝ) : IsOpenMap (arm i) := by
  intro U hu
  refine ⟨fun j ↦ ?_, fun h ↦ ?_⟩
  · by_cases h : i = j
    · subst j
      have inj : Function.Injective (arm i) := fun _ _ e ↦ (arm_inj.mp e).2
      rwa [preimage_image_eq _ inj]
    have e : arm j ⁻¹' (arm i '' U) = ∅ := eq_empty_of_forall_notMem fun _ ⟨_, _, he⟩ ↦
      h (arm_inj.mp he).1
    rw [e]
    exact isOpen_empty
  obtain ⟨t, -, ht⟩ := h
  exact (arm_ne_hub i t ht).elim

/-- The countable-exception hedgehog is radial. -/
theorem radial : RadialSpace Space := by
  constructor
  intro A z hz
  rcases eq_hub_or_arm z with rfl | ⟨i, t, rfl⟩
  · by_cases h : hub ∈ A
    · exact exists_wellOrdered_subset_of_net (f := fun _ : ℕ ↦ hub) (fun _ ↦ h)
        tendsto_const_nhds
    let J := {i | ∃ t, arm i t ∈ A}
    by_cases hj : J.Countable
    · have hb : ∃ i, ∀ b : ℝ, ∃ t < b, arm i t ∈ A := by
        by_contra! hn
        choose b hb using hn
        let V := {y | ∀ i t, y = arm i t → i ∈ J → t < b i}
        have hv : IsOpen V := by
          constructor
          · intro i
            by_cases hi : i ∈ J
            · have he : arm i ⁻¹' V = Iio (b i) := by
                ext t
                exact ⟨fun hm ↦ hm i t rfl hi, fun ht j u he _ ↦ by
                  obtain ⟨rfl, rfl⟩ := arm_inj.mp he
                  exact ht⟩
              rw [he]
              exact isOpen_Iio
            have he : arm i ⁻¹' V = Set.univ := eq_univ_of_forall fun t j u he hj' ↦
              (hi ((arm_inj.mp he).1.symm ▸ hj')).elim
            rw [he]
            exact isOpen_univ
          intro _
          refine ⟨fun i ↦ ⟨b i, fun t ht j u he _ ↦ ?_⟩, hj.mono ?_⟩
          · obtain ⟨rfl, rfl⟩ := arm_inj.mp he
            exact ht
          rintro i ⟨t, ht⟩
          by_contra hi
          exact ht fun j _ he hj' ↦ (hi ((arm_inj.mp he).1.symm ▸ hj')).elim
        obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp hz V hv
          (fun i t e ↦ (arm_ne_hub i t e.symm).elim)
        rcases eq_hub_or_arm y with rfl | ⟨i, t, rfl⟩
        · exact h hm
        exact hb i t (hy i t rfl ⟨t, hm⟩) hm
      obtain ⟨i, hi⟩ := hb
      choose t ht hm using fun n : ℕ ↦ hi (-(n : ℝ))
      apply exists_wellOrdered_subset_of_net (f := fun n ↦ arm i (t n)) hm
      refine tendsto_nhds.mpr fun U hu hU ↦ ?_
      obtain ⟨M, hM⟩ := (hu.2 hU).1 i
      obtain ⟨n, hn⟩ := exists_nat_gt (-M)
      filter_upwards [eventually_ge_atTop n] with k hk
      exact hM _ ((ht k).trans (by linarith [show (n : ℝ) ≤ k by exact_mod_cast hk]))
    obtain ⟨e, he, hd⟩ := IndependentProjection.escape hj
    choose t ht using (show ∀ a, ∃ t, arm (e a) t ∈ A from he)
    apply exists_wellOrdered_subset_of_net (f := fun a ↦ arm (e a) (t a)) ht
    refine tendsto_nhds.mpr fun U hu hU ↦ ?_
    filter_upwards [hd _ (hu.2 hU).2] with a ha
    exact Classical.byContradiction fun h ↦ ha ⟨t a, h⟩
  have ht : t ∈ closure (arm i ⁻¹' A) := by
    refine mem_closure_iff.mpr fun U hu hU ↦ ?_
    obtain ⟨_, ⟨b, hb, rfl⟩, hm⟩ := mem_closure_iff.mp hz _ (arm_open i U hu)
      (mem_image_of_mem _ hU)
    exact ⟨b, hb, hm⟩
  obtain ⟨u, hu, hc⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ ht
  exact exists_wellOrdered_subset_of_net (f := arm i ∘ u)
    hu ((continuous_arm i).tendsto t |>.comp hc)

end TopologyByExample.CountableExceptionHedgehog
