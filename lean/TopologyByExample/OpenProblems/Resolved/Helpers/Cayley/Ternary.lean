/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

import Mathlib.Algebra.Group.TypeTags.Finite
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Data.Finsupp.Fintype
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
public import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Data
import TopologyByExample.OpenProblems.Resolved.Helpers.Cayley.Tree

/-!
# The ternary Cayley graph

The number of common neighbours identifies each coordinate axis. A graph
automorphism fixing zero acts either by the identity or by global negation.
The coloring can exclude the second possibility.

These proofs were written by Antigravity (Google's Gemini 4 Neon) under the direction of
Evgenii Pavlov. This file was factored out by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.Cayley

private abbrev Z3A : Type := ℕ →₀ ZMod 3
private abbrev Z3G : Type := Multiplicative Z3A

private def z3e (n : ℕ) (c : ZMod 3) : Z3A := Finsupp.single n c

private theorem z3_three_nsmul (v : Z3A) : 3 • v = 0 := by
  ext n; simp only [Finsupp.coe_smul, Pi.smul_apply, Finsupp.zero_apply]
  have : ∀ a : ZMod 3, 3 • a = 0 := by decide
  exact this (v n)

private theorem z3_nonzero_cases {c : ZMod 3} (hc : c ≠ 0) : c = 1 ∨ c = 2 := by
  fin_cases c
  · exact (hc rfl).elim
  · exact Or.inl rfl
  · exact Or.inr rfl

private theorem z3e_ne_zero {n : ℕ} {c : ZMod 3} (hc : c ≠ 0) : z3e n c ≠ 0 := by
  intro h
  have := congrArg (fun v : Z3A ↦ v n) h
  exact hc (by simpa only [z3e, Finsupp.single_eq_same, Finsupp.coe_zero, Pi.zero_apply] using this)

private theorem z3e_eq_iff {i j : ℕ} {a b : ZMod 3} (ha : a ≠ 0) (hb : b ≠ 0) :
    z3e i a = z3e j b ↔ i = j ∧ a = b := by
  constructor
  · intro h
    by_cases hij : i = j
    · subst hij
      have h0 := congrArg (fun v : Z3A ↦ v i) h
      exact ⟨rfl, by simpa only [z3e, Finsupp.single_eq_same] using h0⟩
    · have h0 := congrArg (fun v : Z3A ↦ v i) h
      exact (ha (by simpa [z3e, Finsupp.single_eq_same, single_ne (Ne.symm hij)] using h0)).elim
  · rintro ⟨rfl, rfl⟩; rfl

private theorem z3_pair_ne_zero {i j : ℕ} {c : ZMod 3} (hij : i ≠ j) (hc : c ≠ 0) :
    z3e i c + z3e j c ≠ 0 := by
  intro h
  have := congrArg (fun v : Z3A ↦ v i) h
  exact hc (by simpa [z3e, Finsupp.single_eq_same, single_ne hij.symm] using this)

private theorem z3_pair_ne_single {i j k : ℕ} {a b : ZMod 3} (hij : i ≠ j) (ha : a ≠ 0) :
    z3e i a + z3e j a ≠ z3e k b := by
  intro h
  by_cases hik : i = k
  · subst hik
    have := congrArg (fun v : Z3A ↦ v j) h
    exact ha (by simpa [z3e, Finsupp.single_eq_same, single_ne hij] using this)
  · have := congrArg (fun v : Z3A ↦ v i) h
    exact ha <| by
      simpa [z3e, Finsupp.single_eq_same, single_ne hij.symm, single_ne (Ne.symm hik)] using this

private theorem z3_pair_eq_pair {i j a b : ℕ} {c d : ZMod 3}
    (hij : i ≠ j) (hab : a ≠ b) (hc : c ≠ 0) (_hd : d ≠ 0)
    (h : z3e i c + z3e j c = z3e a d + z3e b d) :
    c = d ∧ ((i = a ∧ j = b) ∨ (i = b ∧ j = a)) := by
  have hi : (z3e a d + z3e b d) i = c := by
    rw [← h]; simp only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
        single_ne hij.symm, add_zero]
  have hj : (z3e a d + z3e b d) j = c := by
    rw [← h]; simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hij, Finsupp.single_eq_same,
        zero_add]
  by_cases hia : i = a
  · subst hia
    have hcd : d = c := by simpa [z3e, Finsupp.single_eq_same, single_ne hab.symm] using hi
    by_cases hjb : j = b
    · exact ⟨hcd.symm, Or.inl ⟨rfl, hjb⟩⟩
    · simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hij, single_ne (Ne.symm hjb),
        add_zero] at hj
      exact (hc hj.symm).elim
  · by_cases hib : i = b
    · subst hib
      have hcd : d = c := by simpa [z3e, Finsupp.single_eq_same, single_ne hab] using hi
      by_cases hja : j = a
      · exact ⟨hcd.symm, Or.inr ⟨rfl, hja⟩⟩
      · simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hja), single_ne hij,
          add_zero] at hj
        exact (hc hj.symm).elim
    · simp [z3e, single_ne (Ne.symm hia), single_ne (Ne.symm hib)] at hi
      exact (hc hi.symm).elim

private def z3IsGenA (v : Z3A) : Prop :=
  (∃ (n : ℕ) (c : ZMod 3), c ≠ 0 ∧ v = z3e n c) ∨
  (∃ (i j : ℕ) (c : ZMod 3), treeAdj i j ∧ c ≠ 0 ∧ v = z3e i c + z3e j c)

private theorem z3IsGenA_neg {v : Z3A} (hv : z3IsGenA v) : z3IsGenA (-v) := by
  rcases hv with ⟨n, c, hc, rfl⟩ | ⟨i, j, c, hij, hc, rfl⟩
  · left
    refine ⟨n, -c, neg_ne_zero.mpr hc, ?_⟩
    simp only [z3e, Finsupp.single_neg]
  · right
    refine ⟨i, j, -c, hij, neg_ne_zero.mpr hc, ?_⟩
    ext k; simp only [Finsupp.neg_apply, Finsupp.add_apply, z3e, Finsupp.single_apply]
    split_ifs <;> ring

private theorem z3IsGenA_support_le_two {v : Z3A} (hv : z3IsGenA v) : v.support.card ≤ 2 := by
  rcases hv with ⟨n, c, _, rfl⟩ | ⟨i, j, c, _, _, rfl⟩
  · exact (card_support_single_le n c).trans (by omega)
  · calc
      (z3e i c + z3e j c).support.card ≤ (z3e i c).support.card + (z3e j c).support.card :=
        (Finset.card_le_card Finsupp.support_add).trans (Finset.card_union_le _ _)
      _ ≤ 1 + 1 := add_le_add (card_support_single_le i c)
          (card_support_single_le j c)
      _ = 2 := rfl

