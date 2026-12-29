/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Enumeration
public import TopologyByExample.Forcing.MeasuredTrees.Rates.Readers
import TopologyByExample.Forcing.PartitionTight.Select

/-!
# A sequence of possible fusion steps

The candidates enter a fixed dense set, read a new row and agree with the
old mass down to the levels where the first i entries of the old rows have
been read. The sequence belongs to the elementary submodel. The choice of
i will depend on the external point or sequence of forbidden values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess Filter
open SplittingTrees (str num str_num primrec_str)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ p q d : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {n : ℕ} (e : Numbering V (N ∩ (measured hV).P))

/-- All high cones are below members of the given set. -/
def Crosses (P d q : ZFSet.{u}) :=
  ∃ L, ∀ t ∈ tree q, L ≤ t.length → ∃ r ∈ P, r ∈ d ∧ BelowAt q t r

theorem bounded_crosses (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) (hd : d ∈ N) :
    ∃ B : ZFSet.{u} → Prop, (∀ i, BDef N fun ρ ↦ B (ρ i)) ∧
      ∀ q ∈ (measured hV).P, B q ↔ Crosses (measured hV).P d q := by
  have hne := h.nonempty
  have ho := h.omega
  have ha := h.arithClosed
  obtain ⟨B, hB, eB⟩ := bounded_below h
  obtain ⟨U, hU, eU⟩ := bounded_visible h
  obtain ⟨D, hD, eD⟩ := bounded_two h (R := fun i j ↦ i ≤ (str j).length)
    (by arith ha [primrec_str])
  refine ⟨fun q ↦ ∃ l ∈ ZFSet.omega, ∀ t ∈ ZFSet.omega, U q t → D l t →
    ∃ r ∈ (measured hV).P, r ∈ d ∧ B q r t,
    fun _ ↦ by bdef hne [hU _ _, hD _ _, hB _ _ _], fun q hq ↦ ?_⟩
  have hqc := ((mem_measured hV).mp hq).2
  have e (i) : (∃ r ∈ (measured hV).P, r ∈ d ∧ B q r (zfNat i)) ↔
      ∃ r ∈ (measured hV).P, r ∈ d ∧ BelowAt q (str i) r :=
    exists_congr fun _ ↦ and_congr_right fun hr ↦ and_congr_right fun _ ↦
      eB _ _ hqc ((mem_measured hV).mp hr).2 i
  simp only [forall_mem_omega, exists_mem_omega, eU _ hqc, eD, e, Crosses]
  exact exists_congr fun _ ↦ ⟨fun h t ↦ by simpa only [str_num] using h (num t), fun h _ ↦ h _⟩

