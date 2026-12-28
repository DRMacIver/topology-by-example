/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.System
public import TopologyByExample.Forcing.RandomGuess.Submodel
import TopologyByExample.Forcing.Arithmetic.Submodel

/-!
# Points which avoid the narrow slaloms of a submodel

A countable elementary submodel is good for the system of tests given by a point `x` if and only if
`x` avoids each narrow slalom in the submodel at almost all places. Here a slalom can be given by a
sequence of codes, or by any arithmetical sequence of small sets of strings.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open RandomGuess MeasuredQSet Filter

/-- The point `x` avoids all narrow slaloms in the family at almost all places. -/
def Covers (𝒩 : Set (Set ℕ)) (l : ℕ → ℕ) (x : ℕ → Bool) : Prop :=
  ∀ e, ∀ a : ℕ → ℕ, (Ar 𝒩 fun p : ℕ × ℕ ↦ a p.1 = p.2) → (∀ m, IsTest l e m (a m)) →
    ∀ᶠ m in atTop, ¬ Hits x (a m)

variable {𝒩 : Set (Set ℕ)} {l : ℕ → ℕ} {x : ℕ → Bool}

/-- **Arithmetical sequences of small sets of strings are avoided.** -/
theorem Covers.avoid (h : Covers 𝒩 l x) (h𝒩 : ArithClosed 𝒩)
    (hP : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ IsTest l p.1 p.2.1 p.2.2)
    {S : ℕ → Set Str} (hS : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ S p.1) {f : ℕ → ℕ} (hf : Narrow f)
    (hlen : ∀ m, ∀ s ∈ S m, s.length = l m) (hc : ∀ᶠ m in atTop, (S m).encard ≤ f m) :
    ∀ᶠ m in atTop, seg x (l m) ∉ S m := by
  classical
  obtain ⟨e, he⟩ := hf
  let R (m b : ℕ) : Prop := IsTest l e m b ∧
    ((∃ b', IsTest l e m b' ∧ S m ⊆ listSet b') → S m ⊆ listSet b)
  have hR (m : ℕ) : ∃ b, R m b := by
    by_cases hb : ∃ b', IsTest l e m b' ∧ S m ⊆ listSet b'
    · exact hb.imp fun b hb ↦ ⟨hb.1, fun _ ↦ hb.2⟩
    · exact ⟨_, isTest_nil, fun h ↦ (hb h).elim⟩
  have hs : Ar 𝒩 fun p : ℕ × ℕ ↦ S p.1 ⊆ listSet p.2 := by
    have : Ar 𝒩 fun p : ℕ × ℕ ↦ ∀ s : Str, (fun p : ℕ × Str ↦ p.2 ∈ S p.1) (p.1, s) →
        ∃ t : List Str, encode t = p.2 ∧ s ∈ t := by arith h𝒩 [hS]
    exact this.of_iff fun p ↦ Iff.rfl
  have hRA : Ar 𝒩 fun p : ℕ × ℕ ↦ R p.1 p.2 := by
    obtain ⟨F, hF, hFs⟩ : ∃ F : ℕ × ℕ → Prop, Ar 𝒩 F ∧ ∀ m b, S m ⊆ listSet b ↔ F (m, b) :=
      ⟨_, hs, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨F', hF', hFt⟩ : ∃ F : ℕ × ℕ × ℕ → Prop, Ar 𝒩 F ∧
      ∀ e m b, IsTest l e m b ↔ F (e, m, b) := ⟨_, hP, fun _ _ _ ↦ Iff.rfl⟩
    simp only [R, hFs, hFt]
    arith h𝒩 [hF, hF']
  let a (m : ℕ) : ℕ := Nat.find (hR m)
  have ha (m : ℕ) : R m (a m) := Nat.find_spec (hR m)
  have haA : Ar 𝒩 fun p : ℕ × ℕ ↦ a p.1 = p.2 := by
    obtain ⟨F, hF, hFR⟩ : ∃ F : ℕ × ℕ → Prop, Ar 𝒩 F ∧ ∀ m b, R m b ↔ F (m, b) :=
      ⟨_, hRA, fun _ _ ↦ Iff.rfl⟩
    have : Ar 𝒩 fun p : ℕ × ℕ ↦ F (p.1, p.2) ∧ ∀ b : ℕ, b < p.2 → ¬ F (p.1, b) := by
      arith h𝒩 [hF]
    refine this.of_iff fun p ↦ ?_
    simp only [← hFR]
    exact (Nat.find_eq_iff (hR p.1)).symm
  filter_upwards [h e a haA fun m ↦ (ha m).1, hc, he] with m h1 h2 h3 hx
  refine h1 ⟨seg x (l m), (ha m).2 ?_ hx, by simp⟩
  have hfin : (S m).Finite := Set.finite_of_encard_le_coe h2
  refine ⟨encode hfin.toFinset.toList, ⟨_, rfl, Finset.nodup_toList _, fun s hs ↦ hlen m s
    (hfin.mem_toFinset.mp (Finset.mem_toList.mp hs)), h3.le ?_⟩, fun s hs ↦ ⟨_, rfl,
    Finset.mem_toList.mpr (hfin.mem_toFinset.mpr hs)⟩⟩
  rw [Finset.length_toList]
  rw [hfin.encard_eq_coe_toFinset_card] at h2
  exact_mod_cast h2

variable {W : Set ZFSet.{u}} [TransitiveModel W] {θ N : ZFSet.{u}}

/-- **A submodel is good if and only if the point avoids its narrow slaloms.** -/
theorem goodR_iff_covers (hm : ArithModel W θ N)
    (hP : Ar (reals N) fun p : ℕ × ℕ × ℕ ↦ IsTest l p.1 p.2.1 p.2.2) :
    GoodR (pointSystem.{u} x) (rates l) N ↔ Covers (reals N) l x := by
  have h𝒩 := hm.arithClosed
  have hAω : natSet.{u} {a | ∃ t : List Str, encode t = a} ⊆ ZFSet.omega := natSet_subset _
  rw [goodR_iff]
  constructor
  · intro h e a ha hT
    have hAN : natSet.{u} {a | ∃ t : List Str, encode t = a} ∈ N :=
      natSet_mem (by simp only [Set.mem_ofPred_eq]; arith h𝒩)
    obtain ⟨g, hg, hgf, hga⟩ := exists_double_mem hm hAN hAω (a := fun _ m ↦ a m)
      (ha.comp h𝒩 (f := fun p : (ℕ × ℕ) × ℕ ↦ (p.1.2, p.2)) (by arith h𝒩))
      (fun _ m ↦ zfNat_mem_natSet.mpr ((hT m).imp fun _ h ↦ h.1))
    obtain ⟨k, hk⟩ := h _ (mem_rates.mpr ⟨e, rfl⟩) g hg hgf fun i m ↦ by
      rw [hga]
      exact mem_rate.mpr (hT m)
    filter_upwards [eventually_ge_atTop k] with m hm hx
    refine hk k le_rfl m hm ?_
    rw [hga]
    exact mem_bad.mpr hx
  · intro h ρ hρ g hg hgf hgρ
    obtain ⟨e, rfl⟩ := mem_rates.mp hρ
    have hval (i m : ℕ) : ∃ a : ℕ, apply g (ZFSet.pair (zfNat i) (zfNat m)) = zfNat a ∧
        IsTest l e m a := by
      obtain ⟨m', a, he, ht⟩ := exists_of_mem_rate (hgρ i m)
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      exact ⟨a, h2, zfNat_injective h1 ▸ ht⟩
    choose a ha hat using hval
    have haA : Ar (reals N) fun p : (ℕ × ℕ) × ℕ ↦ a p.1.1 p.1.2 = p.2 := by
      have hgn := isFunction_of_isFunc hgf
      have hgm (i m b : ℕ) : ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) (zfNat b) ∈ g ↔
          a i m = b := by
        have hp := pair_apply_mem hgn (a := ZFSet.pair (zfNat i) (zfNat m)) (by
          rw [dom_eq_of_isFunc hgf]
          exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩)
        rw [ha i m] at hp
        exact ⟨fun h ↦ zfNat_injective (hgn.2 _ _ _ hp h), fun h ↦ h ▸ hp⟩
      have hne := hm.nonempty
      have h1 := ar_of_bdef hm (R := fun i m b _ _ ↦ ∃ v ∈ g, ∃ c ∈ v, ∃ p ∈ c,
        v = ZFSet.pair p b ∧ p = ZFSet.pair i m) (by bdef hne)
      refine (h1.comp h𝒩 (f := fun p : (ℕ × ℕ) × ℕ ↦ (p.1.1, p.1.2, p.2, 0, 0))
        (by arith h𝒩)).of_iff fun p ↦ ?_
      rw [← hgm]
      constructor
      · rintro ⟨_, hv, c, -, _, -, rfl, rfl⟩
        exact hv
      · exact fun h ↦ ⟨_, h, {ZFSet.pair (zfNat p.1.1) (zfNat p.1.2)}, by simp [ZFSet.pair], _,
          by simp, rfl, rfl⟩
    have h1 : Narrow fun m ↦ (m + 1) * maxWidth e m := by
      refine Narrow.mul ((narrow_two_pow 1).mono (.of_forall fun m ↦ ?_)) (narrow_maxWidth e)
      rw [pow_one]
      exact (Nat.lt_succ_self (m + 1)).le.trans Nat.lt_two_pow_self.le
    have h2 := h.avoid h𝒩 hP (S := fun m ↦ {s | ∃ i ≤ m, s ∈ listSet (a i m)}) (by
      have : Ar (reals N) fun p : ℕ × Str ↦ ∃ i b : ℕ, i ≤ p.1 ∧
          (fun q : (ℕ × ℕ) × ℕ ↦ a q.1.1 q.1.2 = q.2) ((i, p.1), b) ∧
            ∃ t : List Str, encode t = b ∧ p.2 ∈ t := by arith h𝒩 [haA]
      refine this.of_iff fun p ↦ exists_congr fun i ↦ ?_
      exact ⟨fun ⟨_, h1, h2, h3⟩ ↦ ⟨h1, h2 ▸ h3⟩, fun ⟨h1, h3⟩ ↦ ⟨_, h1, rfl, h3⟩⟩) h1
      (by
        rintro m s ⟨i, -, t, ht, hs⟩
        obtain ⟨t', ht', -, hl, -⟩ := hat i m
        exact hl s (encode_injective (ht.trans ht'.symm) ▸ hs))
      (.of_forall fun m ↦ by
        classical
        choose t ht hn _ hw using hat
        have h3 : {s | ∃ i ≤ m, s ∈ listSet (a i m)} ⊆
            (((Finset.range (m + 1)).biUnion fun i ↦ (t i m).toFinset : Finset Str) : Set Str) := by
          rintro s ⟨i, hi, t', ht', hs⟩
          obtain rfl := encode_injective (ht'.trans (ht i m).symm)
          simp only [Finset.coe_biUnion, Set.mem_iUnion, Finset.mem_coe, Finset.mem_range,
            List.mem_toFinset]
          exact ⟨i, by omega, hs⟩
        refine (Set.encard_le_encard h3).trans ?_
        rw [Set.encard_coe_eq_coe_finsetCard]
        norm_cast
        refine (Finset.card_biUnion_le_card_mul _ _ (maxWidth e m) fun i _ ↦ ?_).trans
          (by rw [Finset.card_range])
        exact (List.toFinset_card_le _).trans (le_maxWidth (hw i m)))
    obtain ⟨k, hk⟩ := eventually_atTop.mp h2
    refine ⟨k, fun i hi m hm hb ↦ hk m (hi.trans hm) ⟨i, hm, ?_⟩⟩
    rw [ha] at hb
    obtain ⟨s, hs, hx⟩ := mem_bad.mp hb
    obtain ⟨t, ht, hst⟩ := id hs
    obtain ⟨t', ht', -, hlt, -⟩ := hat i m
    rw [hlt s (encode_injective (ht.trans ht'.symm) ▸ hst)] at hx
    exact hx ▸ hs

end TopologyByExample.Forcing.PointKept
