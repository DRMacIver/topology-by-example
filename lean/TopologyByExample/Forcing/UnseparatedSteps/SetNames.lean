/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeRead
public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.TreePoset.Model
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.Internal.Naturals
import TopologyByExample.Forcing.Arithmetic.Submodel

/-!
# Names of sets which meet all rows of a relation

Let `D` be a table which names a set of natural numbers which meets all rows of a relation `q`. We
say that a condition of the forcing which codes a set reads the name if for each row its
restrictions to all sufficiently long nodes put a member of the row into the named set. By fusion
each condition has a stronger condition which reads the name. We also show that these notions are
definable in countable elementary submodels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable IsGround
open RowHitting

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {ι r θ N P Y q D C L H : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} {F : Set ℕ} {t : Seq}

/-- The condition with code `F` puts `i` into the set named by `D`. -/
def Puts (P D : ZFSet.{u}) (F : Set ℕ) (i : ZFSet.{u}) : Prop :=
  ∃ a ∈ P, (∀ n ∈ natSet F, n ∈ a) ∧ ZFSet.pair a i ∈ D

/-- For each row the restrictions of the condition to long nodes put a member of the row into the
named set. -/
def ReadsSet (P q D : ZFSet.{u}) (F : Set ℕ) : Prop :=
  ∀ m : ℕ, ∃ n : ℕ, ∀ t ∈ treeOf F, n ≤ t.length → ∃ i : ℕ,
    ZFSet.pair (zfNat m) (zfNat i) ∈ q ∧ Puts P D (cut F t) (zfNat i)

/-- Stronger conditions put more numbers into the named set. -/
theorem Puts.mono {F' : Set ℕ} {i : ZFSet.{u}} (h : Puts P D F i) (hF : F' ⊆ F) :
    Puts P D F' i := by
  obtain ⟨a, ha, h1, h2⟩ := h
  refine ⟨a, ha, fun n hn ↦ h1 n ?_, h2⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hn)
  exact zfNat_mem_natSet.mpr (hF (zfNat_mem_natSet.mp hn))

/-! ### Relations on codes of sequences -/

/-- The set `C` says which pairs of sequences are comparable. -/
def IsCutRel (C : ZFSet.{u}) : Prop := ∀ a c : ℕ, (∃ o ∈ ZFSet.omega.{u},
  ZFSet.pair (zfNat a) (ZFSet.pair (zfNat c) o) ∈ C) ↔ ∃ s t : Seq, encode s = a ∧
    encode t = c ∧ (s <+: t ∨ t <+: s)

/-- The set `L` says when a sequence has at least a given length. -/
def IsLenRel (L : ZFSet.{u}) : Prop := ∀ n c : ℕ, (∃ o ∈ ZFSet.omega.{u},
  ZFSet.pair (zfNat n) (ZFSet.pair (zfNat c) o) ∈ L) ↔ ∃ t : Seq, encode t = c ∧ n ≤ t.length

omit [TransitiveModel V] in
/-- These relations belong to the submodel. -/
theorem exists_rels (hm : ArithModel W θ N) :
    (∃ C ∈ N, IsCutRel C) ∧ ∃ L ∈ N, IsLenRel L := by
  have hA := hm.arithClosed
  obtain ⟨C, hC, hCm⟩ := MeasuredQSet.exists_rel_model hm (R := fun s t _ ↦ ∃ s' t' : Seq,
    encode s' = s ∧ encode t' = t ∧ (s' <+: t' ∨ t' <+: s')) (by arith hA)
  obtain ⟨L, hL, hLm⟩ := MeasuredQSet.exists_rel_model hm (R := fun n t _ ↦ ∃ t' : Seq,
    encode t' = t ∧ n ≤ t'.length) (by arith hA)
  refine ⟨⟨C, hC, fun a c ↦ ?_⟩, L, hL, fun a c ↦ ?_⟩
  · simp only [exists_mem_omega, hCm, exists_const]
  · simp only [exists_mem_omega, hLm, exists_const]

/-- The restriction of a condition to a node puts `i` into the named set. -/
def PutsAt (P C D F t i : ZFSet.{u}) : Prop := ∃ a ∈ P, (∀ n ∈ F, (∃ o ∈ ZFSet.omega,
  ZFSet.pair n (ZFSet.pair t o) ∈ C) → n ∈ a) ∧ ZFSet.pair a i ∈ D

