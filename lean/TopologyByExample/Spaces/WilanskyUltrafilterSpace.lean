/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Spaces.SingleUltrafilter

/-!
# Unique sequential limits can fail after one-point compactification

Add a cofinite limit point to the discrete natural numbers and countably many points for
each free ultrafilter. A neighbourhood of an added point can omit all other added points.
A sequence cannot converge along a free ultrafilter on the naturals. Nevertheless, a
closed set containing infinitely many naturals contains every copy of some free ultrafilter.
Consequently a closed compact set meets the naturals only finitely. In the one-point
compactification the sequence of natural numbers acquires a second limit.

This negative answer is recorded in F. Ayatollah Zadeh Shirazi, M. Miralaei and
F. Zeinal Zadeh Farhadi, *Study of a Forwarding Chain in the Category of Topological Spaces
between T₀ and T₂ with respect to One Point Compactification Operator* (2014), sixth row,
case (ii), which credits A. Wilansky (1967), Example 5. We give a direct construction.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/
public section

namespace TopologyByExample.Spaces.WilanskyUltrafilterSpace

open Set Filter Topology Function
open scoped _root_.OnePoint

/-- Free ultrafilters on `ℕ`. -/
public abbrev Free := {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ cofinite}
/-- Labels for the non-isolated points of Wilansky's ultrafilter space. -/
public abbrev Label := Option (Free × ℕ)
/-- Wilansky's US space whose one-point compactification fails unique sequential limits. -/
public abbrev Space := ℕ ⊕ Label
/-- Natural-number point in Wilansky space. -/
@[expose] public def nat : ℕ → Space := Sum.inl
/-- Limit point in Wilansky space. -/
@[expose] public def tip : Label → Space := Sum.inr
/-- Trace filter on `ℕ` associated to each limit point. -/
@[expose] public def traceFilter : Label → Filter ℕ
  | none => cofinite
  | some (u, _) => u.val

public instance : TopologicalSpace Space where
  IsOpen V := ∀ b, tip b ∈ V → nat ⁻¹' V ∈ traceFilter b
  isOpen_univ := fun _ _ ↦ univ_mem
  isOpen_inter _ _ hV hW b h := inter_mem (hV b h.1) (hW b h.2)
  isOpen_sUnion Vs h b hb := by
    obtain ⟨V, hV, ht⟩ := hb
    exact mem_of_superset (h V hV b ht) (preimage_mono (subset_sUnion_of_mem hV))

private def window (b : Label) (S : Set ℕ) : Set Space := insert (tip b) (nat '' S)

private theorem tip_window {b c : Label} {S : Set ℕ} : tip c ∈ window b S ↔ c = b := by
  change (Sum.inr c = (Sum.inr b : ℕ ⊕ Label) ∨ ∃ n ∈ S, Sum.inl n = Sum.inr c) ↔ _
  simp

private theorem nat_window {b : Label} {S : Set ℕ} {n : ℕ} : nat n ∈ window b S ↔ n ∈ S := by
  change ((Sum.inl n : ℕ ⊕ Label) = Sum.inr b ∨ ∃ k ∈ S, Sum.inl k = Sum.inl n) ↔ _
  simp

