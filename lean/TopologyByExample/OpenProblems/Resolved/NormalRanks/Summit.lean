/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Ladder
import Mathlib.Tactic

/-!
# Agreement of the two suprema

Choose one point between each pair of thresholds. The supremum of
their ranks has uncountable cofinality. Its scale function agrees
eventually with the coordinatewise supremum of the lower thresholds,
since both are exact upper bounds in the eventual order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

namespace Scale

variable (s : Scale)

/-- Coordinatewise suprema, with the cofinality information we need. -/
def Peak (g : s.Stage → s.Cut) (z : ℕ → Ordinal.{0}) : Prop :=
  ∀ n, z n ≤ (s.κ n).ord ∧ High (z n) ∧ (∀ i, (g i).val n < z n) ∧
    ∀ β < z n, ∃ i, β < (g i).val n

theorem peak {g : s.Stage → s.Cut} (hg : ∀ n, StrictMono fun i ↦ (g i).val n) :
    ∃ z, s.Peak g z := by
  choose z hz using fun n ↦ s.summit (hg n) (fun i ↦ ((g i).property n).le)
  exact ⟨z, hz⟩

theorem Peak.bound {s : Scale} {g z} (hz : s.Peak g z)
    (hg : ∀ n, StrictMono fun i ↦ (g i).val n) {f : ℕ → Ordinal.{0}} {l : ℕ}
    (hf : ∀ n ≥ l, f n < z n) : ∃ i, ∀ n ≥ l, f n < (g i).val n := by
  have h (n : ℕ) : ∃ i, l ≤ n → f n < (g i).val n := by
    by_cases hn : l ≤ n
    · obtain ⟨i, hi⟩ := (hz n).2.2.2 _ (hf n hn)
      exact ⟨i, fun _ ↦ hi⟩
    exact ⟨Classical.arbitrary _, fun h ↦ (hn h).elim⟩
  choose u hu using h
  obtain ⟨j, hj⟩ := s.above u
  exact ⟨j, fun n hn ↦ (hu n hn).trans (hg n (hj n))⟩

theorem eventually_le_of_exact {u v : ℕ → Ordinal.{0}}
    (hu : ∀ᶠ n in atTop, 0 < u n)
    (h : ∀ w : ℕ → Ordinal.{0}, (∀ᶠ n in atTop, w n < u n) → ∀ᶠ n in atTop, w n < v n) :
    ∀ᶠ n in atTop, u n ≤ v n := by
  let w (n : ℕ) := if v n < u n then v n else 0
  have hw : ∀ᶠ n in atTop, w n < u n := by
    filter_upwards [hu] with n hn
    unfold w
    split <;> assumption
  filter_upwards [h w hw] with n hn
  exact le_of_not_gt fun he ↦ (lt_irrefl (v n)) (by simpa only [w, he, ↓reduceIte] using hn)

theorem peak_rank {g b : s.Stage → s.Cut} {z}
    (hgb : ∀ i n, (g i).val n ≤ (b i).val n)
    (hbg : ∀ i j, i < j → ∀ n, (b i).val n < (g j).val n)
    (hz : s.Peak g z) (x : s.Stage → s.Pt)
    (hx : ∀ i, ∀ᶠ n in atTop, (g i).val n < ((x i).seq n).val ∧
      ((x i).seq n).val ≤ (b i).val n) :
    ∃ δ < s.lam.ord, ∀ᶠ n in atTop, z n = s.f δ n := by
  have hg (n : ℕ) : StrictMono fun i ↦ (g i).val n :=
    fun i j hij ↦ (hgb i n).trans_lt (hbg i j hij n)
  let r (i : s.Stage) := (x i).rank
  have hr (i) : r i < s.lam.ord := (x i).lt
  have he (i) : ∀ᶠ n in atTop, (g i).val n < s.f (r i) n ∧ s.f (r i) n ≤ (b i).val n := by
    filter_upwards [hx i, (x i).agrees] with n hn h
    rw [h] at hn
    exact hn
  have mono : StrictMono r := by
    intro i j hij
    by_contra! hn
    obtain ⟨n, hi, hj, h⟩ := ((he i).and ((he j).and (s.f_mono _ _ hn (hr i)))).exists
    exact ((hi.2.trans_lt (hbg i j hij n)).trans hj.1).not_ge h
  have sm : #s.Stage < Cardinal.lift.{1} s.lam := by
    change #(Iio (s.κ 0).ord) < _
    rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord, Cardinal.lift_lt]
    exact s.lt_lam 0
  obtain ⟨a, ha, hb⟩ := small_bound s.lam_isRegular sm r hr
  obtain ⟨δ, hd, hh, hδ, hd'⟩ := s.summit mono hb
  have d := hd.trans_lt ha
  have upper (β) (hβ : β < δ) : ∀ᶠ n in atTop, s.f β n < z n := by
    obtain ⟨i, hi⟩ := hd' β hβ
    obtain ⟨j, hj⟩ := s.later i
    filter_upwards [s.strict _ _ hi (hr i), he i] with n hn hi'
    exact ((hn.trans_le hi'.2).trans (hbg i j hj n)).trans ((hz n).2.2.1 j)
  have u : ∀ᶠ n in atTop, s.f δ n ≤ z n := by
    apply eventually_le_of_exact ((s.high _ d hh).mono fun _ h ↦ h.1)
    intro w hw
    obtain ⟨β, hβ, h⟩ := s.exactBound _ d hh w hw
    filter_upwards [h, upper _ hβ] with n hn h'
    exact hn.trans h'
  have v : ∀ᶠ n in atTop, z n ≤ s.f δ n := by
    apply eventually_le_of_exact (Eventually.of_forall fun n ↦ (hz n).2.1.1)
    intro w hw
    obtain ⟨l, hl⟩ := eventually_atTop.mp hw
    obtain ⟨i, hi⟩ := hz.bound hg hl
    filter_upwards [eventually_ge_atTop l, he i, s.strict _ _ (hδ i) d] with n hn h h'
    exact ((hi n hn).trans h.1).trans h'
  exact ⟨δ, d, (v.and u).mono fun _ h ↦ le_antisymm h.1 h.2⟩

end Scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
