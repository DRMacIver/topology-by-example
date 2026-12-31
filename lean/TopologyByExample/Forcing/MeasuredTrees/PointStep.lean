/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Guard
public import TopologyByExample.Forcing.MeasuredTrees.PointFusion
public import TopologyByExample.Forcing.MeasuredTrees.ServeHit
import Mathlib.Tactic.Ring

/-!
# Accommodating an extra row during fusion

Choose readers below a dense set in the submodel, serving the current
closed test. On the resulting reader add the guard of the new row. Its
exceptions and the loss at the front together cost at most the difference
between two consecutive shares.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees.Rows

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ p d : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {y : ℕ → Bool}
  (K : Rows N (measured hV)) (e : Numbering V (N ∩ (measured hV).P))

/-- A condition from the submodel decides a list missed by the point. -/
def GoodDecision (y : ℕ → Bool) (r m j : ℕ) :=
  ∃ a : ℕ, K.K (e.x j) (zfNat r) (zfNat m) (zfNat a) ∧
    ¬∃ s ∈ listSet a, s = seg y s.length

/-- For one entry, uniformly high cones satisfying the guard have good decisions.
A bad decision on a reading cone has a single witness, visible at some finite length. -/
theorem guard_front (h : ArithModel V θ N) (hp : p ∈ (measured hV).P)
    (hn : p ∈ N) (hr : K.Reads p) {r c i m : ℕ} (hrc : r < c) (him : i ≤ m) :
    ∃ L, ∀ t ∈ tree p, L ≤ t.length → t ∈ slice (K.guard p c i) y →
      ∃ j, K.GoodDecision e y r m j ∧ BelowAt p t (e.x j) := by
  obtain ⟨L, hL⟩ := hr r m
  have hc := ((mem_measured hV).mp hp).2
  have hb (x : Str) : ∃ b : ℕ, x ∈ tree p → x.length = L →
      ∃ a, K.Decides p x r m a ∧ ((∃ s ∈ listSet a, s = seg y s.length) →
        ∃ s ∈ listSet a, s = seg y s.length ∧ s.length ≤ b) := by
    by_cases hx : x ∈ tree p ∧ x.length = L
    · obtain ⟨a, ha⟩ := hL x hx.1 hx.2.ge
      by_cases hu : ∃ s ∈ listSet a, s = seg y s.length
      · obtain ⟨s, hs, he⟩ := hu
        exact ⟨s.length, fun _ _ ↦ ⟨_, ha, fun _ ↦ ⟨_, hs, he, le_rfl⟩⟩⟩
      exact ⟨0, fun _ _ ↦ ⟨a, ha, fun h ↦ (hu h).elim⟩⟩
    exact ⟨0, fun h h' ↦ (hx ⟨h, h'⟩).elim⟩
  choose b hb using hb
  obtain ⟨B, hB⟩ := ((List.finite_length_eq Bool L).image b).bddAbove
  refine ⟨max L B, fun t ht hlt hg ↦ ?_⟩
  have hxt := List.take_prefix L t
  have hx := hc.isSplitting.down _ ht _ hxt
  have hx' : (t.take L).length = L := by
    rw [List.length_take, min_eq_left ((le_max_left _ _).trans hlt)]
  obtain ⟨a, ⟨z, hz, ha, hza⟩, hbad⟩ := hb _ hx hx'
  obtain ⟨hq, he⟩ := tree_cone hp hx
  have hn' := cond_mem_submodel h ((family_masses h.arithClosed).cone_mem _
    (mass_mem_submodel h hn hc) _ hx)
  obtain ⟨j, hj⟩ := e.surj (ZFSet.mem_inter.mpr ⟨hn', hq.mem_left⟩)
  refine ⟨j, ?_⟩
  rw [GoodDecision, hj]
  refine ⟨⟨a, K.down (hza.le hp hx hz) ha, fun hu ↦ ?_⟩, ?_⟩
  · obtain ⟨s, hs, hs', hl⟩ := hbad hu
    refine hg r hrc m him a ⟨_, hz, ha, fun _ h ↦ hza _ (hxt.trans h)⟩ s hs
      ?_
    conv_lhs => rw [hs']
    exact seg_prefix y (hl.trans ((hB ⟨_, hx', rfl⟩).trans ((le_max_right _ _).trans hlt)))
  rw [BelowAt, he]
  exact fun _ h h' ↦ ⟨h', Or.inr (hxt.trans h)⟩

/-- One stage of fusion, including a dense set, one more row and one hit. -/
theorem step (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) (hl : (measured hV).le ∈ N)
    {V₀ : Set ZFSet.{u}} [TransitiveModel V₀] {S : Set Str} {δ t : ZFSet.{u}}
    (hT : (tests V₀ y S δ).Mem N) (hG : (tests V₀ y S δ).Good N) (ht : t ∈ N)
    (htt : Table (measured hV) ZFSet.omega (tests V₀ y S δ).B (tests V₀ y S δ).U t) (k : ℕ)
    {D : ℕ → ℕ → Prop} {n : ℕ} (hd : d ∈ N) (hdense : (measured hV).IsDense d)
    (hD : ∀ j, (∃ z ∈ d, (measured hV).Le (e.x j) z) →
      Hits (tests V₀ y S δ) t k (e.x j) → D n j)
    {m : Str → ℝ} (hm : m ∈ masses (reals N)) (hm0 : 0 < m [])
    {U : Str → Str → Prop} (hu : Ar (reals N) fun a : Str × Str ↦ U a.1 a.2)
    (hc : Closed₂ U) (hk : Keeps U y m (share n * m [])) :
    ∃ q ∈ masses (reals N), Advance e.A D n m q ∧ ∃ U',
      (Ar (reals N) fun a : Str × Str ↦ U' a.1 a.2) ∧ Closed₂ U' ∧
      Keeps U' y q (share (n + 1) * q []) ∧ (∀ s t, U' s t → U s t) ∧
      Safe e.A (K.GoodDecision e y 0) q (slice U' y) := by
  have hne := h.nonempty
  have hA := h.arithClosed
  obtain ⟨E, he, hes, her⟩ := K.readers h hp
  let B := ZFSet.sep (fun p ↦ ∃ z ∈ d, ZFSet.pair p z ∈ (measured hV).le) E
  have hb : B ∈ N := sep_mem_model h.model he (by bdef hne)
  have hbs : B ⊆ (measured hV).P := fun _ h ↦ hes (ZFSet.mem_sep.mp h).1
  have hdown (p) (hpb : p ∈ B) (q) (hq : (measured hV).Le q p) : q ∈ B := by
    obtain ⟨he, z, hz, hpz⟩ := ZFSet.mem_sep.mp hpb
    refine ZFSet.mem_sep.mpr ⟨(her _ hq.mem_left).mpr ?_, z, hz, hq.trans hpz⟩
    intro r m
    obtain ⟨L, hL⟩ := (her _ hq.mem_right).mp he r m
    have hs := ((measured_le hV).mp hq).2.2
    refine ⟨L, fun t ht hl ↦ ?_⟩
    obtain ⟨a, p, hp, ha, h⟩ := hL _ (hs ht) hl
    exact ⟨a, p, hp, ha, h.mono hs⟩
  have hb' (a) (ha : a ∈ masses (reals N)) (ha0 : 0 < a []) :
      ∃ p ∈ B, p ∈ N ∧ tree p ⊆ supp a := by
    have han := cond_mem_submodel h ha
    obtain ⟨z, hz, hza⟩ := hdense _ (cond_mem_measured hV (masses_submodel h ha) ha0)
    have hu : ZFSet.sep (fun z ↦ ZFSet.pair z (cond a) ∈ (measured hV).le) d ∈ N :=
      sep_mem_model h.model hd (by bdef hne)
    obtain ⟨z, hzn, hz⟩ := h.model.pick hu ⟨z, ZFSet.mem_sep.mpr ⟨hz, hza⟩⟩
    obtain ⟨hz, hza⟩ := ZFSet.mem_sep.mp hz
    change (measured hV).Le z (cond a) at hza
    obtain ⟨r, hrn, hr, hr'⟩ := K.exists_reader h hp hl hzn hza.mem_left
    exact ⟨r, ZFSet.mem_sep.mpr ⟨(her r hr.mem_left).mpr hr', z, hz, hr⟩, hrn,
      tree_cond ha.1 ha0 ▸ ((measured_le hV).mp (hr.trans hza)).2.2⟩
  let ε : ℝ := 2⁻¹ ^ (n + 4)
  have hε : 0 < ε := by unfold ε; positivity
  let task (j : ℕ) := e.x j ∈ B ∧ Hits (tests V₀ y S δ) t k (e.x j)
  obtain ⟨q, hq, ha, Y, -, hpieces, -, hcov⟩ := (family_masses hA).advance
    (A := e.A) (D := fun _ ↦ task) (n := n) hm (R := Serves U y ε)
    (fun a ha h0 ↦ by
      obtain ⟨p, hb, hn, ht, hs, hh⟩ := exists_serving h hp hl hb hbs hdown hb' hT hG ht htt
        hu hc ha h0 hε k
      obtain ⟨j, rfl⟩ := e.surj (ZFSet.mem_inter.mpr ⟨hn, hbs hb⟩)
      exact ⟨j, ⟨hb, hh⟩, e.mass_in h j, hs, (e.valid j).pos, ht⟩)
  have heq := ha.2.1 [] (Nat.zero_le n)
  have hq0 : 0 < q [] := heq.symm ▸ hm0
  have hqn := cond_mem_submodel h hq
  have hqp := cond_mem_measured hV (masses_submodel h hq) hq0
  have hr : K.Reads (cond q) := K.reads_of_front (A := e.A) (F := task)
    (fun j hj ↦ ⟨_, rfl, (her _ (e.inP j)).mp (ZFSet.mem_sep.mp hj.1).1⟩)
    (by rw [mass_cond hq.1 hq0]; exact ha.2.2.2)
  obtain ⟨i, hi, hi'⟩ := K.exists_guard h hp (r := fun _ ↦ cond q) (fun _ ↦ hqp)
    (R := fun _ z ↦ z = cond q) (fun _ _ ↦ by bdef hne) (fun _ _ _ ↦ Iff.rfl)
    (fun _ ↦ passes_of_good h hT hG) 1 (n + 4)
  simp only [mass_cond hq.1 hq0] at hi'
  have hk' := (hk.step hc hm.1.toIsMass hq.1.toIsMass heq hε hpieces hcov).and
    hq.1.toIsMass hi'
  refine ⟨_, hq, ⟨ha.1, ha.2.1, ha.2.2.1, ?_⟩,
    fun t v ↦ U t v ∧ K.guard (cond q) 1 i t v, Ar.and hA hu hi,
    fun t v h t' v' ht hv he ↦ ⟨hc t v h.1 _ _ ht hv he,
      K.closed_guard _ _ _ t v h.2 _ _ ht hv he⟩, ?_, fun _ _ h ↦ h.1, i, fun j hj ↦ ?_⟩
  · obtain ⟨b, L, hf⟩ := ha.2.2.2
    refine ⟨b, L, fun t ht h ↦ ?_⟩
    obtain ⟨j, hj, hB, h⟩ := hf _ ht h
    exact ⟨j, hj, hD _ (ZFSet.mem_sep.mp hB.1).2 hB.2, h⟩
  · convert hk' using 1
    rw [heq]
    unfold ε share
    ring
  obtain ⟨L, hL⟩ := K.guard_front e (y := y) h hqp hqn hr (Nat.zero_lt_succ 0) hj
  refine ⟨L, fun t hl ht hu ↦ ?_⟩
  obtain ⟨a, ha, hf⟩ := hL t (by rwa [tree_cond hq.1 hq0]) hl hu.2
  rw [BelowAt, tree_cond hq.1 hq0] at hf
  exact ⟨a, ha, hf⟩

end TopologyByExample.MeasuredTrees.Rows