private theorem z3_cn_single (n : ℕ) (c : ZMod 3) (hc : c ≠ 0) :
    {u : Z3A | z3IsGenA u ∧ z3IsGenA (u - z3e n c)} =
      ({z3e n (-c)} ∪ (treeNbrs n).image (fun m ↦ z3e m (-c)) ∪
        (treeNbrs n).image (fun m ↦ z3e n c + z3e m c) : Finset Z3A) := by
  have h2c : -c - c = c := by rcases z3_nonzero_cases hc with rfl | rfl <;> decide
  have h2c' : c + c = -c := by rcases z3_nonzero_cases hc with rfl | rfl <;> decide
  ext u
  simp only [Set.mem_ofPred_eq, Finset.mem_coe, Finset.mem_union, Finset.mem_singleton,
    Finset.mem_image, mem_treeNbrs_iff]
  constructor
  · rintro ⟨hu, hun⟩
    rcases hu with ⟨m, d, hd, rfl⟩ | ⟨i, j, d, hij, hd, rfl⟩
    · by_cases hmn : m = n
      · subst hmn
        rcases z3_nonzero_cases hc with rfl | rfl <;> rcases z3_nonzero_cases hd with rfl | rfl
        · rw [sub_self] at hun
          rcases hun with ⟨k, a, ha, hk⟩ | ⟨i, j, a, hij, ha, hk⟩
          · exact (z3e_ne_zero ha hk.symm).elim
          · exact (z3_pair_ne_zero (treeAdj_ne hij) ha hk.symm).elim
        · exact Or.inl (Or.inl (by rfl))
        · exact Or.inl (Or.inl (by rfl))
        · rw [sub_self] at hun
          rcases hun with ⟨k, a, ha, hk⟩ | ⟨i, j, a, hij, ha, hk⟩
          · exact (z3e_ne_zero ha hk.symm).elim
          · exact (z3_pair_ne_zero (treeAdj_ne hij) ha hk.symm).elim
      · have hsub : z3e m d - z3e n c = z3e m d + z3e n (-c) := by simp only [z3e, sub_eq_add_neg,
          Finsupp.single_neg]
        rw [hsub] at hun
        rcases hun with ⟨k, a, ha, hk⟩ | ⟨i, j, a, hij, ha, hk⟩
        · exfalso
          by_cases hmk : m = k
          · subst hmk
            have h0 := congrArg (fun v : Z3A ↦ v n) hk
            exact hc (by simpa [z3e, Finsupp.single_eq_same, single_ne hmn] using h0)
          · have h0 := congrArg (fun v : Z3A ↦ v m) hk
            exact hd <| by
              simpa [z3e, Finsupp.single_eq_same, single_ne (Ne.symm hmn),
                single_ne (Ne.symm hmk)] using h0
        · have hij_ne : i ≠ j := treeAdj_ne hij
          have hm_val : (z3e i a + z3e j a) m = d := by
            rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne (Ne.symm hmn)]
          have hn_val : (z3e i a + z3e j a) n = -c := by
            rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne hmn]
          by_cases hmi : m = i
          · subst hmi
            have hda : a = d := by
              simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm] using hm_val
            by_cases hnj : n = j
            · subst hnj
              have hca : a = -c := by
                simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne] using hn_val
              exact Or.inl (Or.inr ⟨m, treeAdj_symm hij, by rw [← hda, hca]⟩)
            · exfalso
              exact hc (by simpa [z3e, single_ne hmn, single_ne (Ne.symm hnj)] using hn_val)
          · by_cases hmj : m = j
            · subst hmj
              have hda : a = d := by
                simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne] using hm_val
              by_cases hni : n = i
              · subst hni
                have hca : a = -c := by
                  simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm] using hn_val
                exact Or.inl (Or.inr ⟨m, hij, by rw [← hda, hca]⟩)
              · exfalso
                exact hc (by simpa [z3e, single_ne (Ne.symm hni), single_ne hmn] using hn_val)
            · exfalso
              simp [z3e, single_ne (Ne.symm hmi),
                single_ne (Ne.symm hmj)] at hm_val
              exact hd hm_val.symm
    · have hij_ne : i ≠ j := treeAdj_ne hij
      by_cases hin : i = n
      · subst hin
        have hsub : z3e i d + z3e j d - z3e i c = z3e i (d - c) + z3e j d := by
          ext k; simp only [Finsupp.add_apply, Finsupp.sub_apply, z3e, Finsupp.single_apply]
          split_ifs <;> ring
        rw [hsub] at hun
        by_cases hdc : d = c
        · subst hdc; exact Or.inr ⟨j, hij, rfl⟩
        · exfalso
          have hdc' : d - c ≠ 0 := sub_ne_zero.mpr hdc
          have hdc_ne_d : d - c ≠ d := fun h ↦ hc (sub_eq_self.mp h)
          rcases hun with ⟨k, a, ha, hk⟩ | ⟨p, q, a, hpq, ha, hk⟩
          · by_cases hjk : j = k
            · subst hjk
              have h0 := congrArg (fun v : Z3A ↦ v i) hk
              exact hdc' <| by simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm] using h0
            · have h0 := congrArg (fun v : Z3A ↦ v j) hk
              exact hd <| by
                simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne,
                  single_ne (Ne.symm hjk)] using h0
          · have hpq_ne : p ≠ q := treeAdj_ne hpq
            have hi_v : (z3e p a + z3e q a) i = d - c := by
              rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm]
            have hj_v : (z3e p a + z3e q a) j = d := by
              rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne hij_ne]
            have ha1 : a = d - c := by
              by_cases hip : i = p
              · subst hip; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne.symm] using hi_v
              · by_cases hiq : i = q
                · subst hiq; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne] using hi_v
                · simp [z3e, single_ne (Ne.symm hip), single_ne (Ne.symm hiq)] at hi_v
                  exact (hdc' hi_v.symm).elim
            have ha2 : a = d := by
              by_cases hjp : j = p
              · subst hjp; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne.symm] using hj_v
              · by_cases hjq : j = q
                · subst hjq; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne] using hj_v
                · simp [z3e, single_ne (Ne.symm hjp), single_ne (Ne.symm hjq)] at hj_v
                  exact (hd hj_v.symm).elim
            exact hdc_ne_d (ha1.symm.trans ha2)
      · by_cases hjn : j = n
        · subst hjn
          have hsub : z3e i d + z3e j d - z3e j c = z3e j (d - c) + z3e i d := by
            ext k; simp only [Finsupp.add_apply, Finsupp.sub_apply, z3e, Finsupp.single_apply]
            split_ifs <;> ring
          rw [hsub] at hun
          by_cases hdc : d = c
          · subst hdc; exact Or.inr ⟨i, treeAdj_symm hij, add_comm (z3e j d) (z3e i d)⟩
          · exfalso
            have hdc' : d - c ≠ 0 := sub_ne_zero.mpr hdc
            have hdc_ne_d : d - c ≠ d := fun h ↦ hc (sub_eq_self.mp h)
            rcases hun with ⟨k, a, ha, hk⟩ | ⟨p, q, a, hpq, ha, hk⟩
            · by_cases hik : i = k
              · subst hik
                have h0 := congrArg (fun v : Z3A ↦ v j) hk
                exact hdc' <| by simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne] using h0
              · have h0 := congrArg (fun v : Z3A ↦ v i) hk
                exact hd <| by
                  simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm,
                    single_ne (Ne.symm hik)] using h0
            · have hpq_ne : p ≠ q := treeAdj_ne hpq
              have hj_v : (z3e p a + z3e q a) j = d - c := by
                rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne hij_ne]
              have hi_v : (z3e p a + z3e q a) i = d := by
                rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm]
              have ha1 : a = d - c := by
                by_cases hjp : j = p
                · subst hjp; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne.symm] using hj_v
                · by_cases hjq : j = q
                  · subst hjq; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne] using hj_v
                  · simp [z3e, single_ne (Ne.symm hjp), single_ne (Ne.symm hjq)] at hj_v
                    exact (hdc' hj_v.symm).elim
              have ha2 : a = d := by
                by_cases hip : i = p
                · subst hip; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne.symm] using hi_v
                · by_cases hiq : i = q
                  · subst hiq; simpa [z3e, Finsupp.single_eq_same, single_ne hpq_ne] using hi_v
                  · simp [z3e, single_ne (Ne.symm hip), single_ne (Ne.symm hiq)] at hi_v
                    exact (hd hi_v.symm).elim
              exact hdc_ne_d (ha1.symm.trans ha2)
        · exfalso
          have hsupp : 3 ≤ (z3e i d + z3e j d - z3e n c).support.card := by
            have hsub : ({i, j, n} : Finset ℕ) ⊆ (z3e i d + z3e j d - z3e n c).support := by
              intro x hx
              rw [Finsupp.mem_support_iff]
              simp only [Finset.mem_insert, Finset.mem_singleton] at hx
              rcases hx with rfl | rfl | rfl
              · simp [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm,
                  single_ne (Ne.symm hin), hd]
              · simp [z3e, Finsupp.single_eq_same, single_ne hij_ne,
                  single_ne (Ne.symm hjn), hd]
              · simp [z3e, Finsupp.single_eq_same, single_ne hin,
                  single_ne hjn, hc]
            have hcard : ({i, j, n} : Finset ℕ).card = 3 := by
              rw [Finset.card_insert_of_notMem, Finset.card_pair hjn]
              simp only [Finset.mem_insert, hij_ne, Finset.mem_singleton, hin, or_self,
                  not_false_eq_true]
            exact hcard.symm.le.trans (Finset.card_le_card hsub)
          exact absurd (hsupp.trans (z3IsGenA_support_le_two hun)) (by omega)
  · rintro ((rfl | ⟨m, hnm, rfl⟩) | ⟨m, hnm, rfl⟩)
    · refine ⟨Or.inl ⟨n, -c, neg_ne_zero.mpr hc, rfl⟩, Or.inl ⟨n, c, hc, ?_⟩⟩
      ext k; simp only [Finsupp.sub_apply, z3e, Finsupp.single_apply]
      split_ifs; exacts [h2c, by ring]
    · refine ⟨Or.inl ⟨m, -c, neg_ne_zero.mpr hc, rfl⟩,
        Or.inr ⟨m, n, -c, treeAdj_symm hnm, neg_ne_zero.mpr hc, ?_⟩⟩
      simp only [z3e, Finsupp.single_neg, sub_eq_add_neg]
    · refine ⟨Or.inr ⟨n, m, c, hnm, hc, rfl⟩, Or.inl ⟨m, c, hc, ?_⟩⟩
      simp only [add_sub_cancel_left]

