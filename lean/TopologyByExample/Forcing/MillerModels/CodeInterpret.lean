/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeFusion
public import TopologyByExample.Forcing.MillerModels.CodeReading
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.RandomGuess.MergeTests
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# Interpretations of names for the forcing which codes a set

For each name of a sequence of natural numbers and each condition of the forcing which codes a set
there are a stronger condition and countably many interpretations of the name in the model, such
that for each function `φ` of the model the name is guessed by the interpretations with index `n`
such that `φ n ≤ m`, at all numbers `m` in alternate intervals of a partition in the model. The
interpretations can be chosen with a given value at all numbers in a member of a given family, if
there are states with this property below all conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r P Y D A : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ} {κ : Type*} {x : κ → ℕ → Bool} {Z : Set κ} {F G E : Set ℕ}
  {s : Seq} {Dc : Set ℕ → ℕ → ℕ → ℕ → Prop} {c₀ : ℕ}

/-! ### Relations between numbers -/

/-- Relations between numbers which are definable in the model are arithmetical in it. -/
theorem ar_numbers {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 W R) :
    Ar (reals W) fun p : ℕ × ℕ ↦ R (zfNat p.1) (zfNat p.2) := by
  have hA := arithClosed_reals (V := W)
  obtain ⟨b, hb, hbr⟩ := exists_row_eq hA (F := fun n ↦ {k | k < n}) (by
    have : Ar (reals W) fun p : ℕ × ℕ ↦ p.2 < p.1 := by arith hA
    exact this)
  refine (ar_definable hR hb).of_iff fun p ↦ ?_
  have : natSet.{u} (row b p.2) = zfNat p.2 := by
    rw [hbr]
    refine ZFSet.ext fun y ↦ ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hy)
      exact zfNat_mem_iff.mpr (zfNat_mem_natSet.mp hy)
    · obtain ⟨n, hn, rfl⟩ := mem_zfNat_nat_iff.mp hy
      exact zfNat_mem_natSet.mpr hn
  rw [this]

/-- Relations between numbers which are arithmetical in the model belong to it. -/
theorem exists_numbers {R : ℕ → ℕ → Prop} (hR : Ar (reals W) fun p : ℕ × ℕ ↦ R p.1 p.2) :
    ∃ O ∈ W, ∀ a b : ℕ, ZFSet.pair (zfNat a) (zfNat b) ∈ O ↔ R a b := by
  obtain ⟨O, hO, h⟩ := exists_rel hR
  refine ⟨O, hO, fun a b ↦ (h _ _).trans ⟨?_, fun h ↦ ⟨a, b, rfl, rfl, h⟩⟩⟩
  rintro ⟨a', b', ha, hb, h⟩
  exact zfNat_injective ha ▸ zfNat_injective hb ▸ h

