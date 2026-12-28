/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.SectionTest

/-!
# Continuous reading of rows of tests

The same reading argument applies to a family of interpreted rows and to a
single later row. A condition reads the table if each entry is decided on a
sufficiently high front. The set of readers belongs to the submodel and is
dense there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open SplittingTrees (str num str_num primrec_str)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ p q D : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V}

/-- A uniformly bounded formula for rows of names. The constraint on values may
depend on the column. By default the values are lists of strings of small weight. -/
structure Rows (N : ZFSet.{u}) (Q : ForcingPoset V)
    (S : ℕ → ℕ → Prop := fun m a ↦ weight (listSet a) ≤ 2⁻¹ ^ m) where
  /-- `K p e m a` means that `p` decides entry `(e,m)` to have value `a`. -/
  K : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  form : ∀ i j k l, BDef N fun ρ ↦ K (ρ i) (ρ j) (ρ k) (ρ l)
  dense : ∀ p ∈ Q.P, ∀ e m : ℕ, ∃ q a, Q.Le q p ∧ K q (zfNat e) (zfNat m) (zfNat a)
  down : ∀ ⦃p q e m a⦄, Q.Le q p → K p e m a → K q e m a
  uniq : ∀ ⦃p q e m a b⦄, Q.Compat p q → K p e m a → K q e m b → a = b
  small : ∀ ⦃p e m a⦄, K p (zfNat e) (zfNat m) (zfNat a) → S m a

/-- Inclusion of the support above a node is bounded on condition codes. -/
theorem bounded_below (h : ArithModel V θ N) :
    ∃ B : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (∀ i j k, BDef N fun ρ ↦ B (ρ i) (ρ j) (ρ k)) ∧
      ∀ p r, IsCond p → IsCond r → ∀ i, B p r (zfNat i) ↔ BelowAt p (str i) r := by
  obtain ⟨B, hB, eB⟩ := bounded h (R := fun G U n ↦ ∀ t, str n <+: t →
    ((∀ j, j ∉ G) ∨ Positive G t) → ((∀ j, j ∉ U) ∨ Positive U t))
    (by unfold Positive Has; parith [primrec_str])
  refine ⟨B, hB, fun p r hpc hrc i ↦ ?_⟩
  rw [eB _ _ hpc.1 hrc.1]
  simp only [BelowAt, tree, mass, mem_supp_massOf hpc.2, mem_supp_massOf hrc.2,
    Set.eq_empty_iff_forall_notMem]

namespace Rows

variable {S : ℕ → ℕ → Prop} (K : Rows N (measured hV) S)

/-- The cone decides a value, witnessed by a condition above it. -/
def Decides (p : ZFSet.{u}) (s : Str) (e m a : ℕ) :=
  ∃ r ∈ (measured hV).P, K.K r (zfNat e) (zfNat m) (zfNat a) ∧ BelowAt p s r

/-- All sufficiently high cones decide each given value. -/
def Reads (p : ZFSet.{u}) :=
  ∀ e m, ∃ L, ∀ s ∈ tree p, L ≤ s.length → ∃ a, K.Decides p s e m a

theorem reads_of_front {A : ℕ → Str → ℝ} {F : ℕ → Prop}
    (hd : ∀ j, F j → ∃ r, A j = mass r ∧ K.Reads r)
    (hq : Front A F (mass q)) : K.Reads q := by
  intro e m
  obtain ⟨b, L, hf⟩ := hq
  have h (j : ℕ) : ∃ l, F j → ∀ s ∈ supp (A j), l ≤ s.length →
      ∃ a r, A j = mass r ∧ K.Decides r s e m a := by
    by_cases hh : F j
    · obtain ⟨r, hr, hr'⟩ := hd j hh
      obtain ⟨l, hl⟩ := hr' e m
      refine ⟨l, fun _ s hs hls ↦ ?_⟩
      rw [hr] at hs
      obtain ⟨a, ha⟩ := hl s hs hls
      exact ⟨a, r, hr, ha⟩
    exact ⟨0, fun h ↦ (hh h).elim⟩
  choose l hl using h
  obtain ⟨B, hb⟩ := ((Set.finite_Iic b).image l).bddAbove
  refine ⟨max L B, fun s hs hlen ↦ ?_⟩
  obtain ⟨j, hj, hF, ht⟩ := hf s (le_max_left _ _ |>.trans hlen) hs
  obtain ⟨a, r, hr, d, hd, hK, h'⟩ := hl j hF _ (ht s List.prefix_rfl hs)
    ((hb ⟨_, hj, rfl⟩).trans ((le_max_right _ _).trans hlen))
  rw [hr] at ht
  exact ⟨a, d, hd, hK, fun t h1 h2 ↦ h' t h1 (ht t h1 h2)⟩

