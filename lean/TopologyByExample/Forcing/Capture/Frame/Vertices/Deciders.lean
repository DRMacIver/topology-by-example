/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Rectangles
public import TopologyByExample.Forcing.PartitionForcing.Table

/-!
# Predense sets of decisions

Below a fixed tuple, use all conditions deciding a table entry. Add all
conditions incompatible with that tuple to obtain a predense set in the
whole power. These families can be collected inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I A J p X D j E d : ZFSet.{u}} {l : ℕ}

/-- Collect a definable family of subsets into an internal function. -/
theorem collect_sets {R : ZFSet.{u} → ZFSet.{u} → Prop} (hi : I ∈ V)
    (ha : A ∈ V) (hr : Definable2 V R) :
    ∃ E ∈ V, ZFSet.IsFunc I (powersetIn V A) E ∧
      ∀ i ∈ I, ∀ x, x ∈ apply E i ↔ x ∈ A ∧ R i x := by
  have hd : Definable2 V fun i Y ↦ ∀ x ∈ A, x ∈ Y ↔ R i x := by zfdef [hr]
  obtain ⟨E, he, hef, h⟩ := exists_selector_of_definable hi (powersetIn_mem ha) hd
    fun i hii ↦ by
      have hiv := trans hi hii
      have hri : Definable1 V (R i) := by zfdef [hr]
      have hy := sep_mem_of_definable hri ha
      exact ⟨_, (mem_powersetIn ha).mpr ⟨hy, ZFSet.sep_subset⟩,
        fun _ hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩
  refine ⟨_, he, hef, fun i hii x ↦ ?_⟩
  have hsub := ((mem_powersetIn ha).mp (apply_mem_codomain hef hii)).2
  exact ⟨fun hx ↦ ⟨hsub hx, (h _ hii _ (hsub hx)).mp hx⟩, fun e ↦ (h _ hii _ e.1).mpr e.2⟩

/-- A condition decides a value or is incompatible with the starting tuple. -/
def Decider (J m p X D j d : ZFSet.{u}) : Prop :=
  (∃ x ∈ X, ZFSet.pair d (ZFSet.pair j x) ∈ D) ∨ ¬ Compatible J m d p

/-- The decisions for a fixed table form an internal sequence of predense sets. -/
theorem deciders (hj : Forest V J) (hD : Table (hj.power l) p X D)
    (hp : p ∈ (hj.power l).P) :
    ∃ E ∈ V, ∀ j ∈ ZFSet.omega.{u}, Predense J (zfNat l) (apply E j) ∧
      ∀ d ∈ apply E j, Decider J (zfNat l) p X D j d := by
  have hv := hj.mem
  have hm := trans (omega_mem (M := V)) (zfNat_mem_omega l)
  have hpv := trans (hj.power l).P_mem hp
  have hx := hD.set
  have hd := hD.mem
  have hr : Definable2 V (Decider J (zfNat l) p X D) := by
    unfold Decider Compatible
    zfdef [definable_common, def_app, app_mem]
  obtain ⟨E, he, -, h⟩ := collect_sets omega_mem (hj.power l).P_mem hr
  refine ⟨E, he, fun j hj' ↦ ⟨⟨fun d hd ↦ hj.mem_power.mp ((h _ hj' d).mp hd).1,
    fun q hq ↦ ?_⟩, fun d hd ↦ ((h _ hj' d).mp hd).2⟩⟩
  by_cases hc : Compatible J (zfNat l) q p
  · obtain ⟨r, -, hrq, hrp⟩ := (hj.compat_iff hq (hj.mem_power.mp hp)).mpr hc
    obtain ⟨t, htr, x, hx⟩ := hD.dense _ hj' _ hrp
    have htq := htr.trans hrq
    refine ⟨t, (h _ hj' t).mpr ⟨htq.mem_left, .inl ⟨_, (hD.sub _ _ _ hx).2.2, hx⟩⟩,
      fun i hi ↦ ?_⟩
    have ht := hj.le_iff.mp htq
    exact ⟨_, apply_mem_codomain ht.1 hi, ht.2.2 _ hi, fun _ h ↦ h⟩
  exact ⟨q, (h _ hj' q).mpr ⟨hj.mem_power.mpr hq, .inr hc⟩, compatible_self hq⟩

end TopologyByExample.Forcing.CaptureVertices