/-- Definable relations between conditions, places and values give tables. -/
theorem exists_nameTable (hPW : P ∈ W) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 W R) : ∃ A ∈ W, ∀ (F : Set ℕ) (e m a : ℕ),
      (natSet F ∈ P ∧ R (natSet F) (zfNat m) (zfNat a)) ↔ ZFSet.pair (natSet F)
        (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A := by
  have hω := omega_mem (M := W)
  let T := ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega.{u}
  have hT : T ∈ W := prod_mem (prod_mem hω hω) hω
  refine ⟨ZFSet.pairSep (fun p q ↦ ∃ e ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
    ∃ a ∈ ZFSet.omega.{u}, q = ZFSet.pair (ZFSet.pair e m) a ∧ R p m a) P T,
    pairSep_mem (by zfdef [hR]) hPW hT, fun F e m a ↦ ⟨fun ⟨hF, h⟩ ↦ ?_, fun h ↦ ?_⟩⟩
  · exact ZFSet.mem_pairSep.mpr ⟨_, hF, _, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩, zfNat_mem_omega a⟩, rfl, _, zfNat_mem_omega e, _,
      zfNat_mem_omega m, _, zfNat_mem_omega a, rfl, h⟩
  · obtain ⟨p, hp, q, -, he, e', -, m', -, a', -, rfl, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h3
    exact ⟨hp, h⟩

/-! ### States of a condition which reads the name -/

/-- Conditions which read the name have walks along which the whole name is decided. -/
theorem ReadsC.exists_walkVal (hP : IsCodes V W x Z P) (hF : natSet F ∈ P)
    (hr : ReadsC Dc F 1) : ∃ E s, E ∈ reals V ∧ weight (strings E) ≠ ∞ ∧
      Within (treeOf F) (strings E) s.length ∧ s ∈ treeOf F ∧
      ∀ m, ∃ a, WalkVal Dc F E s 0 m a := by
  have hAV := arithClosed_reals (V := V)
  have hc := ((hP.mem F).mp hF).2.2
  obtain ⟨S, ⟨hS, hSw⟩, n, hn⟩ := hc.small
  let E : Set ℕ := {m | ∃ v ∈ S, encode v = m}
  have hE : E ∈ reals V := mem_of_ar (by
    have : Ar (reals V) fun m : ℕ ↦ ∃ v : Str, v ∈ S ∧ encode v = m := by arith hAV [hS]
    exact this)
  have hES : strings E = S := by
    ext v
    exact ⟨fun ⟨_, h, he⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨v, h, rfl⟩⟩
  obtain ⟨s, hs, -, hl⟩ := hc.exists_length hc.root n
  have hw : Within (treeOf F) (strings E) s.length := by
    rw [hES]
    exact fun t ht hl' ↦ hn t ht (hl.trans hl')
  refine ⟨E, s, hE, hES ▸ hSw, hw, hs, fun m ↦ ?_⟩
  obtain ⟨k, hk⟩ := hr 0 one_pos m
  obtain ⟨t, ht, h1, h2⟩ := hc.exists_walk hw hs le_rfl (m := s.length + k) (by omega)
  obtain ⟨a, ha⟩ := hk t ht (by omega)
  exact ⟨a, hs, t, h1, ha⟩

