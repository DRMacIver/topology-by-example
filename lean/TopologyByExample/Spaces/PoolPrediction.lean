/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PoolBounds
public import TopologyByExample.Spaces.PoolExhaustion
public import TopologyByExample.Spaces.PoolSampling
public import TopologyByExample.Spaces.PoolStationary

/-!
# Producing a predictor from stationary escape

At a stage closed under the choices of target points, a large enough
initial segment reaches one such point. The bound for the next observation
time allows us to use escape along the sampled subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Order Filter
open scoped Cardinal

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics Schedule

private theorem club_closed (y : I → ℕ → I) :
    IsClub {a : I | ∀ b < a, ∀ n, y b n < a} := by
  have hcf : Order.cof I ≠ ℵ₀ := by
    simpa only [I, OmegaOne, RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have h (b : I) : IsClub {a : I | ∀ n, y b n < a} := by
    rw [show {a : I | ∀ n, y b n < a} = ⋂ n, Ioi (y b n) by ext; simp]
    exact IsClub.iInter_of_countable hcf fun n ↦ isClub_Ioi _
  exact IsClub.diag hcf h

private theorem select_pools (d : Schedule) (v : I → ℕ → ℕ)
    (hv : ∀ a, Monotone (v a)) (hn : ∀ a n, n ≤ v a n) (hs : ∀ a n, d.start a ≤ v a n) :
    ∃ o : Pools, o.tip = d.tip ∧ o.v = v ∧ (∀ a n, o.u a n = d.A a (v a n)) ∧
      ∀ a ∈ d.active, ∀ n i, i ∈ d.A a (v a n) → d.gate a n < i → i ∈ o.L a n := by
  classical
  let u (a : I) n := d.A a (v a n)
  let L (a : I) n := (u a n).filter (fun i ↦ a ∈ d.active ∧ d.gate a n < i)
  let o : Pools := {
    tip := d.tip
    u := u
    v := v
    L := L
    below := fun a n ↦ d.below a _
    mono := fun a ↦ (d.mono a).comp (hv a)
    grow := hn
    early := by
      intro a i hi
      obtain ⟨k, hk⟩ := d.exhaust a i hi
      exact (eventually_ge_atTop k).mono fun n h ↦ d.mono a (h.trans (hn a n)) hk
    seed := by
      intro s k
      obtain ⟨a, ha, hk⟩ := d.seed s k
      exact ⟨a, fun n ↦ ⟨ha.trans (d.mono a (hs a n)), hk.trans (hs a n)⟩⟩
    sub := fun _ _ ↦ Finset.filter_subset _ _
    thin := by
      intro a b hb
      by_cases ha : a ∈ d.active
      · filter_upwards [d.high a ha b hb] with n h i hi
        exact h.trans_lt (Finset.mem_filter.mp hi).2.2
      exact Eventually.of_forall fun _ _ hi ↦ (ha (Finset.mem_filter.mp hi).2.1).elim
    quiet := by
      intro f
      obtain ⟨a, hl, ha, hc⟩ := d.quiet f
      exact ⟨a, hl, fun n ↦ by simp [L, ha], hc⟩ }
  exact ⟨o, rfl, rfl, fun _ _ ↦ rfl,
    fun _ ha _ _ hi ht ↦ Finset.mem_filter.mpr ⟨hi, ha, ht⟩⟩

/-- Stationary escape for finite observations supplies a successful predictor. -/
theorem StationaryEscape.predictor (h : StationaryEscape) : ∃ o : Pools, o.Predicts := by
  classical
  obtain ⟨active, tip, hl, hst, hq⟩ := exists_stations
  obtain ⟨d⟩ := exists_schedule_of_stations active tip hl hst hq
  choose g hg using fun x ↦
    h _ (d.station x) d.bound (fun _ ha ↦ d.reads_bound ha.1)
  let v (a : I) (n : ℕ) := max (d.start a) (max n (majorant (g (d.tip a) a) n))
  have hv (a : I) : Monotone (v a) :=
    monotone_const.max (monotone_id.max (monotone_majorant _))
  obtain ⟨o, htip, hvo, hu, hL⟩ := select_pools d v hv
    (fun _ _ ↦ (le_max_left _ _).trans (le_max_right _ _)) (fun _ _ ↦ le_max_left _ _)
  refine ⟨o, fun F hF x P f hP ↦ ?_⟩
  have hy (b : I) (n : ℕ) : ∃ i ∈ P n, b < i := by
    obtain ⟨c, hc⟩ := exists_gt b
    obtain ⟨i, hi, hci⟩ := isCofinal_of_uncountable (hP n) c
    exact ⟨i, hi, hc.trans_le hci⟩
  choose y hyP hyb using hy
  let t : Table := fun q ↦ (y (q.1.sup id) q.2, F q.1 q.2, f q.2)
  obtain ⟨a, ⟨⟨ha, hx⟩, he⟩, hc⟩ := hg x t (club_closed y)
  have hesc : ¬(o.v a ≤ᶠ[atTop] d.bound a t) := by
    intro hle
    apply he
    filter_upwards [hle] with n hn
    rw [hvo] at hn
    refine le_trans ?_ hn
    unfold v
    rw [hx]
    exact (le_majorant _ _).trans ((le_max_right _ _).trans (le_max_right _ _))
  let e := o.times F a
  have step (n) : e (n + 1) ≤ d.H a t (o.v a (e n)) := by
    change F (o.u a (e n)) (o.v a (e n)) ≤ _
    rw [hu, ← hvo]
    exact le_majorant (fun j ↦ F (d.A a j) j) _
  have hm : Monotone (o.v a) := hvo.symm ▸ hv a
  have hit := escapes_on_subsequence (g := o.v a) (w := d.w a t) (H := d.H a t)
    hm (monotone_majorant _) (monotone_majorant _) (o.strictMono_times hF a) step hesc
  refine ⟨a, htip ▸ hx, fun k ↦ ?_⟩
  obtain ⟨n, hn, hlt⟩ := hit k
  let m := e n
  let b := d.gate a m
  have hw : max (f m) (d.place a (y b m)) ≤ d.w a t m := by
    have hw := le_majorant (fun j ↦ max (t ({d.gate a j}, j)).2.2
      (d.place a (t ({d.gate a j}, j)).1)) m
    simpa only [w, b, t, Finset.sup_singleton, id_eq] using hw
  obtain ⟨hf, hi⟩ := max_lt_iff.mp (hw.trans_lt hlt)
  refine ⟨n, hn, hf, y b m, hL a ha m _ ?_ (hyb b m), hyP b m⟩
  rw [← hvo]
  exact d.mono a hi.le (d.mem_place (hc b (d.lt a ha m) m))

end TopologyByExample.LabelledLadders