private theorem open_window (b : Label) {S : Set ℕ} (hS : S ∈ traceFilter b) :
    IsOpen (window b S) := by
  intro c hc
  obtain rfl := tip_window.mp hc
  simpa only [show nat ⁻¹' window c S = S from Set.ext fun _ ↦ nat_window] using hS

private theorem no_sequence (u : Free) (f : ℕ → ℕ) : ¬ Tendsto f atTop u.val := by
  intro h
  by_cases hr : (range f).Finite
  · have he := h (u.property (hr.compl_mem_cofinite))
    obtain ⟨n, hn⟩ := eventually_atTop.1 he
    exact hn n le_rfl (mem_range_self n)
  · obtain ⟨B, hB, hinf, hu⟩ := exists_infinite_subset_notMem hr u.val
    obtain ⟨n, hn⟩ := eventually_atTop.1 (h (Ultrafilter.compl_mem_iff_notMem.mpr hu))
    apply hinf
    refine ((finite_lt_nat n).image f).subset ?_
    intro y hy
    obtain ⟨k, rfl⟩ := hB hy
    exact ⟨k, lt_of_not_ge (fun hk ↦ hn k hk hy), rfl⟩

/-- Wilansky's ultrafilter space has unique sequential limits. -/
public theorem unique : UniqueSequentialLimitsSpace Space := by
  refine ⟨fun {v a b} ha hb ↦ ?_⟩
  classical
  have singleton_open (n : ℕ) : IsOpen ({nat n} : Set Space) := by
    intro l hl
    exact False.elim (Sum.inr_ne_inl (mem_singleton_iff.mp hl))
  have singleton_closed (n : ℕ) : IsClosed ({nat n} : Set Space) := by
    apply isOpen_compl_iff.mp
    intro l _
    have hc : ({n}ᶜ : Set ℕ) ∈ cofinite := (finite_singleton n).compl_mem_cofinite
    have hle : traceFilter l ≤ cofinite := by cases l with
      | none => exact le_rfl
      | some p => exact p.1.property
    apply hle
    convert hc using 1
    ext i
    change ((Sum.inl i : ℕ ⊕ Label) ≠ Sum.inl n) ↔ i ≠ n
    simp
  have nat_limit (n : ℕ) {b : Space} (hn : Tendsto v atTop (𝓝 (nat n)))
      (h : Tendsto v atTop (𝓝 b)) : nat n = b := by
    by_contra hne
    have ha' : ∀ᶠ k in atTop, v k ∈ {nat n} := hn ((singleton_open n).mem_nhds (mem_singleton _))
    have hb' : ∀ᶠ k in atTop, v k ∉ {nat n} := h ((singleton_closed n).isOpen_compl.mem_nhds
      (show b ∉ {nat n} from fun he ↦ hne (mem_singleton_iff.mp he).symm))
    obtain ⟨k, hk, hk'⟩ := (ha'.and hb').exists
    exact hk' hk
  cases a with
  | inl n => exact nat_limit n ha hb
  | inr a =>
    cases b with
    | inl n => exact (nat_limit n hb ha).symm
    | inr b =>
      by_contra hne
      have hab : a ≠ b := fun h ↦ hne (congrArg tip h)
      have w (l : Label) (h : Tendsto v atTop (𝓝 (tip l))) :
          ∀ᶠ n in atTop, v n ∈ window l univ :=
        h ((open_window l univ_mem).mem_nhds (tip_window.mpr rfl))
      let f : ℕ → ℕ := fun n ↦ Sum.elim id (fun _ ↦ 0) (v n)
      have hnat : ∀ᶠ n in atTop, v n = nat (f n) := by
        filter_upwards [w a ha, w b hb] with n hn hm
        cases e : v n with
        | inl i => change Sum.inl i = Sum.inl (f n); congr 1; simp [f, e]
        | inr l =>
          rw [e] at hn hm
          exact False.elim (hab ((tip_window.mp hn).symm.trans (tip_window.mp hm)))
      have ht (l : Label) (h : Tendsto v atTop (𝓝 (tip l))) : Tendsto f atTop (traceFilter l) := by
        intro S hS
        change ∀ᶠ k in atTop, f k ∈ S
        have hh : ∀ᶠ k in atTop, v k ∈ window l S :=
          h ((open_window l hS).mem_nhds (tip_window.mpr rfl))
        filter_upwards [hnat, hh] with n hn hm
        exact nat_window.mp (hn ▸ hm)
      cases a with
      | some p => exact no_sequence p.1 f (ht _ ha)
      | none =>
        cases b with
        | none => exact hab rfl
        | some p => exact no_sequence p.1 f (ht _ hb)

theorem finite_trace {K : Set Space} (hc : IsClosed K) (hk : IsCompact K) :
    (nat ⁻¹' K).Finite := by
  classical
  by_contra h
  let A := nat ⁻¹' K
  have hz : NeBot (cofinite ⊓ 𝓟 A) :=
    frequently_mem_iff_neBot.mp (Set.Infinite.frequently_cofinite h)
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cofinite ⊓ 𝓟 A)
  let F : Free := ⟨u, hu.trans inf_le_left⟩
  have huA : A ∈ u := le_principal_iff.mp (hu.trans inf_le_right)
  have hK (n : ℕ) : tip (some (F, n)) ∈ K := by
    by_contra hn
    exact (Ultrafilter.compl_mem_iff_notMem.mp (hc.isOpen_compl (some (F, n)) hn)) huA
  have hcov : K ⊆ ⋃ l : Label, window l univ := by
    rintro (n | l) _
    · exact mem_iUnion.mpr ⟨none, nat_window.mpr trivial⟩
    · exact mem_iUnion.mpr ⟨l, tip_window.mpr rfl⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ (fun l ↦ open_window l univ_mem) hcov
  have hf : (range (fun n : ℕ ↦ some (F, n))).Finite := s.finite_toSet.subset (by
    rintro _ ⟨n, rfl⟩
    obtain ⟨l, hl⟩ := mem_iUnion.mp (hs (hK n))
    obtain ⟨hl', hw⟩ := mem_iUnion.mp hl
    change some (F, n) ∈ s
    rw [tip_window.mp hw]
    exact hl')
  exact (infinite_range_of_injective (f := fun n : ℕ ↦ some (F, n)) (by
    intro n m hnm; simpa using hnm)) hf

/-- The one-point compactification of Wilansky's ultrafilter space does not have unique
sequential limits. -/
public theorem not_uniqueSequentialLimits_onePoint :
    ¬ UniqueSequentialLimitsSpace (OnePoint Space) := by
  intro h
  have hn : Tendsto nat atTop (𝓝 (tip none)) := by
    rw [tendsto_nhds]
    intro V hv hV
    rw [← Nat.cofinite_eq_atTop]
    exact hv none hV
  have hinf : Tendsto (fun n ↦ (nat n : OnePoint Space)) atTop (𝓝 ∞) := by
    apply OnePoint.tendsto_coe_infty.comp
    apply hasBasis_coclosedCompact.tendsto_right_iff.mpr
    rintro K ⟨hc, hk⟩
    rw [← Nat.cofinite_eq_atTop]
    exact (finite_trace hc hk).compl_mem_cofinite
  exact OnePoint.coe_ne_infty _ (h.eq_of_tendsto
    (OnePoint.continuous_coe.continuousAt.tendsto.comp hn) hinf)

end TopologyByExample.Spaces.WilanskyUltrafilterSpace