theorem bounded_decides (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) :
    ∃ R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (∀ i j k l a, BDef N fun ρ ↦ R (ρ i) (ρ j) (ρ k) (ρ l) (ρ a)) ∧
      ∀ p ∈ (measured hV).P, ∀ i e m a,
        R p (zfNat i) (zfNat e) (zfNat m) (zfNat a) ↔ K.Decides p (str i) e m a := by
  have hne := h.nonempty
  obtain ⟨B, hB, eB⟩ := bounded_below h
  refine ⟨fun p s e m a ↦ ∃ r ∈ (measured hV).P, K.K r e m a ∧ B p r s,
    fun _ _ _ _ _ ↦ by bdef hne [K.form _ _ _ _, hB _ _ _], fun p h' i e m a ↦ ?_⟩
  have hpc := ((mem_measured hV).mp h').2
  refine exists_congr fun r ↦ and_congr_right fun hr ↦ and_congr_right fun _ ↦ ?_
  have hrc := ((mem_measured hV).mp hr).2
  exact eB _ _ hpc hrc i

theorem readers (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) :
    ∃ E ∈ N, E ⊆ (measured hV).P ∧ ∀ p ∈ (measured hV).P, p ∈ E ↔ K.Reads p := by
  have hne := h.nonempty
  have ho := h.omega
  have ha := h.arithClosed
  obtain ⟨R, hR, eR⟩ := K.bounded_decides h hp
  obtain ⟨S, hS, eS⟩ := bounded_visible h
  obtain ⟨L, hL, eL⟩ := bounded_two h (R := fun j i ↦ j ≤ (str i).length)
    (by arith ha [primrec_str])
  let E := ZFSet.sep (fun p ↦ ∀ e ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega,
    ∀ i ∈ ZFSet.omega, S p i → L l i → ∃ a ∈ ZFSet.omega, R p i e m a) (measured hV).P
  refine ⟨E, sep_mem_model h.model hp (by bdef hne [hS _ _, hL _ _, hR _ _ _ _ _]),
    ZFSet.sep_subset, fun p h' ↦ ?_⟩
  simp only [E, ZFSet.mem_sep, and_iff_right h', forall_mem_omega, exists_mem_omega,
    eS _ ((mem_measured hV).mp h').2, eL, eR _ h']
  refine forall_congr' fun e ↦ forall_congr' fun m ↦ exists_congr fun l ↦
    ⟨fun h s ↦ ?_, fun h i ↦ h _⟩
  simpa only [str_num] using h (num s)

theorem exists_reader (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) (hl : (measured hV).le ∈ N)
    (hn : p ∈ N) (hp' : p ∈ (measured hV).P) :
    ∃ q ∈ N, (measured hV).Le q p ∧ K.Reads q := by
  have hne := h.nonempty
  have ho := h.omega
  have ha := h.arithClosed
  have hm := h.model
  let P := (measured hV).P
  obtain ⟨F, hF, eF⟩ := bounded_two h (R := fun i j ↦ i.unpair.1 = j)
    (by arith ha [Primrec.unpair])
  obtain ⟨S, hS, eS⟩ := bounded_two h (R := fun i j ↦ i.unpair.2 = j)
    (by arith ha [Primrec.unpair])
  let B := ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega, ∃ p ∈ P, z = ZFSet.pair i p ∧
    ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega,
      F i e ∧ S i m ∧ K.K p e m a) (ZFSet.prod ZFSet.omega P)
  have hB : B ∈ N := sep_mem_model hm (hm.prod_mem ho hp)
    (by bdef hne [hF _ _, hS _ _, K.form _ _ _ _])
  have hbi {i : ℕ} {r} : ZFSet.pair (zfNat i) r ∈ B ↔ r ∈ P ∧
      ∃ a : ℕ, K.K r (zfNat i.unpair.1) (zfNat i.unpair.2) (zfNat a) := by
    simp only [B, ZFSet.mem_sep, ZFSet.pair_mem_prod, zfNat_mem_omega, true_and,
      exists_mem_omega, eF, eS, ZFSet.pair_inj, zfNat_injective.eq_iff]
    grind
  have hD := inter_mem (hm.trans hB) (prod_mem omega_mem hm.elem.1)
  obtain ⟨q, hq, A, -, hA, hf⟩ := exists_fronts hm hp hD (fun i a h' ↦ by
    have h1 := ZFSet.mem_inter.mp h'
    exact ⟨(ZFSet.pair_mem_prod.mp h1.2).2,
      (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h1.1).1).2⟩) (fun i hi r hr hr' ↦ by
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      have hi' := h.nat i
      have h1 : ZFSet.sep (fun a ↦ ZFSet.pair (zfNat i) a ∈ B ∧
        ZFSet.pair a r ∈ (measured hV).le) P ∈ N := sep_mem_model hm hp (by bdef hne)
      obtain ⟨s, a, hsr, hs⟩ := K.dense r hr' i.unpair.1 i.unpair.2
      obtain ⟨s, hsn, hs'⟩ := hm.pick h1 ⟨s, ZFSet.mem_sep.mpr ⟨hsr.mem_left,
        hbi.mpr ⟨hsr.mem_left, a, hs⟩, hsr⟩⟩
      obtain ⟨-, hs, hsr⟩ := ZFSet.mem_sep.mp hs'
      exact ⟨s, ZFSet.mem_inter.mpr ⟨hs, ZFSet.pair_mem_prod.mpr ⟨hi, hsn⟩⟩, hsr⟩) hn hp'
  have hq' : K.Reads q := by
    intro e m
    obtain ⟨L, hL⟩ := (hf (Nat.pair e m)).2
    refine ⟨L, fun t ht hl ↦ ?_⟩
    obtain ⟨d, hd, hdt⟩ := hL _ hl ht
    obtain ⟨hd, a, ha⟩ := hbi.mp (ZFSet.mem_inter.mp (hA hd)).1
    rw [Nat.unpair_pair] at ha
    exact ⟨a, d, hd, ha, hdt⟩
  obtain ⟨E, he, hEP, he'⟩ := K.readers h hp
  have hu : ZFSet.sep (fun q ↦ ZFSet.pair q p ∈ (measured hV).le) E ∈ N :=
    sep_mem_model hm he (by bdef hne)
  obtain ⟨r, hrn, hr⟩ := hm.pick hu ⟨q, ZFSet.mem_sep.mpr ⟨(he' _ hq.mem_left).mpr hq', hq⟩⟩
  obtain ⟨hr, hrp⟩ := ZFSet.mem_sep.mp hr
  exact ⟨r, hrn, hrp, (he' _ (hEP hr)).mp hr⟩

end Rows

end TopologyByExample.MeasuredTrees
