/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Precaliber.Toolkit
public import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.Layer015

/-!
# Adding one Cohen real

The conditions of `realPoset M` are the natural numbers. The number `p` stands for a finite binary
sequence with length `len p` whose places with value one are the members of `bits p` below `len p`,
and `Ext p q` says that `p` extends `q`. So the statements about conditions concern natural numbers.

* `realPoset_hasCCC`: the poset is countable, so it satisfies the countable chain condition.
* `meets_nat`: the generic filter meets definable dense sets.
* `exists_nat_table`: sets of the extension are given by monotone relations of the ground model
  between conditions and elements.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CohenReal

open TransitiveModel FilterMiller CccPrecaliber

/-- The length of the sequence with number `p`. -/
def len (p : ℕ) : ℕ := (Nat.unpair p).1

/-- The places with value one of the sequence with number `p`. -/
def bits (p : ℕ) : Finset ℕ := fs (Nat.unpair p).2

/-- The sequence with number `p` extends that with number `q`. -/
def Ext (p q : ℕ) : Prop := len q ≤ len p ∧ ∀ k < len q, k ∈ bits p ↔ k ∈ bits q

theorem Ext.refl (p : ℕ) : Ext p p := ⟨le_rfl, fun _ _ ↦ Iff.rfl⟩

theorem Ext.trans {p q r : ℕ} (h : Ext p q) (h' : Ext q r) : Ext p r :=
  ⟨h'.1.trans h.1, fun k hk ↦ (h.2 k (hk.trans_le h'.1)).trans (h'.2 k hk)⟩

theorem ext_zero (p : ℕ) : Ext p 0 := by simp [Ext, len]

open Classical in
/-- Each condition can be extended to any greater length with prescribed new values. -/
theorem exists_ext (p : ℕ) {m : ℕ} (hm : len p ≤ m) (v : ℕ → Prop) :
    ∃ q, Ext q p ∧ len q = m ∧ ∀ k, len p ≤ k → k < m → (k ∈ bits q ↔ v k) := by
  let s := (Finset.range m).filter fun k ↦ if k < len p then k ∈ bits p else v k
  have hl : len (Nat.pair m (code s)) = m := by simp [len]
  have hb (k : ℕ) : k ∈ bits (Nat.pair m (code s)) ↔
      k < m ∧ if k < len p then k ∈ bits p else v k := by
    rw [bits, Nat.unpair_pair, fs_code, Finset.mem_filter, Finset.mem_range]
  refine ⟨_, ⟨hl.symm ▸ hm, fun k hk ↦ ?_⟩, hl, fun k h1 h2 ↦ ?_⟩
  · rw [hb]
    simp [hk, hk.trans_le hm]
  · rw [hb]
    simp [h2, h1.not_gt]

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section Definability

variable {a b : (ℕ → ZFSet.{u}) → ℕ}

theorem term_len (ha : FilterMiller.Term M a) : FilterMiller.Term M (fun ρ ↦ len (a ρ)) := by
  have h : DefinablePred M (fun ρ ↦ ∃ s, a (fun n ↦ ρ (n + 1)) = Nat.pair (de ℕ (ρ 0)) s) :=
    ex_coded (Term.eq ha.shift.shift (.natPair (.ofDef (.var 1)) (.ofDef (.var 0))))
  exact h.of_iff fun ρ _ ↦ ⟨fun ⟨s, h⟩ ↦ by simp [len, h], fun h ↦
    ⟨(Nat.unpair (a fun n ↦ ρ (n + 1))).2, by rw [h]; exact (Nat.pair_unpair _).symm⟩⟩

theorem mem_bits (ha : FilterMiller.Term M a) (hb : FilterMiller.Term M b) :
    DefinablePred M (fun ρ ↦ a ρ ∈ bits (b ρ)) := by
  have h : DefinablePred M (fun ρ ↦ ∃ n s, b ρ = Nat.pair n s ∧ a ρ ∈ fs s) :=
    ex_coded (ex_coded (.and (Term.eq hb.shift.shift (.natPair (.ofDef (.var 1)) (.ofDef (.var 0))))
      (Term.finMem ha.shift.shift (.fs (.ofDef (.var 0))))))
  exact h.of_iff fun ρ _ ↦ ⟨fun ⟨n, s, h, h'⟩ ↦ by simpa [bits, h] using h', fun h ↦
    ⟨_, _, (Nat.pair_unpair _).symm, h⟩⟩

theorem pred_ext (ha : FilterMiller.Term M a) (hb : FilterMiller.Term M b) :
    DefinablePred M (fun ρ ↦ Ext (a ρ) (b ρ)) := by
  unfold Ext
  exact .and (Term.le (term_len hb) (term_len ha)) (all_coded (.imp (Term.lt (.ofDef (.var 0))
    (term_len hb.shift)) (.iff (mem_bits (.ofDef (.var 0)) ha.shift)
      (mem_bits (.ofDef (.var 0)) hb.shift))))

end Definability

variable (M) in
/-- The poset of finite binary sequences, on the natural numbers. -/
noncomputable def realPoset : ForcingPoset M where
  P := ZFSet.omega
  le := ZFSet.pairSep (fun x y ↦ Ext (de ℕ x) (de ℕ y)) ZFSet.omega ZFSet.omega
  one := zfNat 0
  P_mem := omega_mem
  le_mem := pairSep_mem (P := fun x y ↦ Ext (de ℕ x) (de ℕ y))
    (pred_ext (.ofDef (.var 0)) (.ofDef (.var 1))) omega_mem omega_mem
  one_mem := trans omega_mem (zfNat_mem_omega 0)
  one_mem_P := zfNat_mem_omega 0
  le_subset := fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  le_refl := fun p hp ↦ ZFSet.mem_pairSep.mpr ⟨p, hp, p, hp, rfl, .refl _⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨x, hx, y, hy, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨x', hx', y', hy', he', h'⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ZFSet.mem_pairSep.mpr ⟨_, hx, _, hy', rfl, h.trans h'⟩
  le_one := fun p hp ↦ ZFSet.mem_pairSep.mpr ⟨p, hp, _, zfNat_mem_omega 0, rfl, by
    simpa [de, Coded.dec] using ext_zero _⟩

theorem realPoset_P : (realPoset M).P = ZFSet.omega := rfl

theorem realPoset_le {p q : ℕ} : (realPoset M).Le (zfNat p) (zfNat q) ↔ Ext p q := by
  have h {n : ℕ} : de ℕ (zfNat.{u} n) = n := de_en n
  refine ZFSet.mem_pairSep.trans ⟨fun ⟨x, _, y, _, he, h'⟩ ↦ ?_, fun h' ↦
    ⟨_, zfNat_mem_omega p, _, zfNat_mem_omega q, rfl, by rwa [h, h]⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rwa [h, h] at h'

/-- The poset is countable, so it satisfies the countable chain condition. -/
theorem realPoset_hasCCC : HasCCC M (realPoset M) := fun _ hA h ↦
  isCountableIn_of_subset hA omega_mem h.1 isCountableIn_omega

/-- The numbers of the conditions in the filter `G`. -/
def nums (G : Set ZFSet.{u}) : Set ℕ := {p | zfNat p ∈ G}

variable {G : Set ZFSet.{u}} {p q : ℕ}

theorem nums_upward (hG : IsGeneric (realPoset M) G) (hp : p ∈ nums G) (h : Ext p q) :
    q ∈ nums G := hG.upward hp (zfNat_mem_omega q) (realPoset_le.mpr h)

theorem nums_directed (hG : IsGeneric (realPoset M) G) (hp : p ∈ nums G) (hq : q ∈ nums G) :
    ∃ r ∈ nums G, Ext r p ∧ Ext r q := by
  obtain ⟨r, hr, h1, h2⟩ := hG.directed hp hq
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp (hG.subset hr)
  exact ⟨r, hr, realPoset_le.mp h1, realPoset_le.mp h2⟩

theorem zero_mem_nums (hG : IsGeneric (realPoset M) G) : 0 ∈ nums G := hG.one_mem

/-- The generic filter meets each definable set which is dense below one of its members. -/
theorem meets_nat (hG : IsGeneric (realPoset M) G) {Φ : ℕ → Prop}
    (hΦ : Definable1 M (fun x ↦ Φ (de ℕ x))) (hp : p ∈ nums G)
    (hd : ∀ q, Ext q p → ∃ r, Ext r q ∧ Φ r) : ∃ q ∈ nums G, Ext q p ∧ Φ q := by
  obtain ⟨q, hq, h1, h2⟩ := hG.meets_definable_denseBelow hp hΦ fun q hq h ↦ by
    obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
    obtain ⟨r, h1, h2⟩ := hd q (realPoset_le.mp h)
    exact ⟨zfNat r, zfNat_mem_omega r, realPoset_le.mpr h1, by simpa [de, Coded.dec] using h2⟩
  obtain ⟨q, rfl⟩ := mem_omega_iff.mp (hG.subset hq)
  exact ⟨q, hq, realPoset_le.mp h2, by simpa [de, Coded.dec] using h1⟩

/-- The set of the numbers of the conditions in the filter belongs to the extension. -/
theorem real_nums (M : CTM.{u}) (hG : IsGeneric (realPoset M.carrier) G) :
    Real (M.extend _ hG).carrier (nums G) := by
  have h : st (nums G) = genericSet (realPoset M.carrier) G := by
    ext x
    rw [mem_st, mem_genericSet hG.subset]
    refine ⟨fun ⟨n, hn, h⟩ ↦ h ▸ hn, fun h ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hG.subset h)
    exact ⟨n, h, rfl⟩
  change st (nums G) ∈ _
  rw [h]
  exact genericSet_mem_genericExtension _ hG.toIsFilter

