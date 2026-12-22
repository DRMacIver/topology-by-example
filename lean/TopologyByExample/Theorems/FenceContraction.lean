/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.UnitInterval

/-!
# Contracting an ordered space along an infinite fence

Two comparable monotone maps of a partially ordered set are homotopic for the topology of upper
sets. An infinite sequence of such maps, alternately increasing and decreasing, gives a homotopy
to the identity if near each point the maps are eventually the identity. The homotopy performs the
steps of the sequence between the times `1`, `1 / 2`, `1 / 3` and so on.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FenceContraction

variable {X : Type*} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- The number of the step performed at a time `t > 0`. It is even when `1 / t` is an integer, and
odd between two such times. -/
noncomputable def clock (t : I) : ℕ := (⌊1 / t.val⌋₊ - 1) + (⌈1 / t.val⌉₊ - 1)

/-- Follow the sequence of maps up to the step given by the clock. -/
noncomputable def move (f : ℕ → X → X) (p : I × X) : X :=
  if p.1 = 0 then p.2 else f (clock p.1) p.2

/-- A lower bound for the clock near time zero. -/
theorem le_clock {t : I} (ht : t ≠ 0) {n : ℕ} (h : t.val * (n + 2) < 1) : n ≤ clock t := by
  have hp : 0 < t.val := unitInterval.coe_pos.mpr (unitInterval.pos_iff_ne_zero.mpr ht)
  have hf : n + 2 ≤ ⌈1 / t.val⌉₊ := by
    refine Nat.succ_le_of_lt (Nat.lt_ceil.2 ?_)
    rw [lt_div_iff₀ hp]
    push_cast
    nlinarith
  unfold clock
  omega

/-- Near a time `t > 0` the clock is constant, or it differs by one from an even value at `t`. -/
theorem eventually_clock {t : I} (ht : t ≠ 0) : ∃ V ∈ 𝓝 t, 0 ∉ V ∧ ∀ s ∈ V,
    clock s = clock t ∨ Even (clock t) ∧ (clock s = clock t + 1 ∨ clock s + 1 = clock t) := by
  have hone {s : I} (hs : s ≠ 0) : 1 ≤ 1 / s.val :=
    one_le_one_div (unitInterval.coe_pos.mpr (unitInterval.pos_iff_ne_zero.mpr hs)) s.property.2
  -- A neighbourhood of `t` on which `1 / s` lies strictly between two integers.
  have hV {a b : ℕ} (ha : a < 1 / t.val) (hb : 1 / t.val < b) :
      ∃ V ∈ 𝓝 t, 0 ∉ V ∧ ∀ s ∈ V, s ≠ 0 ∧ a < 1 / s.val ∧ 1 / s.val < b := by
    have hc : ContinuousAt (fun s : I ↦ 1 / s.val) t :=
      continuousAt_const.div continuous_subtypeVal.continuousAt fun h ↦ ht (Subtype.ext h)
    refine ⟨{0}ᶜ ∩ (fun s : I ↦ 1 / s.val) ⁻¹' Ioo a b, Filter.inter_mem
      (isOpen_compl_singleton.mem_nhds ht) (hc (Ioo_mem_nhds ha hb)), fun h ↦ h.1 rfl,
      fun s hs ↦ ⟨hs.1, hs.2.1, hs.2.2⟩⟩
  have hfloor : (⌊1 / t.val⌋₊ : ℝ) ≤ 1 / t.val := Nat.floor_le (zero_le_one.trans (hone ht))
  have hn1 : 1 ≤ ⌊1 / t.val⌋₊ := Nat.le_floor (by simpa using hone ht)
  have hlt := Nat.lt_floor_add_one (1 / t.val)
  generalize hn : ⌊1 / t.val⌋₊ = n at hfloor hn1 hlt
  rcases hfloor.eq_or_lt with he | hl
  · obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    have hct : clock t = 2 * m := by
      unfold clock
      rw [← he, Nat.floor_natCast, Nat.ceil_natCast]
      omega
    obtain ⟨V, hVt, h0, hV⟩ := hV (a := m) (b := m + 2) (by rw [← he]; push_cast; linarith)
      (by rw [← he]; push_cast; linarith)
    refine ⟨V, hVt, h0, fun s hs ↦ ?_⟩
    obtain ⟨hs0, ha, hb⟩ := hV s hs
    have h1 := hone hs0
    rcases lt_trichotomy (1 / s.val) (m + 1 : ℕ) with h | h | h
    · have hf : ⌊1 / s.val⌋₊ = m := (Nat.floor_eq_iff (by linarith)).2 ⟨ha.le, by simpa using h⟩
      have hc : ⌈1 / s.val⌉₊ = m + 1 := (Nat.ceil_eq_iff (by omega)).2 ⟨by simpa using ha, h.le⟩
      have hm : 1 ≤ m := by rw [← hf]; exact Nat.le_floor (by simpa using h1)
      refine Or.inr ⟨⟨m, by omega⟩, Or.inr ?_⟩
      rw [hct, clock, hf, hc]
      omega
    · left
      rw [hct, clock, h, Nat.floor_natCast, Nat.ceil_natCast]
      omega
    · have hf : ⌊1 / s.val⌋₊ = m + 1 :=
        (Nat.floor_eq_iff (by linarith)).2 ⟨h.le, by push_cast at hb ⊢; linarith⟩
      have hc : ⌈1 / s.val⌉₊ = m + 2 :=
        (Nat.ceil_eq_iff (by omega)).2 ⟨by simpa using h, by simpa using hb.le⟩
      refine Or.inr ⟨⟨m, by omega⟩, Or.inl ?_⟩
      rw [hct, clock, hf, hc]
      omega
  · have hval {s : I} (ha : n < 1 / s.val) (hb : 1 / s.val < (n + 1 : ℕ)) :
        clock s = (n - 1) + n := by
      have hf : ⌊1 / s.val⌋₊ = n :=
        (Nat.floor_eq_iff (by linarith [n.cast_nonneg (α := ℝ)])).2 ⟨ha.le, by simpa using hb⟩
      have hc : ⌈1 / s.val⌉₊ = n + 1 := (Nat.ceil_eq_iff (by omega)).2 ⟨by simpa using ha, hb.le⟩
      rw [clock, hf, hc]
      omega
    obtain ⟨V, hVt, h0, hV⟩ := hV (a := n) (b := n + 1) hl (by simpa using hlt)
    refine ⟨V, hVt, h0, fun s hs ↦ Or.inl ?_⟩
    obtain ⟨-, ha, hb⟩ := hV s hs
    rw [hval ha hb, hval hl (by simpa using hlt)]