private theorem z3_cn_single_card (n : ℕ) (c : ZMod 3) (hc : c ≠ 0) :
    ({z3e n (-c)} ∪ (treeNbrs n).image (fun m ↦ z3e m (-c)) ∪
      (treeNbrs n).image (fun m ↦ z3e n c + z3e m c) : Finset Z3A).card = 10 * n + 21 := by
  have hnc : -c ≠ 0 := neg_ne_zero.mpr hc
  have hd1 : Disjoint ({z3e n (-c)} : Finset Z3A) ((treeNbrs n).image (fun m ↦ z3e m (-c))) := by
    rw [Finset.disjoint_left]
    intro v hv1 hv2
    obtain rfl := Finset.mem_singleton.mp hv1
    obtain ⟨m, hm, heq⟩ := Finset.mem_image.mp hv2
    have hnm : n ≠ m := fun h ↦ treeAdj_irrefl n (h ▸ (mem_treeNbrs_iff n m).mp hm)
    exact hnm ((z3e_eq_iff hnc hnc).mp heq.symm).1
  have hd2 : Disjoint ({z3e n (-c)} ∪ (treeNbrs n).image (fun m ↦ z3e m (-c)))
      ((treeNbrs n).image (fun m ↦ z3e n c + z3e m c)) := by
    rw [Finset.disjoint_left]
    intro v hv1 hv2
    obtain ⟨m, hm, rfl⟩ := Finset.mem_image.mp hv2
    have hnm : n ≠ m := fun h ↦ treeAdj_irrefl n (h ▸ (mem_treeNbrs_iff n m).mp hm)
    rcases Finset.mem_union.mp hv1 with h1 | h2
    · exact z3_pair_ne_single hnm hc (Finset.mem_singleton.mp h1)
    · obtain ⟨k, _, hk⟩ := Finset.mem_image.mp h2
      exact z3_pair_ne_single hnm hc hk.symm
  have hinj1 : Injective (fun m ↦ z3e m (-c)) := fun _ _ h ↦ ((z3e_eq_iff hnc hnc).mp h).1
  have hinj2 : Injective (fun m ↦ z3e n c + z3e m c) :=
    fun _ _ h ↦ ((z3e_eq_iff hc hc).mp (add_left_cancel h)).1
  rw [Finset.card_union_of_disjoint hd2, Finset.card_union_of_disjoint hd1, Finset.card_singleton,
    Finset.card_image_of_injective _ hinj1, Finset.card_image_of_injective _ hinj2, card_treeNbrs]
  omega

