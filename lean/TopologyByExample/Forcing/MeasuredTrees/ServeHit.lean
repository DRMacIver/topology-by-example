/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.AtPoint
public import TopologyByExample.Forcing.MeasuredTrees.CatchLabel
public import TopologyByExample.Forcing.MeasuredTrees.Domains
public import TopologyByExample.Forcing.MeasuredTrees.Readers

/-!
# Serving the point while catching a relation

For every index n ask the dense set also to decide the relation at n.
On a domain of sufficiently large measure the decision and the serving
condition can be chosen by a finite prefix. Splicing yields a hit, and
using a late enough hit ensures that the point is in the corresponding
domain. The label at the prefix of the point is the required decision.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.TrivialMiller
open SplittingTrees (str num str_num primrec_str)

variable {V U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U]
  {θ N D d t : ZFSet.{u}} {M : CTM.{u}} {hV : M.carrier ⊆ V}
  {W : Str → Str → Prop} {m : Str → ℝ} {y : ℕ → Bool} {ε : ℝ} {S : Set Str}

/-- A condition decides a caught relation at or after k. -/
@[expose] def Hits (T : TestSystem.{u}) (t : ZFSet.{u}) (k : ℕ) (p : ZFSet.{u}) :=
  ∃ n ≥ k, ∃ b ∈ T.hit, ZFSet.pair p (ZFSet.pair (zfNat n) b) ∈ t