theorem Crosses.front (h : ArithModel V θ N) (hq : q ∈ (measured hV).P) (hn : q ∈ N)
    (hc : Crosses (measured hV).P d q) :
    Front e.A (fun j ↦ ∃ z ∈ d, (measured hV).Le (e.x j) z) (mass q) := by
  obtain ⟨L, hL⟩ := hc
  have hq' := ((mem_measured hV).mp hq).2
  have h (t : Str) : ∃ j, t ∈ tree q → t.length = L →
      (∃ z ∈ d, (measured hV).Le (e.x j) z) ∧ BelowAt q t (e.x j) := by
    by_cases ht : t ∈ tree q ∧ t.length = L
    · obtain ⟨z, hz, hzd, h'⟩ := hL _ ht.1 ht.2.ge
      obtain ⟨ha, he⟩ := tree_cone hq ht.1
      have han := cond_mem_submodel h ((family_masses h.arithClosed).cone_mem _
        (mass_mem_submodel h hn hq') _ ht.1)
      obtain ⟨j, hj⟩ := e.surj (ZFSet.mem_inter.mpr ⟨han, ha.mem_left⟩)
      refine ⟨j, fun _ _ ↦ ?_⟩
      rw [hj, BelowAt, he]
      exact ⟨⟨_, hzd, h'.le hq ht.1 hz⟩, fun _ h h' ↦ ⟨h', .inr h⟩⟩
    exact ⟨0, fun h h' ↦ (ht ⟨h, h'⟩).elim⟩
  choose j hj using h
  obtain ⟨b, hb⟩ := ((List.finite_length_eq Bool L).image j).bddAbove
  refine ⟨b, L, fun t ht ht' ↦ ?_⟩
  have he : (t.take L).length = L := by rw [List.length_take, min_eq_left ht]
  have hp := List.take_prefix L t
  obtain ⟨hjd, h'⟩ := hj _ (hq'.isSplitting.down _ ht' _ hp) he
  exact ⟨_, hb ⟨_, he, rfl⟩, hjd, fun _ h ↦ h' _ (hp.trans h)⟩

namespace Rows

include e in
private theorem candidate {s : ℕ → ℕ → Prop} (K : Rows N (measured hV) s)
    (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) (hl : (measured hV).le ∈ N)
    (hd : d ∈ N) (hd' : (measured hV).IsDense d)
    (hn : p ∈ N) (hp' : p ∈ (measured hV).P) (L : ℕ) :
    ∃ q ∈ masses (reals N), 0 < q [] ∧ tree (cond.{u} q) ⊆ tree p ∧ K.Reads (cond q) ∧
      Crosses (measured hV).P d (cond q) ∧ Frozen p (cond q) L ∧
      ∀ k, sumAt (gap q) [] k ≤ sumAt (gap (mass p)) [] k + 2⁻¹ ^ L := by
  have hne := h.nonempty
  let task j := K.Reads (e.x j) ∧ ∃ z ∈ d, (measured hV).Le (e.x j) z
  have hm := mass_mem_submodel h hn ((mem_measured hV).mp hp').2
  obtain ⟨q, hq, ha, -⟩ := (family_masses h.arithClosed).advance
    (A := e.A) (D := fun _ ↦ task) (n := L) hm (R := fun _ _ ↦ True) (fun a ha h0 ↦ by
      have han := cond_mem_submodel h ha
      obtain ⟨z, hz, hza⟩ := hd' _ (cond_mem_measured hV (masses_submodel h ha) h0)
      have hu : ZFSet.sep (fun z ↦ ZFSet.pair z (cond a) ∈ (measured hV).le) d ∈ N :=
        sep_mem_model h.model hd (by bdef hne)
      obtain ⟨z, hzn, hz⟩ := h.model.pick hu ⟨z, ZFSet.mem_sep.mpr ⟨hz, hza⟩⟩
      obtain ⟨hz, hza⟩ := ZFSet.mem_sep.mp hz
      change (measured hV).Le z (cond a) at hza
      obtain ⟨r, hrn, hr, hr'⟩ := K.exists_reader h hp hl hzn hza.mem_left
      obtain ⟨j, rfl⟩ := e.surj (ZFSet.mem_inter.mpr ⟨hrn, hr.mem_left⟩)
      exact ⟨j, ⟨hr', z, hz, hr⟩, e.mass_in h j, trivial, (e.valid j).pos,
        tree_cond ha.1 h0 ▸ ((measured_le hV).mp (hr.trans hza)).2.2⟩)
  have h0 : 0 < q [] := by rw [ha.2.1 [] (Nat.zero_le _)]; exact ((mem_measured hV).mp hp').2.pos
  have he := mass_cond.{u} hq.1 h0
  refine ⟨_, hq, h0, by rw [tree_cond hq.1 h0]; exact ha.1,
    K.reads_of_front (A := e.A) (F := task) (fun j hj ↦ ⟨_, rfl, hj.1⟩)
      (by rw [he]; exact ha.2.2.2),
    ?_, by rw [Frozen, he]; exact ha.2.1, ha.2.2.1⟩
  obtain ⟨b, l, hf⟩ := ha.2.2.2
  unfold Crosses BelowAt
  rw [tree_cond hq.1 h0]
  refine ⟨l, fun t ht hl ↦ ?_⟩
  obtain ⟨j, -, ⟨-, z, hz, h⟩, hu⟩ := hf _ hl ht
  exact ⟨z, h.mem_right, hz, fun _ h' hq ↦ ((measured_le hV).mp h).2.2 (hu _ h' hq)⟩

variable {S : ℕ → ℕ → ℕ → Prop} (R : ∀ j, Rows N (measured hV) (S j)) {F : Marks}

theorem candidates (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) (hl : (measured hV).le ∈ N)
    (hd : d ∈ N) (hd' : (measured hV).IsDense d)
    (hn : p ∈ N) (hp' : p ∈ (measured hV).P) (hr : Ready R p F) (n : ℕ) :
    ∃ f, Chosen N (measured hV).P f ∧ ∀ i, f i ∈ N ∧
      Advance e.A (fun _ j ↦ ∃ z ∈ d, (measured hV).Le (e.x j) z) n (mass p) (mass (f i)) ∧
      (R n).Reads (f i) ∧ ∃ L, Early R p F i L ∧ Frozen p (f i) L := by
  have hne := h.nonempty
  have ho := h.omega
  have ha := h.arithClosed
  have hc := ((mem_measured hV).mp hp').2
  obtain ⟨K, hK⟩ := hc.nearlyFair.exists_calm.{u} n
  obtain ⟨E, hE, -, eE⟩ := (R n).readers h hp
  obtain ⟨C, hC, eC⟩ := bounded_calm h n K
  obtain ⟨U, hU, eU⟩ := bounded_crosses h hp hd
  obtain ⟨A, hA, eA⟩ := bounded_early R h hp F
  obtain ⟨B, hB, eB⟩ := bounded_frozen h
  obtain ⟨T, hT, eT⟩ := bounded_two h (R := fun l _ ↦ K ≤ l ∧ n ≤ l) (by arith ha)
  let J (i q : ZFSet.{u}) := q ∈ E ∧ ZFSet.pair q p ∈ (measured hV).le ∧ C q ∧ U q ∧
    ∃ l ∈ ZFSet.omega, T l i ∧ ∃ u ∈ (measured hV).P, u = p ∧ A u i l ∧ B u q l
  have eJ (i) (q) (hq : q ∈ (measured hV).P) : J (zfNat i) q ↔
      (R n).Reads q ∧ (measured hV).Le q p ∧ Calm q n K ∧ Crosses (measured hV).P d q ∧
        ∃ l, (K ≤ l ∧ n ≤ l) ∧ Early R p F i l ∧ Frozen p q l := by
    simp only [J, eE _ hq, eC _ ((mem_measured hV).mp hq).2, eU _ hq, exists_mem_omega,
      eT, and_left_comm (a := _ ∈ (measured hV).P) (b := _ = p), exists_eq_left, hp',
      true_and, eA _ hp', eB _ _ hc ((mem_measured hV).mp hq).2, ForcingPoset.Le]
  obtain ⟨g, hg, f, hf, eg⟩ := select_in_model h.model ho hp zfNat
    (fun i ↦ ⟨zfNat_mem_omega i, h.nat i⟩) (R := J)
    (fun _ _ ↦ by unfold J; bdef hne [hC _, hU _, hT _ _, hA _ _ _, hB _ _ _]) (fun i ↦ by
      obtain ⟨L, hL, hk, hn'⟩ := ((hr.early i).and ((eventually_ge_atTop K).and
        (eventually_ge_atTop (n+1)))).exists
      obtain ⟨q, hq, h0, hs, hr', hu, ha, hg⟩ := candidate e (R n) h hp hl hd hd' hn hp' L
      have hq' := cond_mem_measured hV (masses_submodel h hq) h0
      refine ⟨_, hq', (eJ i _ hq').mpr ⟨hr', (measured_le hV).mpr ⟨hq', hp', hs⟩,
        hK q hq.1 h0 fun k ↦ (hg k).trans (add_le_add_right ?_ _), hu,
        L, ⟨hk, by omega⟩, hL, ha⟩⟩
      exact pow_le_pow_of_le_one (by norm_num) (by norm_num) hn')
  refine ⟨_, ⟨fun i ↦ (hf i).1, g, hg, eg⟩, fun i ↦ ?_⟩
  obtain ⟨hq, hqn, hj⟩ := hf i
  obtain ⟨hr, hqp, hc, hu, L, ⟨hk, hn'⟩, he, hf⟩ := (eJ i _ hq).mp hj
  exact ⟨hqn, ⟨((measured_le hV).mp hqp).2.2, fun t ht ↦ hf _ (ht.trans hn'),
    hf.gaps hk hc ((mem_measured hV).mp hq).2, hu.front e h hq hqn⟩, hr, L, he, hf⟩

end Rows

end TopologyByExample.MeasuredTrees