private theorem z3_cn_pair_one_shared {c d : ZMod 3} (hc : c ≠ 0) (hd : d ≠ 0)
    {x y z : ℕ} (hxy : treeAdj x y) (hxz : treeAdj x z) (hyz : y ≠ z) :
    ¬z3IsGenA (z3e x d + z3e y d - (z3e x c + z3e z c)) := by
  intro hgen
  have hxy_ne : x ≠ y := treeAdj_ne hxy
  have hxz_ne : x ≠ z := treeAdj_ne hxz
  by_cases hdc : d = c
  · subst hdc
    have hsub : z3e x d + z3e y d - (z3e x d + z3e z d) = z3e y d + z3e z (-d) := by
      ext k; simp only [Finsupp.sub_apply, Finsupp.add_apply, z3e, Finsupp.single_apply]
      split_ifs <;> ring
    rw [hsub] at hgen
    rcases hgen with ⟨k, e, _, hk⟩ | ⟨p, q, e, hpq, _, hk⟩
    · by_cases hyk : y = k
      · subst hyk
        have h0 := congrArg (fun v : Z3A ↦ v z) hk
        exact hd (by simpa [z3e, Finsupp.single_eq_same, single_ne hyz] using h0)
      · have h0 := congrArg (fun v : Z3A ↦ v y) hk
        exact hd <| by
          simpa [z3e, Finsupp.single_eq_same, single_ne hyz.symm,
            single_ne (Ne.symm hyk)] using h0
    · have hpq_ne : p ≠ q := treeAdj_ne hpq
      have hy_v : (z3e p e + z3e q e) y = d := by
        rw [← hk]; simp [z3e, Finsupp.single_eq_same, single_ne hyz.symm]
      have hz_v : (z3e p e + z3e q e) z = -d := by
        rw [← hk]; simp only [z3e, Finsupp.single_neg, Finsupp.coe_add, Finsupp.coe_neg,
            Pi.add_apply, single_ne hyz, Pi.neg_apply, Finsupp.single_eq_same, zero_add]
      have he1 : e = d := by
        by_cases hyp : y = p
        · subst hyp; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
            single_ne hpq_ne.symm, add_zero] using hy_v
        · by_cases hyq : y = q
          · subst hyq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
              Finsupp.single_eq_same, zero_add] using hy_v
          · exact (hd <| by
              simpa [z3e, single_ne (Ne.symm hyp), single_ne (Ne.symm hyq)] using hy_v.symm).elim
      have he2 : e = -d := by
        by_cases hzp : z = p
        · subst hzp; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
            single_ne hpq_ne.symm, add_zero] using hz_v
        · by_cases hzq : z = q
          · subst hzq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
              Finsupp.single_eq_same, zero_add] using hz_v
          · exact (hd <| by
              simpa [z3e, single_ne (Ne.symm hzp), single_ne (Ne.symm hzq)] using hz_v).elim
      have hdn : d ≠ -d := by rcases z3_nonzero_cases hd with rfl | rfl <;> decide
      exact hdn (he1.symm.trans he2)
  · have hdc' : d - c ≠ 0 := sub_ne_zero.mpr hdc
    have hsupp : 3 ≤ (z3e x d + z3e y d - (z3e x c + z3e z c)).support.card := by
      have hsub : ({x, y, z} : Finset ℕ) ⊆
          (z3e x d + z3e y d - (z3e x c + z3e z c)).support := by
        intro k hk
        rw [Finsupp.mem_support_iff]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk
        rcases hk with rfl | rfl | rfl
        · simp [z3e, Finsupp.single_eq_same, single_ne hxy_ne.symm,
            single_ne hxz_ne.symm, hdc']
        · simp [z3e, Finsupp.single_eq_same, single_ne hxy_ne,
            single_ne hyz.symm, hd]
        · simp [z3e, Finsupp.single_eq_same, single_ne hxz_ne,
            single_ne hyz, hc]
      have hcard : ({x, y, z} : Finset ℕ).card = 3 := by
        rw [Finset.card_insert_of_notMem, Finset.card_pair hyz]; simp only [Finset.mem_insert,
            hxy_ne, Finset.mem_singleton, hxz_ne, or_self, not_false_eq_true]
      exact hcard.symm.le.trans (Finset.card_le_card hsub)
    exact absurd (hsupp.trans (z3IsGenA_support_le_two hgen)) (by omega)

private theorem z3_cn_pair_card_le {i j : ℕ} {c : ZMod 3} (hij : treeAdj i j) (hc : c ≠ 0) :
    {u : Z3A | z3IsGenA u ∧ z3IsGenA (u - (z3e i c + z3e j c))} ⊆
      ({z3e i c, z3e j c, z3e i (-c) + z3e j (-c)} : Finset Z3A) := by
  have hij_ne : i ≠ j := treeAdj_ne hij
  intro u ⟨hu, hun⟩
  simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
  rcases hu with ⟨k, d, hd, rfl⟩ | ⟨a, b, d, hab, hd, rfl⟩
  · by_cases hki : k = i
    · subst hki
      by_cases hdc : d = c
      · exact Or.inl (by rw [hdc])
      · exfalso
        have hdc' : d - c ≠ 0 := sub_ne_zero.mpr hdc
        have hsub : z3e k d - (z3e k c + z3e j c) = z3e k (d - c) + z3e j (-c) := by
          ext x; simp only [Finsupp.add_apply, Finsupp.sub_apply, z3e, Finsupp.single_apply]
          split_ifs <;> ring
        rw [hsub] at hun
        have hne_val : d - c ≠ -c := fun h ↦ hd (sub_left_inj.mp (h.trans (zero_sub c).symm))
        rcases hun with ⟨m, a, ha, hm⟩ | ⟨p, q, a, hpq, ha, hm⟩
        · by_cases hkm : k = m
          · subst hkm
            have h0 := congrArg (fun v : Z3A ↦ v j) hm
            exact hc (by simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne] using h0)
          · have h0 := congrArg (fun v : Z3A ↦ v k) hm
            exact hdc' <| by
              simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm,
                single_ne (Ne.symm hkm)] using h0
        · have hpq_ne : p ≠ q := treeAdj_ne hpq
          have hk_v : (z3e p a + z3e q a) k = d - c := by
            rw [← hm]; simp only [z3e, Finsupp.single_sub, Finsupp.single_neg, Finsupp.coe_add,
                Finsupp.coe_sub, Finsupp.coe_neg, Pi.add_apply, Pi.sub_apply,
                Finsupp.single_eq_same, Pi.neg_apply, single_ne hij_ne.symm, neg_zero, add_zero]
          have hj_v : (z3e p a + z3e q a) j = -c := by
            rw [← hm]; simp only [z3e, Finsupp.single_sub, Finsupp.single_neg, Finsupp.coe_add,
                Finsupp.coe_sub, Finsupp.coe_neg, Pi.add_apply, Pi.sub_apply, single_ne hij_ne,
                sub_self, Pi.neg_apply, Finsupp.single_eq_same, zero_add]
          have ha1 : a = d - c := by
            by_cases hkp : k = p
            · subst hkp; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
                single_ne hpq_ne.symm, add_zero] using hk_v
            · by_cases hkq : k = q
              · subst hkq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
                  Finsupp.single_eq_same, zero_add] using hk_v
              · simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hkp),
                  single_ne (Ne.symm hkq), add_zero] at hk_v
                exact (hdc' hk_v.symm).elim
          have ha2 : a = -c := by
            by_cases hjp : j = p
            · subst hjp; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
                single_ne hpq_ne.symm, add_zero] using hj_v
            · by_cases hjq : j = q
              · subst hjq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
                  Finsupp.single_eq_same, zero_add] using hj_v
              · exact (hc <| by
                  simpa [z3e, single_ne (Ne.symm hjp), single_ne (Ne.symm hjq)] using hj_v).elim
          exact hne_val (ha1.symm.trans ha2)
    · by_cases hkj : k = j
      · subst hkj
        by_cases hdc : d = c
        · exact Or.inr (Or.inl (by rw [hdc]))
        · exfalso
          have hdc' : d - c ≠ 0 := sub_ne_zero.mpr hdc
          have hsub : z3e k d - (z3e i c + z3e k c) = z3e k (d - c) + z3e i (-c) := by
            ext x; simp only [Finsupp.add_apply, Finsupp.sub_apply, z3e, Finsupp.single_apply]
            split_ifs <;> ring
          rw [hsub] at hun
          have hne_val : d - c ≠ -c := fun h ↦ hd (sub_left_inj.mp (h.trans (zero_sub c).symm))
          rcases hun with ⟨m, a, ha, hm⟩ | ⟨p, q, a, hpq, ha, hm⟩
          · by_cases hkm : k = m
            · subst hkm
              have h0 := congrArg (fun v : Z3A ↦ v i) hm
              exact hc (by simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm] using h0)
            · have h0 := congrArg (fun v : Z3A ↦ v k) hm
              exact hdc' (by simpa [z3e, Finsupp.single_eq_same, single_ne hij_ne,
                               single_ne (Ne.symm hkm)] using h0)
          · have hpq_ne : p ≠ q := treeAdj_ne hpq
            have hk_v : (z3e p a + z3e q a) k = d - c := by
              rw [← hm]; simp only [z3e, Finsupp.single_sub, Finsupp.single_neg, Finsupp.coe_add,
                  Finsupp.coe_sub, Finsupp.coe_neg, Pi.add_apply, Pi.sub_apply,
                  Finsupp.single_eq_same, Pi.neg_apply, single_ne hij_ne, neg_zero, add_zero]
            have hi_v : (z3e p a + z3e q a) i = -c := by
              rw [← hm]; simp only [z3e, Finsupp.single_sub, Finsupp.single_neg, Finsupp.coe_add,
                  Finsupp.coe_sub, Finsupp.coe_neg, Pi.add_apply, Pi.sub_apply,
                  single_ne hij_ne.symm, sub_self, Pi.neg_apply, Finsupp.single_eq_same, zero_add]
            have ha1 : a = d - c := by
              by_cases hkp : k = p
              · subst hkp; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
                  single_ne hpq_ne.symm, add_zero] using hk_v
              · by_cases hkq : k = q
                · subst hkq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
                    Finsupp.single_eq_same, zero_add] using hk_v
                · simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hkp),
                    single_ne (Ne.symm hkq), add_zero] at hk_v
                  exact (hdc' hk_v.symm).elim
            have ha2 : a = -c := by
              by_cases hip : i = p
              · subst hip; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
                  single_ne hpq_ne.symm, add_zero] using hi_v
              · by_cases hiq : i = q
                · subst hiq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
                    Finsupp.single_eq_same, zero_add] using hi_v
                · exact (hc <| by
                    simpa [z3e, single_ne (Ne.symm hip), single_ne (Ne.symm hiq)] using hi_v).elim
            exact hne_val (ha1.symm.trans ha2)
      · exfalso
        have hsupp : 3 ≤ (z3e k d - (z3e i c + z3e j c)).support.card := by
          have hsub : ({k, i, j} : Finset ℕ) ⊆ (z3e k d - (z3e i c + z3e j c)).support := by
            intro x hx
            rw [Finsupp.mem_support_iff]
            simp only [Finset.mem_insert, Finset.mem_singleton] at hx
            rcases hx with rfl | rfl | rfl
            · simp [z3e, Finsupp.single_eq_same, single_ne (Ne.symm hki),
                single_ne (Ne.symm hkj), hd]
            · simp [z3e, Finsupp.single_eq_same, single_ne hki,
                single_ne hij_ne.symm, hc]
            · simp [z3e, Finsupp.single_eq_same, single_ne hkj,
                single_ne hij_ne, hc]
          have hcard : ({k, i, j} : Finset ℕ).card = 3 := by
            rw [Finset.card_insert_of_notMem, Finset.card_pair hij_ne]; simp only [
                Finset.mem_insert, hki, Finset.mem_singleton, hkj, or_self, not_false_eq_true]
          exact hcard.symm.le.trans (Finset.card_le_card hsub)
        exact absurd (hsupp.trans (z3IsGenA_support_le_two hun)) (by omega)
  · have hab_ne : a ≠ b := treeAdj_ne hab
    by_cases hsame : (a = i ∧ b = j) ∨ (a = j ∧ b = i)
    · rcases hsame with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · by_cases hdc : d = c
        · subst hdc; rw [sub_self] at hun
          rcases hun with ⟨k, e, he, hk⟩ | ⟨p, q, e, hpq, he, hk⟩
          · exact (z3e_ne_zero he hk.symm).elim
          · exact (z3_pair_ne_zero (treeAdj_ne hpq) he hk.symm).elim
        · have hdneg : d = -c := by
            rcases z3_nonzero_cases hc with rfl | rfl <;> rcases z3_nonzero_cases hd with rfl | rfl
            · exact (hdc rfl).elim
            · decide
            · decide
            · exact (hdc rfl).elim
          exact Or.inr (Or.inr (by rw [hdneg]))
      · by_cases hdc : d = c
        · subst hdc; rw [add_comm (z3e a d) (z3e b d), sub_self] at hun
          rcases hun with ⟨k, e, he, hk⟩ | ⟨p, q, e, hpq, he, hk⟩
          · exact (z3e_ne_zero he hk.symm).elim
          · exact (z3_pair_ne_zero (treeAdj_ne hpq) he hk.symm).elim
        · have hdneg : d = -c := by
            rcases z3_nonzero_cases hc with rfl | rfl <;> rcases z3_nonzero_cases hd with rfl | rfl
            · exact (hdc rfl).elim
            · decide
            · decide
            · exact (hdc rfl).elim
          exact Or.inr (Or.inr (by rw [hdneg, add_comm]))
    · exfalso
      by_cases hai : a = i
      · subst hai
        have hbj : b ≠ j := fun h ↦ hsame (Or.inl ⟨rfl, h⟩)
        exact z3_cn_pair_one_shared hc hd hab hij hbj hun
      · by_cases hbi : b = i
        · subst hbi
          have haj : a ≠ j := fun h ↦ hsame (Or.inr ⟨h, rfl⟩)
          rw [add_comm (z3e a d) (z3e b d)] at hun
          exact z3_cn_pair_one_shared hc hd (treeAdj_symm hab) hij haj hun
        · by_cases haj : a = j
          · subst haj
            rw [add_comm (z3e i c) (z3e a c)] at hun
            exact z3_cn_pair_one_shared hc hd hab (treeAdj_symm hij) hbi hun
          · by_cases hbj : b = j
            · subst hbj
              rw [add_comm (z3e a d) (z3e b d), add_comm (z3e i c) (z3e b c)] at hun
              exact z3_cn_pair_one_shared hc hd (treeAdj_symm hab) (treeAdj_symm hij) hai hun
            · have hsupp : 3 ≤ (z3e a d + z3e b d - (z3e i c + z3e j c)).support.card := by
                have hsub : ({a, b, i} : Finset ℕ) ⊆
                    (z3e a d + z3e b d - (z3e i c + z3e j c)).support := by
                  intro k hk
                  rw [Finsupp.mem_support_iff]
                  simp only [Finset.mem_insert, Finset.mem_singleton] at hk
                  rcases hk with rfl | rfl | rfl
                  · simp [z3e, Finsupp.single_eq_same, single_ne hab_ne.symm,
                      single_ne (Ne.symm hai), single_ne (Ne.symm haj), hd]
                  · simp [z3e, Finsupp.single_eq_same, single_ne hab_ne,
                      single_ne (Ne.symm hbi), single_ne (Ne.symm hbj), hd]
                  · simp [z3e, Finsupp.single_eq_same, single_ne hai,
                      single_ne hbi,
                      single_ne hij_ne.symm, hc]
                have hcard : ({a, b, i} : Finset ℕ).card = 3 := by
                  rw [Finset.card_insert_of_notMem, Finset.card_pair hbi]; simp only [
                      Finset.mem_insert, hab_ne, Finset.mem_singleton, hai, or_self,
                      not_false_eq_true]
                exact hcard.symm.le.trans (Finset.card_le_card hsub)
              exact absurd (hsupp.trans (z3IsGenA_support_le_two hun)) (by omega)

