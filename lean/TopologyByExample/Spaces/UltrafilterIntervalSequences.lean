/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterIntervalBasis
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.Disconnectedness

/-!
# Sequences in the line with ultrafilter endpoints

Within one residue class modulo three, the bands approaching a given
fibre have disjoint projections. This allows sequences approaching an
ultrafilter point to be tested in the Stone–Čech compactification of ℕ.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterIntervals

open Space StoneCechRemainder

variable {x : ℝ} {s : Bool} {p : StoneCechRemainder} {u : ℕ → Space}

private theorem same_band {y : Space} {m n : ℕ}
    (hy : y ∈ band x s m) (hz : y ∈ band x s n) (h : m % 3 = n % 3) : m = n := by
  have h₁ : ¬ m + 2 < n := fun e ↦
    (radius_anti e).not_ge ((coord_band hy).1.trans (coord_band hz).2)
  have h₂ : ¬ n + 2 < m := fun e ↦
    (radius_anti e).not_ge ((coord_band hz).1.trans (coord_band hy).2)
  omega

/-- A sequence converging to an ultrafilter point is eventually constant there. -/
theorem eventually_tip (hu : Tendsto u atTop (𝓝 (tip x s p))) :
    ∀ᶠ n in atTop, u n = tip x s p := by
  classical
  let colour : ℕ → Fin 3 := fun n ↦ ⟨n % 3, by omega⟩
  obtain ⟨i, hi⟩ := Ultrafilter.eq_pure_of_finite (p.val.map colour)
  let C := colour ⁻¹' {i}
  have hC : C ∈ p.val := Ultrafilter.mem_map.mp (by rw [hi]; simp)
  have sel (y : Space) : ∃ v : Ultrafilter ℕ, (∀ q, y = tip x s q → v = q.val) ∧
      (∀ n ∈ C, y ∈ band x s n → v = pure n) ∧ (v = p.val → y = tip x s p) := by
    by_cases h : y ∈ range (tip x s)
    · obtain ⟨q, rfl⟩ := h
      refine ⟨q.val, ?_, fun n _ hn ↦ (coord_ne_of_mem_band hn rfl).elim,
        fun e ↦ congrArg _ (Subtype.ext e)⟩
      exact fun r h ↦ congrArg Subtype.val (Space.tip.inj h).2.2
    have he (q) : y = tip x s q → False := fun e ↦ h ⟨q, e.symm⟩
    have hn (n : ℕ) : (pure n : Ultrafilter ℕ) ≠ p.val := fun e ↦ p.property ⟨n, e⟩
    by_cases h' : ∃ m ∈ C, y ∈ band x s m
    · obtain ⟨m, hm, hy⟩ := h'
      refine ⟨pure m, fun q hq ↦ (he q hq).elim, ?_, fun e ↦ (hn m e).elim⟩
      intro n hnc hz
      have ec : colour m = colour n :=
        (show colour m = i from hm).trans (show colour n = i from hnc).symm
      exact congrArg pure (same_band hy hz (congrArg Fin.val ec))
    exact ⟨pure 0, fun q hq ↦ (he q hq).elim, fun n hnc hz ↦ (h' ⟨n, hnc, hz⟩).elim,
      fun e ↦ (hn 0 e).elim⟩
  choose g hg using sel
  have ht : Tendsto g (𝓝 (tip x s p)) (𝓝 p.val) := by
    intro V hV
    obtain ⟨_, ⟨A, rfl⟩, hp, ha⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hV
    have hw := (isOpen_patch x s (A ∩ C)).mem_nhds
      ((tip_mem_patch (p := p)).mpr (inter_mem hp hC))
    refine mem_map.mpr (mem_of_superset hw fun y hy ↦ ha ?_)
    change A ∈ g y
    rcases hy with ⟨q, hq, rfl⟩ | hy
    · rw [(hg _).1 q rfl]
      exact mem_of_superset hq inter_subset_left
    obtain ⟨n, hn, hyn⟩ := mem_iUnion₂.mp hy
    rw [(hg y).2.1 n hn.2 hyn]
    exact Ultrafilter.mem_pure.mpr hn.1
  let := extremallyDisconnected_ultrafilter ℕ
  let := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  have he := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ (ht.comp hu)
  exact he.mono fun n hn ↦ (hg (u n)).2.2 hn

private theorem limit_at_line {y : Space} (hx : Tendsto u atTop (𝓝 (line x)))
    (hy : Tendsto u atTop (𝓝 y)) : line x = y := by
  have hc : x = coord y := tendsto_nhds_unique
    ((continuous_coord.tendsto _).comp hx) ((continuous_coord.tendsto _).comp hy)
  cases y with
  | line z => exact congrArg _ hc
  | tip z s p =>
    change x = z at hc
    subst z
    have ho := isOpen_ordinary (sub_lt_self x zero_lt_one) (lt_add_one x)
    obtain ⟨n, hn, he⟩ := ((hx.eventually (ho.mem_nhds (mem_insert _ _))).and
      (eventually_tip hy)).exists
    rw [he] at hn
    exact (hn.resolve_left (by simp)).2 rfl |>.elim

/-- Limits on the line are unique by projection. Every other limit forces eventual equality. -/
instance : UniqueSequentialLimitsSpace Space where
  eq_of_tendsto {u a b} ha hb := by
    cases a with
    | line _ => exact limit_at_line ha hb
    | tip x s p =>
      cases b with
      | line _ => exact (limit_at_line hb ha).symm
      | tip y t q =>
        obtain ⟨n, hn, hn'⟩ := ((eventually_tip ha).and (eventually_tip hb)).exists
        exact hn.symm.trans hn'

/-- Singletons are closed since limits of sequences are unique. -/
instance : T1Space Space := t1Space_of_uniqueSequentialLimitsSpace

end TopologyByExample.UltrafilterIntervals
