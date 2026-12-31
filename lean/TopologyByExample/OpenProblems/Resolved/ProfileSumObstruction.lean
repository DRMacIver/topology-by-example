/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileSumSteps
import Mathlib.Tactic

/-!
# A harmonic obstruction to characterization

A cluster point of the partial products constructed by `Gauge.procedure`
lies outside the summability subgroup because of contributions indexed by
the harmonic series. The uniform control given by the Baire theorem
ensures that any proposed sequence of characters still converges to the
identity at this point.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SummableTests


namespace Gauge

open SpmAndArxivSurveys TopologicalSpace

variable {X : Type} [CommGroup X] [TopologicalSpace X] (g : Gauge X)
    (v : ℕ → (X →* Circle)) (s : ℕ → g.Step)
    (h : ∀ n, g.Link v n univ (s n) (s (n + 1)))

include h in
private theorem lower (j m : ℕ) (hm : j + 1 ≤ m) :
    r j / 2 + r m / 4 ≤ g.q (s (j + 1)).k (g.j (s m).p) := by
  have hk : StrictMono (fun n => (s n).k) := strictMono_nat_of_lt_succ fun n => (h n).k
  induction m, hm using Nat.le_induction with
  | base => linarith [(h j).peak, show r (j + 1) < r j from sub_pos.mp (err_pos j)]
  | succ m hm ih =>
    have hp := (h m).preserve _ (hk.monotone hm)
    unfold err at hp
    linarith