/-- The numbers at which the value along a walk is given form a set in the model. -/
theorem ar_walkVal_place (hAW : A ∈ W) (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
    (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A) (hF : F ∈ reals W)
    (hE : E ∈ reals W) (s : Seq) (a : ℕ) :
    Ar (reals W) fun m : ℕ ↦ WalkVal Dc F E s 0 m a := by
  have hAr := arithClosed_reals (V := W)
  have h1 := ar_mem hF
  have h2 := ar_mem hE
  obtain ⟨b, hb, hbr⟩ := exists_row_eq hAr (F := fun n ↦ {m | (n = 0 ∧ m ∈ F) ∨ (n = 1 ∧ m ∈ E)})
    (by
      have : Ar (reals W) fun p : ℕ × ℕ ↦ (p.1 = 0 ∧ p.2 ∈ F) ∨ (p.1 = 1 ∧ p.2 ∈ E) := by
        arith hAr [h1, h2]
      exact this)
  have hb0 : row b 0 = F := by
    rw [hbr]
    ext m
    simp
  have hb1 : row b 1 = E := by
    rw [hbr]
    ext m
    simp
  have h3 := (ar_stateVal hAW hA hb).comp hAr (f := fun m : ℕ ↦ (((0, 1, s), m), a))
    (((Primrec.const _).pair .id).pair (.const _))
  simpa only [hb0, hb1] using h3

/-! ### Interpretations -/

/-- **Interpretations of a name.** -/
theorem exists_interpretations (h : IsGround V ι r U) (hc : Catching V W U) (hY : Y ∈ W)
    (hPW : P ∈ W) (hP : IsCodes V W (points V U) (indices V Y) P) (hD : DecidesName P Dc)
    (hAW : A ∈ W) (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
      (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A)
    (hDW : D ∈ W) (hDω : ∀ B ∈ D, B ⊆ ZFSet.omega) (hF : natSet F ∈ P)
    (hFb : StatesBelow V P Dc D c₀ F) :
    ∃ (val : ℕ → ℕ → ℕ) (Ok : ℕ → Prop),
      (Ar (reals W) fun p : (ℕ × ℕ) × ℕ ↦ val p.1.1 p.1.2 = p.2) ∧ Ar (reals W) Ok ∧
      (∀ n, Ok n → ∃ B, natSet B ∈ D ∧ ∀ m ∈ B, val n m = c₀) ∧
      ∀ φ : ℕ → ℕ, (Ar (reals W) fun p : ℕ × ℕ ↦ φ p.1 = p.2) → ∃ d : ℕ → ℕ,
        (Ar (reals W) fun p : ℕ × ℕ ↦ d p.1 = p.2) ∧ StrictMono d ∧ ∀ ε < 2, ∃ G ⊆ F,
          natSet G ∈ P ∧ ∀ m j, d j ≤ m → m < d (j + 1) → j % 2 ≠ ε → ∀ H ⊆ G, natSet H ∈ P →
            ∃ H' ⊆ H, natSet H' ∈ P ∧ ∃ n, Ok n ∧ φ n ≤ m ∧ Dc H' 0 m (val n m) := by
  obtain ⟨G₀, hG₀F, hG₀, hr⟩ := hD.exists_reads h hc hY hPW hP hAW hA hF 1
  obtain ⟨Q, hQW, hQω, hQ⟩ := exists_stateSet hP hPW hDW hAW hA hDω c₀
  obtain ⟨θ, N, hm, hN⟩ := TreePoset.exists_model_list (V := W) [primSet, r, aleph1In V,
    powersetIn V ZFSet.omega, P, A, Q, natSet G₀] fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [primSet_mem, hP.sub h.mem, hP.sub aleph1In_mem, hP.sub (powersetIn_mem omega_mem),
        hPW, hAW, hQW, trans hPW hG₀]
  have hm' : ArithModel W θ N := ⟨hm, hN _ (by simp)⟩
  have hrN : r ∈ N := hN _ (by simp)
  have hPN : P ∈ N := hN _ (by simp)
  have hVN : powersetIn V ZFSet.omega ∈ N := hN _ (by simp)
  have hAN : A ∈ N := hN _ (by simp)
  have hQN : Q ∈ N := hN _ (by simp)
  have hG₀N : natSet G₀ ∈ N := hN _ (by simp)
  obtain ⟨S, z, z', f, e, e', b, hL, he'⟩ :=
    exists_lists h hP.sub hc hm' hrN (hN _ (by simp)) hVN hPW hY
  have hs : ReadSetting V W N P D Q Dc c₀ G₀ z' e' := by
    refine ⟨hD, ⟨A, hAN, hA⟩, hQN, hQω, hQ, hr, fun F' hF' ↦ hFb F' (hF'.trans hG₀F),
      fun k hk ↦ ?_⟩
    obtain ⟨-, l, hl, hlN, hlY, hz⟩ := he' k hk
    obtain ⟨K, hK, hKa⟩ := par_avoid.bdef hm' (h.stage_mem hm' hrN hVN hl hlN)
    refine ⟨K, hK, fun F' hF' ↦ ⟨fun i ↦ ?_, ?_⟩⟩
    · rw [hz]
      exact hKa i F'
    · rw [hz]
      exact exists_avoiding h hP hF' hl hlY
  obtain ⟨val, Ok, hval, hOk, hgood, hread⟩ :=
    hs.exists_reading hm' hP hPN hVN hL hAW hA hG₀N hG₀
  refine ⟨val, Ok, hval, hOk, hgood, fun φ hφ ↦ ?_⟩
  obtain ⟨d, hd, hdm, hdG⟩ := hread φ hφ
  refine ⟨d, hd, hdm, fun ε hε ↦ ?_⟩
  obtain ⟨G, hGG, hG, hGm⟩ := hdG ε hε
  refine ⟨G, hGG.trans hG₀F, hG, fun m j h1 h2 h3 H hH hHP ↦ ?_⟩
  obtain ⟨n₀, hn₀⟩ := hGm m j h1 h2 h3
  have hcH := ((hP.mem H).mp hHP).2.2
  obtain ⟨t, ht, -, hl⟩ := hcH.exists_length hcH.root n₀
  obtain ⟨n, hn, hnm, hnv⟩ := hn₀ t (hH ht) hl
  exact ⟨cut H t, cut_subset _ _, hP.cut_mem hHP ht, n, hn, hnm,
    hD.down (hP.cut_mem hHP ht) (cut_mono hH) hnv⟩