private theorem z3_aut_on_basis (f : Z3A ≃ Z3A)
    (hE : ∀ x y : Z3A, z3IsGenA (x - y) ↔ z3IsGenA (f x - f y))
    (h0 : f 0 = 0) :
    (∀ n : ℕ, f (z3e n 1) = z3e n 1) ∨ (∀ n : ℕ, f (z3e n 1) = z3e n (-1)) := by
  have h1ne : (1 : ZMod 3) ≠ 0 := by decide
  have hmap_pm : ∀ (n : ℕ) (c : ZMod 3), c ≠ 0 →
      ∃ d : ZMod 3, d ≠ 0 ∧ f (z3e n c) = z3e n d := by
    intro n c hc
    have hgen : z3IsGenA (f (z3e n c)) := by
      have h1 : z3IsGenA (z3e n c - 0) := by rw [sub_zero]; exact Or.inl ⟨n, c, hc, rfl⟩
      simpa only [h0, sub_zero] using (hE (z3e n c) 0).mp h1
    have hbij : Set.BijOn f {u : Z3A | z3IsGenA u ∧ z3IsGenA (u - z3e n c)}
        {v : Z3A | z3IsGenA v ∧ z3IsGenA (v - f (z3e n c))} := by
      refine ⟨fun u ⟨h1, h2⟩ ↦ ⟨by simpa [h0] using (hE u 0).mp (by simpa using h1),
        (hE u (z3e n c)).mp h2⟩, f.injective.injOn, fun v ⟨h1, h2⟩ ↦ ?_⟩
      refine ⟨f.symm v, ⟨?_, ?_⟩, f.apply_symm_apply v⟩
      · simpa [h0] using (hE (f.symm v) 0).mpr (by simpa [h0] using h1)
      · exact (hE (f.symm v) (z3e n c)).mpr (by simpa only [Equiv.apply_symm_apply] using h2)
    rcases hgen with ⟨m, d, hd, hm⟩ | ⟨i, j, d, hij, hd, hm⟩
    · rw [hm] at hbij
      rw [z3_cn_single n c hc, z3_cn_single m d hd] at hbij
      have hcard := Set.BijOn.ncard_eq hbij
      rw [Set.ncard_coe_finset, Set.ncard_coe_finset,
        z3_cn_single_card n c hc, z3_cn_single_card m d hd] at hcard
      have : n = m := by omega
      exact ⟨d, hd, this ▸ hm⟩
    · exfalso
      rw [hm, z3_cn_single n c hc] at hbij
      have hle : ({u : Z3A | z3IsGenA u ∧ z3IsGenA (u - (z3e i d + z3e j d))}).ncard ≤ 3 := by
        calc
          _ ≤ ({z3e i d, z3e j d, z3e i (-d) + z3e j (-d)} : Finset Z3A).card := by
            rw [← Set.ncard_coe_finset]
            exact Set.ncard_le_ncard (z3_cn_pair_card_le hij hd) (Finset.finite_toSet _)
          _ ≤ 3 := by
            refine (Finset.card_insert_le _ _).trans ?_
            have := Finset.card_insert_le (z3e j d) {z3e i (-d) + z3e j (-d)}
            simp only [Finset.card_singleton, Nat.reduceAdd] at this; omega
      have hcard := Set.BijOn.ncard_eq hbij
      rw [Set.ncard_coe_finset, z3_cn_single_card n c hc] at hcard
      omega
  have hedge_sign : ∀ i j : ℕ, treeAdj i j → ∀ c : ZMod 3, c ≠ 0 →
      (f (z3e i 1) = z3e i c ↔ f (z3e j 1) = z3e j c) := by
    intro i j hij c hc
    have hij_ne : i ≠ j := treeAdj_ne hij
    have hdiff_gen : z3IsGenA (z3e i 1 - z3e j 1) → False := by
      intro hg
      have hsub : z3e i 1 - z3e j 1 = z3e i 1 + z3e j 2 := by
        ext k; simp only [Finsupp.add_apply, Finsupp.sub_apply, z3e, Finsupp.single_apply]
        split_ifs <;> decide
      rw [hsub] at hg
      rcases hg with ⟨k, a, _, hk⟩ | ⟨p, q, a, hpq, ha, hk⟩
      · by_cases hik : i = k
        · subst hik
          have h0 := congrArg (fun v : Z3A ↦ v j) hk
          have h20 : (2 : ZMod 3) = 0 := by
            simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hij_ne,
                Finsupp.single_eq_same, zero_add] using h0
          exact absurd h20 (by decide)
        · have h0 := congrArg (fun v : Z3A ↦ v i) hk
          simp [z3e, Finsupp.single_eq_same, single_ne hij_ne.symm,
            single_ne (Ne.symm hik)] at h0
      · have hpq_ne : p ≠ q := treeAdj_ne hpq
        have hi_v : (z3e p a + z3e q a) i = 1 := by
          rw [← hk]; simp only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
              single_ne hij_ne.symm, add_zero]
        have hj_v : (z3e p a + z3e q a) j = 2 := by
          rw [← hk]; simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hij_ne,
              Finsupp.single_eq_same, zero_add]
        have ha1 : a = 1 := by
          by_cases hip : i = p
          · subst hip; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
              single_ne hpq_ne.symm, add_zero] using hi_v
          · by_cases hiq : i = q
            · subst hiq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
                Finsupp.single_eq_same, zero_add] using hi_v
            · simp only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hip),
                single_ne (Ne.symm hiq), add_zero, zero_ne_one] at hi_v
        have ha2 : a = 2 := by
          by_cases hjp : j = p
          · subst hjp; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
              single_ne hpq_ne.symm, add_zero] using hj_v
          · by_cases hjq : j = q
            · subst hjq; simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne hpq_ne,
                Finsupp.single_eq_same, zero_add] using hj_v
            · have h02 : (0 : ZMod 3) = 2 := by
                simpa only [z3e, Finsupp.coe_add, Pi.add_apply, single_ne (Ne.symm hjp),
                    single_ne (Ne.symm hjq), add_zero] using hj_v
              exact absurd h02 (by decide)
        exact absurd (ha1.symm.trans ha2) (by decide)
    obtain ⟨di, hdi, hfi⟩ := hmap_pm i 1 h1ne
    obtain ⟨dj, hdj, hfj⟩ := hmap_pm j 1 h1ne
    have hdidj : di = dj := by
      by_contra hne
      have hneg : dj = -di := by
        rcases z3_nonzero_cases hdi with rfl | rfl <;> rcases z3_nonzero_cases hdj with rfl | rfl
        · exact (hne rfl).elim
        · decide
        · decide
        · exact (hne rfl).elim
      have hgen : z3IsGenA (f (z3e i 1) - f (z3e j 1)) := by
        rw [hfi, hfj, hneg]
        refine Or.inr ⟨i, j, di, hij, hdi, ?_⟩
        simp only [z3e, Finsupp.single_neg, sub_eq_add_neg, neg_neg]
      exact hdiff_gen ((hE (z3e i 1) (z3e j 1)).mpr hgen)
    rw [hfi, hfj, hdidj]
    simp only [z3e_eq_iff hdj hc, true_and]
  obtain ⟨d0, hd0, hf0⟩ := hmap_pm 0 1 h1ne
  rcases z3_nonzero_cases hd0 with rfl | rfl
  · left
    intro n
    exact (treeAdj_connected (fun k ↦ f (z3e k 1) = z3e k 1)
      (fun i j hij ↦ hedge_sign i j hij 1 h1ne) n).mpr hf0
  · right
    intro n
    have h2 : (2 : ZMod 3) = -1 := by decide
    rw [← h2]
    exact (treeAdj_connected (fun k ↦ f (z3e k 1) = z3e k 2)
      (fun i j hij ↦ hedge_sign i j hij 2 (by decide)) n).mpr hf0

