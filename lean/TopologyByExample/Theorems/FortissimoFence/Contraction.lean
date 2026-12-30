/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FortissimoFence.Cuts
public import TopologyByExample.Theorems.SpecializationContractions
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Topology.Homotopy.Contractible

/-!
# Moving the cut along each fence contracts the whole space

Adapted from the supplied Lean argument for O007 by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FortissimoFence

noncomputable section

variable {A : Type*}

local notation "I" => Fortissimo A
local notation "X" => Space A
local notation "pivot" => (Fortissimo.point : I)

open scoped unitInterval

/-- Reparametrize the times before one by the nonnegative reals. -/
def speed (t : unitInterval) := (t : ℝ) / (1 - t)

/-- The vertex or edge of the path containing the point `speed t`. -/
def step (t : unitInterval) : D :=
  ⟨(⌊speed t⌋₊, ⌈speed t⌉₊), Nat.floor_le_ceil _, Nat.ceil_le_floor_add_one _⟩

theorem near (t : unitInterval) (ht : t ≠ 1) : ∀ᶠ u in 𝓝 t, sub (step t) (step u) := by
  have hlt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 (fun e ↦ ht (Subtype.ext e))
  have hq : ContinuousAt speed t := continuous_subtypeVal.continuousAt.div
    (continuousAt_const.sub continuous_subtypeVal.continuousAt) (sub_pos.mpr hlt).ne'
  have lo : (⌈speed t⌉₊ : ℝ) - 1 < speed t := sub_lt_iff_lt_add.mpr
    (Nat.ceil_lt_add_one (div_nonneg t.property.1 (sub_nonneg.mpr t.property.2)))
  filter_upwards [hq.eventually (lt_mem_nhds lo),
    hq.eventually (gt_mem_nhds (Nat.lt_floor_add_one (speed t)))] with u hu hv
  have low' : (⌈speed t⌉₊ : ℝ) < ⌈speed u⌉₊ + 1 :=
    (sub_lt_iff_lt_add.mp hu).trans_le (add_le_add_left (Nat.le_ceil _) _)
  have hi : (⌊speed u⌋₊ : ℝ) < ⌊speed t⌋₊ + 1 :=
    (Nat.floor_le (div_nonneg u.property.1 (sub_nonneg.mpr u.property.2))).trans_lt hv
  exact ⟨Nat.le_of_lt_succ (by exact_mod_cast hi), Nat.le_of_lt_succ (by exact_mod_cast low')⟩

theorem far (N : ℕ) : ∀ᶠ u : unitInterval in 𝓝 1, u ≠ 1 → N ≤ R (step u) := by
  have h : Continuous fun u : unitInterval ↦ (u : ℝ) - N * (1 - (u : ℝ)) := by fun_prop
  filter_upwards [(h.tendsto 1).eventually (lt_mem_nhds
    (show (0 : ℝ) < (↑(1 : unitInterval) : ℝ) - N * (1 - ↑(1 : unitInterval)) by simp))]
    with u hu hne
  have hlt : (u : ℝ) < 1 := lt_of_le_of_ne u.property.2 (fun e ↦ hne (Subtype.ext e))
  have hn : (N : ℝ) < speed u := (lt_div_iff₀ (sub_pos.mpr hlt)).mpr (sub_pos.mp hu)
  have := hn.le.trans (Nat.le_ceil _)
  change N ≤ ⌈speed u⌉₊
  exact_mod_cast this

theorem contractible : ContractibleSpace X := by
  classical
  let H (w : unitInterval × X) : X := if w.1 = 1 then w.2 else cut (step w.1) w.2
  have ch : Continuous H := by
    refine continuous_def.mpr fun U ho ↦ isOpen_iff_mem_nhds.mpr ?_
    rintro ⟨t, x⟩ hx
    change (if t = 1 then x else cut (step t) x) ∈ U at hx
    by_cases ht : t = 1
    · subst t
      rw [ite_eq_left rfl] at hx
      obtain ⟨N, hN⟩ := fixed ho hx
      refine mem_of_superset (inter_mem ((continuous_fst.tendsto ((1 : unitInterval), x)) (far N))
        ((continuous_snd.tendsto ((1 : unitInterval), x)) ((stable ho N).mem_nhds ⟨hx, hN⟩))) ?_
      rintro ⟨u, y⟩ ⟨hu, hy⟩
      change (if u = 1 then y else cut (step u) y) ∈ U
      split
      · exact hy.1
      · next h => exact hy.2 _ (hu h)
    · rw [ite_eq_right ht] at hx
      have h₁ : ∀ᶠ u in 𝓝 t, u ≠ 1 ∧ sub (step t) (step u) :=
        (eventually_ne_nhds ht).and (near t ht)
      refine mem_of_superset (inter_mem ((continuous_fst.tendsto (t, x)) h₁)
        ((continuous_snd.tendsto (t, x)) ((ho.preimage (ccut _)).mem_nhds hx))) ?_
      rintro ⟨u, y⟩ ⟨⟨hu, hs⟩, hy⟩
      change (if u = 1 then y else cut (step u) y) ∈ U
      rw [ite_eq_right (show u ≠ 1 from hu)]
      obtain ⟨i, w⟩ := y
      apply (op.mp ho).2.1 i (truncate (step t) w) (truncate (step u) w) hy
      cases w with
      | none => exact hs
      | some d => exact mono hs ⟨le_rfl, le_rfl⟩
  let g : C(X, X) := ⟨cut z, ccut z⟩
  have hom : g.Homotopic (ContinuousMap.id X) := by
    refine ⟨{ toContinuousMap := ⟨H, ch⟩, map_zero_left := ?_, map_one_left := ?_ }⟩
    · intro x
      have e : step 0 = z := by simp [step, speed, z]
      change H (0, x) = cut z x
      simp [H, e]
    · intro x
      change H (1, x) = x
      simp [H]
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨(pivot, some z), hom.symm.trans
    (SpecializationContractions.homotopic_of_specializes ?_)⟩
  rintro ⟨i, t⟩
  refine specializes_iff_forall_open.mpr fun U hu hx ↦ ?_
  have e : truncate z t = z := by
    cases t with
    | none => rfl
    | some d => exact Subtype.ext (Prod.ext (Nat.zero_min _) (Nat.zero_min _))
  change (i, some (truncate z t)) ∈ U
  rw [e]
  exact (op.mp hu).1 pivot i hx

end

end TopologyByExample.FortissimoFence