include h in
private theorem outside {x : X} {φ : ℕ → ℕ} (hφ : StrictMono φ)
    (hx : Tendsto (fun n => g.j (s (φ n)).p) atTop (𝓝 x)) :
    x ∉ g.H := by
  have hk : StrictMono (fun n => (s n).k) := strictMono_nat_of_lt_succ fun n => (h n).k
  have hl (j : ℕ) : r j / 2 ≤ g.q (s (j + 1)).k x := by
    apply ge_of_tendsto (((g.cont _).tendsto _).comp hx)
    filter_upwards [hφ.tendsto_atTop.eventually (eventually_ge_atTop (j + 1))] with m hm
    exact (le_add_of_nonneg_right (div_nonneg (r_pos (φ m)).le (by norm_num : (0:ℝ) ≤ 4))).trans
      (g.lower v s h j _ hm)
  intro hx'
  apply r_not_summable
  have hks : Injective (fun j => (s (j + 1)).k) :=
    (hk.comp (show StrictMono (fun j : ℕ => j + 1) from strictMono_nat_of_lt_succ
      (fun _ => Nat.lt_succ_self _))).injective
  exact Summable.of_nonneg_of_le (fun j => (r_pos j).le)
    (fun j => (div_le_iff₀ (by norm_num : (0:ℝ)<2)).mp (hl j))
    (((g.summ _ hx').comp_injective hks).mul_right 2)


include h in
private theorem upper (hs : (s 0).p = 1) {i j : ℕ}
    (hij : (s j).l ≤ i) (hji : i < (s (j + 1)).l) {ε : ℝ}
    (hε : len (v i (g.j ((s j).p⁻¹ * (s (j + 1)).p))) ≤ ε)
    (m : ℕ) (hm : j + 1 ≤ m) :
    len (v i (g.j (s m).p)) ≤ r j + ε + r (j + 1) - r m := by
  have hl : StrictMono (fun n => (s n).l) := strictMono_nat_of_lt_succ fun n => (h n).l
  induction m, hm using Nat.le_induction with
  | base =>
    have ht : len (v i (g.j (s j).p)) ≤ r j := by
      cases j with
      | zero => simpa [hs, len_one] using (r_pos 0).le
      | succ j => exact (h j).late i hij
    rw [add_sub_cancel_right]
    have he : (s (j + 1)).p = (s j).p * ((s j).p⁻¹ * (s (j + 1)).p) := by simp
    rw [he, map_mul,map_mul]
    exact (len_mul _ _).trans (add_le_add ht hε)
  | succ m hm ih =>
    have hp := (h m).early _ (hji.trans_le (hl.monotone hm))
    unfold err at hp
    linarith

include h in
private theorem converges [PolishSpace X] [IsTopologicalGroup X]
    (hs : (s 0).p = 1) (hs₀ : (s 0).l = 0)
    (hc : ∀ i, Continuous (v i))
    (hv : ∀ a : g.Domain, Tendsto (fun i => v i (g.j a)) atTop (𝓝 1))
    (ht : Tendsto (fun n => (s n).p⁻¹ * (s (n + 1)).p) atTop (𝓝 1))
    {x : X} {φ : ℕ → ℕ} (hφ : StrictMono φ)
    (hx : Tendsto (fun n => g.j (s (φ n)).p) atTop (𝓝 x)) :
    Tendsto (fun i => v i x) atTop (𝓝 1) := by
  apply len_to_one.mpr
  refine tendsto_order.mpr ⟨fun a ha => Eventually.of_forall fun _ => ha.trans_le (len_pos _), ?_⟩
  intro ε hε
  have hε' : 0 < ε / 4 := by positivity
  obtain ⟨U, hU, hsmall⟩ := char_control (fun i => (v i).comp g.j)
    (fun i => (hc i).comp g.continuous_j) hv hε'
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((ht.eventually hU).and (r_lim.eventually_le_const hε'))
  have hl : StrictMono (fun n => (s n).l) := strictMono_nat_of_lt_succ fun n => (h n).l
  filter_upwards [eventually_ge_atTop (s N).l] with i hi
  have hex : ∃ n, i < (s (n + 1)).l := ⟨i, lt_of_lt_of_le (Nat.lt_succ_self _) (hl.id_le _)⟩
  let j := Nat.find hex
  have hji : i < (s (j + 1)).l := Nat.find_spec hex
  have hij : (s j).l ≤ i := by
    rcases Nat.eq_zero_or_pos j with hj | hj
    · rw [hj, hs₀]
      exact Nat.zero_le _
    have h' := Nat.find_min hex (show j - 1 < j from Nat.sub_lt hj (by norm_num))
    simpa [Nat.sub_add_cancel hj,not_lt] using h'
  have hjN : N ≤ j := Nat.le_of_lt_succ (hl.lt_iff_lt.mp (hi.trans_lt hji))
  refine lt_of_le_of_lt (b := 3 * (ε / 4)) ?_ (by linarith)
  apply le_of_tendsto (((continuous_len.comp (hc i)).tendsto _).comp hx)
  filter_upwards [hφ.tendsto_atTop.eventually (eventually_ge_atTop (j + 1))] with m hm
  refine (g.upper v s h hs hij hji (hsmall _ (hN j hjN).1 i) _ hm).trans ?_
  linarith [(hN j hjN).2, (hN (j + 1) (Nat.le_succ_of_le hjN)).2, r_pos (φ m)]

/-- Characters cannot characterize a summability condition admitting
arbitrarily late peaks at every harmonic scale. -/
public theorem not_characterized [CompactSpace X] [PolishSpace X] [IsTopologicalGroup X]
    (hp : g.Peaks) : ¬ IsCharacterizedSubgroup g.H := by
  rintro ⟨v,hc,hv⟩
  have hv' (a : g.Domain) := (hv _).mp (g.mem a)
  obtain ⟨s,hs,hs₀,h,ht⟩ := g.procedure v hp hc hv'
  obtain ⟨x,φ,hφ,hx⟩ := CompactSpace.tendsto_subseq (fun n => g.j (s n).p)
  exact g.outside v s h hφ hx ((hv x).mpr (g.converges v s h hs hs₀ hc hv' ht hφ hx))

end Gauge

end TopologyByExample.OpenProblems.Resolved.SummableTests