private theorem z3_aut_dichotomy (f : Z3G ≃ Z3G)
    (hE : ∀ x y : Z3G, z3IsGenA (Multiplicative.toAdd ((f x)⁻¹ * f y)) ↔
      z3IsGenA (Multiplicative.toAdd (x⁻¹ * y)))
    (h1 : f 1 = 1) :
    f = Equiv.refl Z3G ∨ ∀ x, f x = x⁻¹ := by
  let fA : Z3A ≃ Z3A := (Multiplicative.ofAdd.trans f).trans Multiplicative.toAdd
  have hfA_E : ∀ x y : Z3A, z3IsGenA (x - y) ↔ z3IsGenA (fA x - fA y) := by
    intro x y
    have h := (hE (Multiplicative.ofAdd y) (Multiplicative.ofAdd x)).symm
    have h1' : Multiplicative.toAdd ((Multiplicative.ofAdd y)⁻¹ * Multiplicative.ofAdd x) =
        x - y := by
      simp only [toAdd_mul, toAdd_inv, toAdd_ofAdd, sub_eq_neg_add]
    have h2' : Multiplicative.toAdd
        ((f (Multiplicative.ofAdd y))⁻¹ * f (Multiplicative.ofAdd x)) = fA x - fA y := by
      simp only [toAdd_mul, toAdd_inv, Equiv.trans_apply, sub_eq_neg_add, fA]
    rwa [h1', h2'] at h
  have hfA_0 : fA 0 = 0 := by change Multiplicative.toAdd (f 1) = 0; rw [h1]; rfl
  have hlocal : ∀ x : Z3A,
      (∀ n : ℕ, fA (x + z3e n 1) = fA x + z3e n 1) ∨
      (∀ n : ℕ, fA (x + z3e n 1) = fA x - z3e n 1) := by
    intro x
    let gA : Z3A ≃ Z3A :=
      { toFun := fun u ↦ fA (x + u) - fA x
        invFun := fun v ↦ fA.symm (v + fA x) - x
        left_inv := fun u ↦ by simp only [sub_add_cancel, Equiv.symm_apply_apply,
            add_sub_cancel_left]
        right_inv := fun v ↦ by simp [add_sub_cancel, add_sub_cancel_right] }
    have hg0 : gA 0 = 0 := by simp only [Equiv.coe_fn_mk, add_zero, sub_self, gA]
    have hgE : ∀ u v : Z3A, z3IsGenA (u - v) ↔ z3IsGenA (gA u - gA v) := by
      intro u v
      have h1' : (x + u) - (x + v) = u - v := by abel
      have h2' : gA u - gA v = fA (x + u) - fA (x + v) := by
        change (fA (x + u) - fA x) - (fA (x + v) - fA x) = fA (x + u) - fA (x + v)
        abel
      rw [h2', ← h1']
      exact hfA_E (x + u) (x + v)
    rcases z3_aut_on_basis gA hgE hg0 with hpos | hneg
    · left
      intro n
      have := hpos n
      change fA (x + z3e n 1) - fA x = z3e n 1 at this
      exact eq_add_of_sub_eq' this
    · right
      intro n
      have := hneg n
      change fA (x + z3e n 1) - fA x = z3e n (-1) at this
      have hne1 : z3e n (-1) = -z3e n 1 := by simp only [z3e, Finsupp.single_neg]
      rw [hne1] at this
      rw [sub_eq_add_neg]
      exact eq_add_of_sub_eq' this
  let sgn : Z3A → Bool := fun x ↦ decide (fA (x + z3e 0 1) = fA x + z3e 0 1)
  have hsgn_spec : ∀ x : Z3A, ∀ n : ℕ,
      fA (x + z3e n 1) = if sgn x then fA x + z3e n 1 else fA x - z3e n 1 := by
    intro x n
    rcases hlocal x with hpos | hneg
    · have ht : sgn x = true := by simp only [hpos 0, decide_true, sgn]
      simp only [hpos n, ht, ↓reduceIte]
    · have hf : sgn x = false := by
        simp only [sgn, decide_eq_false_iff_not]
        intro heq
        have h0 := hneg 0
        rw [h0] at heq
        have h2 : z3e 0 (2 : ZMod 3) = 0 := by
          have := sub_eq_zero.mpr heq
          have hsub : fA x - z3e 0 1 - (fA x + z3e 0 1) = -(z3e 0 1 + z3e 0 1) := by abel
          rw [hsub] at this
          have h2' : z3e 0 1 + z3e 0 1 = z3e 0 (2 : ZMod 3) := by
            ext k; simp only [Finsupp.add_apply, z3e, Finsupp.single_apply]
            split_ifs <;> decide
          rw [h2'] at this
          exact neg_eq_zero.mp this
        exact z3e_ne_zero (by decide : (2 : ZMod 3) ≠ 0) h2
      simp only [hneg n, hf, Bool.false_eq_true, ↓reduceIte]
  have hsgn_step : ∀ (x : Z3A) (n : ℕ), sgn (x + z3e n 1) = sgn x := by
    intro x n
    by_contra hne
    have h2 : fA (x + z3e n 1 + z3e n 1) = fA x := by
      rw [hsgn_spec (x + z3e n 1) n, hsgn_spec x n]
      cases hb : sgn x <;> cases hb' : sgn (x + z3e n 1)
      · exact (hne (hb'.trans hb.symm)).elim
      · simp only [↓reduceIte, Bool.false_eq_true, sub_add_cancel]
      · simp only [Bool.false_eq_true, ↓reduceIte, add_sub_cancel_right]
      · exact (hne (hb'.trans hb.symm)).elim
    have h2' : x + z3e n 1 + z3e n 1 = x := fA.injective h2
    have hz : z3e n 1 + z3e n 1 = 0 := by
      have h3 : x + (z3e n 1 + z3e n 1) = x + 0 := by rwa [← add_assoc, add_zero]
      exact add_left_cancel h3
    have h0 := congrArg (fun v : Z3A ↦ v n) hz
    have h1 : (1 : ZMod 3) + 1 = 0 := by simpa only [z3e, Finsupp.coe_add, Pi.add_apply,
        Finsupp.single_eq_same, Finsupp.coe_zero, Pi.zero_apply] using h0
    exact absurd h1 (by decide)
  have hz3_two : ∀ n : ℕ, Finsupp.single n (2 : ZMod 3) = z3e n 1 + z3e n 1 := fun n ↦ by
    ext k; simp only [Finsupp.add_apply, z3e, Finsupp.single_apply]; split_ifs <;> decide
  have hsgn_const : ∀ x : Z3A, sgn x = sgn 0 := by
    intro x
    induction x using Finsupp.induction with
    | zero => rfl
    | single_add n c v _ hc ih =>
      rcases z3_nonzero_cases hc with rfl | rfl
      · rw [add_comm, show Finsupp.single n (1 : ZMod 3) = z3e n 1 from rfl, hsgn_step v n, ih]
      · have h2 : Finsupp.single n (2 : ZMod 3) + v = v + z3e n 1 + z3e n 1 := by
          rw [hz3_two n]; abel
        rw [h2, hsgn_step, hsgn_step, ih]
  have hstep_all : ∀ x n, fA (x + z3e n 1) = if sgn 0 then fA x + z3e n 1 else fA x - z3e n 1 := by
    intro x n; rw [hsgn_spec x n, hsgn_const x]
  cases h0s : sgn 0
  · right
    have hall : ∀ x : Z3A, fA x = -x := by
      intro x
      induction x using Finsupp.induction with
      | zero => simp only [hfA_0, neg_zero]
      | single_add n c v _ hc ih =>
        rcases z3_nonzero_cases hc with rfl | rfl
        · rw [add_comm, show Finsupp.single n (1 : ZMod 3) = z3e n 1 from rfl, hstep_all v n,
            h0s, ih]
          simp only [Bool.false_eq_true, ↓reduceIte, sub_eq_add_neg, neg_add]
        · have h2 : Finsupp.single n (2 : ZMod 3) + v = v + z3e n 1 + z3e n 1 := by
            rw [hz3_two n]; abel
          rw [h2, hstep_all, hstep_all, h0s, ih]
          simp only [Bool.false_eq_true, ↓reduceIte]
          abel
    intro x
    exact hall (Multiplicative.toAdd x)
  · left
    have hall : ∀ x : Z3A, fA x = x := by
      intro x
      induction x using Finsupp.induction with
      | zero => exact hfA_0
      | single_add n c v _ hc ih =>
        rcases z3_nonzero_cases hc with rfl | rfl
        · rw [add_comm, show Finsupp.single n (1 : ZMod 3) = z3e n 1 from rfl, hstep_all v n,
            h0s, ih]
          simp only [↓reduceIte]
        · have h2 : Finsupp.single n (2 : ZMod 3) + v = v + z3e n 1 + z3e n 1 := by
            rw [hz3_two n]; abel
          rw [h2, hstep_all, hstep_all, h0s, ih]
          simp only [↓reduceIte]
    exact Equiv.ext fun x ↦
      Multiplicative.toAdd.injective (by simpa [fA] using hall (Multiplicative.toAdd x))

private theorem z3G_pow_three (g : Z3G) : g ^ 3 = 1 :=
  Multiplicative.toAdd.injective (by rw [toAdd_pow, toAdd_one]; exact z3_three_nsmul _)

private theorem z3_central :
    HasCentralTranslates (fun g : Z3G ↦ z3IsGenA (Multiplicative.toAdd g)) ∅ :=
  of_support_le_two fun _ h ↦ z3IsGenA_support_le_two h

private def z3GraphData : RegularGraphData where
  G := Z3G
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := inferInstanceAs (Countable Z3A)
  instInf := inferInstance
  IsGen := fun g ↦ z3IsGenA (Multiplicative.toAdd g)
  one_not_gen := by
    rintro (⟨n, c, hc, h⟩ | ⟨i, j, c, hij, hc, h⟩)
    · exact z3e_ne_zero hc h.symm
    · exact z3_pair_ne_zero (treeAdj_ne hij) hc h.symm
  gen_inv := fun g hg ↦ by simpa only [toAdd_inv] using z3IsGenA_neg hg
  gen_conj := fun g p ↦ by simp only [inv_mul_cancel_comm]
  connected := fun P hP x y ↦ by
    have h0 : ∀ v : Z3A, P (Multiplicative.ofAdd v) ↔ P 1 := by
      intro v
      induction v using Finsupp.induction with
      | zero => rfl
      | single_add n c u _ hc ih =>
        have he : z3IsGenA (Multiplicative.toAdd
            ((Multiplicative.ofAdd u)⁻¹ * Multiplicative.ofAdd (Finsupp.single n c + u))) := by
          left; refine ⟨n, c, hc, ?_⟩
          simp only [ofAdd_add, inv_mul_cancel_comm_assoc, toAdd_ofAdd, z3e]
        exact (hP _ _ he).symm.trans ih
    have hx : x = Multiplicative.ofAdd (Multiplicative.toAdd x) := (ofAdd_toAdd x).symm
    have hy : y = Multiplicative.ofAdd (Multiplicative.toAdd y) := (ofAdd_toAdd y).symm
    rw [hx, hy]
    exact (h0 _).trans (h0 _).symm
  Reserved := ∅
  one_not_reserved := Set.notMem_empty _
  avoid_pair := z3_central.avoid_pair
  avoid_pt := z3_central.avoid_pt
  KillIdx := Unit
  instCountKill := inferInstance
  Kills := fun _ f ↦ ∀ x, f x = x⁻¹
  catch_all := fun f hE h1 hne ↦ by
    rcases z3_aut_dichotomy f hE h1 with rfl | hneg
    · exact (hne rfl).elim
    · exact ⟨(), hneg⟩
  kill_step := fun _ ↦ z3_central.kill_inversion (by
    have hinv (x : Z3G) : x * x = x⁻¹ := by
      apply eq_inv_of_mul_eq_one_left
      rw [← pow_two, ← pow_succ]
      exact z3G_pow_three x
    intro x y h
    simp only [hinv] at h
    exact inv_injective h)

/-- The ternary graph gives an abelian torsion group with an element of order three. -/
public theorem exists_ternary_graph :
    ∃ H : RegularGraphData, HasEscapingProducts H.IsGen H.Reserved ∧
      (∀ a b : H.G, a * b = b * a) ∧ (∀ g : H.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) ∧
      ¬∀ g : H.G, g * g = 1 := by
  refine ⟨z3GraphData, z3_central.escapingProducts, fun a b ↦ mul_comm (G := Z3G) a b,
    fun g ↦ ⟨3, by decide, z3G_pow_three g⟩, ?_⟩
  intro h
  have heq := h (Multiplicative.ofAdd (z3e 0 1))
  have h0 := congrArg (fun g : Z3G ↦ Multiplicative.toAdd g 0)
    (show Multiplicative.ofAdd (z3e 0 1) * Multiplicative.ofAdd (z3e 0 1) = 1 from heq)
  have h1 : (1 : ZMod 3) + 1 = 0 := by simpa [z3e, toAdd_mul] using h0
  exact absurd h1 (by decide)

end TopologyByExample.OpenProblems.Solutions.Cayley
