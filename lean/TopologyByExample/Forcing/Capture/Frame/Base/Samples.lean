/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Finite
public import TopologyByExample.Forcing.Capture.Frame.Base.Many

/-!
# Positive samples with few answers

For each finite pattern and each cutoff, keep a set of letters meeting
the pattern. Any tail of these samples must be positive. If the number
of different answers at a later coordinate is sufficiently small, one
can impose the uniform list requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y D : ZFSet.{u}}

open PartitionForcing CreatureQSet
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X H U L I W Y J Z : ZFSet.{u}} {b c r : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
variable {g e d z i l u₀ j t s : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}
  {Γ Δ : ZFSet.{u} → ZFSet.{u} → Prop} {v : ZFSet.{u} → Prop}

/-- Every budget eventually dominates a linear function. -/
theorem Budget.linear (hc : Budget M c) : ∀ᶠ j in atTop, j + 1 ≤ c j := by
  obtain ⟨i, hi⟩ := hc.wide
  filter_upwards [hi, Filter.eventually_ge_atTop i] with j hj hij
  by_contra hn
  have hj' : j + 1 ≤ (j + 1) * Num.W j :=
    Nat.le_mul_of_pos_right _ (Num.one_le_W j)
  have h := calc
    c j ^ i < (j + 1) ^ i := by
      apply Nat.pow_lt_pow_left (not_le.mp hn)
      rintro rfl
      rw [pow_zero] at hj
      have := Num.mul_s_lt j
      have : 1 * 1 ≤ (j + 1) * (Num.s j + 1) := Nat.mul_le_mul (by omega) (by omega)
      omega
    _ ≤ ((j + 1) * Num.W j) ^ (j + 2) :=
      (Nat.pow_le_pow_left hj' _).trans (Nat.pow_le_pow_right (by omega) (by omega))
    _ ≤ Num.s' j := Num.pow_W_le j
    _ ≤ Num.P j := Num.s'_pow j ▸ Nat.le_self_pow (by decide) _
  exact h.not_ge hj

/-- Values at a particular column and input from one sample. -/
def outputs (e : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z q u j : ZFSet.{u}) (D : ZFSet.{u} := ZFSet.omega) : Set ZFSet.{u} :=
  {x | x ∈ ZFSet.omega ∧ ∃ l ∈ D, G z q l ∧ entry e u l j x}

/-- The samples needed for adjoining a list. -/
structure Samples (M : Set ZFSet.{u}) [TransitiveModel M] (S B : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) (Γ : ZFSet.{u} → ZFSet.{u} → Prop)
    (e : ZFSet.{u}) (v : ZFSet.{u} → Prop)
    (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (D : ZFSet.{u} := ZFSet.omega) : Prop where
  /-- The sample membership relation is a test. -/
  test : Ternary S B G
  /-- All sampled letters meet the pattern, including the initial agreements. -/
  meet : ∀ z ∈ S, ∀ q ∈ ZFSet.omega, ∀ l ∈ D,
    G z q l → pattern S Γ e v z q l
  /-- A set containing all sufficiently late samples is positive. -/
  tail : ∀ t s, Small S t → Small S s → ∀ R : ZFSet.{u} → Prop,
    (∀ᶠ n in Filter.atTop, ∀ l ∈ D, G (ZFSet.pair t s) (zfNat n) l → R l) → P R
  /-- There are few answers at a later coordinate. -/
  few : ∀ r, Budget M r → ∀ z ∈ S, ∀ᶠ n in Filter.atTop, ∀ q ∈ ZFSet.omega,
    q ⊆ zfNat n → ∀ u ∈ (unpack z).2, (outputs e G z q u (zfNat n) D).encard ≤ r n

/-- The entries that the samples with cutoff at most `j` may contribute. -/
def answers (S e : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (D : ZFSet.{u} := ZFSet.omega) : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop :=
  fun z j x ↦ Small S (unpack z).2 ∧ x ∈ ZFSet.omega ∧ ∃ q ∈ ZFSet.omega,
    (∀ k ∈ q, k ∈ j) ∧ ∃ u ∈ (unpack z).2, ∃ l ∈ D, G z q l ∧ entry e u l j x

/-- The initial segments supplied by a bound form an admissible alphabet. -/
theorem box (hb : Bound M b) :
    ∃ H, Alphabet M ZFSet.omega H ∧ ∀ n : ℕ, ∀ x, row H (zfNat n) x ↔ x ∈ zfNat (b n) := by
  obtain ⟨β, hβ⟩ := hb.1
  have hm := hβ.mem
  have hω := omega_mem (M := M)
  let H := ZFSet.pairSep (fun j x ↦ ∃ a ∈ ZFSet.omega, row β j a ∧ x ∈ a)
    ZFSet.omega ZFSet.omega
  have he (n : ℕ) (x) : row H (zfNat n) x ↔ x ∈ zfNat (b n) := by
    rw [row, pair_mem_pairSep]
    exact ⟨fun ⟨_, _, _, _, ha, hx⟩ ↦ hβ.eq ha ▸ hx, fun hx ↦ ⟨zfNat_mem_omega n,
      isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hx, _, zfNat_mem_omega _, hβ.val n, hx⟩⟩
  refine ⟨H, ⟨hω, pairSep_mem (by unfold row; zfdef) hω hω, Filling.pairSep_subset, b, hb, ?_⟩,
    he⟩
  intro n
  have hs : slice H n = {x | x ∈ zfNat (b n)} := Set.ext (he n)
  rw [hs]
  exact (size_zfNat _).le

namespace Samples

omit [TransitiveModel V] in
/-- The combined answers form a measurable table with the original alphabet bound. -/
theorem table (F : Frame V S X B) (hD : D ∈ B) (he : Matrix S B b e D)
    (ht : Samples M S B P Γ e v G D) (hb : Bound M b) :
    ∃ H, Alphabet M ZFSet.omega H ∧ Table S B H (answers S e G D) := by
  obtain ⟨H, hh, hh'⟩ := box hb
  have h := F.alg
  have hω := F.naturals
  refine ⟨H, hh, ?_, ?_⟩
  · unfold answers entry
    trace_def h [F.small_unary, ht.test, binary_row h he.test]
  · rintro z _ j hj x _ ⟨hs, hx, q, _, _, u, hu, l, hl, _, h'⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    exact (hh' n x).mpr (he.bound u (hs.2 hu) l hl n x hx h')

/-- All the sample answers together still fit inside every budget eventually. -/
theorem small (ht : Samples M S B P Γ e v G D) (hc : Budget M c) (hz : z ∈ S) :
    ∀ᶠ n in atTop, (entries S (answers S e G D) z n).encard ≤ c n := by
  by_cases hs : Small S (unpack z).2
  · obtain ⟨r, hr, hr'⟩ := hc.root
    obtain ⟨k, hk⟩ := hr.grows {u | u ∈ (unpack z).2}.ncard
    filter_upwards [hr.linear, ht.few r hr z hz, Filter.eventually_ge_atTop k] with n hn hf hkn
    have ht' : {u | u ∈ (unpack z).2}.encard ≤ r n := by
      rw [← hs.1.cast_ncard_eq]
      exact Nat.cast_le.mpr (hk n hkn)
    let Q := {q | q ∈ zfNat.{u} (n + 1)}
    have hq : Q.encard ≤ r n := (size_zfNat (n+1)).le.trans (Nat.cast_le.mpr hn)
    let R (q x : ZFSet.{u}) := ∃ u ∈ (unpack z).2, x ∈ outputs e G z q u (zfNat n) D
    have hh (q) (hq : q ∈ Q) : {x | R q x}.encard ≤ ((r n * r n : ℕ) : ℕ∞) := by
      have hqω := isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hq
      have hsub : q ⊆ zfNat n := (ZFSet.mem_insert_iff.mp hq).elim
        (fun he ↦ he ▸ fun _ h ↦ h) fun he ↦
          (isOrdinal_omega.mem (zfNat_mem_omega n)).isTransitive _ he
      exact collect_bound (R := fun u x ↦ x ∈ outputs e G z q u (zfNat n) D) ht' (hf q hqω hsub)
    refine (Set.encard_le_encard ?_).trans ((collect_bound hq hh).trans (Nat.cast_le.mpr ?_))
    · rintro x ⟨_, _, hx, q, hq, hqn, u, hu, l, hl, hg, he⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hq
      exact ⟨_, zfNat_mem_iff.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp (show zfNat m ⊆
        zfNat.{u} n from hqn))), u, hu, hx, l, hl, hg, he⟩
    · rw [← sq, ← pow_succ']
      exact (Nat.pow_le_pow_right (hr.one n) (by decide : 2 + 1 ≤ 4)).trans (hr' n)
  · refine Filter.Eventually.of_forall fun n ↦ ?_
    have h : entries S (answers S e G D) z n = ∅ :=
      Set.eq_empty_iff_forall_notMem.mpr fun _ hx ↦ hs hx.2.1
    simp [h]
/-- Localizing the sample answers ensures positive finite intersections
after the addition of the list requests. -/
theorem listsOn (hmv : M ⊆ V) (F : Frame V S X B) (hl : Localizes M V S B) (hD : D ∈ B)
    (ht : Samples M S B P Γ e v G D) (hc : Budget M c) (hb : Bound M b) (he : Matrix S B b e D) :
    ∃ L, Slim V ZFSet.omega c L ∧ ∀ t s, Small S t → Small S s →
      P fun l ↦ (∀ u ∈ t, Γ u l) ∧ ∀ u ∈ s, Fits e v L u l := by
  obtain ⟨H, hh, hh'⟩ := ht.table F hD he hb
  obtain ⟨L, hL, ha⟩ := hl.many F.alg hmv hh hh' hc (fun _ hr _ hz ↦ ht.small hr hz)
  refine ⟨L, hL, fun t s ht' hs ↦ ht.tail t s ht' hs _ ?_⟩
  have hz := F.alg.pair (ht'.mem F.alg.toDomain) (hs.mem F.alg.toDomain)
  obtain ⟨k, hk⟩ := Filter.eventually_atTop.1 (ha _ hz)
  filter_upwards [Filter.eventually_ge_atTop k] with q hq
  intro l hl hg
  have h := ht.meet _ hz _ (zfNat_mem_omega q) l hl hg
  simp only [pattern, unpack_pair] at h
  refine ⟨h.2.2.1, fun u hu j hj x hx he ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
  rcases lt_or_ge n q with hn | hn
  · exact .inr (h.2.2.2 _ hu _ (zfNat_mem_iff.mpr hn) _ hx he)
  · left
    refine hk n (hq.trans hn) (show x ∈ entries S (answers S e G D) (ZFSet.pair t s) n from ?_)
    simp only [entries, answers, Set.mem_ofPred_eq, unpack_pair]
    exact ⟨F.alg.nat hx, hs, hx, _, zfNat_mem_omega q,
      fun _ h ↦ zfNat_subset_iff.mpr hn h, u, hu, l, hl, hg, he⟩

/-- List requirements for samples of natural numbers. -/
theorem lists (hmv : M ⊆ V) (F : Frame V S X B) (hl : Localizes M V S B)
    (ht : Samples M S B P Γ e v G) (hc : Budget M c) (hb : Bound M b) (he : Matrix S B b e) :
    ∃ L, Slim V ZFSet.omega c L ∧ ∀ t s, Small S t → Small S s →
      P fun l ↦ (∀ u ∈ t, Γ u l) ∧ ∀ u ∈ s, Fits e v L u l :=
  ht.listsOn hmv F hl F.naturals hc hb he

end Samples

end Trace

end TopologyByExample.Forcing.Capture