/-- The condition reads the name. -/
def ReadsAt (P q C L D F : ZFSet.{u}) : Prop := ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
  ∀ t ∈ F, (∃ o ∈ ZFSet.omega, ZFSet.pair n (ZFSet.pair t o) ∈ L) →
    ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ q ∧ PutsAt P C D F t i

theorem putsAt_iff (hC : IsCutRel C) {i : ZFSet.{u}} :
    PutsAt P C D (natSet F) (zfNat (encode t)) i ↔ Puts P D (cut F t) i := by
  refine exists_congr fun a ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
  constructor
  · intro h n hn
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hn)
    obtain ⟨s, ⟨hs, hst⟩, rfl⟩ := zfNat_mem_natSet.mp hn
    exact h _ (zfNat_mem_natSet.mpr hs) ((hC _ _).mpr ⟨s, t, rfl, rfl, hst⟩)
  · intro h n hn hnt
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hn)
    obtain ⟨s, t', rfl, ht, hst⟩ := (hC _ _).mp hnt
    obtain rfl := encode_injective ht
    exact h _ (zfNat_mem_natSet.mpr ⟨s, ⟨zfNat_mem_natSet.mp hn, hst⟩, rfl⟩)

theorem readsAt_iff (hC : IsCutRel C) (hL : IsLenRel L) :
    ReadsAt P q C L D (natSet F) ↔ ReadsSet P q D F := by
  constructor
  · intro h m
    obtain ⟨n, hn, h⟩ := h _ (zfNat_mem_omega m)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨n, fun t ht hl ↦ ?_⟩
    obtain ⟨i, hi, h1, h2⟩ := h _ (zfNat_mem_natSet.mpr ht) ((hL _ _).mpr ⟨t, rfl, hl⟩)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact ⟨i, h1, (putsAt_iff hC).mp h2⟩
  · intro h m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, h⟩ := h m
    refine ⟨_, zfNat_mem_omega n, fun t ht hl ↦ ?_⟩
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp (natSet_subset _ ht)
    obtain ⟨t, rfl, hl'⟩ := (hL _ _).mp hl
    obtain ⟨i, h1, h2⟩ := h t (zfNat_mem_natSet.mp ht) hl'
    exact ⟨_, zfNat_mem_omega i, h1, (putsAt_iff hC).mpr h2⟩

omit [TransitiveModel V] in
/-- The numbers which are put into the named set by the restrictions of a condition are given by a
set in the submodel. -/
theorem exists_puts_real (hm : ArithModel W θ N) (hPN : P ∈ N) (hDN : D ∈ N) (hF : F ∈ reals N) :
    ∃ R ∈ reals N, ∀ (s : Seq) (i : ℕ), Nat.pair (encode s) i ∈ R ↔
      Puts P D (cut F s) (zfNat i) := by
  have hne := hm.nonempty
  have hω := hm.omega
  have hA := hm.arithClosed
  have hFN : natSet F ∈ N := hF
  obtain ⟨⟨C, hC, hCr⟩, -⟩ := exists_rels hm
  have h1 := ar_of_bdef hm (R := fun t i _ _ _ ↦ PutsAt P C D (natSet F) t i) (by
    unfold PutsAt
    bdef hne)
  obtain ⟨Q, hQ, hQp⟩ : ∃ Q : ℕ × ℕ × ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ c i,
    PutsAt P C D (natSet F) (zfNat c) (zfNat i) ↔ Q (c, i, 0, 0, 0) := ⟨_, h1, fun _ _ ↦ Iff.rfl⟩
  have h2 : Ar (reals N) fun n : ℕ ↦ Q (n.unpair.1, n.unpair.2, 0, 0, 0) := by
    arith hA [hQ, Primrec.unpair]
  refine ⟨{n | Q (n.unpair.1, n.unpair.2, 0, 0, 0)}, mem_of_ar h2, fun s i ↦ ?_⟩
  rw [Set.mem_ofPred_eq, Nat.unpair_pair, ← hQp, putsAt_iff hCr]