private theorem exists_labelled (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    (hl : (measured hV).le ∈ N) (hd : D ∈ N) (hs : D ⊆ (measured hV).P)
    (hdown : ∀ p ∈ D, ∀ q, (measured hV).Le q p → q ∈ D)
    (hdense : ∀ m ∈ masses (reals N), 0 < m [] → ∃ p ∈ D, p ∈ N ∧ tree p ⊆ supp m)
    {T : TestSystem.{u}} (hT : T.Mem N) (ht : t ∈ N)
    (htt : Table (measured hV) ZFSet.omega T.B T.U t)
    (hw : Ar (reals N) fun p : Str × Str ↦ W p.1 p.2) (hc : Closed₂ W)
    (hm : m ∈ masses (reals N)) (hm0 : 0 < m [])
    {a b : ℕ × ℕ} (ha : 0 < rat a) (hb : rat b < 1)
    {F : ZFSet.{u} → ZFSet.{u} → Prop} (hF : ∀ i j, BDef N fun ρ ↦ F (ρ i) (ρ j))
    (ef : ∀ q ∈ (measured hV).P, ∀ d ∈ (measured hV).P, F q d ↔
      (∃ i, ∀ v ∈ tree q, v.length = i → ¬ rat a ≤ seen W m v) ∨
      ∀ v ∈ tree q, rat b * mass d [] ≤ seen W (mass d) v) (n : ℕ) :
    ∃ p ∈ (measured hV).P, mass p ≤ uniform ∧ 1 - 2⁻¹ ^ n ≤ mass p [] ∧
      ∃ L, ∀ v : Str, ∃ z ∈ D, ∃ u ∈ T.B, ZFSet.pair z (ZFSet.pair (zfNat n) u) ∈ t ∧
        (measured hV).Le z (cond m) ∧ ∃ q ∈ (measured hV).P, F q z ∧
          (v.length = L → BelowAt p v q) := by
  have hne := h.nonempty
  have hB := hT.B
  have hn := h.nat n
  let A := ZFSet.sep (fun z ↦ ∃ u ∈ T.B, ZFSet.pair z (ZFSet.pair (zfNat n) u) ∈ t) D
  have hA : A ∈ N := sep_mem_model h.model hd (by bdef hne)
  have had (l) (hl' : l ∈ masses (reals N)) (h0 : 0 < l []) :
      ∃ p ∈ A, p ∈ N ∧ tree p ⊆ supp l := by
    obtain ⟨p, hD, hpn, hu⟩ := hdense l hl' h0
    obtain ⟨q, u, hq, hu'⟩ := htt.dense p (hs hD) _ (zfNat_mem_omega n)
    have hv : ZFSet.sep (fun q ↦ ZFSet.pair q p ∈ (measured hV).le) A ∈ N :=
      sep_mem_model h.model hA (by bdef hne)
    obtain ⟨q, hqn, hq⟩ := h.model.pick hv ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr
      ⟨hdown p hD q hq, u, (htt.mem hu').2.2, hu'⟩, hq⟩⟩
    obtain ⟨hq, hqp⟩ := ZFSet.mem_sep.mp hq
    exact ⟨q, hq, hqn, (((measured_le hV).mp hqp).2.2).trans hu⟩
  have h0 : (0 : ℝ) ≤ 1 - 2⁻¹ ^ n := sub_nonneg.mpr (pow_le_one₀ (by norm_num) (by norm_num))
  obtain ⟨p, hp, h1, h2, L, hL⟩ := serving_domain h hp hl hA
    (fun _ h ↦ hs (ZFSet.mem_sep.mp h).1) had hw hc hm hm0 ha hb hF ef h0
    (sub_lt_self _ (by positivity))
  refine ⟨_, hp, h2, h1.le, L, fun v ↦ ?_⟩
  obtain ⟨w, hw, hw', he⟩ : ∃ w ∈ tree p, w.length = L ∧
      (v.length = L → v ∈ tree p → v = w) := by
    by_cases hv : v.length = L ∧ v ∈ tree p
    · exact ⟨v, hv.2, hv.1, fun _ _ ↦ rfl⟩
    obtain ⟨w, hw, hw'⟩ := exists_level hp L
    exact ⟨w, hw, hw', fun h h' ↦ (hv ⟨h, h'⟩).elim⟩
  obtain ⟨q, hq, hu, z, hz, hzm, hf⟩ := hL w hw hw'
  obtain ⟨hz, u, hu', hzu⟩ := ZFSet.mem_sep.mp hz
  refine ⟨_, hz, _, hu', hzu, hzm, _, hq, hf, fun hl s hs ht ↦ ?_⟩
  exact hu s (he hl (((mem_measured hV).mp hp).2.isSplitting.down _ ht _ hs) ▸ hs) ht

/-- Meet the prescribed dense set in the submodel with the two requested guarantees. -/
theorem exists_serving (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    (hl : (measured hV).le ∈ N) (hd : D ∈ N) (hs : D ⊆ (measured hV).P)
    (hdown : ∀ p ∈ D, ∀ q, (measured hV).Le q p → q ∈ D)
    (hdense : ∀ m ∈ masses (reals N), 0 < m [] → ∃ p ∈ D, p ∈ N ∧ tree p ⊆ supp m)
    (hT : (tests U y S d).Mem N) (hG : (tests U y S d).Good N) (ht : t ∈ N)
    (htt : Table (measured hV) ZFSet.omega (tests U y S d).B (tests U y S d).U t)
    (hw : Ar (reals N) fun p : Str × Str ↦ W p.1 p.2) (hc : Closed₂ W)
    (hm : m ∈ masses (reals N)) (hm0 : 0 < m []) (hε : 0 < ε) (k : ℕ) :
    ∃ p ∈ D, p ∈ N ∧ tree p ⊆ supp m ∧ Serves W y ε m (mass p) ∧
      Hits (tests U y S d) t k p := by
  have hne := h.nonempty
  have hA := h.arithClosed
  have hB := hT.B
  have hmN := cond_mem_submodel h hm
  obtain ⟨a, ha, ha'⟩ : ∃ a, 0 < rat a ∧
      (PositiveAt W m y → ∀ i, rat a ≤ seen W m (seg y i)) := by
    by_cases h : PositiveAt W m y
    · obtain ⟨δ, hδ, h⟩ := h
      obtain ⟨a, ha, ha'⟩ := exists_rat le_rfl hδ
      exact ⟨a, ha, fun _ i ↦ ha'.le.trans (h i)⟩
    exact ⟨(1, 0), by norm_num [rat], fun h' ↦ (h h').elim⟩
  obtain ⟨b, hb, hb'⟩ := exists_rat (le_max_left 0 (1 - ε))
    (max_lt zero_lt_one (sub_lt_self _ hε))
  have hC := ArR.le hA ((ArR.rat hA).comp hA (f := fun _ : Str ↦ a) (.const a))
    (ar_seen hA hw hm.2)
  obtain ⟨F, hF, ef⟩ := bounded_test h hp (k := Nat.pair b.1 b.2)
    (C := {v | rat a ≤ seen W m v}) (by simpa using (le_max_left _ _).trans_lt hb) hw hC
  simp only [Nat.unpair_pair, Prod.mk.eta, Set.mem_ofPred_eq] at ef
  obtain ⟨B, hB', eb⟩ := bounded_below h
  obtain ⟨L, hL, el⟩ := bounded_two h (R := fun i j ↦ (str i).length = j)
    (by arith hA [primrec_str])
  obtain ⟨p, l, g, hp', hl', hg, ⟨G, hGN, eg⟩, j, hj⟩ := select_domains h hp
    (h.model.prod_mem hd hB) (fun _ ↦ passes_of_good h hT hG)
    (R := fun n p l i x ↦ ∃ z ∈ D, ∃ u ∈ (tests U y S d).B, x = ZFSet.pair z u ∧
      ZFSet.pair z (ZFSet.pair n u) ∈ t ∧ ZFSet.pair z (cond m) ∈ (measured hV).le ∧
        ∃ q ∈ (measured hV).P, F q z ∧ (L i l → B p q i))
    (fun _ _ _ _ _ ↦ by bdef hne [hF _ _, hL _ _, hB' _ _ _])
    (fun n ↦ by
      obtain ⟨p, hp, hu, hm, l, h⟩ := exists_labelled h hp hl hd hs hdown hdense hT ht htt
        hw hc hm hm0 ha hb' hF ef n
      refine ⟨_, hp, hu, hm, l, fun i ↦ ?_⟩
      obtain ⟨z, hz, u, hu, hzu, hzm, q, hq, hqz, h⟩ := h (str i)
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hz, hu⟩, _, hz, _, hu, rfl, hzu, hzm, _, hq, hqz,
        fun hi ↦ (eb _ _ ((mem_measured hV).mp hp).2 ((mem_measured hV).mp hq).2 i).mpr
          (h ((el _ _).mp hi))⟩)
  obtain ⟨n, hn, z, u, hu, e⟩ := catch_label h hT hG hd hl' hGN eg (fun n i ↦ by
    obtain ⟨z, hz, u, hu, e, h', -⟩ := (hg n i).2.2
    exact ⟨_, hz, _, hu, e, htt.small h'⟩) (max k j)
  obtain ⟨-, hn', z', hz, u', -, e', hzu, hzm, q, hq, hf, hbq⟩ :=
    hg n (num (seg y (l n)))
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e.symm.trans e')
  rw [e] at hn'
  have hsub := ((measured_le hV).mp hzm).2.2
  rw [tree_cond hm.1 hm0] at hsub
  refine ⟨_, hz, (h.model.unpair hn').1, hsub, fun hgood i ↦ ?_,
    n, (le_max_left _ _).trans hn, _, hu, hzu⟩
  simp only [el, str_num, length_seg, true_implies] at hbq
  have ht := (eb _ _ ((mem_measured hV).mp (hp' n)).2 ((mem_measured hV).mp hq).2 _).mp hbq
  rw [str_num] at ht
  have hy := hj n ((le_max_right _ _).trans hn)
  have hq' (r : ℕ) : seg y r ∈ tree q := by
    rcases le_total (l n) r with hr | hr
    · exact ht _ (seg_prefix y hr) (hy _)
    exact ((mem_measured hV).mp hq).2.isSplitting.down _ (ht _ List.prefix_rfl (hy _)) _
      (seg_prefix y hr)
  rcases (ef _ hq _ (hs hz)).mp hf with ⟨i, hi⟩ | h'
  · exact (hi _ (hq' i) (length_seg _ _) (ha' hgood i)).elim
  exact (mul_le_mul_of_nonneg_right ((le_max_right _ _).trans hb.le)
    ((mem_measured hV).mp (hs hz)).2.pos.le).trans (h' _ (hq' i))

end TopologyByExample.MeasuredTrees
