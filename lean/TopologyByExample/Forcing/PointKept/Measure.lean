/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredQSet.Tree
public import TopologyByExample.Forcing.PartitionTight.Arithmetic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform measures of arithmetical trees are arithmetical

Consider trees of finite sequences of natural numbers, given by finite nonempty sets of labels at
the nodes, and sets of nodes. If the trees and the sets of nodes are arithmetical in a family of
sets of natural numbers, then so is the comparison of the uniform measures with rational numbers.
A measure is computed by a finite table which contains the measures, multiplied by a common
denominator, at finitely many nodes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.PointKept

open MeasuredQSet PartitionTight Encodable

/-- The extension of a finite sequence by one label. -/
def app (t : List ℕ) (d : ℕ) : List ℕ := t ++ [d]

/-- A table of numbers `v` for the number `m` of steps and the node `s`, which satisfies the
recursion for the measures multiplied by `F`. -/
def Correct (O : List ℕ → Finset ℕ) (G : List ℕ → Prop) (F : ℕ) (T : List (ℕ × List ℕ × ℕ)) :
    Prop :=
  ∀ (m : ℕ) (s : List ℕ) (v : ℕ), (m, s, v) ∈ T →
    (m = 0 ∧ ((G s ∧ v = F) ∨ (¬ G s ∧ v = 0))) ∨
    ∃ (m' : ℕ) (o vs : List ℕ), m = m' + 1 ∧ (∀ i j : ℕ, i < j → j < o.length → o[i]? ≠ o[j]?) ∧
      (∀ d : ℕ, d ∈ o ↔ d ∈ O s) ∧ vs.length = o.length ∧
      (∀ k d w : ℕ, o[k]? = some d → vs[k]? = some w → (m', s ++ [d], w) ∈ T) ∧
      v * o.length = vs.foldr (fun a b ↦ a + b) 0

variable {O : List ℕ → Finset ℕ} {G : List ℕ → Prop} {F : ℕ} {T T' : List (ℕ × List ℕ × ℕ)}

private theorem foldr_eq (vs : List ℕ) : vs.foldr (fun a b ↦ a + b) 0 = vs.sum := by
  rw [List.sum_eq_foldr]

private theorem sum_eq {o vs : List ℕ} {f : ℕ → ℝ} (hl : vs.length = o.length)
    (h : ∀ k d w : ℕ, o[k]? = some d → vs[k]? = some w → (w : ℝ) = f d) :
    (vs.sum : ℝ) = (o.map f).sum := by
  induction o generalizing vs with
  | nil => simp_all
  | cons d o ih =>
    cases vs with
    | nil => simp at hl
    | cons w vs =>
      have h1 := h 0 d w (by simp) (by simp)
      have h2 := ih (vs := vs) (by simpa using hl) fun k d w hd hw ↦
        h (k + 1) d w (by simpa using hd) (by simpa using hw)
      simp only [List.sum_cons, List.map_cons, Nat.cast_add, h1, h2]

private theorem nodup_iff {o : List ℕ} :
    (∀ i j : ℕ, i < j → j < o.length → o[i]? ≠ o[j]?) ↔ o.Nodup :=
  List.nodup_iff_getElem?_ne_getElem?.symm

/-- The numbers in a correct table are the measures multiplied by the denominator. -/
theorem Correct.eq (h : Correct O G F T) (hO : ∀ t, (O t).Nonempty) {m : ℕ} {s : List ℕ} {v : ℕ}
    (hv : (m, s, v) ∈ T) : (v : ℝ) = F * meas app O G m s := by
  classical
  induction m generalizing s v with
  | zero =>
    rcases h _ _ _ hv with ⟨-, ⟨hG, rfl⟩ | ⟨hG, rfl⟩⟩ | ⟨m', o, vs, h0, -⟩
    · simp [meas, hG]
    · simp [meas, hG]
    · omega
  | succ m ih =>
    rcases h _ _ _ hv with ⟨h0, -⟩ | ⟨m', o, vs, hm, hn, ho, hl, hvs, hs⟩
    · omega
    obtain rfl : m = m' := by omega
    have hn := nodup_iff.mp hn
    have hoO : o.toFinset = O s := Finset.ext fun d ↦ by rw [List.mem_toFinset, ho]
    have h1 := sum_eq (f := fun d ↦ F * meas app O G m (app s d)) hl fun k d w hd hw ↦
      ih (hvs k d w hd hw)
    rw [foldr_eq] at hs
    have hc : (O s).card = o.length := hoO ▸ List.toFinset_card_of_nodup hn
    have hpos : (0 : ℝ) < o.length := by exact_mod_cast hc ▸ (hO s).card_pos
    have h2 : (v : ℝ) * o.length = ∑ d ∈ O s, F * meas app O G m (app s d) := by
      rw [← hoO, List.sum_toFinset _ hn, ← h1]
      exact_mod_cast hs
    rw [← Finset.mul_sum] at h2
    rw [meas_succ, hc, ← mul_div_assoc, eq_div_iff hpos.ne', h2]

/-- The measures have a common denominator. -/
theorem exists_denominator (O : List ℕ → Finset ℕ) (G : List ℕ → Prop) (hO : ∀ t, (O t).Nonempty)
    (n : ℕ) (t : List ℕ) :
    ∃ F₀ : ℕ, 0 < F₀ ∧ ∀ F : ℕ, F₀ ∣ F → ∃ v : ℕ, (v : ℝ) = F * meas app O G n t := by
  classical
  induction n generalizing t with
  | zero =>
    refine ⟨1, one_pos, fun F _ ↦ ?_⟩
    by_cases h : G t
    · exact ⟨F, by simp [meas, h]⟩
    · exact ⟨0, by simp [meas, h]⟩
  | succ n ih =>
    choose D hD h using fun d ↦ ih (app t d)
    have hc := (hO t).card_pos
    refine ⟨(O t).card * ∏ d ∈ O t, D d, Nat.mul_pos hc (Finset.prod_pos fun d _ ↦ hD d), ?_⟩
    rintro _ ⟨k, rfl⟩
    have h1 : ∀ d ∈ O t, ∃ v : ℕ, (v : ℝ) = ((∏ d ∈ O t, D d) * k : ℕ) * meas app O G n (app t d) :=
      fun d hd ↦ h d _ ((Finset.dvd_prod_of_mem _ hd).mul_right k)
    choose! v hv using h1
    refine ⟨∑ d ∈ O t, v d, ?_⟩
    have hc' : ((O t).card : ℝ) ≠ 0 := by exact_mod_cast hc.ne'
    rw [Nat.cast_sum, Finset.sum_congr rfl hv, ← Finset.mul_sum, meas_succ]
    push_cast
    field_simp

/-- The union of correct tables is correct. -/
theorem Correct.append (h : Correct O G F T) (h' : Correct O G F T') :
    Correct O G F (T ++ T') := by
  intro m s v hv
  rcases List.mem_append.mp hv with hv | hv
  · refine (h m s v hv).imp_right ?_
    rintro ⟨m', o, vs, h1, h2, h3, h4, h5, h6⟩
    exact ⟨m', o, vs, h1, h2, h3, h4, fun k d w hd hw ↦ List.mem_append_left _ (h5 k d w hd hw), h6⟩
  · refine (h' m s v hv).imp_right ?_
    rintro ⟨m', o, vs, h1, h2, h3, h4, h5, h6⟩
    exact ⟨m', o, vs, h1, h2, h3, h4, fun k d w hd hw ↦ List.mem_append_right _ (h5 k d w hd hw),
      h6⟩

/-- **Every measure occurs in a correct table.** -/
theorem exists_correct (O : List ℕ → Finset ℕ) (G : List ℕ → Prop) (hO : ∀ t, (O t).Nonempty)
    (n : ℕ) (t : List ℕ) : ∃ F₀ : ℕ, 0 < F₀ ∧ ∀ F : ℕ, F₀ ∣ F →
      ∃ T, Correct O G F T ∧ ∃ v, (n, t, v) ∈ T := by
  classical
  induction n generalizing t with
  | zero =>
    refine ⟨1, one_pos, fun F _ ↦ ?_⟩
    refine ⟨[(0, t, if G t then F else 0)], fun m s v hv ↦ .inl ?_, _, List.mem_singleton.mpr rfl⟩
    simp only [List.mem_singleton, Prod.mk.injEq] at hv
    obtain ⟨rfl, rfl, rfl⟩ := hv
    refine ⟨rfl, ?_⟩
    by_cases h : G s
    · exact .inl ⟨h, by simp [h]⟩
    · exact .inr ⟨h, by simp [h]⟩
  | succ n ih =>
    choose D hD h using fun d ↦ ih (app t d)
    obtain ⟨F₁, hF₁, h₁⟩ := exists_denominator O G hO (n + 1) t
    refine ⟨F₁ * ∏ d ∈ O t, D d, Nat.mul_pos hF₁ (Finset.prod_pos fun d _ ↦ hD d), fun F hF ↦ ?_⟩
    obtain ⟨v, hv⟩ := h₁ F ((Dvd.intro _ rfl).trans hF)
    have h2 : ∀ d ∈ O t, ∃ T, Correct O G F T ∧ ∃ v, (n, app t d, v) ∈ T := fun d hd ↦
      h d F (((Finset.dvd_prod_of_mem _ hd).mul_left _).trans hF)
    have h3 : ∀ A ⊆ O t, ∃ T, Correct O G F T ∧ ∀ d ∈ A, ∃ v, (n, app t d, v) ∈ T := by
      intro A
      induction A using Finset.induction_on with
      | empty => exact fun _ ↦ ⟨[], fun _ _ _ h ↦ (List.not_mem_nil h).elim, by simp⟩
      | insert a A _ ihA =>
        intro hA
        obtain ⟨T, hT, hTA⟩ := ihA ((Finset.subset_insert _ _).trans hA)
        obtain ⟨T', hT', v', hv'⟩ := h2 a (hA (Finset.mem_insert_self _ _))
        refine ⟨T ++ T', hT.append hT', fun d hd ↦ ?_⟩
        rcases Finset.mem_insert.mp hd with rfl | hd
        · exact ⟨v', List.mem_append_right _ hv'⟩
        · exact (hTA d hd).imp fun _ h ↦ List.mem_append_left _ h
    obtain ⟨T, hT, hTO⟩ := h3 _ subset_rfl
    choose! w hw using hTO
    refine ⟨(n + 1, t, v) :: T, fun m s u hu ↦ ?_, v, List.mem_cons_self⟩
    rcases List.mem_cons.mp hu with he | hu
    · simp only [Prod.mk.injEq] at he
      obtain ⟨rfl, rfl, rfl⟩ := he
      refine .inr ⟨n, (O s).toList, (O s).toList.map w, rfl, nodup_iff.mpr (O s).nodup_toList,
        fun d ↦ Finset.mem_toList, by simp, fun k d w' hd hw' ↦ ?_, ?_⟩
      · rw [List.getElem?_map, hd, Option.map_some, Option.some_inj] at hw'
        exact hw' ▸ List.mem_cons_of_mem _ (hw d (Finset.mem_toList.mp (List.mem_of_getElem? hd)))
      · have hc : ((O s).card : ℝ) ≠ 0 := by exact_mod_cast (hO s).card_pos.ne'
        have h4 : (u : ℝ) * (O s).card = ∑ d ∈ O s, (w d : ℝ) := by
          rw [hv, meas_succ, Finset.sum_congr rfl fun d hd ↦ hT.eq hO (hw d hd), ← Finset.mul_sum]
          field_simp
        rw [foldr_eq, Finset.length_toList, Finset.sum_map_toList]
        exact_mod_cast h4
    · refine (hT m s u hu).imp_right ?_
      rintro ⟨m', o, vs, h1, h2, h3, h4, h5, h6⟩
      exact ⟨m', o, vs, h1, h2, h3, h4, fun k d w hd hw ↦ List.mem_cons_of_mem _ (h5 k d w hd hw),
        h6⟩

/-- A comparison of the measure is witnessed by a table. -/
theorem le_meas_iff (hO : ∀ t, (O t).Nonempty) {a b n : ℕ} {t : List ℕ} :
    (a : ℝ) ≤ b * meas app O G n t ↔ ∃ (F v : ℕ) (T : List (ℕ × List ℕ × ℕ)),
      0 < F ∧ (n, t, v) ∈ T ∧ a * F ≤ b * v ∧ Correct O G F T := by
  constructor
  · intro h
    obtain ⟨F, hF, h1⟩ := exists_correct O G hO n t
    obtain ⟨T, hT, v, hv⟩ := h1 F dvd_rfl
    refine ⟨F, v, T, hF, hv, ?_, hT⟩
    have := mul_le_mul_of_nonneg_right h (Nat.cast_nonneg (α := ℝ) F)
    have h2 := hT.eq hO hv
    have : (a : ℝ) * F ≤ b * v := by rw [h2]; linarith
    exact_mod_cast this
  · rintro ⟨F, v, T, hF, hv, h, hT⟩
    have hF' : (0 : ℝ) < F := by exact_mod_cast hF
    have h1 : (a : ℝ) * F ≤ b * v := by exact_mod_cast h
    rw [hT.eq hO hv] at h1
    exact le_of_mul_le_mul_right (by linarith) hF'

variable {ι : Type*} [Primcodable ι] {𝒩 : Set (Set ℕ)}

/-- **Measures of arithmetical sets in arithmetical trees are arithmetical.** -/
theorem ar_le_meas (h𝒩 : ArithClosed 𝒩) {O : ι → List ℕ → Finset ℕ} {G : ι → List ℕ → Prop}
    (hO : Ar 𝒩 fun p : ι × List ℕ × ℕ ↦ p.2.2 ∈ O p.1 p.2.1)
    (hG : Ar 𝒩 fun p : ι × List ℕ ↦ G p.1 p.2) (hne : ∀ i t, (O i t).Nonempty) :
    Ar 𝒩 fun p : ι × (ℕ × ℕ) × ℕ × List ℕ ↦
      (p.2.1.1 : ℝ) ≤ p.2.1.2 * meas app (O p.1) (G p.1) p.2.2.1 p.2.2.2 := by
  have hadd : Primrec fun l : List ℕ ↦ l.foldr (fun a b ↦ a + b) 0 :=
    Primrec.list_foldr .id (.const 0) (Primrec.nat_add.comp (Primrec.fst.comp .snd)
      (Primrec.snd.comp .snd)).to₂
  have hmul : Primrec₂ fun a b : ℕ ↦ a * b := Primrec.nat_mul
  obtain ⟨S, hS, hSO⟩ : ∃ S : ι × List ℕ × ℕ → Prop, Ar 𝒩 S ∧ ∀ i t d, d ∈ O i t ↔ S (i, t, d) :=
    ⟨_, hO, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨H, hH, hHG⟩ : ∃ H : ι × List ℕ → Prop, Ar 𝒩 H ∧ ∀ i t, G i t ↔ H (i, t) :=
    ⟨_, hG, fun _ _ ↦ Iff.rfl⟩
  have hC : Ar 𝒩 fun p : ι × ℕ × List (ℕ × List ℕ × ℕ) ↦ Correct (O p.1) (G p.1) p.2.1 p.2.2 := by
    simp only [Correct, hSO, hHG, iff_def]
    arith h𝒩 [hS, hH, hadd, hmul]
  obtain ⟨K, hK, hKC⟩ : ∃ K : ι × ℕ × List (ℕ × List ℕ × ℕ) → Prop, Ar 𝒩 K ∧
    ∀ i F T, Correct (O i) (G i) F T ↔ K (i, F, T) := ⟨_, hC, fun _ _ _ ↦ Iff.rfl⟩
  simp only [le_meas_iff (hne _), hKC]
  arith h𝒩 [hK, hmul]

end TopologyByExample.Forcing.PointKept