/-! ### Alternate intervals -/

/-- One of the two classes of alternate intervals contains a member of the ultrafilter. -/
theorem exists_intervals_mem {L : Set ZFSet.{u}} [TransitiveModel L] {T : ZFSet.{u}}
    (hT : IsPPointIn L T) (hg : Generates W T) {d : ℕ → ℕ}
    (hd : Ar (reals W) fun p : ℕ × ℕ ↦ d p.1 = p.2) (hdm : StrictMono d) :
    ∃ ε < 2, ∃ B ∈ T, ∀ m : ℕ, zfNat m ∈ B → ∃ j, d j ≤ m ∧ m < d (j + 1) ∧ j % 2 ≠ ε := by
  have hA := arithClosed_reals (V := W)
  let J : Set ℕ := {m | ∃ j, d j ≤ m ∧ m < d (j + 1) ∧ j % 2 ≠ 0}
  have hJ : natSet.{u} J ∈ W := by
    obtain ⟨Q, hQ, hQd⟩ : ∃ Q : ℕ × ℕ → Prop, Ar (reals W) Q ∧ ∀ i j, d i = j ↔ Q (i, j) :=
      ⟨_, hd, fun _ _ ↦ Iff.rfl⟩
    have hmod : Primrec fun j : ℕ ↦ j % 2 := Primrec.nat_mod.comp .id (.const 2)
    have : Ar (reals W) fun m : ℕ ↦ ∃ j a b : ℕ, Q (j, a) ∧ Q (j + 1, b) ∧ a ≤ m ∧ m < b ∧
        ¬ j % 2 = 0 := by arith hA [hQ, hmod]
    have h2 : J ∈ reals W := mem_of_ar (this.of_iff fun m ↦ by
      simp only [← hQd, exists_and_left, exists_eq_left']
      rfl)
    exact h2
  obtain ⟨B, hB, h | h⟩ := hg _ hJ (natSet_subset _)
  · exact ⟨0, two_pos, B, hB, fun m hm ↦ zfNat_mem_natSet.mp (h hm)⟩
  · refine ⟨1, one_lt_two, _, hT.tail hB (zfNat_mem_omega (d 0)), fun m hm ↦ ?_⟩
    obtain ⟨h1, h2⟩ := ZFSet.mem_sdiff.mp hm
    have h3 : d 0 ≤ m := not_lt.mp fun h ↦ h2 (zfNat_mem_iff.mpr h)
    obtain ⟨j, hj1, hj2⟩ : ∃ j, d j ≤ m ∧ m < d (j + 1) := by
      have h4 : ∃ j, m < d (j + 1) := ⟨m, (Nat.lt_succ_self m).trans_le (hdm.le_apply)⟩
      classical
      refine ⟨Nat.find h4, ?_, Nat.find_spec h4⟩
      rcases h5 : Nat.find h4 with _ | j
      · exact h3
      · exact not_lt.mp (Nat.find_min h4 (m := j) (by omega))
    refine ⟨j, hj1, hj2, fun hj ↦ ?_⟩
    have h6 : zfNat.{u} m ∈ B ∩ natSet J :=
      ZFSet.mem_inter.mpr ⟨h1, zfNat_mem_natSet.mpr ⟨j, hj1, hj2, by omega⟩⟩
    rw [h] at h6
    exact ZFSet.notMem_empty _ h6

end TopologyByExample.Forcing.RandomGuess