omit [TransitiveModel V] in
/-- The nodes which put a member of `H` into the named set are given by a set in each submodel which
contains `H`. -/
theorem ar_puts (hm : ArithModel W θ N) (hPN : P ∈ N) (hDN : D ∈ N) (hF : F ∈ reals N)
    (hH : H ∈ N) : Ar (reals N) fun s : Seq ↦ ∃ i : ℕ, zfNat i ∈ H ∧
      Puts P D (cut F s) (zfNat i) := by
  have hne := hm.nonempty
  have hω := hm.omega
  have hA := hm.arithClosed
  have h1 := ar_of_bdef hm (R := fun i _ _ _ _ ↦ i ∈ H) (by bdef hne)
  obtain ⟨Q, hQ, hQp⟩ : ∃ Q : ℕ × ℕ × ℕ × ℕ × ℕ → Prop, Ar (reals N) Q ∧ ∀ i,
    zfNat i ∈ H ↔ Q (i, 0, 0, 0, 0) := ⟨_, h1, fun _ ↦ Iff.rfl⟩
  obtain ⟨R, hR, hRp⟩ := exists_puts_real hm hPN hDN hF
  have h2 := ar_mem hR
  simp only [hQp, ← hRp]
  arith hA [hQ, h2, Primrec₂.natPair]

/-- **Conditions which read the name.** -/
theorem exists_readsSet (h : IsGround V ι r U) (hc : Catching V W U) (hY : Y ∈ W) (hPW : P ∈ W)
    (hP : IsCodes V W (points V U) (indices V Y) P) (hqW : q ∈ W) (hDW : D ∈ W)
    (hD : ∀ R ∈ P, ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ q ∧ ∃ a ∈ P, a ⊆ R ∧
      ZFSet.pair a i ∈ D) (hF : natSet F ∈ P) : ∃ F' ⊆ F, natSet F' ∈ P ∧ ReadsSet P q D F' := by
  obtain ⟨θ, N, hm, hN⟩ := TreePoset.exists_model_list (V := W) [primSet, r, aleph1In V,
    powersetIn V ZFSet.omega, P, q, D, natSet F] fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [primSet_mem, hP.sub h.mem, hP.sub aleph1In_mem, hP.sub (powersetIn_mem omega_mem),
        hPW, hqW, hDW, trans hPW hF]
  have hm' : ArithModel W θ N := ⟨hm, hN _ (by simp)⟩
  have hne := hm'.nonempty
  have hω := hm'.omega
  have hqN : q ∈ N := hN _ (by simp)
  have hDN : D ∈ N := hN _ (by simp)
  have hPN : P ∈ N := hN _ (by simp)
  have hr : r ∈ N := hN _ (by simp)
  have h1 : aleph1In V ∈ N := hN _ (by simp)
  have hPV : powersetIn V ZFSet.omega ∈ N := hN _ (by simp)
  have hFN : natSet F ∈ N := hN _ (by simp)
  obtain ⟨G, -, hG, hGG, hGk⟩ := exists_fusion h hc hm' hr h1 hPV hY hP hPN
    (R := fun k F ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair (zfNat k) i ∈ q ∧ ∃ a ∈ P,
      (∀ n ∈ natSet F, n ∈ a) ∧ ZFSet.pair a i ∈ D)
    (fun b hb ↦ ar_definable (R := fun k F ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair k i ∈ q ∧ ∃ a ∈ P,
      (∀ n ∈ F, n ∈ a) ∧ ZFSet.pair a i ∈ D) (by zfdef) hb)
    (fun k G hG hGP ↦ by
      have hk := hm'.nat k
      refine ⟨fun _ F ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair (zfNat k) i ∈ q ∧ ∃ a ∈ P,
        (∀ n ∈ F, n ∈ a) ∧ ZFSet.pair a i ∈ D, by bdef hne, fun i t ht ↦ ?_, fun i _ F _ h ↦ h⟩
      refine hP.dense_restrict hGP (K := fun F ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair (zfNat k) i ∈ q ∧
        ∃ a ∈ P, (∀ n ∈ F, n ∈ a) ∧ ZFSet.pair a i ∈ D) (fun p hp ↦ ?_) ht
      obtain ⟨i, hi, hiq, a, ha, hap, haD⟩ := hD p hp _ (zfNat_mem_omega k)
      exact ⟨a, ha, hap, i, hi, hiq, a, ha, fun _ h ↦ h, haD⟩) hFN hF
  refine ⟨G, hGG, hG, fun m ↦ (hGk m).imp fun n hn t ht hl ↦ ?_⟩
  obtain ⟨F', -, -, ⟨i, hi, hiq, h2⟩, h3⟩ := hn t ht hl
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  have h4 : Puts P D F' (zfNat i) := h2
  exact ⟨i, hiq, h4.mono (hP.subset (hP.cut_mem hG ht) (treeOf_cut G t ▸ h3))⟩

end TopologyByExample.Forcing.RandomGuess