/-- Each set of the extension is given on `Z` by a monotone relation of the ground model between
elements of `Z` and conditions. -/
theorem exists_nat_table (M : CTM.{u}) (hG : IsGeneric (realPoset M.carrier) G) {Y Z : ZFSet.{u}}
    (hY : Y ∈ (M.extend _ hG).carrier) (hZ : Z ∈ M.carrier) :
    ∃ E : ZFSet.{u} → ℕ → Prop, Definable2 M.carrier (fun z n ↦ E z (de ℕ n)) ∧
      (∀ z p q, Ext q p → E z p → E z q) ∧ ∀ z ∈ Z, z ∈ Y ↔ ∃ p ∈ nums G, E z p := by
  obtain ⟨E, hE, hm, h⟩ := exists_decisions M _ hG hY hZ
  refine ⟨fun z n ↦ ZFSet.pair (zfNat n) z ∈ E, ?_, fun z p q hqp ↦ hm _ _ z (realPoset_le.mpr hqp),
    fun z hz ↦ (h z hz).trans ⟨fun ⟨p, hp, h⟩ ↦ ?_, fun ⟨p, hp, h⟩ ↦ ⟨_, hp, h⟩⟩⟩
  · have h : Definable2 M.carrier (fun z n ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}), de ℕ x = de ℕ n ∧
        ZFSet.pair x z ∈ E) := by tvdef
    refine h.of_iff fun ρ _ ↦ ⟨fun ⟨x, hx, h, h'⟩ ↦ ?_, fun h ↦
      ⟨_, zfNat_mem_omega _, de_en _, h⟩⟩
    change ZFSet.pair (zfNat (de ℕ (ρ 1))) (ρ 0) ∈ E
    have hx' : zfNat (de ℕ x) = x := en_de (α := ℕ) hx
    rwa [← h, hx']
  · obtain ⟨p, rfl⟩ := mem_omega_iff.mp (hG.subset hp)
    exact ⟨p, hp, h⟩

end TopologyByExample.Forcing.CohenReal
