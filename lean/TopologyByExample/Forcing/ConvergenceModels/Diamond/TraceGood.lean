/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Quotient
public import TopologyByExample.Forcing.SouslinFree.Countable.Requirements
public import TopologyByExample.Forcing.Unpredictable.Extend
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Closure
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Conditions which meet external sets of conditions of a submodel

Let `N` be a countable elementary submodel which contains an iteration, and let countably many sets
of pairs `(t, u)` be given, where `t` is a condition of `N` and `u` a condition of an early stage.
These sets need not belong to `N`. A condition `q` of the stage `k` is good if below `q`, for each
condition `a` of `N` with generic restriction to `k`, each of the given sets has a member `(t, u)`
such that `t` extends `a` and the restrictions of `t` and `u` to `k` are generic. We describe this
by generic filters. If the dense sets of `N` are among the given sets, then good conditions are
generic for `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {F N θ k x q v a i t u : ZFSet.{u}}

/-- The poset of the whole iteration. -/
noncomputable abbrev top (S : CSIterSpec M κ) : ForcingPoset M.carrier :=
  P S (ZFSet.mem_insert κ κ)

/-- The set `F` codes countably many sets of pairs of a condition of `N` and a condition of the
stage `x`, and the dense sets of `N` are among them. -/
structure Demands (S : CSIterSpec M κ) (x N F : ZFSet.{u}) : Prop where
  mem : F ∈ M.carrier
  entry : ∀ i t u, ZFSet.pair i (ZFSet.pair t u) ∈ F →
    i ∈ ZFSet.omega ∧ t ∈ N ∧ t ∈ (top S).P ∧ u ∈ (top S).P ∧ restrict u x = u
  dense : ∀ D ∈ N, D ⊆ (top S).P → (top S).IsDense D →
    ∃ i ∈ ZFSet.omega, ∀ t u, ZFSet.pair i (ZFSet.pair t u) ∈ F → t ∈ D

/-- The condition `v` of the stage `k` is bad for the demand `i` and the condition `a`. -/
@[expose] def Bad (S : CSIterSpec M κ) (F k i a v : ZFSet.{u}) : Prop :=
  v ∈ (top S).P ∧ restrict v k = v ∧ (top S).Le v (restrict a k) ∧
    ∀ t ∈ (top S).P, ∀ u ∈ (top S).P, ZFSet.pair i (ZFSet.pair t u) ∈ F → (top S).Le t a →
      ∀ w ∈ (top S).P, restrict w k = w → (top S).Le w v → (top S).Le w (restrict t k) →
        ¬ (top S).Le w (restrict u k)

/-- The condition `q` of the stage `k` meets the demands. -/
@[expose] def Good (S : CSIterSpec M κ) (F N k q : ZFSet.{u}) : Prop :=
  q ∈ (top S).P ∧ restrict q k = q ∧ ∀ i ∈ ZFSet.omega, ∀ a ∈ N, a ∈ (top S).P →
    ∀ v ∈ (top S).P, (top S).Le v q → ¬ Bad S F k i a v

theorem definable_bad (hF : F ∈ M.carrier) (hk : k ∈ M.carrier) :
    Definable3 M.carrier (Bad S F k) := by
  have hL := definable_le (top S)
  have hP := (top S).P_mem
  unfold Bad
  zfdef [hL]

theorem definable_good (hF : F ∈ M.carrier) (hN : N ∈ M.carrier) :
    Definable2 M.carrier (Good S F N) := by
  have hL := definable_le (top S)
  have hP := (top S).P_mem
  unfold Good Bad
  zfdef [hL]

theorem sub_top (S : CSIterSpec M κ) (hk : k ∈ insert κ κ) : k ⊆ κ := by
  rcases ZFSet.mem_insert_iff.mp hk with rfl | h
  exacts [subset_rfl, S.κ_ord.isTransitive k h]

/-- The conditions of the stage `k` are the conditions equal to their restriction. -/
theorem mem_stage_iff (hk : k ∈ insert κ κ) :
    v ∈ (P S hk).P ↔ v ∈ (top S).P ∧ restrict v k = v :=
  ⟨fun h ↦ ⟨Unpredictable.mem_mono _ (sub_top S hk) h, res_self h⟩, fun h ↦ h.2 ▸ res_mem hk h.1⟩

/-- The order of a stage is the order of the iteration. -/
theorem le_stage_iff (hk : k ∈ insert κ κ) (hv : v ∈ (P S hk).P) (hq : q ∈ (P S hk).P) :
    (top S).Le v q ↔ (P S hk).Le v q :=
  csIter_le_iff_of_mem S hk _ (sub_top S hk) hv hq

theorem Good.mem (h : Good S F N k q) (hk : k ∈ insert κ κ) : q ∈ (P S hk).P :=
  (mem_stage_iff hk).mpr ⟨h.1, h.2.1⟩

/-- Extensions of good conditions are good. -/
theorem Good.mono (h : Good S F N k q) (hk : k ∈ insert κ κ) (hv : (P S hk).Le v q) :
    Good S F N k v := by
  obtain ⟨h1, h2⟩ := (mem_stage_iff hk).mp hv.mem_left
  exact ⟨h1, h2, fun i hi a haN ha w hw hwv ↦ h.2.2 i hi a haN ha w hw
    (hwv.trans (lift_le _ (sub_top S hk) hv))⟩

variable {K : Set ZFSet.{u}}

/-- A good condition in a generic filter gives members of the given sets with generic
restrictions. -/
theorem Good.exists_hit (h : Good S F N k q) (hk : k ∈ insert κ κ) (hF : F ∈ M.carrier)
    (hK : IsGeneric (P S hk) K) (hq : q ∈ K) (hi : i ∈ ZFSet.omega) (haN : a ∈ N)
    (ha : a ∈ (top S).P) (haK : restrict a k ∈ K) : ∃ t ∈ (top S).P, ∃ u ∈ (top S).P,
      ZFSet.pair i (ZFSet.pair t u) ∈ F ∧ (top S).Le t a ∧ restrict t k ∈ K ∧ restrict u k ∈ K := by
  have hkM := csIter_mem_M S hk
  have hP := (top S).P_mem
  have haM := trans hP ha
  have hiM := trans (omega_mem (M := M.carrier)) hi
  have hL := definable_le (top S)
  have hL' := definable_le (P S hk)
  obtain ⟨v, hv, hvq, hva⟩ := hK.directed hq haK
  obtain ⟨w, hw, ⟨t, ht, u, hu, htu, hta, hwt, hwu⟩, -⟩ := hK.meets_definable_denseBelow hv
    (Q := fun w ↦ ∃ t ∈ (top S).P, ∃ u ∈ (top S).P, ZFSet.pair i (ZFSet.pair t u) ∈ F ∧
      (top S).Le t a ∧ (P S hk).Le w (restrict t k) ∧ (P S hk).Le w (restrict u k))
    (by zfdef [hL, hL']) fun r hr hrv ↦ by
      obtain ⟨hrP, hrk⟩ := (mem_stage_iff hk).mp hr
      have h1 := h.2.2 i hi a haN ha r hrP (lift_le _ (sub_top S hk) (hrv.trans hvq))
      unfold Bad at h1
      push Not at h1
      obtain ⟨t, ht, u, hu, htu, hta, w, hw, hwk, hwr, hwt, hwu⟩ :=
        h1 hrP hrk (lift_le _ (sub_top S hk) (hrv.trans hva))
      have hwP := (mem_stage_iff hk).mpr ⟨hw, hwk⟩
      exact ⟨w, hwP, (le_stage_iff hk hwP hr).mp hwr, t, ht, u, hu, htu, hta,
        (le_stage_iff hk hwP (res_mem hk ht)).mp hwt, (le_stage_iff hk hwP (res_mem hk hu)).mp hwu⟩
  exact ⟨t, ht, u, hu, htu, hta, hK.upward hw hwt.mem_right hwt, hK.upward hw hwu.mem_right hwu⟩

/-- A condition is good if each generic filter containing it has the hits. -/
theorem good_of_forall (hk : k ∈ insert κ κ) (hq : q ∈ (P S hk).P)
    (h : ∀ K, IsGeneric (P S hk) K → q ∈ K → ∀ i ∈ ZFSet.omega, ∀ a ∈ N, a ∈ (top S).P →
      restrict a k ∈ K → ∃ t ∈ (top S).P, ∃ u ∈ (top S).P, ZFSet.pair i (ZFSet.pair t u) ∈ F ∧
        (top S).Le t a ∧ restrict t k ∈ K ∧ restrict u k ∈ K) : Good S F N k q := by
  obtain ⟨h1, h2⟩ := (mem_stage_iff hk).mp hq
  refine ⟨h1, h2, fun i hi a haN ha v _ hvq ⟨hv, hvk, hva, hb⟩ ↦ ?_⟩
  have hvP := (mem_stage_iff hk).mpr ⟨hv, hvk⟩
  obtain ⟨K, hK, hvK⟩ := exists_generic M _ hvP
  have hva' := (le_stage_iff hk hvP (res_mem hk ha)).mp hva
  have hvq' := (le_stage_iff hk hvP hq).mp hvq
  obtain ⟨t, ht, u, hu, htu, hta, htK, huK⟩ := h K hK (hK.upward hvK hq hvq') i hi a haN ha
    (hK.upward hvK hva'.mem_right hva')
  obtain ⟨w, hw, hwv, hwt⟩ := hK.directed hvK htK
  obtain ⟨w', hw', hww, hwu⟩ := hK.directed hw huK
  obtain ⟨h3, h4⟩ := (mem_stage_iff hk).mp (hK.subset hw')
  have hs := sub_top S hk
  exact hb t ht u hu htu hta w' h3 h4 (lift_le _ hs (hww.trans hwv))
    (lift_le _ hs (hww.trans hwt)) (lift_le _ hs hwu)

/-- **Good conditions meet the dense sets of the submodel.** -/
theorem Good.exists_dense (h : Good S F N k q) (hk : k ∈ insert κ κ) (hF : Demands S x N F)
    (hK : IsGeneric (P S hk) K) (hq : q ∈ K) {D : ZFSet.{u}} (hD : D ∈ N) (hDP : D ⊆ (top S).P)
    (hDd : (top S).IsDense D) (haN : a ∈ N) (ha : a ∈ (top S).P) (haK : restrict a k ∈ K) :
    ∃ t ∈ N, t ∈ D ∧ (top S).Le t a ∧ restrict t k ∈ K := by
  obtain ⟨i, hi, hiD⟩ := hF.dense D hD hDP hDd
  obtain ⟨t, -, u, -, htu, hta, htK, -⟩ := h.exists_hit hk hF.mem hK hq hi haN ha haK
  exact ⟨t, (hF.entry i t u htu).2.1, hiD t u htu, hta, htK⟩

end TopologyByExample.Forcing.TraceIteration