/-- A fence of monotone maps from a constant to the identity contracts the space. -/
theorem contractible (f : ℕ → X → X) (hm : ∀ n, Monotone (f n)) (c : X) (h0 : ∀ x, f 0 x = c)
    (hup : ∀ n x, f (2 * n) x ≤ f (2 * n + 1) x) (hdown : ∀ n x, f (2 * n + 2) x ≤ f (2 * n + 1) x)
    (hid : ∀ x, ∃ N, ∀ n ≥ N, ∀ y ≥ x, f n y = y) : ContractibleSpace X := by
  have hnhds {x : X} {U : Set X} (hU : U ∈ 𝓝 x) : Ici x ⊆ U := by
    obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.1 hU
    exact fun y hy ↦ hVU (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV hy hx)
  have hIci (x : X) : Ici x ∈ 𝓝 x :=
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x)).mem_nhds self_mem_Ici
  have hc : Continuous (move f) := by
    refine continuous_iff_continuousAt.2 fun ⟨t, x⟩ ↦ Filter.tendsto_def.2 fun U hU ↦ ?_
    by_cases ht : t = 0
    · subst ht
      obtain ⟨N, hN⟩ := hid x
      have hV : {s : I | s.val * (N + 2) < 1} ∈ 𝓝 (0 : I) :=
        (isOpen_lt (by fun_prop) continuous_const).mem_nhds (by simp)
      refine Filter.mem_of_superset (prod_mem_nhds hV (hIci x)) ?_
      rintro ⟨s, y⟩ ⟨hs, hy⟩
      have hU : Ici x ⊆ U := hnhds (by simpa [move] using hU)
      refine hU ?_
      by_cases h : s = 0
      · simpa [move, h] using hy
      · simpa [move, h, hN _ (le_clock h hs) y hy] using hy
    · obtain ⟨V, hV, h0V, h⟩ := eventually_clock ht
      refine Filter.mem_of_superset (prod_mem_nhds hV (hIci x)) ?_
      rintro ⟨s, y⟩ ⟨hs, hy⟩
      have hs0 : s ≠ 0 := fun h ↦ h0V (h ▸ hs)
      refine hnhds hU ?_
      change (if t = 0 then x else f (clock t) x) ≤ if s = 0 then y else f (clock s) y
      rw [ite_eq_right ht, ite_eq_right hs0]
      refine (hm _ hy).trans ?_
      rcases h s hs with h | ⟨⟨n, hn⟩, h | h⟩
      · rw [h]
      · rw [h, hn, ← two_mul]
        exact hup n y
      · obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
        rw [show clock t = 2 * m + 2 by omega, show clock s = 2 * m + 1 by omega]
        exact hdown m y
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨c, ⟨?_⟩⟩
  exact {
    toFun := move f
    continuous_toFun := hc
    map_zero_left := fun x ↦ by simp [move]
    map_one_left := fun x ↦ by simp [move, clock, h0] }

end TopologyByExample.FenceContraction
